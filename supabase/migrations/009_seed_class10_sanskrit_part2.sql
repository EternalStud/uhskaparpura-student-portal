-- =============================================================================
-- Students of Bihar (9-12) — BSEB Class 10 Sanskrit (पीयूषम् भाग-2 + व्याकरण-रचना) — Part 2 (Ch 9–16)
-- Subject ID: bseb-10-sil-san (BSEB Code 105)
-- Covers: स्वामी दयानन्दः, मन्दाकिनीवर्णनम्, व्याघ्रपथिककथा, कर्णस्य दानवीरता,
--         विश्वशान्तिः, शास्त्रकाराः, संस्कृत व्याकरण मास्टरी (25+M), संस्कृत रचना एवं अनुवाद (34M)
--         (8 Chapters, 8 Lesson Plans, 128 Questions)
-- Deterministic UUID Namespace: 10000009-0001..0008-4000-8000-0000000000XX
-- 100% Idempotent (ON CONFLICT DO UPDATE) · Verified against QUALITY_CHECKLIST.md
-- =============================================================================

-- -----------------------------------------------------------------------------
-- 1. CHAPTERS CATALOG UPSERT
-- -----------------------------------------------------------------------------

INSERT INTO public.chapters (
  id, subject_id, chapter_no, title_en, title_hi, summary_en, summary_hi, bseb_weightage_marks, estimated_mins, is_published
) VALUES
  ('bseb-10-san-ch9', 'bseb-10-sil-san', 9, 'Swami Dayanandah (Social Reformer & Founder of Arya Samaj)', 'स्वामी दयानन्दः (समाज-सुधारक एवं आर्यसमाज के संस्थापक)', 'Life and reform mission of Swami Dayananda Saraswati (Mulashankara, born 1824 in Tankara, Gujarat) — the Mahashivaratri awakening, tutelage under blind sage Virajananda in Mathura, founding Arya Samaj (1875 in Mumbai), authoring Satyarthaprakasha, and championing women’s education and D.A.V. schools.', 'आधुनिक भारत के महान समाज-उद्धारक स्वामी दयानन्द सरस्वती (मूल नाम: मूलशङ्कर, जन्म: 1824 टंकारा, गुजरात) का जीवन-चरित — महाशिवरात्रि का मूषक प्रसंग, मथुरा में प्रज्ञाचक्षु गुरु विरजानन्द से वेदाध्ययन, 1875 ई. में मुम्बई में आर्यसमाज की स्थापना, "सत्यार्थप्रकाश" रचना तथा D.A.V. विद्यालय।', 6, 17, true),
  ('bseb-10-san-ch10', 'bseb-10-sil-san', 10, 'Mandakinivarnanam (Description of River Mandakini — Valmiki Ramayana)', 'मन्दाकिनीवर्णनम् (वाल्मीकि रामायण — अयोध्याकाण्ड, चित्रकूट वर्णन)', 'Ten lyrical Anushtubh verses from Valmiki Ramayana (Ayodhyakanda, Sarga 95) where Shri Rama lovingly shows the sacred Mandakini river at Chitrakuta to Sita — describing swan-graced ghats, deer-touched water, bark-clad sages raising arms to the Sun, and wind-tossed flowering mountain peaks.', 'महर्षि वाल्मीकि रचित रामायण के अयोध्याकाण्ड (सर्ग 95) से संकलित 10 अनुष्टुप् छन्द के रमणीय श्लोक, जिनमें वनवास काल में चित्रकूट पहुँचे श्रीराम देवी सीता (विशालाक्षि, सीते, तनुमध्यमे) को हंस-सारस से सुशोभित, हिरणों के पीए हुए जल वाली व ऋषियों द्वारा पूजित पावन मन्दाकिनी नदी की शोभा दिखाते हैं।', 6, 18, true),
  ('bseb-10-san-ch11', 'bseb-10-sil-san', 11, 'Vyaghrapathikakatha (The Old Tiger & The Greedy Traveller — Hitopadesha)', 'व्याघ्रपथिककथा (नारायण पण्डित कृत "हितोपदेश" की नीति-कथा)', 'Narayana Pandita’s classic cautionary tale from Hitopadesha (Mitralabha): a toothless old tiger holds Kusha grass and a golden bangle (suvarnakankana) by a pond, luring a greedy traveller into deep mud (mahapanka) with pious quotes before devouring him.', 'नारायण पण्डित रचित सुप्रसिद्ध संस्कृत ग्रन्थ "हितोपदेश" (मित्रलाभ खण्ड) की नीति-कथा — हाथ में कुश और सोने का कङ्गन (सुवर्णकङ्कण) लेकर तालाब किनारे बैठे बूढ़े, नख-दन्तहीन बाघ के छल-वचनों से लोभी राहगीर (पथिक) का महापङ्क (गहरे कीचड़) में फँसकर मारा जाना और लोभ के दुष्परिणाम की शिक्षा।', 7, 18, true),
  ('bseb-10-san-ch12', 'bseb-10-sil-san', 12, 'Karnasya Danavirata (Karna’s Heroic Generosity — Mahakavi Bhasa)', 'कर्णस्य दानवीरता (महाकवि भास कृत "कर्णभारम्" नाटक)', 'A dramatic Sanskrit one-act gem from Mahakavi Bhasa’s Karnabharam: disguised as a Brahmin, Lord Indra (Shakra) begs Karna for a "huge alms". Karna offers thousands of cows, horses, elephants, endless gold, the earth, and even his own head — Indra refuses all ("Nechchhami") until Karna willingly cuts off his innate protective armour and earrings (Kavacha-Kundala), uttering the immortal verse on charity enduring beyond time.', 'महाकवि भास के प्रसिद्ध एकांकी नाटक "कर्णभारम्" से संकलित अत्यन्त मर्मस्पर्शी प्रसंग — अर्जुन की सहायता हेतु ब्राह्मण वेश में आए इन्द्र (शक्र) द्वारा "महत्तरा भिक्षा" की याचना, कर्ण द्वारा क्रमशः गाय, घोड़े, हाथी, कनक, पृथ्वी व अपने सिर तक का दान-प्रस्ताव तथा इन्द्र के "नेच्छामि" कहने पर शल्य के मना करने पर भी जन्मजात कवच-कुण्डल का महादान।', 7, 19, true),
  ('bseb-10-san-ch13', 'bseb-10-sil-san', 13, 'Vishwashantih (World Peace, Vasudhaiva Kutumbakam & Non-Enmity)', 'विश्वशान्तिः (विश्व में शान्ति, वैर-त्याग एवं "वसुधैव कुटुम्बकम्")', 'An insightful modern Sanskrit essay analyzing the twin roots of global unrest — hatred (Dvesha) and intolerance (Asahishnuta) — and prescribing Buddha’s maxim "Enmity never pacifies enmity", selfless altruism (Paropakara), crisis relief among nations, and the ideal of "Vasudhaiva Kutumbakam" (The whole world is one family).', 'आधुनिक विश्व के अशान्ति-संकट और उसके समाधान का सारगर्भित संस्कृत निबन्ध — अशान्ति के दो मूल कारण (द्वेष और असहिष्णुता), ईर्ष्या की उत्पत्ति, भगवान बुद्ध का उपदेश ("अवैरेण वैरस्य शमनम्"), परोपकार, संकटकाल में राष्ट्रों द्वारा सहयोग तथा भारत का कालजयी उद्घोष "वसुधैव कुटुम्बकम्"।', 6, 16, true),
  ('bseb-10-san-ch14', 'bseb-10-sil-san', 14, 'Shastrakarah (Founders of India’s Classical Sciences & Philosophy)', 'शास्त्रकाराः (भारत के 6 वेदाङ्ग, षड्दर्शन और विज्ञान के आचार्य)', 'An encyclopaedic classroom dialogue between teacher and students surveying India’s vast Shastra tradition — eternal Vedas vs Rishi-authored Shastras, the 6 Vedangas (Panini’s Ashtadhyayi, Yaska’s Nirukta, Pingala’s Chhanda, Lagadha’s Jyotisha), the 6 philosophical Darshanas (Sankhya, Yoga, Nyaya, Vaisheshika, Mimamsa, Vedanta), and scientific treatises by Charaka, Sushruta, Aryabhata, Varahamihira, and Parashara.', 'अध्यापक और छात्रों के रोचक कक्षा-संवाद के माध्यम से भारत की प्राचीन ज्ञान-विज्ञान और दर्शन परम्परा का संपूर्ण परिचय — नित्य वेद व कृतक शास्त्र, 6 वेदाङ्ग (शिक्षा, कल्प, व्याकरण-पाणिनि, निरुक्त-यास्क, छन्द-पिङ्गल, ज्योतिष), षड्दर्शन (सांख्य-कपिल, योग-पतञ्जलि, न्याय-गौतम, वैशेषिक-कणाद, मीमांसा-जैमिनि, वेदान्त-बादरायण) तथा आयुर्वेद (चरक/सुश्रुत) व खगोल-कृषि विज्ञान (आर्यभट/वराहमिहिर/पराशर)।', 7, 22, true),
  ('bseb-10-san-ch15', 'bseb-10-sil-san', 15, 'Sanskrit Grammar Mastery: Sandhi, Samasa, Karaka, Upasarga & Pratyaya (25+ Marks)', 'संस्कृत व्याकरण मास्टरी: संधि, समास, कारक-विभक्ति, उपसर्ग एवं प्रत्यय (बोर्ड 25+ अंक)', 'High-yield BSEB Class 10 Sanskrit Grammar powerhouse covering 25+ annual OMR marks: Svara/Vyanjana/Visarga Sandhi rules, all 7 Samasas with Sanskrit Vigraha, key Paninian Karaka & Upapada Vibhakti sutras (Yenanga-vikarah, Saharthe tritiya, Ruchyartha, Namah, Bhitrartha, Nirdharana), all 22 Upasargas, and Krit/Taddhita/Stri Pratyayas.', 'बिहार बोर्ड मैट्रिक परीक्षा के 25 से 30+ ऑब्जेक्टिव अंक पक्के करने वाला संपूर्ण व्याकरण अध्याय — स्वर/व्यंजन/विसर्ग संधि के सूत्र, सातों समास (अव्ययीभाव, तत्पुरुष, कर्मधारय, द्विगु, द्वन्द्व, बहुव्रीहि, नञ्), प्रमुख कारक व उपपद विभक्ति सूत्र, 22 उपसर्ग और कृत्/तद्धित/स्त्री प्रत्यय की अचूक तालिका।', 25, 28, true),
  ('bseb-10-san-ch16', 'bseb-10-sil-san', 16, 'Sanskrit Translation, Letter Writing, 7-Line Paragraph & Unseen Passage (34 Marks)', 'संस्कृत रचना एवं अनुप्रयोग: अनुवाद (6M), पत्र (8M), अनुच्छेद (7M) व गद्यांश (13M)', 'Complete BSEB Section-B Subjective Mastery covering all 34 non-textbook composition marks: the 9-cell Karta-Kriya table across 5 Lakaras, 15 high-frequency board translations, 3 full-score Sanskrit letter templates (Leave Application to Principal, Father for Book Money, Friend Congratulations), 5 ready 7-sentence essays (Asmakam Vidyalayah, Ganga Nadi, Pataliputram, Himalayah, Mam Priyah Kavih), and the 13-mark Unseen Passage strategy.', 'बिहार बोर्ड कक्षा 10 संस्कृत परीक्षा के पूरे 34 रचनात्मक अंक (13M अपठित गद्यांश + 8M दो पत्र-लेखन + 7M 7-वाक्य अनुच्छेद + 6M 6-वाक्य अनुवाद) पक्के करने वाला निर्णायक अध्याय — पाँच लकार व 9-खाना कर्ता-क्रिया चक्र, 15 पक्के बोर्ड अनुवाद, 3 पूर्ण संस्कृत पत्र-टेम्पलेट व 5 आदर्श अनुच्छेद।', 34, 30, true)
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
-- CHAPTER 9: BSEB-10-SAN-CH9 — Swami Dayanandah (Social Reformer & Founder of Arya Samaj)
-- #############################################################################

INSERT INTO public.chapter_notes (
  chapter_id, mindmap_json, sections_json, board_capsule_json, quality_checks_json, status, version
) VALUES (
  'bseb-10-san-ch9',
  $json${
  "title_hi": "30-सेकंड माइंडमैप: स्वामी दयानन्दः",
  "title_en": "30-Second Mindmap: Swami Dayanandah",
  "read_time_seconds": 30,
  "central_node": {
    "id": "san9-root",
    "label_hi": "स्वामी दयानन्दः",
    "label_en": "Swami Dayananda Saraswati",
    "subtitle_hi": "पीयूषम्-2, पाठ 9 · 1824 (टंकारा) – 1883 ई.",
    "subtitle_en": "Piyusham-2, Ch 9 · 1824 (Tankara) – 1883 CE"
  },
  "branches": [
    {
      "id": "san9-b1",
      "label_hi": "1. जन्म, बचपन व वैराग्य (1824)",
      "label_en": "1. Birth & Early Awakening",
      "color": "#1E3A8A",
      "children": [
        {
          "id": "san9-b1a",
          "label_hi": "जन्म: 1824 ई., टंकारा ग्राम (गुजरात) | बचपन का नाम: \"मूलशङ्कर\"",
          "label_en": "Born 1824 CE at Tankara (Gujarat) · Birth name: Mulashankara"
        },
        {
          "id": "san9-b1b",
          "label_hi": "रात्रिजागरण (महाशिवरात्रि): शिवलिंग पर चूहे को नैवेद्य खाते देख मूर्तिपूजा के प्रति अनास्था व गृहत्याग",
          "label_en": "Mahashivaratri mouse incident sparked quest for true God; left home at ~21"
        }
      ]
    },
    {
      "id": "san9-b2",
      "label_hi": "2. गुरु विरजानन्द व सत्यार्थप्रकाश",
      "label_en": "2. Guru Virajananda & Scriptures",
      "color": "#059669",
      "children": [
        {
          "id": "san9-b2a",
          "label_hi": "मथुरा में नेत्रहीन (प्रज्ञाचक्षु) गुरु स्वामी विरजानन्द से आर्ष ग्रन्थों का अध्ययन",
          "label_en": "Studied authentic Vedas under blind scholar Swami Virajananda in Mathura"
        },
        {
          "id": "san9-b2b",
          "label_hi": "प्रमुख ग्रन्थ: \"सत्यार्थप्रकाश\" (राष्ट्रभाषा हिन्दी में) तथा वेदाङ्गभाष्य",
          "label_en": "Masterwork: \"Satyarthaprakasha\" in Hindi to reach common people"
        }
      ]
    },
    {
      "id": "san9-b3",
      "label_hi": "3. आर्यसमाज व समाज-सुधार (1875)",
      "label_en": "3. Arya Samaj (1875) & Reforms",
      "color": "#D97706",
      "children": [
        {
          "id": "san9-b3a",
          "label_hi": "स्थापना: 1875 ई. मुम्बई (बम्बई) में \"आर्यसमाज\" की स्थापना (वेद-प्रचार हेतु)",
          "label_en": "Founded Arya Samaj in 1875 in Mumbai to spread Vedic truth"
        },
        {
          "id": "san9-b3b",
          "label_hi": "कुरीति-निवारण: जातिवाद, अस्पृश्यता, बालविवाह विरोध तथा स्त्री-शिक्षा व विधवा-सम्मान",
          "label_en": "Opposed untouchability & child marriage; championed girls’ education"
        }
      ]
    },
    {
      "id": "san9-b4",
      "label_hi": "4. मृत्यु एवं D.A.V. धरोहर (1883)",
      "label_en": "4. Passing & D.A.V. Legacy (1883)",
      "color": "#7C3AED",
      "children": [
        {
          "id": "san9-b4a",
          "label_hi": "1883 ई. में मृत्यु; अनुयायियों ने \"दयानन्द ऐंग्लो वैदिक (D.A.V.)\" विद्यालय शुरू किए",
          "label_en": "Passed away 1883; followers established D.A.V. schools nationwide"
        },
        {
          "id": "san9-b4b",
          "label_hi": "19वीं सदी में स्वामीजी का योगदान आधुनिक भारतीय समाज के नवनिर्माण में अविस्मरणीय",
          "label_en": "Key 19th-century pioneer of Indian social & educational renaissance"
        }
      ]
    }
  ]
}$json$::jsonb,
  $json$[
  {
    "id": "san9-sec1",
    "order": 1,
    "heading_hi": "1. 19वीं सदी की कुरीतियाँ और टंकारा के मूलशङ्कर (1824) का हृदय-परिवर्तन",
    "heading_en": "1. 19th-Century Social Evils & Young Mulashankara’s Mahashivaratri Awakening",
    "analogy_hi": "सोचिए 19वीं सदी में भारतीय समाज में जातिगत भेदभाव, छुआछूत, बालविवाह और लड़कियों को पढ़ने से रोकने जैसी अनेक कुरीतियाँ थीं। तभी गुजरात के **टंकारा** गाँव में एक जिज्ञासु बालक **मूलशङ्कर** ने महाशिवरात्रि की रात एक छोटा-सा दृश्य देखा — एक चूहा शिवमूर्ति पर चढ़कर प्रसाद खा रहा था! उस छोटे प्रश्न ने उन्हें स्वामी **दयानन्द सरस्वती** बना दिया!",
    "analogy_en": "In 19th-century India, social ills like untouchability, child marriage, and denying education to girls blocked progress. One Mahashivaratri night in **Tankara, Gujarat**, a mouse eating temple offerings moved curious young **Mulashankara** to seek Truth — transforming him into **Swami Dayananda**!",
    "visual_diagram": {
      "type": "TIMELINE",
      "title_hi": "स्वामी दयानन्द सरस्वती (1824–1883) के जीवन का ऐतिहासिक कालक्रम",
      "title_en": "Life Timeline of Swami Dayananda Saraswati (1824–1883)",
      "events": [
        {
          "year": "1824 ई.",
          "title_hi": "जन्म — टंकारा ग्राम (गुजरात प्रदेश)",
          "title_en": "Birth at Tankara (Gujarat)",
          "detail_hi": "कर्मकाण्डी परिवार में जन्म; बचपन का नाम \"मूलशङ्कर\" (संस्कृत शिक्षा का आरम्भ)।",
          "detail_en": "Born into an orthodox family; named Mulashankara.",
          "highlight": true
        },
        {
          "year": "शिवरात्रि",
          "title_hi": "महाशिवरात्रि मूषक प्रसंग व गृहत्याग",
          "title_en": "Mahashivaratri & Leaving Home",
          "detail_hi": "मूर्ति पर मूषक देख मूर्तिपूजा के प्रति अनास्था; प्रिय बहन की मृत्यु से वैराग्य हो गया।",
          "detail_en": "Seeing a mouse on the idol & his sister’s untimely death awakened deep renunciation."
        },
        {
          "year": "मथुरा",
          "title_hi": "प्रज्ञाचक्षु गुरु विरजानन्द से भेंट",
          "title_en": "Guru Swami Virajananda in Mathura",
          "detail_hi": "अनेक स्थानों पर भटकने के बाद नेत्रहीन विद्वान् गुरु से शुद्ध आर्ष ग्रन्थ पढ़े।",
          "detail_en": "Learned pure Vedic philosophy from blind sage Virajananda in Mathura."
        },
        {
          "year": "1875 ई.",
          "title_hi": "मुम्बई में \"आर्यसमाज\" की स्थापना व सत्यार्थप्रकाश",
          "title_en": "Arya Samaj Founded in Mumbai",
          "detail_hi": "हिन्दी में \"सत्यार्थप्रकाश\" लिखकर समाज-सुधार व स्त्री-शिक्षा का बिगुल बजाया (निधन: 1883)।",
          "detail_en": "Founded Arya Samaj (1875) & wrote Satyarthaprakasha (passed away 1883).",
          "highlight": true
        }
      ]
    },
    "concept_md_hi": "### मुख्य घटनाएँ (बोर्ड के प्रमुख ऑब्जेक्टिव आधार)\n- **19वीं सदी की कुरीतियाँ (मध्यकाल/उन्नीसवीं शती):** भारतीय समाज में जातिवाद-वैषम्य (जातिगत भेदभाव), **अस्पृश्यता** (छुआछूत), धर्मकार्यों में आडम्बर, **स्त्रीणामशिक्षा** (नारी अशिक्षा), **विधवानां गर्हिता स्थितिः** (विधवाओं की दुर्दशा), और शिक्षा की संकीर्णता प्रचलित थीं।\n- **महाशिवरात्रि रात्रिजागरण:** मूलशङ्कर के परिवार में **शिवोपासना** (भगवान शिव की पूजा) होती थी। महाशिवरात्रि की रात्रि में जागते हुए बालक ने देखा कि एक **मूषक (चूहा)** भगवान की मूर्ति पर चढ़कर अर्पित फल/प्रसाद खा रहा है।\n- **सच्चे शिव की खोज:** उन्होंने सोचा — *यदि यह विग्रह अपनी रक्षा एक चूहे से नहीं कर सकता, तो यह सच्चा महादेव नहीं!* इसी से उनके मन में **मूर्तिपूजा के प्रति अनास्था (अनास्था जाता)** उत्पन्न हुई और वे सत्य की खोज में घर त्यागकर निकल पड़े।",
    "concept_md_en": "### Turning Points of His Youth\n- **Social Ills Targeted:** Caste discrimination, untouchability (*asprishyata*), religious hypocrisy, denial of girls’ education (*strinamashiksha*), and mistreatment of widows.\n- **Mahashivaratri Awakening:** Watching a mouse (*mushaka*) climb the Shiva idol to eat offerings shook young Mulashankara’s faith in idol worship, launching his lifelong search for true spiritual and social truth.",
    "exam_tip_hi": "बार-बार पूछे जाने वाले 3 तथ्य: **(1) जन्म वर्ष = 1824 ई.**, **(2) जन्मस्थान = गुजरात का टंकारा ग्राम**, **(3) बचपन का नाम = मूलशङ्कर**!",
    "exam_tip_en": "Memorize all 3: Birth year = **1824 CE**, Village = **Tankara (Gujarat)**, Childhood name = **Mulashankara**.",
    "glossary_terms": [
      {
        "term_hi": "प्रज्ञाचक्षुः (प्र-ज्ञा-च-क्षुः)",
        "term_en": "Prajnachakshuh",
        "pronunciation_hi": "प्रज्ञाचक्षुः",
        "definition_hi": "ज्ञान ही जिनकी आँख है (अंधे/नेत्रहीन विद्वान् — स्वामी विरजानन्द)।",
        "definition_en": "Having wisdom as one’s eyes (respectful term for blind sage Virajananda)."
      },
      {
        "term_hi": "मूषकः (मू-ष-कः)",
        "term_en": "Mushakah",
        "pronunciation_hi": "मूषकः",
        "definition_hi": "चूहा (शिवरात्रि व्रत में मूर्ति पर चढ़ने वाला)।",
        "definition_en": "Mouse."
      }
    ],
    "quick_check": {
      "q_hi": "स्वामी दयानन्द के बचपन का क्या नाम था और उनके गुरु कौन थे?",
      "q_en": "What was Swami Dayananda’s childhood name, and who was his Guru?",
      "answer_hi": "बचपन का नाम **मूलशङ्कर** था और उनके गुरु मथुरा के प्रज्ञाचक्षु **स्वामी विरजानन्द** थे।",
      "answer_en": "Childhood name: **Mulashankara**; Guru: blind scholar **Swami Virajananda** of Mathura."
    }
  },
  {
    "id": "san9-sec2",
    "order": 2,
    "heading_hi": "2. आर्यसमाज (1875), \"सत्यार्थप्रकाश\" एवं नारी व शिक्षा उत्थान (D.A.V.)",
    "heading_en": "2. Arya Samaj (1875), Satyarthaprakasha & D.A.V. Educational Movement",
    "analogy_hi": "यदि आप आज पूरे भारत और बिहार में फैले **D.A.V. (दयानन्द ऐंग्लो वैदिक)** स्कूलों को देखते हैं, तो वे सब स्वामी दयानन्द के निधन (1883) के बाद उन्हीं के अनुयायियों द्वारा शुरू किए गए थे — ताकि आधुनिक विज्ञान (English/Science) और भारतीय संस्कार (Vedic values) एक साथ पढ़ाए जा सकें!",
    "analogy_en": "Every **D.A.V. (Dayanand Anglo-Vedic)** school standing across Bihar today is a living monument to Swami Dayananda’s vision — uniting modern science with Vedic ethics.",
    "visual_diagram": {
      "type": "FLOWCHART",
      "title_hi": "स्वामी दयानन्द का समाज-सुधार एवं शिक्षा-क्रान्ति अभियान",
      "title_en": "Swami Dayananda’s Reform & Educational Impact",
      "direction": "LR",
      "steps": [
        {
          "id": "dy-1",
          "label_hi": "1. सत्यार्थप्रकाश (हिन्दी)",
          "label_en": "1. Satyarthaprakasha",
          "detail_hi": "सामान्य जनता तक वेदों का सत्य पहुँचाने हेतु राष्ट्रभाषा हिन्दी में ग्रन्थ रचा",
          "detail_en": "Authored in Hindi so ordinary people could read truth directly",
          "accent": "indigo"
        },
        {
          "id": "dy-2",
          "label_hi": "2. आर्यसमाज स्थापना (1875)",
          "label_en": "2. Arya Samaj (1875)",
          "detail_hi": "मुम्बई नगर में स्थापना; देश-विदेश में वेदों व समाज-सुधार के केन्द्र खुले",
          "detail_en": "Founded in Mumbai; branches spread truth & reform widely",
          "accent": "amber"
        },
        {
          "id": "dy-3",
          "label_hi": "3. कुरीति-विरोध व नारी उत्थान",
          "label_en": "3. Abolishing Social Ills",
          "detail_hi": "स्त्री-शिक्षा, विधवा-विवाह, बालविवाह-निषेध व अस्पृश्यता उन्मूलन",
          "detail_en": "Advocated girls’ schooling, widow dignity, anti-untouchability",
          "accent": "emerald"
        },
        {
          "id": "dy-4",
          "label_hi": "4. D.A.V. विद्यालय समूह",
          "label_en": "4. D.A.V. Schools (Post-1883)",
          "detail_hi": "1883 में निधन पश्चात् अनुयायियों ने D.A.V. विद्यालयों की शृङ्खला चलाई",
          "detail_en": "Followers built Dayanand Anglo-Vedic schools preserving his mission",
          "accent": "slate"
        }
      ],
      "edges": [
        {
          "from": "dy-1",
          "to": "dy-2",
          "label_hi": "संगठन",
          "label_en": "Organization"
        },
        {
          "from": "dy-2",
          "to": "dy-3",
          "label_hi": "समाज कार्य",
          "label_en": "Action"
        },
        {
          "from": "dy-3",
          "to": "dy-4",
          "label_hi": "चिरस्थायी विरासत",
          "label_en": "Legacy"
        }
      ]
    },
    "concept_md_hi": "### स्वामीजी की 4 बड़ी देनें\n1. **वेद-भाष्य व सत्यार्थप्रकाश:** संस्कृत व **हिन्दी** दोनों भाषाओं में वेदार्थ स्पष्ट किए। *\"सत्यार्थप्रकाश\"* राष्ट्रभाषा हिन्दी में लिखकर उन्होंने आम लोगों को धर्म के असली सत्य से जोड़ा।\n2. **आर्यसमाज (1875 ई.):** मुम्बई (बम्बई) नगर में आर्यसमाज की स्थापना की, जिसका उद्देश्य पाखण्ड रहित सत्य वैदिक धर्म और समाज सेवा फैलाना था।\n3. **सामाजिक समानता:** उन्होंने **बालविवाह, मूर्तिपूजा के आडम्बर, छुआछूत (अस्पृश्यता)** का कड़ा विरोध किया तथा **स्त्री-शिक्षा और विधवा-पुनर्विवाह/सम्मान** को बढ़ावा दिया।\n4. **शिक्षा पद्धति (D.A.V.):** 1883 ई. में उनके देहावसान के बाद उनके अनुयायियों ने **दयानन्द ऐंग्लो वैदिक (D.A.V.)** विद्यालयों की स्थापना कर शिक्षा में क्रान्ति ला दी।",
    "concept_md_en": "### Four Landmark Contributions\n- **Hindi Commentary (*Satyarthaprakasha*):** Wrote in simple Hindi alongside Sanskrit so common citizens could verify truth themselves.\n- **Arya Samaj (1875, Mumbai):** Organized social & Vedic reform across India.\n- **Equal Rights:** Fought child marriage and untouchability while backing women’s education.\n- **D.A.V. Schools:** Established after his passing in 1883 to blend modern and Vedic education.",
    "exam_tip_hi": "दो पक्के संवत् और स्थान: **आर्यसमाज स्थापना = 1875 ई. (मुम्बई)**, **स्वामी दयानन्द का निधन = 1883 ई.**, प्रसिद्ध पुस्तक = **सत्यार्थप्रकाश**!",
    "exam_tip_en": "Dates lock: Born **1824 (Tankara)** -> Arya Samaj **1875 (Mumbai)** -> Passed away **1883** -> Book **Satyarthaprakasha**.",
    "glossary_terms": [
      {
        "term_hi": "सत्यार्थप्रकाशः",
        "term_en": "Satyarthaprakasha",
        "pronunciation_hi": "सत्यार्थप्रकाशः",
        "definition_hi": "स्वामी दयानन्द द्वारा राष्ट्रभाषा हिन्दी में रचित सुप्रसिद्ध ग्रन्थ।",
        "definition_en": "Famous reformist book authored in Hindi by Swami Dayananda."
      },
      {
        "term_hi": "अस्पृश्यता (अ-स्पृ-श्य-ता)",
        "term_en": "Asprishyata",
        "pronunciation_hi": "अस्पृश्यता",
        "definition_hi": "छुआछूत की सामाजिक कुरीति (जिसका स्वामीजी ने प्रबल निवारण किया)।",
        "definition_en": "Untouchability (social evil opposed by Dayananda)."
      }
    ],
    "quick_check": {
      "q_hi": "आर्यसमाज की स्थापना कब और किस नगर में हुई थी?",
      "q_en": "When and in which city was Arya Samaj founded?",
      "answer_hi": "**1875 ई.** में **मुम्बई (बम्बई)** नगर में स्वामी दयानन्द द्वारा।",
      "answer_en": "In **1875 CE** in **Mumbai** by Swami Dayananda."
    }
  },
  {
    "id": "san9-sec3",
    "order": 3,
    "heading_hi": "3. पाठगत व्याकरण (संधि, समास व प्रत्यय) विश्लेषण",
    "heading_en": "3. Sandhi, Samasa & Grammar Highlights from Chapter 9",
    "analogy_hi": "पाठ 9 के बड़े सामाजिक शब्द — जैसे **अस्पृश्यता, धर्माडम्बरम्, स्त्रीणामशिक्षा, विधवागर्हिता** — असल में दो आसान शब्दों के मेल से बने हैं। नीचे की तालिका से इन्हें तुरंत हल करें!",
    "analogy_en": "Break down multi-part compounds from Chapter 9 cleanly to secure both grammar and translation marks.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "स्वामी दयानन्दः पाठ के प्रमुख संधि-विच्छेद व समास",
      "title_en": "Sandhi & Samasa from Chapter 9",
      "headers_hi": [
        "संयुक्त पद",
        "विच्छेद / विग्रह",
        "व्याकरण भेद"
      ],
      "headers_en": [
        "Word",
        "Split / Dissolve",
        "Grammar Rule"
      ],
      "rows": [
        {
          "cells_hi": [
            "अशिक्षा / अस्पृश्यता / अनास्था",
            "न शिक्षा / न स्पृश्यता / न आस्था",
            "नञ् तत्पुरुष समास (नकारार्थक)"
          ],
          "cells_en": [
            "Ashiksha / Anasta",
            "Na shiksha / Na astha",
            "Nan-Tatpurusha Samasa"
          ]
        },
        {
          "cells_hi": [
            "रात्रिजागरणम्",
            "रात्रौ जागरणम् (रात में जागना)",
            "सप्तमी तत्पुरुष समास"
          ],
          "cells_en": [
            "Ratrijagaranam",
            "Ratrau jagaranam",
            "Saptami Tatpurusha"
          ]
        },
        {
          "cells_hi": [
            "आर्यसमाजः",
            "आर्याणां समाजः",
            "षष्ठी तत्पुरुष समास"
          ],
          "cells_en": [
            "Aryasamajah",
            "Aryanam samajah",
            "Shashthi Tatpurusha"
          ]
        },
        {
          "cells_hi": [
            "सत्यार्थप्रकाशः",
            "सत्य + अर्थ + प्रकाशः",
            "दीर्घ स्वर संधि (अ + अ = आ)"
          ],
          "cells_en": [
            "Satyarthaprakashah",
            "Satya + artha + prakashah",
            "Dirgha Svara Sandhi"
          ]
        }
      ]
    },
    "concept_md_hi": "### प्रकृति-प्रत्यय टिप्पणी\n- **जाता** = जन् + क्त + टाप् (उत्पन्न हुई — *अनास्था जाता*)\n- **दृष्ट्वा** = दृश् + क्त्वा (देखकर — *मूषकं दृष्ट्वा*)\n- **कृता** = कृ + क्त + टाप् (स्थापित/की गई — *स्थापना कृता*)।",
    "concept_md_en": "### Suffix Drill\n- *Jata* (born/arisen) = *jan + kta + tap*; *Drishtva* (having seen) = *drish + ktva*.",
    "exam_tip_hi": "गौर करें: **\"शिवोपासकः\"** = शिवस्य उपासकः (षष्ठी तत्पुरुष) + गुण संधि (*शिव + उपासकः*)!",
    "exam_tip_en": "Sandhi key: **Shivopasakah** = *Shiva + upasakah* (Guna Svara Sandhi).",
    "glossary_terms": [
      {
        "term_hi": "वैराग्यम् (वै-रा-ग्यम्)",
        "term_en": "Vairagyam",
        "pronunciation_hi": "वैराग्यम्",
        "definition_hi": "सांसारिक मोह-माया से विरक्ति / त्याग का भाव।",
        "definition_en": "Detachment from worldly illusions."
      },
      {
        "term_hi": "आर्षग्रन्थाः (आ-र्ष-ग्र-न्थाः)",
        "term_en": "Arshagranthah",
        "pronunciation_hi": "आर्षग्रन्थाः",
        "definition_hi": "ऋषियों द्वारा रचित प्रामाणिक वेद-शास्त्रादि ग्रन्थ।",
        "definition_en": "Authentic scriptures composed by ancient Rishis."
      }
    ],
    "quick_check": {
      "q_hi": "\"सत्यार्थ\" शब्द का सही संधि-विच्छेद क्या है?",
      "q_en": "What is the Sandhi split of \"Satyartha\"?",
      "answer_hi": "**सत्य + अर्थ** (दीर्घ स्वर संधि: अ + अ = आ)।",
      "answer_en": "**Satya + artha** (Dirgha Svara Sandhi)."
    }
  },
  {
    "id": "san9-sec4",
    "order": 4,
    "heading_hi": "4. बिहार बोर्ड 2-अंकीय व 5-अंकीय उत्तर लेखन (समाज-सुधार योगदान)",
    "heading_en": "4. Full-Score BSEB 2M & 5M Answer Blueprints",
    "analogy_hi": "स्वामी दयानन्द के पाठ से दो मुख्य लघु प्रश्न हर परीक्षा में घूम-फिरकर आते हैं: (1) मध्यकाल/19वीं सदी में फैली भारतीय कुरीतियाँ कौन-सी थीं? और (2) महाशिवरात्रि की रात मूलशङ्कर के जीवन में क्या मोड़ आया?",
    "analogy_en": "Two hallmark BSEB questions dominate Ch 9: *19th-century social evils* and *how Mahashivaratri transformed Mulashankara*.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "स्वामी दयानन्दः पाठ के मुख्य 2M प्रश्नोत्तर",
      "title_en": "High-Probability 2-Mark Questions from Chapter 9",
      "headers_hi": [
        "बोर्ड प्रश्न",
        "2 सटीक उत्तर बिंदु"
      ],
      "headers_en": [
        "Board Question",
        "2 Essential Points"
      ],
      "rows": [
        {
          "cells_hi": [
            "स्वामी दयानन्द मूर्तिपूजा के विरोधी कैसे बने?",
            "1. महाशिवरात्रि की रात एक चूहे को शिवमूर्ति पर चढ़कर नैवेद्य खाते देखा। 2. मूर्ति में देवत्व न मानकर वे सच्चे ईश्वर की खोज में लग गए।"
          ],
          "cells_en": [
            "How did he reject idol worship?",
            "1. Saw a mouse eat offerings atop the Shiva idol on Mahashivaratri. 2. Realized an idol cannot guard itself and sought true God."
          ]
        },
        {
          "cells_hi": [
            "मध्यकाल में भारतीय समाज की प्रमुख कुरीतियाँ क्या थीं?",
            "1. जातिवाद-भेदभाव, छुआछूत (अस्पृश्यता) व धार्मिक आडम्बर। 2. स्त्री-अशिक्षा व विधवाओं की दयनीय दशा।"
          ],
          "cells_en": [
            "Main medieval social evils?",
            "1. Caste discrimination, untouchability & hypocrisy. 2. Illiteracy of women & plight of widows."
          ]
        }
      ]
    },
    "concept_md_hi": "### 2-अंकीय सटीक मॉडल उत्तर\n- **प्रश्न: स्वामी दयानन्द समाज के महान उद्धारक कैसे थे?**\n  - **उत्तर:** स्वामी दयानन्द ने 19वीं सदी की कुरीतियों — जैसे **जातिवाद, अस्पृश्यता (छुआछूत), बालविवाह तथा धार्मिक आडम्बर** — का प्रबल खंडन किया। उन्होंने **स्त्री-शिक्षा, विधवा-सम्मान** का समर्थन किया तथा **1875 ई. में आर्यसमाज** की स्थापना और **\"सत्यार्थप्रकाश\"** की रचना कर समाज का नवनिर्माण किया।",
    "concept_md_en": "### Key Summary Points\n- Opposed untouchability, casteism & child marriage -> Promoted girls’ education -> Founded Arya Samaj (1875) -> Inspired D.A.V. schools.",
    "exam_tip_hi": "ध्यान रहे: **प्रज्ञाचक्षु** शब्द आए तो तुरंत समझें — यह स्वामीजी के गुरु **स्वामी विरजानन्द** का विशेषण है!",
    "exam_tip_en": "If MCQ mentions **Prajnachakshu** (wisdom-eyed blind scholar), the answer is Guru **Swami Virajananda**!",
    "glossary_terms": [
      {
        "term_hi": "गर्हिता (ग-र्हि-ता)",
        "term_en": "Garhita",
        "pronunciation_hi": "गर्हिता",
        "definition_hi": "निन्दनीय / अत्यंत दयनीय (विधवाओं की गर्हिता स्थिति)।",
        "definition_en": "Deplorable / miserable."
      },
      {
        "term_hi": "समाजोद्धारकः",
        "term_en": "Samajoddharakah",
        "pronunciation_hi": "समाजोद्धारकः",
        "definition_hi": "समाज का उद्धार (कल्याण व सुधार) करने वाला महापुरुष।",
        "definition_en": "Social reformer / saviour of society."
      }
    ],
    "quick_check": {
      "q_hi": "स्वामी दयानन्द का निधन किस वर्ष हुआ और उसके बाद उनके अनुयायियों ने क्या आरम्भ किया?",
      "q_en": "In what year did Swami Dayananda pass away, and what schools did his followers start?",
      "answer_hi": "**1883 ई.** में निधन हुआ; अनुयायियों ने **D.A.V. (दयानन्द ऐंग्लो वैदिक)** विद्यालयों की स्थापना की।",
      "answer_en": "Passed away in **1883 CE**; followers founded **D.A.V. schools**."
    }
  }
]$json$::jsonb,
  $json${
  "important_formulas": [],
  "key_dates_or_facts": [
    {
      "tag": "जन्म व नाम",
      "fact_hi": "जन्म: 1824 ई., टंकारा ग्राम (गुजरात) | बचपन का नाम: मूलशङ्कर।",
      "fact_en": "Born 1824, Tankara (Gujarat) | Birth name: Mulashankara."
    },
    {
      "tag": "प्रेरक घटना",
      "fact_hi": "महाशिवरात्रि पर मूर्ति पर मूषक (चूहा) देख मूर्तिपूजा से अनास्था।",
      "fact_en": "Mahashivaratri mouse incident awakened reformist quest."
    },
    {
      "tag": "गुरु नाम",
      "fact_hi": "मथुरा के प्रज्ञाचक्षु (नेत्रहीन) विद्वान् स्वामी विरजानन्द।",
      "fact_en": "Blind scholar Swami Virajananda of Mathura."
    },
    {
      "tag": "संस्था व ग्रन्थ",
      "fact_hi": "1875 ई. मुम्बई में आर्यसमाज की स्थापना | प्रसिद्ध ग्रन्थ: सत्यार्थप्रकाश (हिन्दी)।",
      "fact_en": "Arya Samaj (1875, Mumbai) | Book: Satyarthaprakasha (Hindi)."
    },
    {
      "tag": "निधन व D.A.V.",
      "fact_hi": "1883 ई. में निधन; अनुयायियों द्वारा D.A.V. विद्यालयों का प्रसार।",
      "fact_en": "1883 passing; followers established D.A.V. school network."
    }
  ],
  "common_bseb_mistakes": [
    {
      "mistake_hi": "टंकारा (गुजरात) की जगह भीखनटोला (बिहार) या मथुरा को जन्मस्थान लिख देना।",
      "mistake_en": "Listing Mathura or Bhikhantola as Dayananda’s birthplace.",
      "fix_hi": "जन्मस्थान = **टंकारा (गुजरात)**; **मथुरा** में वे गुरु विरजानन्द के पास पढ़ने गए; **मुम्बई** में आर्यसमाज बना!",
      "fix_en": "Born in **Tankara**; studied in **Mathura**; founded Arya Samaj in **Mumbai**!"
    },
    {
      "mistake_hi": "आर्यसमाज स्थापना का वर्ष 1824 (जन्म) या 1883 (निधन) लिख देना।",
      "mistake_en": "Mixing up 1824, 1875, and 1883.",
      "fix_hi": "क्रम रखें: **1824** (जन्म) → **1875** (आर्यसमाज) → **1883** (मृत्यु)!",
      "fix_en": "Timeline: **1824** (Birth) -> **1875** (Arya Samaj) -> **1883** (Passing)!"
    }
  ],
  "high_yield_pyq_topics": [
    {
      "topic_hi": "मध्यकालीन कुरीतियाँ व स्वामीजी का समाज-सुधार योगदान",
      "topic_en": "19th-Century Social Evils & Dayananda’s Reforms",
      "years": [
        "2021",
        "2023",
        "2024"
      ],
      "expected_marks": 5
    },
    {
      "topic_hi": "मूलशङ्कर को मूर्तिपूजा से अनास्था कैसे हुई (शिवरात्रि प्रसंग)",
      "topic_en": "How Mahashivaratri Changed Mulashankara",
      "years": [
        "2020",
        "2022",
        "2024"
      ],
      "expected_marks": 2
    }
  ]
}$json$::jsonb,
  $json${"hindi_reviewed":true,"english_reviewed":true,"visuals_count":4,"analogy_count":4,"bseb_pyq_mapped":true,"syllabus_year":"2026-27"}$json$::jsonb,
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
  'bseb-10-san-ch9',
  2,
  'छात्र स्वामी दयानन्द के बचपन (मूलशङ्कर), महाशिवरात्रि प्रसंग, गुरु विरजानन्द, आर्यसमाज (1875) व समाज-सुधारों का सप्रमाण वर्णन कर सकेंगे।',
  'Students will recount Mulashankara’s transformation, key dates (1824/1875/1883), Satyarthaprakasha, and Arya Samaj’s social impact.',
  $json$[
  {
    "period_no": 1,
    "duration_mins": 40,
    "phase_hi": "जिज्ञासा का उदाहरण, 1824 जन्म व महाशिवरात्रि मूषक प्रसंग",
    "phase_en": "Power of Questioning Hook & Mahashivaratri Episode",
    "teacher_action_hi": "छात्रों को बताएँ कि प्रश्न पूछने की हिम्मत कैसे इतिहास बदलती है। टंकारा, मूलशङ्कर, शिवोपासक परिवार व रात्रिजागरण में चूहे वाला प्रसंग सुनाएँ और 1824-1875-1883 की समयरेखा बोर्ड पर बनाएँ।",
    "teacher_action_en": "Inspire curiosity by narrating the Mahashivaratri mouse episode and draw the 1824 -> 1875 -> 1883 timeline on board.",
    "student_check_hi": "पूछें: \"मूर्ति पर क्या चढ़ा देख मूलशङ्कर के मन में अनास्था हुई?\" (मूषक/चूहा)।",
    "student_check_en": "Ask what Mulashankara saw on the idol (a mouse / Mushaka)."
  },
  {
    "period_no": 2,
    "duration_mins": 40,
    "phase_hi": "विरजानन्द, आर्यसमाज, स्त्री-शिक्षा सुधार व बोर्ड लेखन",
    "phase_en": "Virajananda, Arya Samaj Reforms & Exam Practice",
    "teacher_action_hi": "प्रज्ञाचक्षु गुरु विरजानन्द से आर्ष ग्रन्थ शिक्षा, हिन्दी में सत्यार्थप्रकाश, D.A.V. विद्यालय और जाति-छुआछूत विरोध की चर्चा करें। संधि व 2M उत्तर लिखवाएँ।",
    "teacher_action_en": "Cover Mathura training, Satyarthaprakasha, D.A.V. mission, social reforms, and guide 2-mark answers.",
    "student_check_hi": "आर्यसमाज स्थापना वर्ष (1875), स्थान (मुम्बई) और पुस्तक (सत्यार्थप्रकाश) दोहरवाएँ।",
    "student_check_en": "Verify class recall of 1875, Mumbai, and Satyarthaprakasha."
  }
]$json$::jsonb,
  $json$[
  {
    "heading_hi": "ब्लैकबोर्ड स्वामी दयानन्द समयरेखा",
    "heading_en": "Blackboard Dayananda Timeline",
    "points_hi": [
      "बचपन का नाम: मूलशङ्कर | जन्म: 1824 ई. टंकारा ग्राम (गुजरात) | मृत्यु: 1883 ई.",
      "प्रेरणा: महाशिवरात्रि रात्रिजागरण (मूर्ति पर मूषक) + बहन के निधन से वैराग्य",
      "गुरु: स्वामी विरजानन्द (प्रज्ञाचक्षु — मथुरा) | ग्रन्थ: सत्यार्थप्रकाश (हिन्दी)",
      "आर्यसमाज स्थापना: 1875 ई. मुम्बई | योगदान: स्त्री-शिक्षा, अस्पृश्यता निवारण, D.A.V. विद्यालय"
    ],
    "points_en": [
      "Mulashankara | 1824 Tankara (Gujarat) – 1883",
      "Guru Virajananda (Mathura) | Book: Satyarthaprakasha",
      "Arya Samaj: 1875 Mumbai | Reforms & D.A.V. legacy"
    ]
  }
]$json$::jsonb,
  $json$[
  {
    "title_hi": "कुरीति बनाम समाधान जोड़ी चर्चा (5-मिनट वर्ग अभ्यास)",
    "title_en": "Social Evil vs Reform Solution Matching",
    "materials_hi": "बोर्ड पर दो स्तम्भ: 19वीं सदी की कुरीति | स्वामीजी का सुधार",
    "materials_en": "Two columns on chalkboard",
    "steps_hi": "छात्र बारी-बारी से कुरीति (बालविवाह, स्त्री-अशिक्षा, छुआछूत, पाखण्ड) के सामने स्वामीजी का सुधार उपाय बोलें।",
    "steps_en": "Students pair each 19th-century social evil with Dayananda’s corresponding reform."
  }
]$json$::jsonb,
  $json$[
  {
    "level": "FOUNDATION",
    "task_hi": "1824, 1875 और 1883 तीनों वर्षों से जुड़ी घटनाएँ व टंकारा, मथुरा, मुम्बई का महत्व लिखें।",
    "task_en": "List what happened in 1824, 1875, 1883 and in Tankara, Mathura, Mumbai."
  },
  {
    "level": "BOARD",
    "task_hi": "\"स्वामी दयानन्द ने समाज के किन दोषों का विरोध किया?\" और \"शिवरात्रि घटना\" के 2-2 अंकीय उत्तर लिखें।",
    "task_en": "Write 2-mark Hindi answers on social ills opposed and the Shivaratri event."
  },
  {
    "level": "CHALLENGE",
    "task_hi": "\"आधुनिक भारत के समाज-सुधार में स्वामी दयानन्द की भूमिका\" पर 5 अंक का सारगर्भित उत्तर लिखें।",
    "task_en": "Write a 5-mark essay on Swami Dayananda as an architect of modern social reform."
  }
]$json$::jsonb,
  $json$[
  {
    "misconception_hi": "छात्र सत्यार्थप्रकाश की भाषा केवल संस्कृत समझ लेते हैं।",
    "misconception_en": "Students assume Satyarthaprakasha was written only in Sanskrit.",
    "correction_hi": "स्पष्ट करें: स्वामीजी ने आम जनमानस तक सत्य पहुँचाने के लिए **सत्यार्थप्रकाश राष्ट्रभाषा हिन्दी** में रचा!",
    "correction_en": "Clarify: Satyarthaprakasha was famously authored in **Hindi** to reach everyone."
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
    '10000009-0001-4000-8000-000000000001', 'bseb-10-sil-san', 'bseb-10-san-ch9', 'बचपन नाम व जन्म', 'PRACTICE', 'FLASHCARD', 'FOUNDATION', 'BSEB 2023',
    'स्वामी दयानन्द का जन्म कब, कहाँ हुआ और उनके बचपन का क्या नाम था?',
    'When and where was Swami Dayananda born, and what was his childhood name?',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "FLASHCARD",
  "front_hi": "स्वामी दयानन्द का बचपन नाम, जन्म-वर्ष व जन्म-ग्राम बताइए।",
  "front_en": "Give Swami Dayananda’s childhood name, birth year, and village.",
  "back_hi": "बचपन नाम: मूलशङ्कर · जन्म वर्ष: 1824 ई. · ग्राम/प्रदेश: टंकारा (गुजरात)।",
  "back_en": "Name: Mulashankara · Year: 1824 CE · Birthplace: Tankara (Gujarat).",
  "pronunciation_hi": "मू-ल-श-ङ्क-र · टं-का-रा (गु-ज-रा-त)",
  "mnemonic_hi": "मूलशङ्कर → टंकारा (1824) → आर्यसमाज (1875) → निधन (1883)!",
  "mnemonic_en": "Chain: 1824 Tankara -> 1875 Mumbai -> 1883 passing!"
}$json$::jsonb,
    true
  ),
  (
    '10000009-0001-4000-8000-000000000002', 'bseb-10-sil-san', 'bseb-10-san-ch9', 'गुरु व प्रसिद्ध ग्रन्थ', 'PRACTICE', 'FLASHCARD', 'FOUNDATION', NULL,
    'स्वामीजी के गुरु कौन थे और "सत्यार्थप्रकाश" किस भाषा में है?',
    'Who was Swami Dayananda’s Guru, and in which language was Satyarthaprakasha written?',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "FLASHCARD",
  "front_hi": "स्वामी दयानन्द के गुरु (मथुरा) व \"सत्यार्थप्रकाश\" ग्रन्थ की भाषा बताएँ।",
  "front_en": "Name Dayananda’s Mathura Guru and the language of Satyarthaprakasha.",
  "back_hi": "गुरु: प्रज्ञाचक्षु (नेत्रहीन) स्वामी विरजानन्द (मथुरा) · सत्यार्थप्रकाश भाषा: राष्ट्रभाषा हिन्दी।",
  "back_en": "Guru: Blind scholar Swami Virajananda · Language of Satyarthaprakasha: Hindi.",
  "pronunciation_hi": "स्वा-मी वि-र-जा-न-न्द · स-त्या-र्थ-प्र-का-शः",
  "mnemonic_hi": "विरजानन्द ने आँख न होने पर भी ज्ञान-दृष्टि (प्रज्ञाचक्षु) दी; स्वामीजी ने हिन्दी में सत्यार्थप्रकाश दिया!",
  "mnemonic_en": "Virajananda (Prajnachakshu) -> Satyarthaprakasha in Hindi!"
}$json$::jsonb,
    true
  ),
  (
    '10000009-0001-4000-8000-000000000003', 'bseb-10-sil-san', 'bseb-10-san-ch9', 'तथ्य व स्थान मिलान', 'PRACTICE', 'MATCH_PAIRS', 'FOUNDATION', 'BSEB 2024',
    'स्वामी दयानन्द से जुड़े स्थानों और घटनाओं का सही मिलान करें:',
    'Match each place or milestone with its exact significance in Swami Dayananda’s life:',
    NULL, NULL,
    'टंकारा, मथुरा, मुम्बई और D.A.V. को जोड़ें।', 'Pair Tankara, Mathura, Mumbai, and D.A.V. schools accurately.',
    'टंकारा = जन्मस्थान (1824), मथुरा = गुरु विरजानन्द, मुम्बई = आर्यसमाज स्थापना (1875), D.A.V. = अनुयायियों द्वारा स्थापित विद्यालय।', 'All 4 historical landmarks match Chapter 9 cleanly.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "MATCH_PAIRS",
  "instruction_hi": "सही जोड़े मिलाएँ",
  "instruction_en": "Match the historical facts of Chapter 9",
  "pairs": [
    {
      "id": "s9-m1",
      "left_hi": "टंकारा ग्राम (गुजरात)",
      "left_en": "Tankara (Gujarat)",
      "right_hi": "1824 ई. में मूलशङ्कर का जन्मस्थान",
      "right_en": "Birthplace of Mulashankara (1824)"
    },
    {
      "id": "s9-m2",
      "left_hi": "मथुरा (विरजानन्द)",
      "left_en": "Mathura",
      "right_hi": "प्रज्ञाचक्षु गुरु से आर्ष ग्रन्थों का अध्ययन",
      "right_en": "Studied Vedas under blind sage Virajananda"
    },
    {
      "id": "s9-m3",
      "left_hi": "मुम्बई नगर (1875)",
      "left_en": "Mumbai (1875)",
      "right_hi": "आर्यसमाज संस्था की स्थापना",
      "right_en": "Founding of Arya Samaj"
    },
    {
      "id": "s9-m4",
      "left_hi": "D.A.V. विद्यालय",
      "left_en": "D.A.V. Schools",
      "right_hi": "1883 निधन के बाद अनुयायियों द्वारा स्थापित",
      "right_en": "Established by followers after 1883"
    }
  ]
}$json$::jsonb,
    true
  ),
  (
    '10000009-0001-4000-8000-000000000004', 'bseb-10-sil-san', 'bseb-10-san-ch9', 'संस्कृत वाक्य 1', 'PRACTICE', 'SENTENCE_BUILDER', 'FOUNDATION', 'BSEB 2023',
    'सही संस्कृत वाक्य बनाएँ: "स्वामी दयानन्द का जन्म गुजरात के टंकारा गाँव में हुआ।"',
    'Assemble the biographical sentence: "Swami Dayananda was born in Tankara village in Gujarat."',
    NULL, NULL,
    '"स्वामिदयानन्दस्य जन्म" से शुरू कर "गुजरातप्रदेशस्य टङ्कारानामके ग्रामे अभवत्" जोड़ें।', 'Sequence: "स्वामिदयानन्दस्य जन्म गुजरातप्रदेशस्य टङ्काराग्रामे अभवत्".',
    'शुद्ध वाक्य: "स्वामिदयानन्दस्य जन्म गुजरातप्रदेशस्य टङ्काराग्रामे अभवत्"।', 'Exact sentence: "स्वामिदयानन्दस्य जन्म गुजरातप्रदेशस्य टङ्काराग्रामे अभवत्".',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SENTENCE_BUILDER",
  "prompt_hi": "स्वामी दयानन्द का जन्म गुजरात प्रदेश के टंकारा ग्राम में हुआ।",
  "prompt_en": "Build the birth sentence of Swami Dayananda",
  "grammar_formula": "षष्ठी + जन्म + षष्ठी (गुजरातप्रदेशस्य) + सप्तमी (टङ्काराग्रामे) + लङ् (अभवत्)",
  "tokens": [
    "स्वामिदयानन्दस्य",
    "जन्म",
    "गुजरातप्रदेशस्य",
    "टङ्काराग्रामे",
    "अभवत्"
  ],
  "distractors": [
    "बिहारराज्यस्य",
    "गच्छति"
  ],
  "correct_sentence": "स्वामिदयानन्दस्य जन्म गुजरातप्रदेशस्य टङ्काराग्रामे अभवत्",
  "pronunciation_hi": "स्वा-मि-द-या-न-न्द-स्य ज-न्म गु-ज-रा-त-प्र-दे-श-स्य ट-ङ्का-रा-ग्रा-मे अ-भ-वत्"
}$json$::jsonb,
    true
  ),
  (
    '10000009-0001-4000-8000-000000000005', 'bseb-10-sil-san', 'bseb-10-san-ch9', 'संस्कृत वाक्य 2', 'PRACTICE', 'SENTENCE_BUILDER', 'BOARD', NULL,
    'संस्कृत वाक्य बनाएँ: "वे आधुनिक भारत में समाज और शिक्षा के महान उद्धारक थे।"',
    'Build the Sanskrit tribute: "Swami Dayananda was a great social reformer in modern India."',
    NULL, NULL,
    'सप्तमी अधिकरण "आधुनिकभारते" से शुरू करें।', 'Order: "आधुनिकभारते स्वामिदयानन्दः महान् समाजोद्धारकः आसीत्".',
    'सही क्रम: "आधुनिकभारते स्वामिदयानन्दः महान् समाजोद्धारकः आसीत्"।', 'Exact sentence: "आधुनिकभारते स्वामिदयानन्दः महान् समाजोद्धारकः आसीत्".',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SENTENCE_BUILDER",
  "prompt_hi": "आधुनिक भारत में स्वामी दयानन्द महान समाजोद्धारक थे।",
  "prompt_en": "Build the concluding evaluation of Swami Dayananda",
  "grammar_formula": "सप्तमी (आधुनिकभारते) + कर्ता + विशेषण (महान्) + पूरक + भूतकाल (आसीत्)",
  "tokens": [
    "आधुनिकभारते",
    "स्वामिदयानन्दः",
    "महान्",
    "समाजोद्धारकः",
    "आसीत्"
  ],
  "distractors": [
    "प्राचीनभारते",
    "वर्तन्ते"
  ],
  "correct_sentence": "आधुनिकभारते स्वामिदयानन्दः महान् समाजोद्धारकः आसीत्",
  "pronunciation_hi": "आ-धु-नि-क-भा-र-ते स्वा-मि-द-या-न-न्दः म-हा-न् स-मा-जो-द्धा-र-कः आ-सी-त्"
}$json$::jsonb,
    true
  ),
  (
    '10000009-0001-4000-8000-000000000006', 'bseb-10-sil-san', 'bseb-10-san-ch9', 'समाज-सुधार प्रयोगशाला', 'PRACTICE', 'SCENARIO_LAB', 'BOARD', 'BSEB 2024',
    '19वीं सदी की किस सामाजिक अवस्था के विरुद्ध स्वामी दयानन्द ने आर्यसमाज द्वारा सुधार अभियान चलाया?',
    'Which exact set of social reform causes was championed by Swami Dayananda?',
    NULL, NULL,
    'अस्पृश्यता-निवारण, स्त्री-शिक्षा, विधवा-सम्मान और बालविवाह विरोध देखें।', 'Look for anti-untouchability, women’s schooling, and anti-child-marriage.',
    'स्वामी दयानन्द ने जाति-भेद, अस्पृश्यता व बालविवाह का खंडन किया तथा स्त्री-शिक्षा, विधवा-सम्मान व वैदिक सत्य का प्रचार किया।', 'Dayananda opposed untouchability & child marriage while promoting women’s education.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SCENARIO_LAB",
  "variant": "WRITING_TEMPLATE",
  "scene_title_hi": "समाज-सुधार विश्लेषण: स्वामी दयानन्द का मिशन",
  "scene_title_en": "Reform Audit: Swami Dayananda’s Mission",
  "prompt_hi": "पाठ के आधार पर स्वामी दयानन्द के प्रमुख सामाजिक कार्यों का शुद्ध समूह चुनें:",
  "prompt_en": "Select the accurate summary of Swami Dayananda’s social mission:",
  "scene_diagram": null,
  "choices": [
    {
      "id": "c1",
      "icon": "Sparkles",
      "label_hi": "छुआछूत (अस्पृश्यता), जाति-भेद व बालविवाह का विरोध तथा स्त्री-शिक्षा व विधवा-सम्मान का समर्थन।",
      "label_en": "Opposed untouchability, caste bias, and child marriage while promoting girls’ education and widow dignity."
    },
    {
      "id": "c2",
      "icon": "FileText",
      "label_hi": "केवल स्त्रियों की शिक्षा को बंद करके प्राचीन रूढ़ियों को बढ़ावा देना।",
      "label_en": "Halted girls’ schooling to preserve superstitions."
    },
    {
      "id": "c3",
      "icon": "PenTool",
      "label_hi": "भारतीय भाषाओं की उपेक्षा कर केवल विदेशी ग्रन्थों का प्रचार करना।",
      "label_en": "Rejected Indian languages completely."
    },
    {
      "id": "c4",
      "icon": "MessageSquare",
      "label_hi": "राजनीतिक सत्ता पाकर केवल मंदिरों को बंद करना।",
      "label_en": "Sought political office exclusively."
    }
  ],
  "correct_choice_id": "c1"
}$json$::jsonb,
    true
  ),
  (
    '10000009-0001-4000-8000-000000000007', 'bseb-10-sil-san', 'bseb-10-san-ch9', 'बचपन नाम MCQ', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB 2023',
    'स्वामी दयानन्द के बचपन का नाम क्या था?',
    'What was Swami Dayananda’s childhood name?',
    $json$[{"key":"A","text_hi":"शङ्कर","text_en":"Shankara"},{"key":"B","text_hi":"शिवशङ्कर","text_en":"Shivashankara"},{"key":"C","text_hi":"मूलशङ्कर","text_en":"Mulashankara"},{"key":"D","text_hi":"उमाशङ्कर","text_en":"Umashankara"}]$json$::jsonb, 'C',
    'संस्कृत में "मूल" उपसर्ग से जुड़ा नाम।', 'Begins with "Mula-".',
    'स्वामी दयानन्द के बचपन का नाम **मूलशङ्कर** था।', 'His childhood name was Mulashankara.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000009-0001-4000-8000-000000000008', 'bseb-10-sil-san', 'bseb-10-san-ch9', 'आर्यसमाज वर्ष MCQ', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB 2022',
    'स्वामी दयानन्द ने "आर्यसमाज" की स्थापना किस वर्ष और कहाँ की थी?',
    'When and where did Swami Dayananda establish Arya Samaj?',
    $json$[{"key":"A","text_hi":"1883 ई. दिल्ली में","text_en":"1883, Delhi"},{"key":"B","text_hi":"1824 ई. टंकारा में","text_en":"1824, Tankara"},{"key":"C","text_hi":"1860 ई. मथुरा में","text_en":"1860, Mathura"},{"key":"D","text_hi":"1875 ई. मुम्बई में","text_en":"1875, Mumbai"}]$json$::jsonb, 'D',
    '19वीं सदी के अंतिम चतुर्थांश की शुरुआत (पचहत्तर)।', '1875 in the port city of Mumbai.',
    'स्वामी दयानन्द ने **1875 ई.** में **मुम्बई** नगर में आर्यसमाज की स्थापना की थी।', 'Arya Samaj was founded in 1875 CE in Mumbai.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000009-0001-4000-8000-000000000009', 'bseb-10-sil-san', 'bseb-10-san-ch9', 'जन्मस्थान MCQ', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2024',
    'स्वामी दयानन्द का जन्म किस प्रान्त के टंकारा नामक ग्राम में हुआ था?',
    'In which state is Swami Dayananda’s birthplace Tankara located?',
    $json$[{"key":"A","text_hi":"बिहार","text_en":"Bihar"},{"key":"B","text_hi":"गुजरात","text_en":"Gujarat"},{"key":"C","text_hi":"महाराष्ट्र","text_en":"Maharashtra"},{"key":"D","text_hi":"राजस्थान","text_en":"Rajasthan"}]$json$::jsonb, 'B',
    'पश्चिमी भारत का तटीय राज्य जहाँ 1824 ई. में उनका जन्म हुआ।', 'Western Indian state where Tankara village lies.',
    'टंकारा ग्राम **गुजरात** प्रदेश में स्थित है।', 'Tankara village is located in Gujarat.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000009-0001-4000-8000-000000000010', 'bseb-10-sil-san', 'bseb-10-san-ch9', 'सत्यार्थप्रकाश MCQ', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2021',
    '"सत्यार्थप्रकाश" नामक प्रसिद्ध ग्रन्थ के रचनाकार कौन हैं?',
    'Who authored the renowned book "Satyarthaprakasha"?',
    $json$[{"key":"A","text_hi":"स्वामी दयानन्द","text_en":"Swami Dayananda"},{"key":"B","text_hi":"स्वामी विरजानन्द","text_en":"Swami Virajananda"},{"key":"C","text_hi":"स्वामी विवेकानन्द","text_en":"Swami Vivekananda"},{"key":"D","text_hi":"महर्षि अरविन्द","text_en":"Sri Aurobindo"}]$json$::jsonb, 'A',
    'जिन्होंने राष्ट्रभाषा हिन्दी में वेदों के सत्य अर्थ का प्रकाश फैलाया।', 'The founder of Arya Samaj.',
    '**स्वामी दयानन्द** ने राष्ट्रभाषा हिन्दी में "सत्यार्थप्रकाश" की रचना की।', 'Swami Dayananda authored Satyarthaprakasha.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000009-0001-4000-8000-000000000011', 'bseb-10-sil-san', 'bseb-10-san-ch9', 'शिवरात्रि घटना MCQ', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2023',
    'महाशिवरात्रि के जागरण में शिवमूर्ति पर चढ़े प्रसाद को किसने खाया था जिससे बालक मूलशङ्कर को मूर्तिपूजा से अनास्था हुई?',
    'What creature ate the offerings on the Shiva idol during Mahashivaratri, shaking Mulashankara’s faith in idol worship?',
    $json$[{"key":"A","text_hi":"बिल्ली (बिडालः)","text_en":"Cat"},{"key":"B","text_hi":"सर्प (सर्पः)","text_en":"Snake"},{"key":"C","text_hi":"चूहा (मूषकः)","text_en":"Mouse (Mushakah)"},{"key":"D","text_hi":"कौआ (काकः)","text_en":"Crow"}]$json$::jsonb, 'C',
    'संस्कृत शब्द "मूषकः" याद करें।', 'Recall the Sanskrit word "Mushakah".',
    'शिवरात्रि में एक **चूहा (मूषकः)** मूर्ति पर चढ़कर अर्पित द्रव्य खा रहा था — इसे देखकर मूलशङ्कर के मन में मूर्तिपूजा के प्रति अनास्था हुई।', 'A mouse (Mushakah) climbed the idol and ate the offerings.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000009-0001-4000-8000-000000000012', 'bseb-10-sil-san', 'bseb-10-san-ch9', 'D.A.V. व निधन MCQ', 'PRACTICE', 'MCQ', 'TOPPER', 'BSEB 2024',
    'स्वामी दयानन्द के निधन (1883 ई.) के बाद उनके अनुयायियों ने आधुनिक शिक्षा हेतु किन विद्यालयों की स्थापना की?',
    'Which school network did Swami Dayananda’s followers establish after his passing in 1883?',
    $json$[{"key":"A","text_hi":"केवल संस्कृत पाठशाला","text_en":"Only Sanskrit pathshalas"},{"key":"B","text_hi":"नालन्दा महाविहार","text_en":"Nalanda Mahavihara"},{"key":"C","text_hi":"केवल मदरसा","text_en":"Madrasas only"},{"key":"D","text_hi":"D.A.V. (दयानन्द ऐंग्लो वैदिक) विद्यालय समूह","text_en":"D.A.V. (Dayanand Anglo-Vedic) Schools"}]$json$::jsonb, 'D',
    'उनके नाम के साथ अंग्रेज़ी व वैदिक शिक्षा का संगम! ', 'Anglo-Vedic schools named in his honor.',
    'उनके अनुयायियों ने वर्तमान शिक्षा में आधुनिक व वैदिक मूल्यों के समन्वय हेतु **D.A.V. विद्यालय समूह** स्थापित किए।', 'His followers founded the D.A.V. (Dayanand Anglo-Vedic) group of schools.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000009-0001-4000-8000-000000000013', 'bseb-10-sil-san', 'bseb-10-san-ch9', 'Exam Pool: गुरु नाम', 'EXAM_ONLY', 'MCQ', 'BOARD', 'BSEB 2022',
    'मथुरा में स्वामी दयानन्द को आर्ष ग्रन्थों की शिक्षा देने वाले प्रज्ञाचक्षु गुरु कौन थे?',
    'Who was the blind scholar in Mathura who taught Vedic texts to Swami Dayananda?',
    $json$[{"key":"A","text_hi":"स्वामी विरजानन्द","text_en":"Swami Virajananda"},{"key":"B","text_hi":"रामकृष्ण परमहंस","text_en":"Ramakrishna Paramahamsa"},{"key":"C","text_hi":"चाणक्य","text_en":"Chanakya"},{"key":"D","text_hi":"वसिष्ठ","text_en":"Vasishtha"}]$json$::jsonb, 'A',
    'नेत्रहीन होने पर भी ज्ञान-दृष्टि वाले मथुरा के गुरु।', 'Prajnachakshu Guru in Mathura.',
    'स्वामी दयानन्द ने मथुरा में प्रज्ञाचक्षु विद्वान् **स्वामी विरजानन्द** से आर्ष ग्रन्थ पढ़े।', 'He studied under blind sage Swami Virajananda.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000009-0001-4000-8000-000000000014', 'bseb-10-sil-san', 'bseb-10-san-ch9', 'Exam Pool: जन्म वर्ष', 'EXAM_ONLY', 'MCQ', 'TOPPER', 'BSEB 2024',
    'स्वामी दयानन्द का जन्म और निधन क्रमशः किन वर्षों में हुआ था?',
    'In which respective years was Swami Dayananda born and passed away?',
    $json$[{"key":"A","text_hi":"1857 और 1901 ई.","text_en":"1857 and 1901"},{"key":"B","text_hi":"1824 और 1883 ई.","text_en":"1824 and 1883"},{"key":"C","text_hi":"1875 और 1920 ई.","text_en":"1875 and 1920"},{"key":"D","text_hi":"1890 और 1953 ई.","text_en":"1890 and 1953"}]$json$::jsonb, 'B',
    '19वीं सदी में जन्म (1824) और लगभग 59 वर्ष बाद मृत्यु (1883)।', 'Born 1824 in Tankara; passed away 1883.',
    'स्वामी दयानन्द का जन्म **1824 ई.** में और निधन **1883 ई.** में हुआ था।', 'Swami Dayananda lived from 1824 to 1883 CE.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000009-0001-4000-8000-000000000015', 'bseb-10-sil-san', 'bseb-10-san-ch9', 'लघु उत्तरीय (2 अंक)', 'PRACTICE', 'SHORT_2M', 'BOARD', 'BSEB 2024',
    'महाशिवरात्रि पर्व स्वामी दयानन्द के जीवन का उद्बोधक कैसे सिद्ध हुआ? (हिंदी में लिखें)',
    'How did the festival of Mahashivaratri prove to be an awakening in Swami Dayananda’s life?',
    NULL, NULL,
    'परिवार के शिवोपासक होने, रात्रिजागरण और मूर्ति पर चूहे (मूषक) को देखकर उत्पन्न विचार लिखें।', 'Mention the Shiva vigil, the mouse eating offerings, and his turn away from idol worship.',
    NULL, NULL,
    'स्वामी दयानन्द (मूलशङ्कर) का परिवार शिवोपासक था। महाशिवरात्रि की रात जब सभी सो गए और वे जाग रहे थे, तब उन्होंने देखा कि एक **चूहा (मूषक) शिवमूर्ति पर चढ़कर अर्पित प्रसाद खा रहा है**। उनके मन में विचार आया कि **जो विग्रह स्वयं की रक्षा नहीं कर सकता, वह सच्चे ईश्वर नहीं हो सकते।** इस प्रकार महाशिवरात्रि उनके लिए मूर्तिपूजा से विमुख होकर सत्य की खोज का उद्बोधक बनी।', 'Mulashankara’s family worshipped Shiva. Keeping vigil on Mahashivaratri night, he saw a **mouse climb the idol and eat the offerings**. Realizing that an idol unable to protect itself cannot be the true Almighty, he lost faith in idol worship and set out to discover eternal spiritual truth.',
    $json$[{"cue_hi":"महाशिवरात्रि रात्रिजागरण (मूलशङ्कर)","cue_en":"Mahashivaratri vigil"},{"cue_hi":"मूर्ति पर मूषक (चूहा) → मूर्तिपूजा अनास्था","cue_en":"Mouse on idol -> quest for truth"}]$json$::jsonb,
    $json$[{"step_no":1,"marks":1,"criterion_hi":"महाशिवरात्रि रात्रिजागरण व चूहे द्वारा प्रसाद खाने का उल्लेख","criterion_en":"Describes vigil and mouse eating offerings"},{"step_no":2,"marks":1,"criterion_hi":"मूर्ति की असमर्थता देख मूर्तिपूजा से अनास्था व सत्य-खोज लिखने पर","criterion_en":"Explains realization and search for truth"}]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000009-0001-4000-8000-000000000016', 'bseb-10-sil-san', 'bseb-10-san-ch9', 'दीर्घ / निबन्धात्मक (5 अंक)', 'PRACTICE', 'LONG_5M', 'TOPPER', 'BSEB 2023',
    'स्वामी दयानन्द पाठ के आधार पर उन्नीसवीं सदी की सामाजिक कुरीतियों और उन्हें दूर करने में स्वामीजी के योगदान का वर्णन करें।',
    'Describe the 19th-century social evils highlighted in Chapter 9 and Swami Dayananda’s contribution to reforming society.',
    NULL, NULL,
    'अस्पृश्यता/जातिवाद/स्त्री-अशिक्षा/विधवा-दुर्दशा + मथुरा शिक्षा + 1875 आर्यसमाज + सत्यार्थप्रकाश + D.A.V. लिखें।', 'Cover social evils, guru training, Arya Samaj 1875, Satyarthaprakasha & D.A.V.',
    NULL, NULL,
    'उन्नीसवीं सदी में भारतीय समाज अनेक कुरीतियों से जकड़ा हुआ था — **जातिगत भेदभाव, अस्पृश्यता (छुआछूत), धर्म में आडम्बर, बालविवाह, स्त्रियों की अशिक्षा** तथा **विधवाओं की दयनीय स्थिति**।

**स्वामी दयानन्द का क्रांतिकारी योगदान:**
1. **शुद्ध वैदिक ज्ञान:** मथुरा में प्रज्ञाचक्षु गुरु **स्वामी विरजानन्द** से आर्ष ग्रन्थ पढ़कर उन्होंने सत्य का प्रचार किया।
2. **आर्यसमाज व सत्यार्थप्रकाश:** 1875 ई. में मुम्बई में **आर्यसमाज** की स्थापना की और आम जनता के लिए राष्ट्रभाषा हिन्दी में **सत्यार्थप्रकाश** लिखा।
3. **सामाजिक सुधार:** उन्होंने छुआछूत, बालविवाह व पाखण्ड का कड़ा विरोध कर **स्त्री-शिक्षा** व **विधवा-सम्मान** का समर्थन किया।
4. **D.A.V. शिक्षा क्रान्ति:** उनके आदर्शों पर आधारित **D.A.V. विद्यालयों** ने आधुनिक और वैदिक शिक्षा को घर-घर पहुँचाया।', 'In 19th-century India, society suffered under **caste bias, untouchability, religious hypocrisy, child marriage, female illiteracy, and mistreatment of widows**.

**Swami Dayananda’s Reforms:**
1. **Authentic Scholarship:** Trained by blind sage Virajananda in Mathura, he revived Vedic truth.
2. **Arya Samaj & Satyarthaprakasha:** Founded Arya Samaj (1875, Mumbai) and authored *Satyarthaprakasha* in Hindi.
3. **Equality & Women’s Rights:** Campaigned vigorously against untouchability and child marriage while championing girls’ education.
4. **D.A.V. Legacy:** After his 1883 passing, followers built D.A.V. schools uniting modern knowledge with Indian values.',
    $json$[{"cue_hi":"कुरीतियाँ: अस्पृश्यता, जाति-भेद, स्त्री-अशिक्षा","cue_en":"19th c. social evils"},{"cue_hi":"गुरु विरजानन्द + सत्यार्थप्रकाश (हिन्दी)","cue_en":"Guru & Satyarthaprakasha"},{"cue_hi":"आर्यसमाज (1875, मुम्बई)","cue_en":"Arya Samaj 1875"},{"cue_hi":"नारी शिक्षा + D.A.V. विद्यालय","cue_en":"Women education & D.A.V."}]$json$::jsonb,
    $json$[{"step_no":1,"marks":1.5,"criterion_hi":"19वीं सदी की प्रमुख सामाजिक कुरीतियों का विवरण","criterion_en":"Lists 19th-century social ills"},{"step_no":2,"marks":1.5,"criterion_hi":"विरजानन्द शिक्षा, सत्यार्थप्रकाश व आर्यसमाज (1875)","criterion_en":"Covers Virajananda, book & Arya Samaj"},{"step_no":3,"marks":1,"criterion_hi":"छुआछूत-बालविवाह विरोध व स्त्री-शिक्षा समर्थन","criterion_en":"Explains social reforms"},{"step_no":4,"marks":1,"criterion_hi":"D.A.V. विद्यालय धरोहर व निष्कर्ष","criterion_en":"Concludes with D.A.V. legacy"}]$json$::jsonb,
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
-- CHAPTER 10: BSEB-10-SAN-CH10 — Mandakinivarnanam (Description of River Mandakini — Valmiki Ramayana)
-- #############################################################################

INSERT INTO public.chapter_notes (
  chapter_id, mindmap_json, sections_json, board_capsule_json, quality_checks_json, status, version
) VALUES (
  'bseb-10-san-ch10',
  $json${
  "title_hi": "30-सेकंड माइंडमैप: मन्दाकिनीवर्णनम् (वाल्मीकि रामायण)",
  "title_en": "30-Second Mindmap: Description of River Mandakini",
  "read_time_seconds": 30,
  "central_node": {
    "id": "san10-root",
    "label_hi": "मन्दाकिनीवर्णनम्",
    "label_en": "River Mandakini (Chitrakuta)",
    "subtitle_hi": "पीयूषम्-2, पाठ 10 · महर्षि वाल्मीकि (अयोध्याकाण्ड, सर्ग 95)",
    "subtitle_en": "Piyusham-2, Ch 10 · Valmiki Ramayana (Ayodhyakanda, Sarga 95)"
  },
  "branches": [
    {
      "id": "san10-b1",
      "label_hi": "1. सन्दर्भ, छन्द व वक्ता-श्रोता",
      "label_en": "1. Context, Meter & Speakers",
      "color": "#1E3A8A",
      "children": [
        {
          "id": "san10-b1a",
          "label_hi": "रचयिता: महर्षि वाल्मीकि | काण्ड: अयोध्याकाण्ड (95वाँ सर्ग) | छन्द: अनुष्टुप्",
          "label_en": "Valmiki | Ayodhyakanda Sarga 95 | Meter: Anushtubh"
        },
        {
          "id": "san10-b1b",
          "label_hi": "स्थान: चित्रकूट पर्वत पर मन्दाकिनी नदी | वक्ता: श्रीराम, श्रोता: सीता (लक्ष्मण सहित)",
          "label_en": "Place: Chitrakuta | Rama describes the river to Sita"
        }
      ]
    },
    {
      "id": "san10-b2",
      "label_hi": "2. सीता के प्रमुख सम्बोधन",
      "label_en": "2. Epithets Used for Sita",
      "color": "#059669",
      "children": [
        {
          "id": "san10-b2a",
          "label_hi": "विशालाक्षि (विशाल नेत्रों वाली), प्रिये, सीते, तनुमध्यमे, शोभने, कल्यणि!",
          "label_en": "Vishalakshi, Priye, Site, Tanumadhyame, Shobhane, Kalyani"
        },
        {
          "id": "san10-b2b",
          "label_hi": "लक्ष्य: वनवास के कष्ट में भी प्रकृति से मन को आनंदित रखना",
          "label_en": "Shows serene joy in forest nature even during exile"
        }
      ]
    },
    {
      "id": "san10-b3",
      "label_hi": "3. मन्दाकिनी की प्राकृतिक व आध्यात्मिक शोभा",
      "label_en": "3. Scenic & Spiritual Imagery",
      "color": "#D97706",
      "children": [
        {
          "id": "san10-b3a",
          "label_hi": "हंस-सारस से सेवित व रंग-बिरंगे तटों (विचित्रपुलिनां रम्यां) वाली नदी",
          "label_en": "Colourful sandbanks graced by swans & cranes; flower-laden banks"
        },
        {
          "id": "san10-b3b",
          "label_hi": "हिरणों के समूह द्वारा पीया गया गँदला जल (मृगयूथनिपीतानि कलुषाम्भांसि) भी तीर्थ बन जाता है!",
          "label_en": "Deer herds muddle the water yet make every ghat holy"
        },
        {
          "id": "san10-b3c",
          "label_hi": "जटा-मृगचर्मधारी मुनि (जटाजिनधराः) दोनों भुजाएँ उठाकर सूर्य की उपासना (आदित्यमुपतिष्ठन्ते) करते हैं",
          "label_en": "Hermits in matted locks & bark raise arms to worship the Sun"
        }
      ]
    },
    {
      "id": "san10-b4",
      "label_hi": "4. प्रमुख श्लोक-सूक्तियाँ व संधि",
      "label_en": "4. Key Quotes & Sandhi",
      "color": "#7C3AED",
      "children": [
        {
          "id": "san10-b4a",
          "label_hi": "विचित्रपुलिनाम् · नानावर्णैः कुसुमैः · नृत्यतीव पर्वतः (मानवीकरण — पर्वत मानो नाच रहा है)",
          "label_en": "Personification: Mountain peaks crowned with wind-swept flowers seem to dance!"
        },
        {
          "id": "san10-b4b",
          "label_hi": "मन्दाकिनीव (मन्दाकिनी + इव), नृत्यतीव (नृत्यति + इव — दीर्घ संधि)",
          "label_en": "Mandakiniva, Nrityativa (Dirgha Sandhi)"
        }
      ]
    }
  ]
}$json$::jsonb,
  $json$[
  {
    "id": "san10-sec1",
    "order": 1,
    "heading_hi": "1. चित्रकूट में मन्दाकिनी की पावन शोभा — वाल्मीकि का अनुष्टुप् छन्द व प्रथम 5 श्लोक",
    "heading_en": "1. Mandakini’s Splendour at Chitrakuta: Verses 1–5 with Padachhed & Meaning",
    "analogy_hi": "सोचिए राजमहल छोड़कर 14 वर्ष का वनवास! कोई भी उदास हो जाता, पर जब **भगवान श्रीराम** चित्रकूट पर्वत के किनारे बहती **मन्दाकिनी नदी** को देखते हैं, तो वे देवी सीता को *\"अरी बड़े नेत्रों वाली (विशालाक्षि)!\"* कहकर बुलाते हैं और कहते हैं — *\"देखो! हंस और सारस से भरी यह मन्दाकिनी कितनी रंग-बिरंगी और फूलों से सजी है — यह देखने पर तो अयोध्या से भी अधिक सुख मिल रहा है!\"*",
    "analogy_en": "Banished from Ayodhya’s palaces, Shri Rama turns exile at **Chitrakuta** into poetic wonder — calling out tenderly to Sita (*Vishalakshi, Priye*) to admire swans, lotus blooms, and riverside sage-pilgrims.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "मन्दाकिनीवर्णनम् के प्रमुख पद, सीता के सम्बोधन एवं प्रतीक",
      "title_en": "Key Sanskrit Imagery, Epithets of Sita & Metaphors",
      "headers_hi": [
        "संस्कृत पद",
        "पदच्छेद / रूप",
        "प्रसंग व अर्थ"
      ],
      "headers_en": [
        "Sanskrit Phrase",
        "Breakdown",
        "Meaning in Context"
      ],
      "rows": [
        {
          "cells_hi": [
            "विशालाक्षि / सीते / शोभने",
            "विशाल + अक्षि (सम्बोधन)",
            "श्रीराम द्वारा पत्नी सीता के लिए प्रेमपूर्ण सम्बोधन"
          ],
          "cells_en": [
            "Vishalakshi / Shobhane",
            "Large-eyed one",
            "Rama’s affectionate vocatives for Sita"
          ]
        },
        {
          "cells_hi": [
            "विचित्रपुलिनां रम्याम्",
            "विचित्र + पुलिनाम्",
            "रंग-बिरंगे व सुन्दर तटों (पुलिन) वाली मन्दाकिनी"
          ],
          "cells_en": [
            "Vichitrapulinam",
            "Varied sandy banks",
            "Mandakini with colourful, charming banks"
          ]
        },
        {
          "cells_hi": [
            "मृगयूथनिपीतानि",
            "मृग + यूथ + निपीतानि",
            "हिरणों के झुंड (मृगयूथ) द्वारा जल पीने से तीर्थ बने घाट"
          ],
          "cells_en": [
            "Mrigayuthanipitani",
            "Drunk by deer herds",
            "Waters touched by deer create holy ghats"
          ]
        },
        {
          "cells_hi": [
            "जटाजिनधराः मुनयः",
            "जटा + अजिन + धराः",
            "जटा और मृगचर्म/वल्कल धारण करने वाले तपस्वी ऋषि"
          ],
          "cells_en": [
            "Jatajinadharah",
            "Matted locks & bark",
            "Ascetics worshiping the Sun in the river"
          ]
        }
      ]
    },
    "concept_md_hi": "### प्रमुख संस्कृत श्लोक (पदच्छेद, अन्वय व भावार्थ सहित)\n1. **श्लोक 1:**\n> **विचित्रपुलिनां रम्यां हंससारससेविताम्।**\n> **कुसुमैरुपसम्पन्नां पश्य मन्दाकिनीं नदीम्।।**\n- **पदच्छेद:** विचित्र-पुलिनाम् रम्याम् हंस-सारस-सेविताम्। **कुसुमैः + उपसम्पन्नाम्** पश्य मन्दाकिनीं नदीम्।\n- **भावार्थ:** श्रीराम सीता से कहते हैं — *\"हे सीते! रंग-बिरंगे तटों वाली, मनोहर, हंस और सारस पक्षियों से सेवित तथा भाँति-भाँति के फूलों से भरी इस मन्दाकिनी नदी को देखो!\"*\n\n2. **श्लोक 2 व 3 (वनस्पतियाँ व हिरणों द्वारा जलपान):**\n> **नानाविधैस्तीररुहैर्वृतां पुष्पफलद्रुमैः। राजन्तीं राजराजस्य नलिनीमिव सर्वतः।।**\n> **मृगयूथनिपीतानि कलुषाम्भांसि साम्प्रतम्। तीर्थानि रमणीयानि रतिं सञ्जनयन्ति मे।।**\n- **भावार्थ:** अनेक प्रकार के पुष्प-फल वाले वृक्षों से घिरी यह नदी कुबेर (राजराज) की कमलिनी सरोवर जैसी सुशोभित है। अभी-अभी हिरणों के झुंड द्वारा जल पीने से मटमैला (कलुष) जल भी अत्यंत रमणीय तीर्थ बनकर मेरे मन में आनंद (रति) जगा रहा है!",
    "concept_md_en": "### Opening Verses (1–3)\n- **V. 1:** Behold River Mandakini, lovely with colourful banks (*vichitrapulinam*), frequented by swans and cranes (*hansa-sarasa*), and abundant in blossoms.\n- **V. 2–3:** Adorned with fruit and flowering trees on both banks like Kubera’s lotus lake, its ghats — slightly stirred where herds of deer have just drunk — appear like sacred, joy-inspiring places of pilgrimage (*tirthani*).",
    "exam_tip_hi": "प्रसिद्ध बोर्ड प्रश्न: **मन्दाकिनी नदी किस पर्वत के निकट प्रवाहित होती है?** → **चित्रकूट पर्वत** के निकट! और किसकी कमलिनी सरोवर से तुलना हुई? → **राजराज (कुबेर)** की नलिनी से!",
    "exam_tip_en": "Exact facts: Mountain = **Chitrakuta**; compared to **Kubera’s (Rajaraja’s) lotus-pond (Nalimi)**!",
    "glossary_terms": [
      {
        "term_hi": "पुलिनम् (पु-लि-नम्)",
        "term_en": "Pulinam",
        "pronunciation_hi": "पुलिनम्",
        "definition_hi": "नदी का रेतीला किनारा / तट (विचित्रपुलिनाम्)।",
        "definition_en": "Riverbank / sandy shore."
      },
      {
        "term_hi": "राजराजः (रा-ज-रा-जः)",
        "term_en": "Rajarajah",
        "pronunciation_hi": "राजराजः",
        "definition_hi": "धन के देवता कुबेर (अथवा राजाओं के राजा)।",
        "definition_en": "Kubera (Lord of wealth)."
      }
    ],
    "quick_check": {
      "q_hi": "मन्दाकिनीवर्णनम् पाठ वाल्मीकि रामायण के किस काण्ड और सर्ग से संकलित है?",
      "q_en": "From which Kanda and Sarga of Valmiki Ramayana is Mandakinivarnanam taken?",
      "answer_hi": "**अयोध्याकाण्ड** के **95वें (पञ्चनवतितम) सर्ग** से।",
      "answer_en": "From **Ayodhyakanda**, **95th Sarga**."
    }
  },
  {
    "id": "san10-sec2",
    "order": 2,
    "heading_hi": "2. ऋषियों की सूर्य-उपासना, नाचता पर्वत व चकवा-चकवी पक्षी (श्लोक 6–10)",
    "heading_en": "2. Sun-Worshiping Sages, \"Dancing\" Peaks & River Poetry (Verses 6–10)",
    "analogy_hi": "कभी पहाड़ भी नाचता है क्या? महाकवि **वाल्मीकि** कहते हैं — जब तेज़ हवा चलती है, तो चित्रकूट पर्वत के शिखर पर खड़े पेड़ों की फूलों से लदी डालियाँ लहराकर नीचे मन्दाकिनी में फूल बरसाती हैं — तब ऐसा लगता है मानो **पूरा पर्वत ही नाच रहा हो (*नृत्यतीव च पर्वतः*)**! और दोनों भुजाएँ ऊपर उठाए ऋषि **सूर्य भगवान (आदित्य)** की स्तुति कर रहे हैं!",
    "analogy_en": "Look at Valmiki’s vivid poetry (*Utpreksha* metaphor): as breeze shakes flowering treetops on Chitrakuta peaks, showering petals into the Mandakini, the very **mountain appears to dance** (*nrityativa cha parvatah*)!",
    "visual_diagram": {
      "type": "FLOWCHART",
      "title_hi": "मन्दाकिनी के 4 अलौकिक दृश्य (श्लोक 6 से 10 तक)",
      "title_en": "Four Visual Scenes in Mandakinivarnanam (V. 6–10)",
      "direction": "LR",
      "steps": [
        {
          "id": "mk-1",
          "label_hi": "1. जटा-वल्कलधारी मुनि",
          "label_en": "1. Ascetics in Bark",
          "detail_hi": "नियत समय पर स्नान व वल्कल-मृगचर्म (जटाजिनधराः) धारण",
          "detail_en": "Sages bathing on schedule in bark & deerskin",
          "accent": "slate"
        },
        {
          "id": "mk-2",
          "label_hi": "2. ऊर्ध्वबाहु सूर्य-उपासना",
          "label_en": "2. Sun Worship",
          "detail_hi": "संशय/नियम से दोनों भुजाएँ उठाए आदित्य (सूर्य) की स्तुति",
          "detail_en": "With uplifted arms (Urdhvabahu), revering Aditya",
          "accent": "amber"
        },
        {
          "id": "mk-3",
          "label_hi": "3. मानो नृत्य करता पर्वत",
          "label_en": "3. Dancing Mountain",
          "detail_hi": "हवा से हिलते फूलों के शिखर देख पर्वत नृत्य-सा प्रतीत होता है",
          "detail_en": "Wind-swept blossoming peaks appear to dance",
          "accent": "emerald"
        },
        {
          "id": "mk-4",
          "label_hi": "4. चकवा-चकवी व स्वर्ण-कमल",
          "label_en": "4. Chakravaka Birds",
          "detail_hi": "काञ्चन जैसे कमल-समूह व मधुर कलरव करते पक्षी; दर्शन अयोध्या से भी श्रेष्ठ!",
          "detail_en": "Golden lotuses & sweet birdcalls surpassing city joy",
          "accent": "indigo"
        }
      ],
      "edges": [
        {
          "from": "mk-1",
          "to": "mk-2",
          "label_hi": "आध्यात्मिक",
          "label_en": "Devotion"
        },
        {
          "from": "mk-2",
          "to": "mk-3",
          "label_hi": "कवि-कल्पना",
          "label_en": "Metaphor"
        },
        {
          "from": "mk-3",
          "to": "mk-4",
          "label_hi": "निष्कर्ष",
          "label_en": "Conclusion"
        }
      ]
    },
    "concept_md_hi": "### श्लोक 6 व 7 (सस्वर पाठ — ऋषियों का तपोवन व सूर्य-स्तवन)\n> **जटाजिनधराः काले वल्कलौत्तरवाससः।**\n> **ऋषयस्त्ववगाहन्ते नदीं मन्दाकिनीं प्रिये।।**\n> **आदित्यमुपतिष्ठन्ते नियमादूर्ध्वबाहवः।**\n> **एते परे विशालाक्षि मुनयः संशितव्रताः।।**\n- **भावार्थ:** हे प्रिये! **जटा और मृगचर्म (जटाजिनधराः)** तथा **वल्कल वस्त्र** धारण करने वाले मुनि निश्चित समय पर इस मन्दाकिनी नदी में स्नान करते हैं। हे विशालाक्षि! ये कठोर व्रत का पालन करने वाले मुनि नियमपूर्वक **दोनों भुजाएँ ऊपर उठाकर (ऊर्ध्वबाहवः) सूर्यदेव (आदित्यम्)** की उपासना कर रहे हैं।\n\n### श्लोक 8 व 10 (नाचता पर्वत एवं निष्कर्ष)\n> **मारुतेन प्रधूतानि शिखराणि ततः ततः। पुष्पपत्राणि सृजती नृत्यतीव च पर्वतः।।**\n- **भावार्थ:** हवा से हिलाए जाते हुए वृक्षों के शिखरों से फूल-पत्ते गिराता हुआ यह **पर्वत मानो नाच रहा है**।\n- **अंतिम श्लोक भाव:** *\"हे शोभने! तुम्हारे साथ मन्दाकिनी का दर्शन करना मुझे अयोध्यापुरी के राजसी निवास से भी अधिक आनंददायी प्रतीत होता है!\"* — *अधिकं मम दर्शनात् तव चापि पुरात् श्रेष्ठं वनवासमिमं विदुः।*",
    "concept_md_en": "### Key Sages & Mountain Verses\n- **Jatajinadharah / Urdhvabahu Sages:** Clad in bark and deerskin with matted locks, strict-vowed Rishis bathe on time and stand with raised arms worshipping **Aditya (the Sun)**.\n- **Conclusion:** Rama assures Sita that beholding Mandakini with her brings greater joy than returning to the capital palace.",
    "exam_tip_hi": "तीन सुपर-हिट बोर्ड MCQ: (1) मुनि दोनों भुजाएँ उठाकर किसकी उपासना करते हैं? → **आदित्य (सूर्य) की**! (2) कौन नृत्य करता-सा प्रतीत होता है? → **पर्वत (चित्रकूट)**! (3) पाठ का छन्द कौन-सा है? → **अनुष्टुप् छन्द**!",
    "exam_tip_en": "Three guaranteed MCQs: Worshipped deity = **Aditya (Sun)**; What seems to dance = **Mountain (Parvata)**; Meter = **Anushtubh**!",
    "glossary_terms": [
      {
        "term_hi": "ऊर्ध्वबाहवः (ऊ-र्ध्व-बा-ह-वः)",
        "term_en": "Urdhvabahavah",
        "pronunciation_hi": "ऊर्ध्वबाहवः",
        "definition_hi": "दोनों भुजाएँ ऊपर उठाए हुए (सूर्य की उपासना करते ऋषि)।",
        "definition_en": "With both arms raised upward in prayer."
      },
      {
        "term_hi": "अजिनम् (अ-जि-नम्)",
        "term_en": "Ajinam",
        "pronunciation_hi": "अजिनम्",
        "definition_hi": "मृगचर्म / हिरण की छाल (जटा + अजिन)।",
        "definition_en": "Deerskin / bark-garment worn by ascetics."
      }
    ],
    "quick_check": {
      "q_hi": "मन्दाकिनीवर्णनम् पाठ में ऋषिगण दोनों भुजाएँ उठाकर किसकी उपासना करते हैं?",
      "q_en": "Whom do the Rishis worship with uplifted arms in the Mandakini river?",
      "answer_hi": "**आदित्य (सूर्यदेव)** की उपासना (*आदित्यमुपतिष्ठन्ते नियमादूर्ध्वबाहवः*)।",
      "answer_en": "**Aditya (the Sun)**."
    }
  },
  {
    "id": "san10-sec3",
    "order": 3,
    "heading_hi": "3. मन्दाकिनीवर्णनम् के प्रमुख संधि-विच्छेद, समास और लकार विश्लेषण",
    "heading_en": "3. Sandhi, Samasa & Grammar in Mandakinivarnanam",
    "analogy_hi": "अनुष्टुप् छन्द में लय बनाए रखने के लिए वाल्मीकि जी ने अनेक सुंदर संधियाँ की हैं — जैसे **नृत्यतीव**, **जटाजिनधराः**, **तीररुहैर्वृताम्**, **साम्प्रतम्**। इन्हें तोड़ना सीखें!",
    "analogy_en": "Valmiki weaves graceful vowel and visarga Sandhis to match the 8-syllable Anushtubh meter — ideal grammar practice for the board exam.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "पाठ 10 के प्रमुख संधि-विच्छेद, समास एवं छन्द",
      "title_en": "Sandhi, Samasa & Grammar Breakdown (Ch 10)",
      "headers_hi": [
        "संयुक्त पद",
        "विच्छेद / विश्लेषण",
        "नियम"
      ],
      "headers_en": [
        "Word",
        "Split / Dissolve",
        "Rule"
      ],
      "rows": [
        {
          "cells_hi": [
            "जटाजिनधराः",
            "जटा + अजिन + धराः",
            "दीर्घ स्वर संधि (अ + अ = आ)"
          ],
          "cells_en": [
            "Jatajinadharah",
            "Jata + ajina + dharah",
            "Dirgha Svara Sandhi"
          ]
        },
        {
          "cells_hi": [
            "नृत्यतीव",
            "नृत्यति + इव (नाचता-सा)",
            "दीर्घ स्वर संधि (इ + इ = ई)"
          ],
          "cells_en": [
            "Nrityativa",
            "Nrityati + iva",
            "Dirgha Svara Sandhi"
          ]
        },
        {
          "cells_hi": [
            "हंससारससेविताम्",
            "हंसैः सारसैः च सेविताम्",
            "द्वन्द्व + तृतीया तत्पुरुष समास"
          ],
          "cells_en": [
            "Hansasarasa-sevitam",
            "Swans and cranes",
            "Dvandva + Tatpurusha"
          ]
        },
        {
          "cells_hi": [
            "मन्दाकिनीवर्णनम्",
            "मन्दाकिन्याः वर्णनम्",
            "षष्ठी तत्पुरुष समास"
          ],
          "cells_en": [
            "Mandakinivarnanam",
            "Mandakinyah varnanam",
            "Shashthi Tatpurusha"
          ]
        }
      ]
    },
    "concept_md_hi": "### छन्द व क्रियापद ज्ञान\n- **अनुष्टुप् छन्द:** वाल्मीकि रामायण के अधिकांश श्लोक 8-8 अक्षरों वाले चार चरणों के **अनुष्टुप्** छन्द में निबद्ध हैं।\n- **पश्य (देखो)** = दृश् धातु लोट् लकार मध्यम पुरुष एकवचन (श्रीराम सीता से कहते हैं — *\"मन्दाकिनीं नदीं पश्य\"*!)।",
    "concept_md_en": "### Meter & Imperative Verb Note\n- *Anushtubh* has 8 syllables per quarter. *Pashya* (\"Behold!\") is Lot Lakara, 2nd person singular of *drish* addressed lovingly to Sita.",
    "exam_tip_hi": "याद रखें: **आदित्यम् + उपतिष्ठन्ते** — यहाँ \"उपतिष्ठन्ते\" (आत्मनेपद) का अर्थ **\"उपासना करते हैं\"** है!",
    "exam_tip_en": "Note: **Upatishthante** with Atmanepada ending here means \"worship / revere\" (*Adityam upatishthante*).",
    "glossary_terms": [
      {
        "term_hi": "अनुष्टुप् (अ-नु-ष्टु-प्)",
        "term_en": "Anushtubh",
        "pronunciation_hi": "अनुष्टुप्",
        "definition_hi": "प्रत्येक चरण में 8 वर्णों वाला प्रसिद्ध संस्कृत श्लोक-छन्द।",
        "definition_en": "Classical 8-syllable-per-quarter Sanskrit verse meter."
      },
      {
        "term_hi": "साम्प्रतम् (सा-म्प्र-तम्)",
        "term_en": "Sampratam",
        "pronunciation_hi": "साम्प्रतम्",
        "definition_hi": "इस समय / अभी (अव्यय)।",
        "definition_en": "Now / at this moment."
      }
    ],
    "quick_check": {
      "q_hi": "\"नृत्यतीव\" का संधि-विच्छेद और हिंदी अर्थ क्या है?",
      "q_en": "What is the Sandhi split and meaning of \"Nrityativa\"?",
      "answer_hi": "**नृत्यति + इव** (दीर्घ संधि) = **मानो नाच रहा है**।",
      "answer_en": "**Nrityati + iva** (Dirgha Sandhi) = **as if dancing**."
    }
  },
  {
    "id": "san10-sec4",
    "order": 4,
    "heading_hi": "4. बिहार बोर्ड 2-अंकीय व 5-अंकीय चित्रकूट वर्णन उत्तर-संरचना",
    "heading_en": "4. Exact BSEB 2-Mark & 5-Mark Nature Essay Answers",
    "analogy_hi": "यदि बोर्ड परीक्षा में आए — *\"मन्दाकिनी की शोभा का वर्णन करें\"* या *\"राम ने सीता को क्या-क्या दिखाया?\"* तो बस 4 दृश्य क्रम से लिख दें: (1) हंस-सारस व रंग-बिरंगे तट, (2) फूल-फल वृक्ष व कमल, (3) हिरणों का जलपान व तीर्थ, और (4) ऋषियों की सूर्य-पूजा व नाचता पर्वत!",
    "analogy_en": "Four clear scenic images — Swans & colourful banks, Flower/lotus trees, Deer herds, and Sun-worshiping sages — make an unbeatable 5-mark answer.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "मन्दाकिनीवर्णनम् के गारंटीड बोर्ड प्रश्न-उत्तर",
      "title_en": "Board Q&A Checkpoints for Chapter 10",
      "headers_hi": [
        "बोर्ड प्रश्न",
        "अनिवार्य उत्तर बिंदु"
      ],
      "headers_en": [
        "Board Question",
        "Key Answer Elements"
      ],
      "rows": [
        {
          "cells_hi": [
            "मन्दाकिनीवर्णनम् से हमें क्या संदेश मिलता है?",
            "प्रकृति की सुंदरता मन को शांत व शुद्ध करती है; कष्ट में भी प्रकृति के सान्निध्य में आनंद मिलता है।"
          ],
          "cells_en": [
            "Message of Mandakinivarnanam?",
            "Nature’s beauty calms the spirit even amid hardship; sacred rivers inspire reverence."
          ]
        },
        {
          "cells_hi": [
            "श्रीराम सीता को मन्दाकिनी दिखाते समय किन नामों से बुलाते हैं?",
            "सीते, विशालाक्षि, प्रिये, तनुमध्यमे, शोभने आदि।"
          ],
          "cells_en": [
            "Epithets used for Sita?",
            "Site, Vishalakshi, Priye, Tanumadhyame, Shobhane."
          ]
        }
      ]
    },
    "concept_md_hi": "### 2-अंकीय सटीक मॉडल उत्तर\n- **प्रश्न: मन्दाकिनी का जल कलुषित (गँदला) क्यों हो गया और वह कैसा लगता है?**\n  - **उत्तर:** चित्रकूट के जंगल में **हिरणों के झुण्ड (मृगयूथ)** द्वारा मन्दाकिनी का जल पीने के कारण अभी उसका जल कुछ मटमैला (कलुषित) हो गया है, किन्तु श्रीराम कहते हैं कि **वह मटमैला जल भी सुन्दर तीर्थों के समान अत्यंत रमणीय एवं मन में प्रेम जगाने वाला प्रतीत होता है।**",
    "concept_md_en": "### Key 2-Mark Point\n- Water slightly stirred (*kalushambhansi*) by drinking deer herds (*mrigayutha*) feels like sacred tirthas filling Rama’s heart with joy.",
    "exam_tip_hi": "कवि-ग्रन्थ सूत्र हमेशा पक्का रखें: **महर्षि वाल्मीकि → रामायण → अयोध्याकाण्ड (सर्ग 95) → चित्रकूट → मन्दाकिनी नदी**!",
    "exam_tip_en": "Always verify: **Valmiki -> Ramayana -> Ayodhyakanda Sarga 95 -> Chitrakuta -> Mandakini**.",
    "glossary_terms": [
      {
        "term_hi": "कलुषाम्भांसि",
        "term_en": "Kalushambhansi",
        "pronunciation_hi": "कलुषाम्भांसि",
        "definition_hi": "मटमैला/गँदला हुआ जल (हिरणों के पीने से)।",
        "definition_en": "Turbid/stirred waters."
      },
      {
        "term_hi": "रतिः (र-तिः)",
        "term_en": "Ratih",
        "pronunciation_hi": "रतिः",
        "definition_hi": "अनुराग / प्रेम / आनंद (रतिं सञ्जनयन्ति मे)।",
        "definition_en": "Deep delight / affection."
      }
    ],
    "quick_check": {
      "q_hi": "\"मन्दाकिनीवर्णनम्\" में वल्कल और जटा धारण करके नदी में कौन स्नान करते हैं?",
      "q_en": "Who bathes in the Mandakini river wearing bark garments and matted hair?",
      "answer_hi": "संशितव्रती **ऋषि-मुनि (मुनयः / ऋषयः)**।",
      "answer_en": "Ascetic **sages / Rishis (Munayah)**. "
    }
  }
]$json$::jsonb,
  $json${
  "important_formulas": [],
  "key_dates_or_facts": [
    {
      "tag": "ग्रन्थ व काण्ड",
      "fact_hi": "रचयिता: महर्षि वाल्मीकि | ग्रन्थ: रामायण (अयोध्याकाण्ड, सर्ग 95) | छन्द: अनुष्टुप्।",
      "fact_en": "Valmiki Ramayana, Ayodhyakanda Sarga 95, Anushtubh meter."
    },
    {
      "tag": "स्थल व पात्र",
      "fact_hi": "स्थान: चित्रकूट पर्वत (मन्दाकिनी तट) | वक्ता: श्रीराम | श्रोता: देवी सीता (विशालाक्षि)।",
      "fact_en": "Chitrakuta; Rama describing Mandakini to Sita."
    },
    {
      "tag": "नदी के विशेषण",
      "fact_hi": "विचित्रपुलिनां (रंग-बिरंगे तट), हंससारससेविताम्, कुसुमैरुपसम्पन्नाम्, राजराज (कुबेर) की नलिनी सरीखी।",
      "fact_en": "Colourful banks, swans, blossoms, comparable to Kubera’s lotus pond."
    },
    {
      "tag": "ऋषि-उपासना",
      "fact_hi": "जटाजिनधराः ऋषयः दोनों भुजाएँ उठाकर (ऊर्ध्वबाहवः) आदित्य (सूर्य) की उपासना करते हैं।",
      "fact_en": "Bark-clad sages with raised arms worship Aditya (Sun)."
    },
    {
      "tag": "अलङ्कार दृश्य",
      "fact_hi": "हवा से फूल झरते हुए चित्रकूट पर्वत मानो नृत्य कर रहा है (नृत्यतीव च पर्वतः)।",
      "fact_en": "Flowering mountain peaks seem to dance in the breeze."
    }
  ],
  "common_bseb_mistakes": [
    {
      "mistake_hi": "मन्दाकिनीवर्णनम् का काण्ड \"अरण्यकाण्ड\" या \"सुन्दरकाण्ड\" लिख देना।",
      "mistake_en": "Writing Aranyakanda or Sundarakanda instead of Ayodhyakanda.",
      "fix_hi": "चित्रकूट प्रसंग **अयोध्याकाण्ड (सर्ग 95)** में है!",
      "fix_en": "The Chitrakuta Mandakini episode is in **Ayodhyakanda (Sarga 95)**!"
    },
    {
      "mistake_hi": "ऋषियों द्वारा पूजित देव \"शिव\" या \"इन्द्र\" लिख देना।",
      "mistake_en": "Saying sages worship Shiva or Indra in this chapter.",
      "fix_hi": "श्लोक में स्पष्ट शब्द है: **\"आदित्यमुपतिष्ठन्ते\"** — अर्थात् **आदित्य (सूर्यदेव)** की उपासना करते हैं!",
      "fix_en": "The text explicitly says **Adityam upatishthante** -> the **Sun**!"
    }
  ],
  "high_yield_pyq_topics": [
    {
      "topic_hi": "मन्दाकिनी की प्राकृतिक शोभा व चित्रकूट प्रसंग (वाल्मीकि रामायण)",
      "topic_en": "Natural Beauty of Mandakini & Valmiki Citation",
      "years": [
        "2021",
        "2023",
        "2024"
      ],
      "expected_marks": 5
    },
    {
      "topic_hi": "मृगयूथ जलपान, सूर्य-उपासना व सीता के सम्बोधन",
      "topic_en": "Deer Herds, Sun Worship & Epithets for Sita",
      "years": [
        "2020",
        "2022",
        "2024"
      ],
      "expected_marks": 2
    }
  ]
}$json$::jsonb,
  $json${"hindi_reviewed":true,"english_reviewed":true,"visuals_count":4,"analogy_count":4,"bseb_pyq_mapped":true,"syllabus_year":"2026-27"}$json$::jsonb,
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
  'bseb-10-san-ch10',
  2,
  'छात्र अनुष्टुप् छन्द में मन्दाकिनीवर्णनम् के श्लोकों का सस्वर गान कर प्राकृतिक व आध्यात्मिक चित्रण का हिंदी भावार्थ लिख सकेंगे।',
  'Students will chant Anushtubh verses fluently, recognize nature metaphors, and write full-mark BSEB answers.',
  $json$[
  {
    "period_no": 1,
    "duration_mins": 40,
    "phase_hi": "अनुष्टुप् छन्द सस्वर पाठ व श्लोक 1–5 (तट, हंस, कुबेर सरोवर व हिरण)",
    "phase_en": "Anushtubh Chanting & Verses 1–5 (Swans, Trees & Deer)",
    "teacher_action_hi": "वाल्मीकि रामायण के अयोध्याकाण्ड (सर्ग 95) का परिचय देकर श्लोक 1 व 3 लय में गवाएँ। श्रीराम द्वारा सीता को \"विशालाक्षि, सीते, प्रिये\" कहकर दिखाए गए तट, पुष्प, हंस-सारस व मृगयूथ का सजीव चित्र बोर्ड पर उकेरें।",
    "teacher_action_en": "Introduce Ayodhyakanda Sarga 95, chant Verses 1 & 3, and sketch Mandakini’s banks, swans, and deer herds.",
    "student_check_hi": "पूछें: \"मन्दाकिनी नदी किस पर्वत के पास है और किसकी कमलिनी सरोवर जैसी है?\"",
    "student_check_en": "Check: Name the mountain (Chitrakuta) and deity’s lotus-lake comparison (Kubera)."
  },
  {
    "period_no": 2,
    "duration_mins": 40,
    "phase_hi": "ऋषियों की सूर्य-उपासना, नाचता पर्वत, संधि व 2M लेखन",
    "phase_en": "Sun-Worshiping Sages, Dancing Peaks & 2M Writing",
    "teacher_action_hi": "श्लोक 6–8 पढ़ाकर \"जटाजिनधराः\", \"ऊर्ध्वबाहवः आदित्यमुपतिष्ठन्ते\" और \"नृत्यतीव च पर्वतः\" का भावार्थ समझाएँ। अंत में \"मन्दाकिनी वर्णन\" पर 2M प्रश्न लिखवाएँ।",
    "teacher_action_en": "Teach Verses 6–8, highlight key vocatives and Sandhi (\"nrityativa\"), and guide 2-mark Hindi responses.",
    "student_check_hi": "कमज़ोर छात्रों से बोलवाएँ: \"ऋषयः कम् उपतिष्ठन्ते? आदित्यम् (सूर्यम्)।\"",
    "student_check_en": "Verify class recall: Who do the sages worship? Aditya (the Sun)!"
  }
]$json$::jsonb,
  $json$[
  {
    "heading_hi": "ब्लैकबोर्ड मन्दाकिनीवर्णनम् कुञ्जी",
    "heading_en": "Blackboard Chapter 10 Reference",
    "points_hi": [
      "रचयिता: महर्षि वाल्मीकि | काण्ड: अयोध्याकाण्ड (सर्ग 95) | छन्द: अनुष्टुप् | पर्वत: चित्रकूट",
      "सीता के सम्बोधन: विशालाक्षि, प्रिये, सीते, तनुमध्यमे, शोभने",
      "नदी दृश्य: विचित्रपुलिनाम् (सुंदर तट), हंस-सारस, राजराज (कुबेर) की नलिनी सरीखी, मृगयूथनिपीतानि",
      "ऋषि व पर्वत: जटाजिनधराः मुनयः ऊर्ध्वबाहु होकर आदित्य (सूर्य) पूजते हैं; हवा से नृत्यतीव पर्वतः!"
    ],
    "points_en": [
      "Valmiki | Ayodhyakanda Sarga 95 | Anushtubh | Chitrakuta",
      "Vocatives for Sita: Vishalakshi, Priye, Site, Shobhane",
      "Scenes: Swans, Kubera’s pond, deer herds, Aditya worship, dancing peaks"
    ]
  }
]$json$::jsonb,
  $json$[
  {
    "title_hi": "चित्र-निर्माण एवं श्लोक-मिलान (प्रकृति वर्णन)",
    "title_en": "Sketch & Match River Mandakini Features",
    "materials_hi": "श्यामपट्ट या छात्र कॉपी",
    "materials_en": "Chalkboard / notebooks",
    "steps_hi": "छात्र 1 मिनट में मन्दाकिनी नदी, दो पेड़, सूर्य, ऋषि और हिरण का सरल चित्र बनाकर नीचे उसका संस्कृत शब्द लिखें (जैसे: आदित्यः, मृगयूथः, पर्वतः, हंसः)।",
    "steps_en": "Students quickly sketch the scene and label elements using exact Sanskrit words from the poem."
  }
]$json$::jsonb,
  $json$[
  {
    "level": "FOUNDATION",
    "task_hi": "\"विचित्रपुलिनां रम्यां...\" श्लोक लिखकर उसका हिंदी अर्थ व सीता के 4 सम्बोधन लिखें।",
    "task_en": "Write Verse 1 with Hindi meaning and 4 vocatives used for Sita."
  },
  {
    "level": "BOARD",
    "task_hi": "मन्दाकिनीवर्णनम् में वर्णित प्रकृति-सौन्दर्य और मुनियों की दिनचर्या पर 2-अंकीय दो उत्तर लिखें।",
    "task_en": "Write 2-mark answers on Mandakini’s beauty and the sages’ worship."
  },
  {
    "level": "CHALLENGE",
    "task_hi": "\"मन्दाकिनीवर्णनम्\" पाठ के आधार पर चित्रकूट व मन्दाकिनी की शोभा पर 5-अंकीय निबंध लिखें।",
    "task_en": "Write a 5-mark essay describing Chitrakuta and Mandakini."
  }
]$json$::jsonb,
  $json$[
  {
    "misconception_hi": "छात्र \"राजराजस्य\" को राजा दशरथ समझ लेते हैं।",
    "misconception_en": "Students mistake \"Rajarajasya\" for King Dasharatha.",
    "correction_hi": "संस्कृत कोष के अनुसार **राजराजः** **कुबेर** की उपाधि है — कुबेर की कमलिनी सरोवर (नलिनी) से तुलना हुई है!",
    "correction_en": "Clarify: In Sanskrit literature, *Rajaraja* refers to **Kubera**, lord of wealth."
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
    '10000009-0002-4000-8000-000000000001', 'bseb-10-sil-san', 'bseb-10-san-ch10', 'कवि, काण्ड व छन्द', 'PRACTICE', 'FLASHCARD', 'FOUNDATION', 'BSEB 2023',
    'मन्दाकिनीवर्णनम् के रचयिता, ग्रन्थ का काण्ड, सर्ग और छन्द बताइए।',
    'State the poet, Ramayana Kanda, Sarga, and poetic meter of Mandakinivarnanam.',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "FLASHCARD",
  "front_hi": "मन्दाकिनीवर्णनम् किसकी रचना है, किस काण्ड व सर्ग से है तथा इसमें कौन-सा छन्द है?",
  "front_en": "Name the poet, Kanda, Sarga, and meter of Mandakinivarnanam.",
  "back_hi": "रचयिता: महर्षि वाल्मीकि · काण्ड: अयोध्याकाण्ड (सर्ग 95) · छन्द: अनुष्टुप् छन्द · स्थान: चित्रकूट।",
  "back_en": "Poet: Valmiki · Section: Ayodhyakanda (Sarga 95) · Meter: Anushtubh · Place: Chitrakuta.",
  "pronunciation_hi": "अ-यो-ध्या-का-ण्ड (स-र्ग 95) · अ-नु-ष्टु-प् छ-न्द",
  "mnemonic_hi": "वा-अ-95-अ: वाल्मीकि → अयोध्याकाण्ड → 95वाँ सर्ग → अनुष्टुप्!",
  "mnemonic_en": "Anchor: Valmiki -> Ayodhyakanda -> Sarga 95 -> Anushtubh!"
}$json$::jsonb,
    true
  ),
  (
    '10000009-0002-4000-8000-000000000002', 'bseb-10-sil-san', 'bseb-10-san-ch10', 'श्लोक शब्दावली', 'PRACTICE', 'FLASHCARD', 'FOUNDATION', NULL,
    'विचित्रपुलिना, मृगयूथ, जटाजिनधराः और आदित्यम् का अर्थ क्या है?',
    'Define Vichitrapulina, Mrigayutha, Jatajinadharah, and Adityam.',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "FLASHCARD",
  "front_hi": "विचित्रपुलिना · मृगयूथ · जटाजिनधराः · आदित्यम् — चारों संस्कृत शब्दों का अर्थ बताइए।",
  "front_en": "Give meanings of Vichitrapulina, Mrigayutha, Jatajinadharah, and Adityam.",
  "back_hi": "विचित्रपुलिना = रंग-बिरंगे तटों वाली · मृगयूथ = हिरणों का झुंड · जटाजिनधराः = जटा व मृगचर्म धारी · आदित्यम् = सूर्यदेव को।",
  "back_en": "Vichitrapulina = colourful banks · Mrigayutha = herd of deer · Jatajinadharah = wearing matted locks & deerskin · Adityam = the Sun.",
  "pronunciation_hi": "वि-चि-त्र-पु-लि-ना · मृ-ग-यू-थ · ज-टा-जि-न-ध-राः · आ-दि-त्य-म्",
  "mnemonic_hi": "पुलिन = नदी किनारा; अजिन = मृगचर्म; आदित्य = सूर्य!",
  "mnemonic_en": "Pulina = bank; Ajina = deerskin; Aditya = Sun!"
}$json$::jsonb,
    true
  ),
  (
    '10000009-0002-4000-8000-000000000003', 'bseb-10-sil-san', 'bseb-10-san-ch10', 'सम्बोधन व प्रतीक मिलान', 'PRACTICE', 'MATCH_PAIRS', 'FOUNDATION', 'BSEB 2024',
    'मन्दाकिनीवर्णनम् के पदों को उनके सटीक अर्थ से सुमेलित करें:',
    'Match each key word from Mandakinivarnanam with its exact meaning:',
    NULL, NULL,
    'विशालाक्षि, राजराज, ऊर्ध्वबाहवः और नृत्यतीव पर्वतः देखें।', 'Match Sita’s epithet, Kubera, raised arms, and the dancing peak.',
    'विशालाक्षि = सीता, राजराज = कुबेर, ऊर्ध्वबाहवः = हाथ उठाए ऋषि, नृत्यतीव पर्वतः = नाचता-सा पर्वत।', 'All 4 match Valmiki’s imagery in Chapter 10.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "MATCH_PAIRS",
  "instruction_hi": "सही जोड़े मिलाएँ",
  "instruction_en": "Match phrases of Mandakinivarnanam",
  "pairs": [
    {
      "id": "s10-m1",
      "left_hi": "विशालाक्षि / शोभने",
      "left_en": "Vishalakshi / Shobhane",
      "right_hi": "श्रीराम द्वारा सीता जी के लिए सम्बोधन",
      "right_en": "Affectionate vocatives for Sita"
    },
    {
      "id": "s10-m2",
      "left_hi": "राजराजस्य नलिनी",
      "left_en": "Rajarajasya nalini",
      "right_hi": "कुबेर की कमलिनी सरोवर",
      "right_en": "Lord Kubera’s lotus pond"
    },
    {
      "id": "s10-m3",
      "left_hi": "ऊर्ध्वबाहवः मुनयः",
      "left_en": "Urdhvabahavah munayah",
      "right_hi": "भुजा उठाकर सूर्य की उपासना करते ऋषि",
      "right_en": "Sages worshiping Sun with raised arms"
    },
    {
      "id": "s10-m4",
      "left_hi": "नृत्यतीव च पर्वतः",
      "left_en": "Nrityativa cha parvatah",
      "right_hi": "हवा से झूमता पर्वत मानो नाच रहा हो",
      "right_en": "Wind-tossed mountain seeming to dance"
    }
  ]
}$json$::jsonb,
    true
  ),
  (
    '10000009-0002-4000-8000-000000000004', 'bseb-10-sil-san', 'bseb-10-san-ch10', 'श्लोक निर्माण 1', 'PRACTICE', 'SENTENCE_BUILDER', 'FOUNDATION', 'BSEB 2023',
    'श्लोकांश क्रम से सजाएँ: "सुन्दर, हंस-सारस से सेवित मन्दाकिनी नदी को देखो।"',
    'Assemble Verse 1’s core instruction: "Behold the charming Mandakini river served by swans and cranes."',
    NULL, NULL,
    'पहले दोनों विशेषण ("रम्यां हंससारससेविताम्"), फिर क्रिया व कर्म ("पश्य मन्दाकिनीं नदीम्") रखें।', 'Order: "रम्यां हंससारससेविताम् पश्य मन्दाकिनीं नदीम्".',
    'सही क्रम: "रम्यां हंससारससेविताम् पश्य मन्दाकिनीं नदीम्"।', 'Verse 1 line: "रम्यां हंससारससेविताम् पश्य मन्दाकिनीं नदीम्".',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SENTENCE_BUILDER",
  "prompt_hi": "रमणीय और हंस-सारस से सेवित मन्दाकिनी नदी को देखो।",
  "prompt_en": "Build the iconic invitation from Verse 1",
  "grammar_formula": "विशेषण (रम्याम्) + हंससारससेविताम् + लोट् (पश्य) + कर्म (मन्दाकिनीं नदीम्)",
  "tokens": [
    "रम्यां",
    "हंससारससेविताम्",
    "पश्य",
    "मन्दाकिनीं",
    "नदीम्"
  ],
  "distractors": [
    "पर्वतम्",
    "तिष्ठति"
  ],
  "correct_sentence": "रम्यां हंससारससेविताम् पश्य मन्दाकिनीं नदीम्",
  "pronunciation_hi": "र-म्यां हं-स-सा-र-स-से-वि-ता-म् प-श्य म-न्दा-कि-नीं न-दी-म्"
}$json$::jsonb,
    true
  ),
  (
    '10000009-0002-4000-8000-000000000005', 'bseb-10-sil-san', 'bseb-10-san-ch10', 'श्लोक निर्माण 2', 'PRACTICE', 'SENTENCE_BUILDER', 'BOARD', NULL,
    'सही पंक्ति बनाएँ: "विशालाक्षि! ये मुनि नियम से सूर्य की उपासना करते हैं।"',
    'Arrange the Sanskrit line on sages worshiping the Sun:',
    NULL, NULL,
    '"एते विशालाक्षि मुनयः नियमात् आदित्यम् उपतिष्ठन्ते"।', 'Combine "एते" -> "विशालाक्षि" -> "मुनयः" -> "नियमात्" -> "आदित्यम्" -> "उपतिष्ठन्ते".',
    'सही क्रम: "एते विशालाक्षि मुनयः नियमात् आदित्यम् उपतिष्ठन्ते"।', 'Exact line: "एते विशालाक्षि मुनयः नियमात् आदित्यम् उपतिष्ठन्ते".',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SENTENCE_BUILDER",
  "prompt_hi": "हे विशालाक्षि! ये मुनि नियमपूर्वक सूर्य (आदित्य) की उपासना कर रहे हैं।",
  "prompt_en": "Assemble the Sanskrit sentence praising the Sun-worshiping sages",
  "grammar_formula": "सर्वनाम (एते) + सम्बोधन (विशालाक्षि) + कर्ता (मुनयः) + पञ्चमी + कर्म + क्रिया",
  "tokens": [
    "एते",
    "विशालाक्षि",
    "मुनयः",
    "नियमात्",
    "आदित्यम्",
    "उपतिष्ठन्ते"
  ],
  "distractors": [
    "चन्द्रम्",
    "पठन्ति"
  ],
  "correct_sentence": "एते विशालाक्षि मुनयः नियमात् आदित्यम् उपतिष्ठन्ते",
  "pronunciation_hi": "ए-ते वि-शा-ला-क्षि मु-न-यः नि-य-मा-त् आ-दि-त्य-म् उ-प-ति-ष्ठ-न्ते"
}$json$::jsonb,
    true
  ),
  (
    '10000009-0002-4000-8000-000000000006', 'bseb-10-sil-san', 'bseb-10-san-ch10', 'काव्य-सौन्दर्य प्रयोगशाला', 'PRACTICE', 'SCENARIO_LAB', 'BOARD', 'BSEB 2024',
    'वाल्मीकि के कथन "नृत्यतीव च पर्वतः" (पर्वत मानो नाच रहा है) के पीछे सही काव्य-भाव पहचानें:',
    'What poetic imagery explains Valmiki’s line "Nrityativa cha parvatah" (the mountain seems to dance)?',
    NULL, NULL,
    'तेज हवा (मारुतेन), पर्वत-शिखर के फूलों से लदे पेड़ और नदी में झरते पत्ते/फूल देखें।', 'Think of wind-tossed flowering treetops dropping blossoms onto the river.',
    'पवन के झोंकों से पर्वत-शिखर के वृक्ष हिलकर फूल-पत्ते गिराते हैं, जिससे ऐसा लगता है मानो चित्रकूट पर्वत स्वयं नृत्य कर रहा हो।', 'Wind shaking blossoms down from high mountain trees makes the peak look as though it is dancing.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SCENARIO_LAB",
  "variant": "PICTURE_GRAMMAR",
  "scene_title_hi": "काव्य-दृष्टि जाँच: \"नृत्यतीव च पर्वतः\" क्यों कहा गया?",
  "scene_title_en": "Poetic Imagery Check: Why \"The Mountain Seems to Dance\"?",
  "prompt_hi": "मन्दाकिनीवर्णनम् श्लोक के अनुसार पर्वत नृत्य करता-सा क्यों प्रतीत होता है?",
  "prompt_en": "Pick the exact poetic reason given by Valmiki:",
  "scene_diagram": null,
  "choices": [
    {
      "id": "c1",
      "icon": "FileText",
      "label_hi": "भूकम्प आने के कारण पर्वत की चट्टानें खिसक रही हैं।",
      "label_en": "An earthquake shakes the rocks."
    },
    {
      "id": "c2",
      "icon": "Sparkles",
      "label_hi": "वायु से हिलाए जाते वृक्षों के शिखर फूल-पत्ते मन्दाकिनी में गिरा रहे हैं, जिससे पर्वत मानो नाच रहा है।",
      "label_en": "Breeze sways blossoming treetops dropping flowers and leaves like a dancing mountain."
    },
    {
      "id": "c3",
      "icon": "PenTool",
      "label_hi": "वन के हिरण पर्वत की चोटी पर इकट्ठे होकर नाच कर रहे हैं।",
      "label_en": "Deer herds dance atop the mountain peak."
    },
    {
      "id": "c4",
      "icon": "Search",
      "label_hi": "बादलों के गरजने से चट्टानें अंधेरे में छिप गई हैं।",
      "label_en": "Dark clouds hide the peaks completely."
    }
  ],
  "correct_choice_id": "c2"
}$json$::jsonb,
    true
  ),
  (
    '10000009-0002-4000-8000-000000000007', 'bseb-10-sil-san', 'bseb-10-san-ch10', 'कवि व ग्रन्थ MCQ', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB 2023',
    'मन्दाकिनीवर्णनम् पाठ रामायण के किस काण्ड से संकलित है?',
    'From which Kanda of Valmiki Ramayana is "Mandakinivarnanam" compiled?',
    $json$[{"key":"A","text_hi":"अयोध्याकाण्ड","text_en":"Ayodhyakanda"},{"key":"B","text_hi":"बालकाण्ड","text_en":"Balakanda"},{"key":"C","text_hi":"सुन्दरकाण्ड","text_en":"Sundarakanda"},{"key":"D","text_hi":"लंकाकाण्ड","text_en":"Lankakanda"}]$json$::jsonb, 'A',
    'जहाँ श्रीराम वनवास प्रस्थान कर चित्रकूट पहुँचते हैं (सर्ग 95)।', 'The Kanda covering Rama’s journey to Chitrakuta (Sarga 95).',
    'मन्दाकिनीवर्णनम् वाल्मीकि रामायण के **अयोध्याकाण्ड** के 95वें सर्ग से लिया गया है।', 'Mandakinivarnanam belongs to Ayodhyakanda (Sarga 95).',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000009-0002-4000-8000-000000000008', 'bseb-10-sil-san', 'bseb-10-san-ch10', 'पर्वत स्थान MCQ', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB 2022',
    'वनवास प्रसंग में राम-सीता-लक्ष्मण किस पर्वत के निकट बहती मन्दाकिनी नदी के तट पर थे?',
    'Near which mountain were Rama, Sita, and Lakshmana viewing River Mandakini?',
    $json$[{"key":"A","text_hi":"हिमालय","text_en":"Himalaya"},{"key":"B","text_hi":"विन्ध्याचल","text_en":"Vindhyachala"},{"key":"C","text_hi":"चित्रकूट","text_en":"Chitrakuta"},{"key":"D","text_hi":"किष्किन्धा","text_en":"Kishkindha"}]$json$::jsonb, 'C',
    'अयोध्याकाण्ड का प्रसिद्ध तपोवन पर्वत।', 'Chitrakuta hill in Ayodhyakanda.',
    'श्रीराम ने **चित्रकूट** पर्वत के पास बहती मन्दाकिनी नदी की शोभा सीता को दिखाई थी।', 'They stayed at Chitrakuta overlooking River Mandakini.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000009-0002-4000-8000-000000000009', 'bseb-10-sil-san', 'bseb-10-san-ch10', 'सूर्य-उपासना MCQ', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2024',
    'मन्दाकिनी नदी में मुनिगण अपनी दोनों भुजाएँ उठाकर किसकी उपासना करते हैं?',
    'Whom do the Rishis worship with uplifted arms in Mandakini?',
    $json$[{"key":"A","text_hi":"इन्द्र की","text_en":"Indra"},{"key":"B","text_hi":"सूर्य (आदित्य) की","text_en":"The Sun (Aditya)"},{"key":"C","text_hi":"चन्द्रमा की","text_en":"The Moon"},{"key":"D","text_hi":"पवन की","text_en":"Wind"}]$json$::jsonb, 'B',
    '"आदित्यमुपतिष्ठन्ते नियमादूर्ध्वबाहवः"।', 'Translate "Adityam".',
    'संशितव्रती मुनिगण दोनों भुजाएँ ऊपर उठाकर **आदित्य (सूर्यदेव)** की उपासना करते हैं।', 'Sages worship Aditya (the Sun).',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000009-0002-4000-8000-000000000010', 'bseb-10-sil-san', 'bseb-10-san-ch10', 'पक्षी व तट MCQ', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2021',
    'मन्दाकिनी नदी के सुन्दर तट किन पक्षियों से सेवित हैं?',
    'Which birds frequent the banks of River Mandakini in Verse 1?',
    $json$[{"key":"A","text_hi":"कौआ और कोयल","text_en":"Crows and cuckoos"},{"key":"B","text_hi":"गिद्ध और चील","text_en":"Vultures and kites"},{"key":"C","text_hi":"मोर और तोता","text_en":"Peacocks and parrots"},{"key":"D","text_hi":"हंस और सारस","text_en":"Swans and cranes (Hansa-sarasa)"}]$json$::jsonb, 'D',
    '"हंससारससेविताम्" विशेषण पढ़ें।', 'Look at the compound "Hansa-sarasa-sevitam".',
    'प्रथम श्लोक के अनुसार मन्दाकिनी **हंस और सारस** पक्षियों से सेवित है।', 'Swans (*Hansa*) and cranes (*Sarasa*) grace the riverbanks.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000009-0002-4000-8000-000000000011', 'bseb-10-sil-san', 'bseb-10-san-ch10', 'हिरण व जल MCQ', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2023',
    'मन्दाकिनी के तट पर किसके झुण्ड द्वारा जल पीने से कलुषित जल भी रमणीय तीर्थ लगता है?',
    'Whose drinking makes the stirred Mandakini waters look like delightful holy tirthas?',
    $json$[{"key":"A","text_hi":"सिंहों के झुण्ड द्वारा","text_en":"Pride of lions"},{"key":"B","text_hi":"हिरणों के झुण्ड (मृगयूथ) द्वारा","text_en":"Herds of deer (Mrigayutha)"},{"key":"C","text_hi":"हाथियों के झुण्ड द्वारा","text_en":"Herds of elephants"},{"key":"D","text_hi":"घोड़ों के झुण्ड द्वारा","text_en":"Herds of horses"}]$json$::jsonb, 'B',
    '"मृगयूथनिपीतानि कलुषाम्भांसि साम्प्रतम्..."।', 'Translate "Mriga-yutha".',
    'हिरणों के झुण्ड (**मृगयूथ**) द्वारा जल पीने से मटमैला जल भी पावन तीर्थ जैसा प्रतीत होता है।', 'Deer herds (*Mrigayutha*) muddle the river edge as they drink.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000009-0002-4000-8000-000000000012', 'bseb-10-sil-san', 'bseb-10-san-ch10', 'संधि व छन्द MCQ', 'PRACTICE', 'MCQ', 'TOPPER', 'BSEB 2024',
    '"नृत्यतीव" पद का शुद्ध संधि-विच्छेद कौन-सा है?',
    'Choose the exact Sandhi split of "Nrityativa":',
    $json$[{"key":"A","text_hi":"नृत्य + तीव","text_en":"Nritya + tiva"},{"key":"B","text_hi":"नृत्यत् + इव","text_en":"Nrityat + iva"},{"key":"C","text_hi":"नृत्यति + एव","text_en":"Nrityati + eva"},{"key":"D","text_hi":"नृत्यति + इव","text_en":"Nrityati + iva"}]$json$::jsonb, 'D',
    'क्रियापद "नृत्यति" (इ) + उपमा अव्यय "इव" (इ) = दीर्घ "ई"।', 'Dirgha Sandhi of इ + इ = ई.',
    'नृत्यति + इव = नृत्यतीव (अकः सवर्णे दीर्घः सूत्र से दीर्घ स्वर संधि)।', 'Nrityati + iva combines by Dirgha Sandhi into Nrityativa.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000009-0002-4000-8000-000000000013', 'bseb-10-sil-san', 'bseb-10-san-ch10', 'Exam Pool: श्रोता व सम्बोधन', 'EXAM_ONLY', 'MCQ', 'BOARD', 'BSEB 2022',
    'मन्दाकिनीवर्णनम् में श्रीराम ने "विशालाक्षि" कहकर किसे सम्बोधित किया है?',
    'Whom does Shri Rama address as "Vishalakshi" (large-eyed one)?',
    $json$[{"key":"A","text_hi":"कौशल्या को","text_en":"Kaushalya"},{"key":"B","text_hi":"शबरी को","text_en":"Shabari"},{"key":"C","text_hi":"सीता को","text_en":"Sita"},{"key":"D","text_hi":"कैकेयी को","text_en":"Kaikeyi"}]$json$::jsonb, 'C',
    'वनवास में श्रीराम के साथ मन्दाकिनी दर्शन कर रही उनकी अर्द्धाङ्गिनी।', 'Rama’s wife accompanying him at Chitrakuta.',
    'श्रीराम ने अपनी पत्नी **सीता** को विशालाक्षि, शोभने, प्रिये आदि नामों से सम्बोधित किया है।', 'Shri Rama lovingly calls Sita "Vishalakshi".',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000009-0002-4000-8000-000000000014', 'bseb-10-sil-san', 'bseb-10-san-ch10', 'Exam Pool: कुबेर उपमा', 'EXAM_ONLY', 'MCQ', 'TOPPER', 'BSEB 2024',
    'श्लोक 2 में मन्दाकिनी नदी को "राजराजस्य नलिनीमिव" कहा गया है — यहाँ "राजराजः" किसका बोधक है?',
    'Who is signified by "Rajarajasya" in the comparison "Rajarajasya nalinimiva"?',
    $json$[{"key":"A","text_hi":"कुबेर का","text_en":"Kubera (Lord of wealth)"},{"key":"B","text_hi":"दशरथ का","text_en":"Dasharatha"},{"key":"C","text_hi":"जनक का","text_en":"Janaka"},{"key":"D","text_hi":"रावण का","text_en":"Ravana"}]$json$::jsonb, 'A',
    'धनपति यक्षराज जिनकी अलकापुरी में कमलिनी सरोवर प्रसिद्ध हैं।', 'Lord of wealth in Sanskrit lexicon.',
    'मन्दाकिनी की शोभा धनपति **कुबेर (राजराज)** की कमलिनी सरोवर (नलिनी) के समान बताई गई है।', 'Rajaraja refers to Kubera, lord of Alakapuri’s lotus lakes.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000009-0002-4000-8000-000000000015', 'bseb-10-sil-san', 'bseb-10-san-ch10', 'लघु उत्तरीय (2 अंक)', 'PRACTICE', 'SHORT_2M', 'BOARD', 'BSEB 2024',
    'मन्दाकिनी नदी में मुनि लोग किस वेशभूषा में क्या कर रहे हैं? (हिंदी में लिखें)',
    'In what attire and what activity are the sages seen in River Mandakini?',
    NULL, NULL,
    'जटा-मृगचर्म व वल्कल वस्त्र तथा दोनों भुजाएँ उठाकर सूर्य (आदित्य) की उपासना लिखें।', 'Mention bark/deerskin, matted hair, bathing, and Sun-worship with raised arms.',
    NULL, NULL,
    'मन्दाकिनी नदी के तट पर संशितव्रती मुनिगण **जटा, मृगचर्म और वल्कल वस्त्र** धारण करके निश्चित समय पर स्नान कर रहे हैं। वे नियमपूर्वक **दोनों भुजाएँ ऊपर उठाकर (ऊर्ध्वबाहु) भगवान आदित्य (सूर्य) की उपासना** कर रहे हैं।', 'Sages adhering to strict vows wear **matted locks, deerskin, and bark garments**, bathe regularly in the Mandakini, and stand with **both arms raised upward worshipping Aditya (the Sun)**.',
    $json$[{"cue_hi":"वेशभूषा: जटाजिनधराः वल्कल वस्त्र","cue_en":"Bark & deerskin attire"},{"cue_hi":"कर्म: स्नान व ऊर्ध्वबाहु आदित्य-उपासना","cue_en":"Sun worship with uplifted arms"}]$json$::jsonb,
    $json$[{"step_no":1,"marks":1,"criterion_hi":"जटा, मृगचर्म व वल्कल वस्त्र धारण का उल्लेख","criterion_en":"States sages’ bark & deerskin attire"},{"step_no":2,"marks":1,"criterion_hi":"ऊर्ध्वबाहु होकर सूर्य (आदित्य) उपासना लिखने पर","criterion_en":"Mentions Sun worship with raised arms"}]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000009-0002-4000-8000-000000000016', 'bseb-10-sil-san', 'bseb-10-san-ch10', 'दीर्घ / निबन्धात्मक (5 अंक)', 'PRACTICE', 'LONG_5M', 'TOPPER', 'BSEB 2023',
    'वाल्मीकि रामायण के "मन्दाकिनीवर्णनम्" पाठ के आधार पर मन्दाकिनी की प्राकृतिक एवं आध्यात्मिक शोभा का वर्णन करें।',
    'Describe the natural scenery and spiritual charm of River Mandakini based on Valmiki’s Mandakinivarnanam.',
    NULL, NULL,
    'स्रोत (अयोध्याकाण्ड 95), रंग-बिरंगे तट-हंस-पुष्प, कुबेर नलिनी, हिरणों का जल, मुनि-सूर्यपूजा व नृत्यतीव पर्वत लिखें।', 'Include source, banks/swans, trees, deer herds, Sun-worshiping sages, and dancing peak.',
    NULL, NULL,
    'महर्षि वाल्मीकि रचित रामायण के **अयोध्याकाण्ड (सर्ग 95)** में चित्रकूट पहुँचे श्रीराम देवी सीता को मन्दाकिनी नदी की अलौकिक शोभा दिखाते हैं:

1. **तट व पक्षी सौन्दर्य:** मन्दाकिनी रंग-बिरंगे रेतीले तटों वाली, हंस और सारस पक्षियों से सेवित तथा भाँति-भाँति के पुष्पों से सुशोभित है।
2. **वनस्पति व कुबेर-उपमा:** दोनों किनारों पर फूल-फलों के वृक्ष लदे हैं जिससे वह कुबेर (राजराज) की कमलिनी सरोवर जैसी दिखती है।
3. **मृगयूथ व तीर्थ:** हिरणों के झुण्ड द्वारा जल पीने से मटमैला हुआ जल भी श्रीराम के मन में तीर्थों जैसा आनंद जगाता है।
4. **आध्यात्मिक वातावरण व नृत्य-पर्वत:** जटा-वल्कलधारी मुनि दोनों भुजाएँ उठाकर सूर्यदेव की उपासना करते हैं तथा हवा से झूमते पुष्पित शिखरों के कारण पर्वत मानो नृत्य करता प्रतीत होता है — जो अयोध्या के राजसुख से भी श्रेष्ठ प्रतीत होता है।', 'In Valmiki Ramayana (*Ayodhyakanda*, Sarga 95), Shri Rama shows Sita the serene majesty of River Mandakini at Chitrakuta:

1. **Banks & Birds:** Colourful sandy shores graced by swans, cranes, and abundant blooms.
2. **Forest Splendour:** Fruit-and-flower trees turn the stream into a rival of Kubera’s lotus lake.
3. **Living Harmony:** Even waters stirred by drinking deer herds feel like holy tirthas.
4. **Spiritual Glow:** Bark-clad sages worship Aditya with uplifted arms while wind-swept peaks seem to dance — making this forest stay sweeter than palace life in Ayodhya.',
    $json$[{"cue_hi":"वाल्मीकि · अयोध्याकाण्ड (सर्ग 95) · अनुष्टुप्","cue_en":"Source & Anushtubh meter"},{"cue_hi":"रंग-बिरंगे तट, हंस-सारस, कुबेर नलिनी","cue_en":"Banks, birds & Kubera simile"},{"cue_hi":"हिरणों का जलपान व पावन तीर्थ भाव","cue_en":"Deer herds & holy vibe"},{"cue_hi":"ऋषि सूर्य-उपासना व नृत्यतीव पर्वतः","cue_en":"Sages & dancing peaks"}]$json$::jsonb,
    $json$[{"step_no":1,"marks":1,"criterion_hi":"वाल्मीकि, अयोध्याकाण्ड व चित्रकूट सन्दर्भ","criterion_en":"Source & Chitrakuta setting"},{"step_no":2,"marks":1.5,"criterion_hi":"हंस-सारस, पुष्पित वृक्ष व कुबेर कमलिनी वर्णन","criterion_en":"Birds, blooms & Kubera simile"},{"step_no":3,"marks":1.5,"criterion_hi":"हिरणों के जलपान व मुनियों की सूर्य-उपासना","criterion_en":"Deer herds & sage Sun-worship"},{"step_no":4,"marks":1,"criterion_hi":"नाचते पर्वत का अलङ्कार व निष्कर्ष","criterion_en":"Dancing peak & final impression"}]$json$::jsonb,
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
-- CHAPTER 11: BSEB-10-SAN-CH11 — Vyaghrapathikakatha (The Old Tiger & The Greedy Traveller — Hitopadesha)
-- #############################################################################

INSERT INTO public.chapter_notes (
  chapter_id, mindmap_json, sections_json, board_capsule_json, quality_checks_json, status, version
) VALUES (
  'bseb-10-san-ch11',
  $json${
  "title_hi": "30-सेकंड माइंडमैप: व्याघ्रपथिककथा (हितोपदेश)",
  "title_en": "30-Second Mindmap: The Tiger & The Traveller",
  "read_time_seconds": 30,
  "central_node": {
    "id": "san11-root",
    "label_hi": "व्याघ्रपथिककथा",
    "label_en": "Tiger & Greedy Traveller",
    "subtitle_hi": "पीयूषम्-2, पाठ 11 · लेखक: नारायण पण्डित (हितोपदेश, मित्रलाभ)",
    "subtitle_en": "Piyusham-2, Ch 11 · Narayana Pandita (Hitopadesha)"
  },
  "branches": [
    {
      "id": "san11-b1",
      "label_hi": "1. लेखक, ग्रन्थ एवं बाघ की चाल",
      "label_en": "1. Author, Source & The Bait",
      "color": "#1E3A8A",
      "children": [
        {
          "id": "san11-b1a",
          "label_hi": "रचयिता: नारायण पण्डित | ग्रन्थ: हितोपदेश (मित्रलाभ खण्ड से)",
          "label_en": "Author: Narayana Pandita | Source: Hitopadesha (Mitralabha)"
        },
        {
          "id": "san11-b1b",
          "label_hi": "बूढ़ा बाघ (गलितनखदन्तः) स्नान कर हाथ में कुश व सोने का कङ्गन (सुवर्णकङ्कण) लिए सरस्तट पर बैठा था",
          "label_en": "Old toothless tiger bathed and held Kusha grass + golden bangle by a pond"
        }
      ]
    },
    {
      "id": "san11-b2",
      "label_hi": "2. बाघ के छलपूर्ण धर्म-श्लोक",
      "label_en": "2. Tiger’s Deceptive Piety",
      "color": "#059669",
      "children": [
        {
          "id": "san11-b2a",
          "label_hi": "जवानी में बहुत गायों-मनुष्यों को मारा; अब एक धार्मिक (पुत्र-पत्नीहीन) की सलाह से दान कर रहा हूँ!",
          "label_en": "Claimed youthful sins led to losing wife & sons, now seeking merit via charity"
        },
        {
          "id": "san11-b2b",
          "label_hi": "\"दरिद्रान् भर कौन्तेय...\" (दवा की ज़रूरत रोगी को, दान की ज़रूरत दरिद्र को)",
          "label_en": "Quoted scriptures: \"Support the poor like medicine is meant for the sick\""
        }
      ]
    },
    {
      "id": "san11-b3",
      "label_hi": "3. लोभी पथिक का पतन (महापङ्क)",
      "label_en": "3. Greed Leads Into Deep Mud",
      "color": "#D97706",
      "children": [
        {
          "id": "san11-b3a",
          "label_hi": "सोने के कङ्गन के लोभ में पथिक सरोवर में स्नान करने उतरा और गहरे कीचड़ (महापङ्के) में फँस गया",
          "label_en": "Blinded by greed, traveller stepped in to bathe and sank into deep mud"
        },
        {
          "id": "san11-b3b",
          "label_hi": "बाघ धीरे से पास आकर: \"अहह! महापङ्के पतितोऽसि!\" कहकर पकड़कर खा गया",
          "label_en": "Tiger pretended to help (\"Oh, you fell in mud!\") then seized and devoured him"
        }
      ]
    },
    {
      "id": "san11-b4",
      "label_hi": "4. अमर नीति-सूक्तियाँ",
      "label_en": "4. Timeless Moral Sayings",
      "color": "#7C3AED",
      "children": [
        {
          "id": "san11-b4a",
          "label_hi": "\"ज्ञानं भारः क्रियां विना\" (आचरण बिना ज्ञान भार है जैसे हाथी का स्नान — हस्तिस्नानमिव)",
          "label_en": "\"Knowledge without practice is a burden\" (like an elephant bathing and dusting itself)"
        },
        {
          "id": "san11-b4b",
          "label_hi": "\"कङ्कणस्य तु लोभेन मग्नः पङ्के सुदुस्तरे\" — लोभ का फल विनाश!",
          "label_en": "\"Through greed for a bangle, sunk in impassable mud\" — greed destroys!"
        }
      ]
    }
  ]
}$json$::jsonb,
  $json$[
  {
    "id": "san11-sec1",
    "order": 1,
    "heading_hi": "1. तालाब किनारे कुश व स्वर्ण-कङ्गन का जाल एवं लोभी पथिक का संदेह",
    "heading_en": "1. The Old Tiger’s Golden Bait & The Traveller’s Initial Doubt",
    "analogy_hi": "आज भी कोई अनजान ठग फोन या रास्ते में कहे — *\"भाई! मुफ़्त में सोने का सिक्का या लॉटरी ले लो!\"* तो पहले मन में शक होता है कि कहीं कोई धोखा तो नहीं! नारायण पण्डित के **हितोपदेश** की इस कहानी में भी राहगीर ने पहले शक किया — *\"हिसंक बाघ पर विश्वास कैसे करूँ?\"* पर **लालच** ने उसकी बुद्धि पर पर्दा डाल दिया!",
    "analogy_en": "Just as \"free gold\" scams hook people today despite obvious red flags, **Narayana Pandita** shows how greed silences common sense: the traveller first distrusted the predatory tiger, yet stepped straight into the swamp for a golden bangle!",
    "visual_diagram": {
      "type": "FLOWCHART",
      "title_hi": "व्याघ्रपथिककथा का घटना-चक्र: लोभ से विनाश तक",
      "title_en": "Cause & Effect Flow: From Bait to Doom",
      "direction": "TB",
      "steps": [
        {
          "id": "vp-1",
          "label_hi": "1. बूढ़े बाघ का जाल",
          "label_en": "1. Old Tiger’s Disguise",
          "detail_hi": "स्नातक, गलितनखदन्त बाघ हाथ में कुश और सुवर्णकङ्कण लेकर पुकारता है — \"इदं सुवर्णकङ्कणं गृह्यताम्!\"",
          "detail_en": "Toothless tiger with Kusha grass offers a free golden bangle by a pond.",
          "accent": "amber"
        },
        {
          "id": "vp-2",
          "label_hi": "2. पथिक का तर्क व अनिष्ट श्लोक",
          "label_en": "2. Traveller’s Doubt",
          "detail_hi": "अनिष्टादिष्टलाभेऽपि न गतिर्जायते शुभा (विष मिलाकर अमृत पीने जैसी अशुभ प्राप्ति)!",
          "detail_en": "Initially doubts: profit from an untrustworthy source is like poisoned nectar.",
          "accent": "slate"
        },
        {
          "id": "vp-3",
          "label_hi": "3. बाघ का धार्मिक ढोंग",
          "label_en": "3. Pious Scriptural Illusion",
          "detail_hi": "बाघ धर्मशास्त्र सुनाता है: \"मैं बूढ़ा हूँ, एक धार्मिक के उपदेश से दान कर पुण्य कमा रहा हूँ।\"",
          "detail_en": "Tiger cites charity rules (\"support the poor\") to look reformed & harmless.",
          "accent": "indigo"
        },
        {
          "id": "vp-4",
          "label_hi": "4. महापङ्क में पतन व वध",
          "label_en": "4. Mud Trap & Destruction",
          "detail_hi": "लोभ से स्नान करने उतरते ही पथिक कीचड़ में फँस गया और बाघ ने उसे खा लिया!",
          "detail_en": "Stepped into deep mud while reaching for the gold and was devoured.",
          "accent": "emerald"
        }
      ],
      "edges": [
        {
          "from": "vp-1",
          "to": "vp-2",
          "label_hi": "लोभ जागा",
          "label_en": "Temptation"
        },
        {
          "from": "vp-2",
          "to": "vp-3",
          "label_hi": "विश्वास दिलाया",
          "label_en": "Deception"
        },
        {
          "from": "vp-3",
          "to": "vp-4",
          "label_hi": "विनाश",
          "label_en": "Doom"
        }
      ]
    },
    "concept_md_hi": "### कथा के दो अद्भुत नीति-श्लोक (पदच्छेद व भावार्थ)\n- **श्लोक 1 (अशुभ स्रोत से लाभ भी अनर्थकारी):**\n> **अनिष्टादिष्टलाभेऽपि न गतिर्जायते शुभा।**\n> **यत्रास्ते विषसंसर्गोऽमृतं तदपि मृत्यवे।।**\n- **पदच्छेद:** **अनिष्टात् + इष्ट-लाभे + अपि** न गतिः जायते शुभा। **यत्र + आस्ते** **विष-संसर्गः + अमृतम्** **तत् + अपि** मृत्यवे।\n- **भावार्थ:** बुरे (हिंसक) स्रोत से यदि मनचाही चीज़ (सोना) मिले भी, तो भी शुभ परिणाम नहीं होता; जैसे **यदि अमृत में भी ज़हर (विष) मिल जाए, तो वह मृत्यु का कारण बन जाता है।** (यह श्लोक पथिक ने स्वयं सोचा था — फिर भी लोभ से मारा गया!)\n\n- **श्लोक 2 (बाघ की मीठी दलील):**\n> **दरिद्रान् भर कौन्तेय मा प्रयच्छेश्वरे धनम्।**\n> **व्याधितस्यौषधं पथ्यं नीरुजस्य किमौषधैः।।**\n- **भावार्थ:** हे कुन्तीपुत्र (युधिष्ठिर)! **दरिद्र (गरीब) का भरण-पोषण करो**, धनवान को धन मत दो; क्योंकि **रोगी को ही दवा लाभकारी होती है**, निरोग (स्वस्थ) व्यक्ति को दवा से क्या प्रयोजन?",
    "concept_md_en": "### Two Core Moral Verses\n1. **Poisoned Nectar:** Even desired gain from a dangerous source brings ruin — just as nectar mixed with poison becomes fatal (*vishasamsargo-mritam tadapi mrityave*).\n2. **False Charity:** The cunning tiger quoted *\"Give to the needy, just as medicine benefits the sick\"* to flatter and trap the poor traveller.",
    "exam_tip_hi": "अति-प्रचलित परीक्षा तथ्य: **(1) बाघ के हाथ में क्या था?** → **कुश और सोने का कङ्गन (सुवर्णकङ्कण)**! **(2) \"मरणं प्राप्नोति\" — पथिक कहाँ फँसा?** → **महापङ्के (गहरे कीचड़ में)**!",
    "exam_tip_en": "Exam keys: Tiger held **Kusha grass & golden bangle**; traveller sank in **Mahapanka (deep mud)**.",
    "glossary_terms": [
      {
        "term_hi": "गलितनखदन्तः",
        "term_en": "Galitanakhadantah",
        "pronunciation_hi": "गलितनखदन्तः",
        "definition_hi": "जिसके नाखून और दाँत बुढ़ापे से झड़ चुके हों (बूढ़ा बाघ)।",
        "definition_en": "Whose claws and teeth have worn/fallen out with old age."
      },
      {
        "term_hi": "सुवर्णकङ्कणम्",
        "term_en": "Suvarnakankanam",
        "pronunciation_hi": "सुवर्णकङ्कणम्",
        "definition_hi": "सोने का कड़ा / कङ्गन।",
        "definition_en": "Golden bangle / bracelet."
      }
    ],
    "quick_check": {
      "q_hi": "\"व्याघ्रपथिककथा\" किस प्रसिद्ध संस्कृत ग्रन्थ के किस खण्ड से संकलित है?",
      "q_en": "From which book and section is Vyaghrapathikakatha taken?",
      "answer_hi": "नारायण पण्डित रचित **\"हितोपदेश\"** के **\"मित्रलाभ\"** खण्ड से।",
      "answer_en": "From Narayana Pandita’s **\"Hitopadesha\"** (**Mitralabha** section)."
    }
  },
  {
    "id": "san11-sec2",
    "order": 2,
    "heading_hi": "2. \"ज्ञानं भारः क्रियां विना\" एवं लोभ का अंतिम दुष्परिणाम (श्लोक व संवाद)",
    "heading_en": "2. \"Knowledge Without Action is a Burden\" & Climax of the Story",
    "analogy_hi": "हाथी बड़ी देर तक नदी में नहाता है, पर किनारे निकलते ही अपनी सूँड़ से धूल उठाकर फिर अपने ऊपर डाल लेता है! कहानी के अंतिम श्लोक में कहा गया कि **जो विद्वान् अपने ज्ञान का उपयोग व्यवहार में नहीं करता (जैसे पथिक जानता था कि बाघ पर भरोसा नहीं करना चाहिए, फिर भी लोभ में फँसा), उसका ज्ञान हाथी के स्नान (*दुर्भगाभरणप्रायं ज्ञानं भारः क्रियां विना*) की तरह बेकार और बोझ मात्र है!**",
    "analogy_en": "Just as an elephant bathes only to throw dust right back onto its own head (*hastisnanam*), **book knowledge not applied in wise conduct becomes sheer deadweight**!",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "व्याघ्रपथिककथा की 3 अमर सूक्तियाँ व उनका बोर्ड परीक्षा अर्थ",
      "title_en": "3 Immortal Proverbs from Chapter 11",
      "headers_hi": [
        "संस्कृत सूक्ति / चरण",
        "हिन्दी अर्थ",
        "पाठ का प्रसंग"
      ],
      "headers_en": [
        "Sanskrit Maxim",
        "Meaning",
        "Context"
      ],
      "rows": [
        {
          "cells_hi": [
            "अवशेन्द्रियचित्तानां हस्तिस्नानमिव क्रिया",
            "जिसका मन-इन्द्रिय वश में नहीं, उसका ज्ञान हाथी के स्नान जैसा",
            "पथिक जानते हुए भी लालच न रोक सका"
          ],
          "cells_en": [
            "Hastisnanamiva kriya",
            "Action without self-control is like elephant’s bath",
            "Traveller ignored his own warning"
          ]
        },
        {
          "cells_hi": [
            "ज्ञानं भारः क्रियां विना",
            "अमल (क्रिया) के बिना ज्ञान केवल बोझ है",
            "किताबी ज्ञान तब व्यर्थ जब संकट में बुद्धि न चले"
          ],
          "cells_en": [
            "Jnanam bharah kriyam vina",
            "Knowledge without practice is a burden",
            "Moral conclusion of the story"
          ]
        },
        {
          "cells_hi": [
            "कङ्कणस्य तु लोभेन मग्नः पङ्के सुदुस्तरे",
            "कङ्गन के लोभ में वह दुस्तर कीचड़ में डूबकर बाघ का शिकार बना",
            "निष्कर्ष पंक्ति — लोभ मृत्यु का द्वार"
          ],
          "cells_en": [
            "Kankanasya tu lobhena...",
            "Greed for a bangle sunk him in impassable mud",
            "Final tragic verdict"
          ]
        }
      ]
    },
    "concept_md_hi": "### कथा का नाटकीय अंत व नीति-श्लोक\n- **सरोवर प्रवेश व मृत्यु:** बाघ के विश्वास दिलाने पर (*विश्वासभूमिर्मे*), पथिक सरोवर में स्नान के लिए उतरा और गहरे कीचड़ में फँस गया (*महापङ्के निमग्नः पलायितुमक्षमः*)।\n- तब बाघ ने कपट-सहानुभूति दिखाते हुए कहा: *\"अहह! महापङ्के पतितोऽसि! अतः त्वामहमितः उत्थापयामि\"* (अरे, तुम बड़े कीचड़ में फँस गए, मैं तुम्हें निकालता हूँ) — और धीरे से पास आकर पथिक को पकड़कर खा गया (*शनैः शनैरुपगम्य तेन व्याघ्रेण धृतः सः पान्थः अचिन्तयत्...*)!\n\n> **अवशेन्द्रियचित्तानां हस्तिस्नानमिव क्रिया।**\n> **दुर्भगाभरणप्रायो ज्ञानं भारः क्रियां विना।।**\n> **कङ्कणस्य तु लोभेन मग्नः पङ्के सुदुस्तरे।**\n> **वृद्धव्याघ्रेण संप्राप्तः पथिकः स मृतो यथा।।**",
    "concept_md_en": "### Climax & Final Verses\n- Trapped in impassable mud (*panke sudustare*), the traveller lamented too late that knowledge without self-control and practical application (*jnanam bharah kriyam vina*) is utterly useless — just like an elephant’s dusty bath or ornaments on an unfortunate soul.",
    "exam_tip_hi": "बोर्ड के दो सबसे प्रसिद्ध खाली स्थान: **(1) \"ज्ञानं भारः ____ विना\"** → **क्रियां**! **(2) \"____ तु लोभेन मग्नः पङ्के सुदुस्तरे\"** → **कङ्कणस्य**!",
    "exam_tip_en": "Exact fill-in clues: *Jnanam bharah **kriyam** vina*; ***Kankanasya** tu lobhena*!",
    "glossary_terms": [
      {
        "term_hi": "पान्थः (पा-न्तः)",
        "term_en": "Panthah",
        "pronunciation_hi": "पान्थः",
        "definition_hi": "पथिक / राहगीर / यात्री।",
        "definition_en": "Traveller / wayfarer."
      },
      {
        "term_hi": "हस्तिस्नानम्",
        "term_en": "Hastisnanam",
        "pronunciation_hi": "हस्तिस्नानम्",
        "definition_hi": "हाथी का नहाना (नहाकर फिर धूल डाल लेना — व्यर्थ कर्म की उपमा)।",
        "definition_en": "Elephant’s bath (futile act)."
      }
    ],
    "quick_check": {
      "q_hi": "किसके लोभ में पथिक गहरे कीचड़ में फँस गया और क्रिया के बिना क्या भार के समान है?",
      "q_en": "Greed for what trapped the traveller in deep mud, and what is a burden without practice?",
      "answer_hi": "**सोने के कङ्गन (कङ्कणस्य लोभेन)** के लोभ में कीचड़ में फँसा; क्रिया के बिना **ज्ञान** भार है।",
      "answer_en": "Greed for the **golden bangle** trapped him; **knowledge (Jnanam)** without practice is a burden."
    }
  },
  {
    "id": "san11-sec3",
    "order": 3,
    "heading_hi": "3. पाठ 11 के प्रमुख संधि-विच्छेद, समास एवं व्याकरण",
    "heading_en": "3. Sandhi, Samasa & Suffix Breakdown in Chapter 11",
    "analogy_hi": "इस कथा में *कौन्तेय, सुवर्णकङ्कणम्, गलितनखदन्तः, विषसंसर्गः, किमौषधैः* जैसे शब्द हर साल व्याकरण के प्रश्नों में भी पूछे जाते हैं!",
    "analogy_en": "Story compounds like *Kaunteya* (Dhak suffix) and *Galitanakhadanta* (Bahuvrihi Samasa) frequently appear in Grammar MCQs too!",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "व्याघ्रपथिककथा के प्रमुख संधि, समास एवं तद्धित प्रत्यय",
      "title_en": "Grammar Treasure From Vyaghrapathikakatha",
      "headers_hi": [
        "पद",
        "विच्छेद / विग्रह",
        "व्याकरण नियम"
      ],
      "headers_en": [
        "Word",
        "Analysis",
        "Rule"
      ],
      "rows": [
        {
          "cells_hi": [
            "कौन्तेयः",
            "कुन्ती + ढक् (एय)",
            "तद्धित प्रत्यय (कुन्ती का पुत्र — युधिष्ठिर/अर्जुन)"
          ],
          "cells_en": [
            "Kaunteyah",
            "Kunti + dhak",
            "Taddhita (Son of Kunti)"
          ]
        },
        {
          "cells_hi": [
            "गलितनखदन्तः",
            "गलिताः नखाः दन्ताश्च यस्य सः",
            "बहुव्रीहि समास (बूढ़ा बाघ)"
          ],
          "cells_en": [
            "Galitanakhadantah",
            "Worn claws & teeth",
            "Bahuvrihi Samasa"
          ]
        },
        {
          "cells_hi": [
            "हस्तिस्नानमिव",
            "हस्तिनः स्नानम् + इव",
            "षष्ठी तत्पुरुष + उपमा"
          ],
          "cells_en": [
            "Hastisnanamiva",
            "Elephant bath + like",
            "Tatpurusha + Simile"
          ]
        },
        {
          "cells_hi": [
            "दुराचरः / मत्सन्निधौ",
            "दुः + आचारः / मत् + सन्निधौ",
            "विसर्ग रत्व / अनुनासिक संधि"
          ],
          "cells_en": [
            "Duracharah",
            "Duh + acharah",
            "Visarga Ratva Sandhi"
          ]
        }
      ]
    },
    "concept_md_hi": "### मुख्य व्याकरण संकेत\n- **कुशहस्तः** = कुशः हस्ते यस्य सः (हाथ में कुश लिए हुए — बहुव्रीहि समास)।\n- **पलायितुमक्षमः** = पलायितुम् (पला + अय् + तुमुन्) + अक्षमः (भागने में असमर्थ)।\n- **कस्मात्** = किम् (पुल्लिंग/नपुंसकलिंग पञ्चमी एकवचन — *अहं वृद्धो गलितनखदन्तः कथं न विश्वासभूमिः*)।",
    "concept_md_en": "### Word Formation Keys\n- *Palayitum* ends in *-tum* (**Tumun Pratyaya** = \"to flee\"). *Kushahastah* = **Bahuvrihi** (\"one holding Kusha grass in hand\").",
    "exam_tip_hi": "प्रसिद्ध प्रत्यय प्रश्न: **\"कौन्तेय\"** में कौन-सा प्रत्यय है? → **ढक् प्रत्यय** (कुन्ती + ढक्)!",
    "exam_tip_en": "Guaranteed Pratyaya MCQ: **Kaunteya** = *Kunti + **Dhak*** suffix!",
    "glossary_terms": [
      {
        "term_hi": "दुस्तरे (दु-स्त-रे)",
        "term_en": "Dustare",
        "pronunciation_hi": "दुस्तरे",
        "definition_hi": "जिसे पार करना या जिससे निकलना अत्यंत कठिन हो (गहरा कीचड़)।",
        "definition_en": "Hard to cross / escape from."
      },
      {
        "term_hi": "दातव्यम् (दा-त-व्यम्)",
        "term_en": "Datavyam",
        "pronunciation_hi": "दातव्यम्",
        "definition_hi": "देना चाहिए (दा + तव्यत् प्रत्यय)।",
        "definition_en": "Ought to be given (tavyat suffix)."
      }
    ],
    "quick_check": {
      "q_hi": "\"पान्थः\" और \"कौन्तेयः\" शब्दों के सही अर्थ क्या हैं?",
      "q_en": "What are the meanings of \"Panthah\" and \"Kaunteyah\"?",
      "answer_hi": "**पान्थः** = राहगीर (पथिक); **कौन्तेयः** = कुन्तीपुत्र (युधिष्ठिर)।",
      "answer_en": "**Panthah** = traveller; **Kaunteyah** = son of Kunti."
    }
  },
  {
    "id": "san11-sec4",
    "order": 4,
    "heading_hi": "4. बिहार बोर्ड 2-अंकीय व 5-अंकीय नीति-उत्तर तैयारी",
    "heading_en": "4. BSEB 2-Mark & 5-Mark Moral Essay Preparation",
    "analogy_hi": "कथा स्पष्ट है: बाघ की मीठी बातें, पथिक का लालच, कीचड़ में फँसना और अंत में जान गँवाना। बोर्ड में हर साल इस पर \"लोभ का दुष्परिणाम\" पूछा जाता है!",
    "analogy_en": "Whether asked for a 2M reason or 5M moral analysis, always trace **temptation -> false trust -> mud trap -> lesson against greed**.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "व्याघ्रपथिककथा के प्रमुख बोर्ड प्रश्न व सटीक बिंदु",
      "title_en": "Key Board Q&A Points for Chapter 11",
      "headers_hi": [
        "प्रश्न",
        "मुख्य उत्तर बिंदु"
      ],
      "headers_en": [
        "Question",
        "Scoring Points"
      ],
      "rows": [
        {
          "cells_hi": [
            "पथिक वृद्ध बाघ के जाल में कैसे फँस गया?",
            "1. बाघ ने जवानी के पापों के प्रायश्चित व दान का नाटक किया। 2. सोने के कङ्गन के लोभ में स्नान करते समय कीचड़ में फँस गया।"
          ],
          "cells_en": [
            "How was the traveller trapped?",
            "1. Tiger faked pious charity. 2. Greed for golden bangle led traveller into deep mud."
          ]
        },
        {
          "cells_hi": [
            "व्याघ्रपथिककथा से हमें क्या शिक्षा मिलती है?",
            "1. लोभ विनाश का कारण है। 2. हिंसक या दुष्ट व्यक्ति की मीठी बातों पर कभी विश्वास न करें; बिना सोचे कार्य न करें।"
          ],
          "cells_en": [
            "What is the lesson of the story?",
            "1. Greed causes ruin. 2. Never trust deceptive promises of naturally dangerous/dishonest people."
          ]
        }
      ]
    },
    "concept_md_hi": "### 2-अंकीय सटीक मॉडल उत्तर\n- **प्रश्न: बूढ़े बाघ ने पथिक को फँसाने के लिए क्या नाटक (प्रपञ्च) किया?**\n  - **उत्तर:** बूढ़े, नख-दन्तहीन बाघ ने स्नान करके हाथ में **कुश और सोने का कङ्गन** ले लिया और तालाब के किनारे बैठकर राहगीरों को पुकारा। उसने स्वयं को **दयालु व धार्मिक** दिखाते हुए कहा कि वह बुढ़ापे में अपने पिछले पापों से मुक्ति के लिए यह कङ्गन दान करना चाहता है। इसी नाटक में पथिक फँस गया।",
    "concept_md_en": "### Model Answer Summary\n- Bathed, held Kusha grass + golden bangle, claimed old age & remorse, quoted charity verses -> hooked the greedy wayfarer into mud.",
    "exam_tip_hi": "याद रखें: **हितोपदेश** के लेखक **नारायण पण्डित** हैं (पञ्चतन्त्र के विष्णु शर्मा हैं — दोनों में अंतर रखें)!",
    "exam_tip_en": "Never confuse the two authors: **Hitopadesha = Narayana Pandita**; *Panchatantra = Vishnu Sharma*!",
    "glossary_terms": [
      {
        "term_hi": "प्रायश्चित्तम्",
        "term_en": "Prayashchittam",
        "pronunciation_hi": "प्रायश्चित्तम्",
        "definition_hi": "पिछले पापों के शुद्धिकरण हेतु किया गया सत्कर्म।",
        "definition_en": "Atonement / penance for past misdeeds."
      },
      {
        "term_hi": "प्रपञ्चः (प्र-प-ञ्चः)",
        "term_en": "Prapanchah",
        "pronunciation_hi": "प्रपञ्चः",
        "definition_hi": "छल-कपट का जाल / ढोंग।",
        "definition_en": "Deception / plotted trap."
      }
    ],
    "quick_check": {
      "q_hi": "बाघ के किस दावे पर विश्वास करके पथिक सरोवर में स्नान करने उतर गया?",
      "q_en": "Trusting which claim of the tiger did the traveller step into the pond to bathe?",
      "answer_hi": "कि बाघ बुढ़ापे से नख-दन्तहीन हो गया है और धार्मिक उपदेश से दान करके पाप से मुक्त होना चाहता है।",
      "answer_en": "That the tiger was toothless, pious, and seeking merit by donating the golden bangle."
    }
  }
]$json$::jsonb,
  $json${
  "important_formulas": [],
  "key_dates_or_facts": [
    {
      "tag": "लेखक व ग्रन्थ",
      "fact_hi": "रचयिता: नारायण पण्डित | ग्रन्थ: हितोपदेश (मित्रलाभ खण्ड)।",
      "fact_en": "Narayana Pandita | Hitopadesha (Mitralabha)."
    },
    {
      "tag": "जाल की सामग्री",
      "fact_hi": "तालाब किनारे बूढ़ा, गलितनखदन्त बाघ; हाथ में कुश व सोने का कङ्गन (सुवर्णकङ्कण)।",
      "fact_en": "Toothless tiger holding Kusha grass & golden bangle."
    },
    {
      "tag": "जाल व मृत्यु",
      "fact_hi": "स्नान हेतु उतरते ही पथिक महापङ्क (गहरे कीचड़) में फँसा और मारा गया।",
      "fact_en": "Sank in deep mud (mahapanka) & devoured."
    },
    {
      "tag": "अमर सूक्तियाँ",
      "fact_hi": "\"ज्ञानं भारः क्रियां विना\", \"अवशेन्द्रियचित्तानां हस्तिस्नानमिव क्रिया\", \"अमृतं विषसंसर्गे मृत्यवे\"।",
      "fact_en": "Knowledge without action is a burden; greed brings death."
    }
  ],
  "common_bseb_mistakes": [
    {
      "mistake_hi": "हितोपदेश के रचयिता \"विष्णु शर्मा\" या \"विद्यापति\" लिख देना।",
      "mistake_en": "Writing Vishnu Sharma or Vidyapati as author of Hitopadesha.",
      "fix_hi": "हितोपदेश के लेखक **नारायण पण्डित** हैं! (विद्यापति = पुरुषपरीक्षा/अलसकथा; विष्णु शर्मा = पञ्चतन्त्र)।",
      "fix_en": "Hitopadesha author = **Narayana Pandita**!"
    },
    {
      "mistake_hi": "यह लिखना कि पथिक ने बिना सोचे-समझे कङ्गन छीन लिया।",
      "mistake_en": "Omitting the bath/mud sequence.",
      "fix_hi": "कङ्गन लेने से पहले बाघ ने **सरोवर में स्नान** करने कहा, तभी पथिक **महापङ्क (कीचड़)** में फँसा!",
      "fix_en": "The tiger told him to bathe in the pond first — that is how he sank in deep mud!"
    }
  ],
  "high_yield_pyq_topics": [
    {
      "topic_hi": "पथिक बाघ के विश्वास में कैसे फँसा व लोभ का दुष्परिणाम",
      "topic_en": "How the Tiger Tricked the Traveller & Moral",
      "years": [
        "2021",
        "2023",
        "2024"
      ],
      "expected_marks": 5
    },
    {
      "topic_hi": "नारायण पण्डित (हितोपदेश), सुवर्णकङ्कण व \"ज्ञानं भारः क्रियां विना\"",
      "topic_en": "Narayana Pandita, Golden Bangle & Proverbs",
      "years": [
        "2020",
        "2022",
        "2024"
      ],
      "expected_marks": 2
    }
  ]
}$json$::jsonb,
  $json${"hindi_reviewed":true,"english_reviewed":true,"visuals_count":4,"analogy_count":4,"bseb_pyq_mapped":true,"syllabus_year":"2026-27"}$json$::jsonb,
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
  'bseb-10-san-ch11',
  2,
  'छात्र हितोपदेश की व्याघ्रपथिककथा का नाट्य-संवाद प्रस्तुत कर लोभ से बचने व "ज्ञानं भारः क्रियां विना" की नीति स्पष्ट कर सकेंगे।',
  'Students will analyze Narayana Pandita’s Hitopadesha tale, enact the dialogue, and explain why greed destroys wisdom.',
  $json$[
  {
    "period_no": 1,
    "duration_mins": 40,
    "phase_hi": "हितोपदेश परिचय, बाघ-पथिक संवाद और छल के श्लोक",
    "phase_en": "Hitopadesha Intro, Tiger’s Disguise & Persuasion",
    "teacher_action_hi": "आज के साइबर/फोन लॉटरी ठगी से कहानी को जोड़ते हुए बाघ और पथिक का संवाद पढ़वाएँ। नारायण पण्डित व मित्रलाभ खण्ड लिखें और \"दरिद्रान् भर कौन्तेय...\" श्लोक समझाएँ।",
    "teacher_action_en": "Relate the tiger’s fake-charity trick to modern \"free prize\" scams; introduce Narayana Pandita and teach the persuasive dialogue.",
    "student_check_hi": "पूछें: \"बाघ के हाथ में क्या था?\" और \"पथिक ने पहले क्या शंका की?\"",
    "student_check_en": "Ask what the tiger held and what doubt the traveller first raised."
  },
  {
    "period_no": 2,
    "duration_mins": 40,
    "phase_hi": "महापङ्क घटना, \"ज्ञानं भारः क्रियां विना\" और 2M/5M लेखन",
    "phase_en": "Mud Trap Climax, Elephant-Bath Maxim & Exam Writing",
    "teacher_action_hi": "हाथी के स्नान वाला उदाहरण समझाकर सिखाएँ कि केवल परीक्षा रटने से नहीं, जीवन में सावधानी अपनाने से ज्ञान सार्थक होता है। कौन्तेयः (ढक्) व 2M/5M उत्तर लिखवाएँ।",
    "teacher_action_en": "Explain the elephant-bath simile (\"knowledge without action is a burden\"), review grammar notes, and practice 2M answers.",
    "student_check_hi": "खाली स्थान भरवाएँ: \"ज्ञानं भारः ____ विना\" (क्रियां) व \"____ पङ्के पतितोऽसि\" (महापङ्के)।",
    "student_check_en": "Verify class recall of \"Kriyam\" and \"Mahapanke\"."
  }
]$json$::jsonb,
  $json$[
  {
    "heading_hi": "ब्लैकबोर्ड व्याघ्रपथिककथा सार",
    "heading_en": "Blackboard Chapter 11 Summary",
    "points_hi": [
      "लेखक: नारायण पण्डित | ग्रन्थ: हितोपदेश (मित्रलाभ खण्ड)",
      "पात्र: बूढ़ा बाघ (गलितनखदन्त, हाथ में कुश + सुवर्णकङ्कण) व लोभी पथिक (पान्थ)",
      "फँसाने की चाल: धर्म-दान का ढोंग (\"दरिद्रान् भर कौन्तेय\") → सरोवर स्नान → महापङ्क (कीचड़)",
      "प्रमुख सूक्तियाँ: \"ज्ञानं भारः क्रियां विना\" | \"कङ्कणस्य तु लोभेन मग्नः पङ्के सुदुस्तरे\""
    ],
    "points_en": [
      "Narayana Pandita | Hitopadesha (Mitralabha)",
      "Tiger (Kusha grass + golden bangle) traps greedy traveller in deep mud",
      "Moral: Knowledge without practice is a burden; greed kills"
    ]
  }
]$json$::jsonb,
  $json$[
  {
    "title_hi": "बाघ बनाम पथिक तर्क-वितर्क संवाद (2-मिनट जोड़ी वाचन)",
    "title_en": "Tiger vs Traveller Persuasion Dialogue Drill",
    "materials_hi": "पाठ्यपुस्तक संवाद अंश",
    "materials_en": "Textbook dialogue lines",
    "steps_hi": "एक छात्र कपटी बाघ बने और दूसरा लोभी पथिक; शेष कक्षा बताए कि पथिक ने किस क्षण तर्क छोड़कर लोभ को चुना।",
    "steps_en": "Pairs read the exchange aloud while classmates pinpoint the moment greed overrode caution."
  }
]$json$::jsonb,
  $json$[
  {
    "level": "FOUNDATION",
    "task_hi": "\"ज्ञानं भारः क्रियां विना\" और \"कङ्कणस्य तु लोभेन...\" दोनों श्लोकांश अर्थ सहित लिखें।",
    "task_en": "Copy both key moral lines with their Hindi meanings."
  },
  {
    "level": "BOARD",
    "task_hi": "पथिक बाघ के विश्वास में कैसे आ गया और अंत में क्या हुआ? 2-अंकीय उत्तर लिखें।",
    "task_en": "Write a 2-mark answer on how the tiger tricked the traveller."
  },
  {
    "level": "CHALLENGE",
    "task_hi": "आधुनिक जीवन में बिना जाँचे \"मुफ़्त लालच\" के ख़तरों से व्याघ्रपथिककथा को जोड़कर 6 वाक्य लिखें।",
    "task_en": "Connect this tale’s warning to modern scams in 6 sentences."
  }
]$json$::jsonb,
  $json$[
  {
    "misconception_hi": "छात्र बाघ के कहे श्लोकों को पाठ की सच्ची प्रशंसा मान लेते हैं कि बाघ सच में दानी हो गया था।",
    "misconception_en": "Students miss that the tiger was faking his repentance.",
    "correction_hi": "स्पष्ट बताएँ: बाघ केवल **कपट व प्रपञ्च** कर रहा था; उसका बुढ़ापा व धर्म-उपदेश पथिक को कीचड़ में उतारने का बहाना था!",
    "correction_en": "Clarify: His pious quotes and humility were pure deception to lure the man into the swamp."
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
    '10000009-0003-4000-8000-000000000001', 'bseb-10-sil-san', 'bseb-10-san-ch11', 'लेखक व ग्रन्थ', 'PRACTICE', 'FLASHCARD', 'FOUNDATION', 'BSEB 2023',
    'व्याघ्रपथिककथा के रचयिता और ग्रन्थ का नाम बताइए।',
    'Name the author and exact source collection of Vyaghrapathikakatha.',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "FLASHCARD",
  "front_hi": "व्याघ्रपथिककथा के रचनाकार, ग्रन्थ व खण्ड का नाम बताएँ।",
  "front_en": "Who wrote Vyaghrapathikakatha, and in which book & section does it appear?",
  "back_hi": "रचयिता: नारायण पण्डित · ग्रन्थ: हितोपदेश · खण्ड: मित्रलाभ।",
  "back_en": "Author: Narayana Pandita · Book: Hitopadesha · Section: Mitralabha.",
  "pronunciation_hi": "ना-रा-य-ण प-ण्डि-त · हि-तो-प-दे-श (मि-त्र-ला-भ)",
  "mnemonic_hi": "हितोपदेश → नारायण पण्डित → मित्रलाभ (विष्णु शर्मा नहीं)!",
  "mnemonic_en": "Remember: Hitopadesha = Narayana Pandita!"
}$json$::jsonb,
    true
  ),
  (
    '10000009-0003-4000-8000-000000000002', 'bseb-10-sil-san', 'bseb-10-san-ch11', 'कथा सूक्तियाँ', 'PRACTICE', 'FLASHCARD', 'FOUNDATION', NULL,
    'कौन्तेयः, गलितनखदन्तः और हस्तिस्नान का अर्थ बताएँ।',
    'Explain Kaunteyah, Galitanakhadantah, and Hastisnanam.',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "FLASHCARD",
  "front_hi": "कौन्तेयः · गलितनखदन्तः · हस्तिस्नानम् — तीनों पदों का अर्थ व व्याकरण बताएँ।",
  "front_en": "Define Kaunteyah, Galitanakhadantah, and Hastisnanam.",
  "back_hi": "कौन्तेयः = कुन्ती का पुत्र (कुन्ती + ढक्) · गलितनखदन्तः = झड़े नख-दाँत वाला बूढ़ा बाघ · हस्तिस्नानम् = हाथी का व्यर्थ स्नान।",
  "back_en": "Kaunteyah = son of Kunti · Galitanakhadantah = toothless/clawless old tiger · Hastisnanam = futile elephant bath.",
  "pronunciation_hi": "कौ-न्ते-यः · ग-लि-त-न-ख-द-न्तः · ह-स्ति-स्ना-न-म्",
  "mnemonic_hi": "\"ज्ञानं भारः क्रियां विना\" = आचरण बिना ज्ञान हाथी के स्नान जैसा!",
  "mnemonic_en": "Knowledge without action = futile elephant bath!"
}$json$::jsonb,
    true
  ),
  (
    '10000009-0003-4000-8000-000000000003', 'bseb-10-sil-san', 'bseb-10-san-ch11', 'पात्र एवं तथ्य मिलान', 'PRACTICE', 'MATCH_PAIRS', 'FOUNDATION', 'BSEB 2024',
    'व्याघ्रपथिककथा के प्रमुख पदों को उनके सही अर्थ से मिलाएँ:',
    'Match each key term from Chapter 11 with its exact role in the story:',
    NULL, NULL,
    'सुवर्णकङ्कण, महापङ्क, नारायण पण्डित और क्रिया जोड़ें।', 'Match bangle, deep mud, author, and action maxim.',
    'नारायण पण्डित = हितोपदेश लेखक, सुवर्णकङ्कण = बाघ का लालच-जाल, महापङ्क = कीचड़ जिसमें पथिक फँसा, क्रियां विना = ज्ञान भार है।', 'All 4 facts belong directly to Chapter 11.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "MATCH_PAIRS",
  "instruction_hi": "सही जोड़े मिलाएँ",
  "instruction_en": "Match story facts & maxims",
  "pairs": [
    {
      "id": "s11-m1",
      "left_hi": "नारायण पण्डितः",
      "left_en": "Narayana Pandita",
      "right_hi": "हितोपदेश के सुप्रसिद्ध रचनाकार",
      "right_en": "Author of Hitopadesha"
    },
    {
      "id": "s11-m2",
      "left_hi": "सुवर्णकङ्कणम्",
      "left_en": "Suvarnakankanam",
      "right_hi": "लोभ जगाने हेतु बाघ के हाथ का सोने का कङ्गन",
      "right_en": "Golden bangle used as bait"
    },
    {
      "id": "s11-m3",
      "left_hi": "महापङ्कः",
      "left_en": "Mahapankah",
      "right_hi": "गहरा कीचड़ जिसमें पथिक फँस गया",
      "right_en": "Deep mud where traveller sank"
    },
    {
      "id": "s11-m4",
      "left_hi": "ज्ञानं भारः",
      "left_en": "Jnanam bharah",
      "right_hi": "क्रियां विना (आचरण के बिना बोझ)",
      "right_en": "Without practice (Kriyam vina)"
    }
  ]
}$json$::jsonb,
    true
  ),
  (
    '10000009-0003-4000-8000-000000000004', 'bseb-10-sil-san', 'bseb-10-san-ch11', 'नीति-सूक्ति 1', 'PRACTICE', 'SENTENCE_BUILDER', 'FOUNDATION', 'BSEB 2023',
    'अमर नीति-पंक्ति सजाएँ: "बिना क्रिया (आचरण) के ज्ञान बोझ के समान है।"',
    'Assemble the famous proverb: "Knowledge is a burden without practice/action."',
    NULL, NULL,
    '"ज्ञानं भारः" के बाद "क्रियां विना" रखें।', 'Order: "ज्ञानं भारः क्रियां विना".',
    'सही सूक्ति: "ज्ञानं भारः क्रियां विना"।', 'Exact quote: "ज्ञानं भारः क्रियां विना".',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SENTENCE_BUILDER",
  "prompt_hi": "आचरण (क्रिया) के बिना ज्ञान केवल भार होता है।",
  "prompt_en": "Build the iconic moral line from Vyaghrapathikakatha",
  "grammar_formula": "कर्ता (ज्ञानम्) + पूरक (भारः) + द्वितीया (क्रियां) + अव्यय (विना)",
  "tokens": [
    "ज्ञानं",
    "भारः",
    "क्रियां",
    "विना"
  ],
  "distractors": [
    "धनेन",
    "सह"
  ],
  "correct_sentence": "ज्ञानं भारः क्रियां विना",
  "pronunciation_hi": "ज्ञा-नं भा-रः क्रि-यां वि-ना"
}$json$::jsonb,
    true
  ),
  (
    '10000009-0003-4000-8000-000000000005', 'bseb-10-sil-san', 'bseb-10-san-ch11', 'बाघ-वाक्य 2', 'PRACTICE', 'SENTENCE_BUILDER', 'BOARD', NULL,
    'बाघ द्वारा बोली गई पुकार बनाएँ: "भो पथिक! यह सोने का कङ्गन ग्रहण करो!"',
    'Assemble the tiger’s tempting call: "O traveller, take this golden bangle!"',
    NULL, NULL,
    'सम्बोधन "भो भो पान्थ!" से आरम्भ कर "इदं सुवर्णकङ्कणं गृह्यताम्" जोड़ें।', 'Order: "भो पान्थ इदं सुवर्णकङ्कणं गृह्यताम्".',
    'कथा की प्रसिद्ध पंक्ति: "भो पान्थ इदं सुवर्णकङ्कणं गृह्यताम्"।', 'Exact textbook line: "भो पान्थ इदं सुवर्णकङ्कणं गृह्यताम्".',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SENTENCE_BUILDER",
  "prompt_hi": "हे पथिक! यह सोने का कङ्गन ले लो।",
  "prompt_en": "Build the old tiger’s luring call to passersby",
  "grammar_formula": "सम्बोधन (भो पान्थ) + इदम् + कर्म (सुवर्णकङ्कणम्) + क्रिया (गृह्यताम्)",
  "tokens": [
    "भो",
    "पान्थ",
    "इदं",
    "सुवर्णकङ्कणं",
    "गृह्यताम्"
  ],
  "distractors": [
    "त्यज्यताम्",
    "लोहकङ्कणं"
  ],
  "correct_sentence": "भो पान्थ इदं सुवर्णकङ्कणं गृह्यताम्",
  "pronunciation_hi": "भो पा-न्थ इ-दं सु-व-र्ण-क-ङ्क-णं गृ-ह्य-ता-म्"
}$json$::jsonb,
    true
  ),
  (
    '10000009-0003-4000-8000-000000000006', 'bseb-10-sil-san', 'bseb-10-san-ch11', 'विवेक परीक्षण लैब', 'PRACTICE', 'SCENARIO_LAB', 'BOARD', 'BSEB 2024',
    'पथिक के लिए कौन-सा श्लोक यह चेतावनी देता है कि "गलत स्रोत से मिला लाभ भी ज़हर मिले अमृत जैसा जानलेवा होता है"?',
    'Identify the exact proverb from Chapter 11 warning against tempting gain from a dangerous source:',
    NULL, NULL,
    '"विषसंसर्ग" और "अमृतं तदपि मृत्यवे" वाला भाव देखें।', 'Look for the "nectar mixed with poison becomes fatal" warning.',
    '"अनिष्टादिष्टलाभेऽपि न गतिर्जायते शुभा। यत्रास्ते विषसंसर्गोऽमृतं तदपि मृत्यवे।।" — अनिष्ट स्थान से इष्ट लाभ होने पर भी कल्याण नहीं होता।', 'Poison mixed into nectar makes even nectar deadly — illustrating gain from a predator.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SCENARIO_LAB",
  "variant": "PICTURE_GRAMMAR",
  "scene_title_hi": "विवेक बनाम लोभ: पथिक के मन का पहला सही विचार",
  "scene_title_en": "Wisdom vs Greed: The Traveller’s Warning Thought",
  "prompt_hi": "बूढ़े बाघ का प्रलोभन देखकर पथिक ने आरम्भ में कौन-सा सत्य विचार सोचा था?",
  "prompt_en": "Select the accurate warning verse that crossed the traveller’s mind:",
  "scene_diagram": null,
  "choices": [
    {
      "id": "c1",
      "icon": "FileText",
      "label_hi": "बिना सोचे ही विष पीने से मनुष्य अमर हो जाता है।",
      "label_en": "Drinking poison blindly grants immortality."
    },
    {
      "id": "c2",
      "icon": "MessageSquare",
      "label_hi": "बाघ का कङ्गन लेने से ही संसार के सब धर्म पूरे हो जाते हैं।",
      "label_en": "Taking a tiger’s bangle fulfills all Dharma."
    },
    {
      "id": "c3",
      "icon": "Sparkles",
      "label_hi": "अनिष्ट से इष्ट लाभ भी शुभ नहीं होता; विष का संसर्ग होने पर अमृत भी मृत्यु का कारण बनता है।",
      "label_en": "Gain from evil ends badly; nectar tainted by poison causes death."
    },
    {
      "id": "c4",
      "icon": "PenTool",
      "label_hi": "गहरे कीचड़ में उतरने से शरीर सदा स्वच्छ और बलवान बनता है।",
      "label_en": "Stepping into deep mud makes one stronger."
    }
  ],
  "correct_choice_id": "c3"
}$json$::jsonb,
    true
  ),
  (
    '10000009-0003-4000-8000-000000000007', 'bseb-10-sil-san', 'bseb-10-san-ch11', 'ग्रन्थ लेखक MCQ', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB 2023',
    'व्याघ्रपथिककथा किस ग्रन्थ से संकलित है?',
    'From which text is "Vyaghrapathikakatha" extracted?',
    $json$[{"key":"A","text_hi":"पञ्चतन्त्र","text_en":"Panchatantra"},{"key":"B","text_hi":"हितोपदेश","text_en":"Hitopadesha"},{"key":"C","text_hi":"पुरुषपरीक्षा","text_en":"Purushapariksha"},{"key":"D","text_hi":"कादम्बरी","text_en":"Kadambari"}]$json$::jsonb, 'B',
    'नारायण पण्डित रचित प्रसिद्ध नीतिकथा ग्रन्थ (मित्रलाभ खण्ड)।', 'Narayana Pandita’s didactic anthology.',
    'व्याघ्रपथिककथा नारायण पण्डित रचित **"हितोपदेश"** के मित्रलाभ खण्ड से ली गई है।', 'It comes from Narayana Pandita’s Hitopadesha.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000009-0003-4000-8000-000000000008', 'bseb-10-sil-san', 'bseb-10-san-ch11', 'प्रलोभन वस्तु MCQ', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB 2022',
    'बूढ़े बाघ के हाथ में कुश के साथ क्या था?',
    'What did the old tiger hold along with Kusha grass to tempt passersby?',
    $json$[{"key":"A","text_hi":"ताँबे का कटोरा","text_en":"Copper bowl"},{"key":"B","text_hi":"मिट्टी का घड़ा","text_en":"Clay pot"},{"key":"C","text_hi":"चाँदी की अंगूठी","text_en":"Silver ring"},{"key":"D","text_hi":"सोने का कङ्गन (सुवर्णकङ्कणम्)","text_en":"Golden bangle (Suvarnakankana)"}]$json$::jsonb, 'D',
    '"इदं सुवर्णकङ्कणं गृह्यताम्"।', 'Translate "Suvarna-kankana".',
    'तालाब किनारे बैठा बूढ़ा बाघ हाथ में कुश और **सोने का कङ्गन (सुवर्णकङ्कणम्)** लिए हुए था।', 'He held a golden bangle (Suvarnakankana).',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000009-0003-4000-8000-000000000009', 'bseb-10-sil-san', 'bseb-10-san-ch11', 'कीचड़ प्रसंग MCQ', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2024',
    'पथिक कहाँ फँस गया था?',
    'Where did the greedy traveller get trapped?',
    $json$[{"key":"A","text_hi":"महापङ्क (गहरे कीचड़) में","text_en":"In deep mud (Mahapanka)"},{"key":"B","text_hi":"नदी की तेज धारा में","text_en":"Strong current"},{"key":"C","text_hi":"पहाड़ की गुफा में","text_en":"Mountain cave"},{"key":"D","text_hi":"घने जंगल की झाड़ी में","text_en":"Thick bushes"}]$json$::jsonb, 'A',
    'बाघ बोला — "अहह! _____ पतितोऽसि!"।', 'Fill the Sanskrit phrase "_____ patito-si".',
    'स्नान करने सरोवर में उतरते ही पथिक **महापङ्क (गहरे कीचड़)** में धँस गया।', 'He sank into deep impassable mud (Mahapanka).',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000009-0003-4000-8000-000000000010', 'bseb-10-sil-san', 'bseb-10-san-ch11', 'सूक्ति रिक्त-स्थान MCQ', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2021',
    '"दुर्भगाभरणप्रायो ज्ञानं भारः ____ विना" — इस श्लोक के रिक्त स्थान में सही पद क्या होगा?',
    'Fill in the blank of the Hitopadesha maxim: "Jnanam bharah _____ vina":',
    $json$[{"key":"A","text_hi":"धनं","text_en":"Dhanam"},{"key":"B","text_hi":"पुस्तकं","text_en":"Pustakam"},{"key":"C","text_hi":"क्रियां","text_en":"Kriyam (Practice/Action)"},{"key":"D","text_hi":"बलं","text_en":"Balam"}]$json$::jsonb, 'C',
    'बिना आचरण (कर्म) के ज्ञान बोझ के समान है।', '"Practice / Action".',
    '"ज्ञानं भारः क्रियां विना" — क्रिया (आचरण) के बिना ज्ञान बोझ मात्र है।', 'The missing word is "Kriyam" (action/practice).',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000009-0003-4000-8000-000000000011', 'bseb-10-sil-san', 'bseb-10-san-ch11', 'कौन्तेय व औषध MCQ', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2023',
    'बाघ द्वारा उद्धृत श्लोक "व्याधितस्यौषधं पथ्यं नीरुजस्य किमौषधैः" में किसे दवा की आवश्यकता होती है?',
    'Who needs medicine according to the verse quoted by the tiger ("Vyadhitasyausadham pathyam...")?',
    $json$[{"key":"A","text_hi":"स्वस्थ (नीरुज) व्यक्ति को","text_en":"Healthy person"},{"key":"B","text_hi":"रोगी (व्याधित) व्यक्ति को","text_en":"Sick person (Vyadhita)"},{"key":"C","text_hi":"धनवान व्यक्ति को","text_en":"Rich person"},{"key":"D","text_hi":"सोते हुए व्यक्ति को","text_en":"Sleeping person"}]$json$::jsonb, 'B',
    'श्लोक का प्रथम शब्द "व्याधितस्य" (बीमार/रोगी का) देखें।', 'Translate "Vyadhitasya".',
    'रोगी (**व्याधित**) के लिए ही औषधि उपयोगी होती है — इसी उपमा से बाघ ने कहा कि दान भी दरिद्र को देना चाहिए।', 'Medicine is beneficial only to the sick (Vyadhita).',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000009-0003-4000-8000-000000000012', 'bseb-10-sil-san', 'bseb-10-san-ch11', 'तद्धित प्रत्यय MCQ', 'PRACTICE', 'MCQ', 'TOPPER', 'BSEB 2024',
    'व्याघ्रपथिककथा में प्रयुक्त "कौन्तेयः" शब्द का प्रकृति-प्रत्यय विच्छेद क्या है?',
    'Choose the exact root + suffix of "Kaunteyah":',
    $json$[{"key":"A","text_hi":"कुन्ती + अण्","text_en":"Kunti + an"},{"key":"B","text_hi":"कुन्ती + त्व","text_en":"Kunti + tva"},{"key":"C","text_hi":"कुन्ती + मतुप्","text_en":"Kunti + matup"},{"key":"D","text_hi":"कुन्ती + ढक्","text_en":"Kunti + dhak"}]$json$::jsonb, 'D',
    'स्त्रीणां ढक् (स्त्रीवाचक शब्दों से अपत्य अर्थ में ढक् = एय आदेश)!', 'Patronymic suffix creating "-eya" from feminine "Kunti".',
    'कुन्ती + ढक् ("ढक्" का एय आदेश) से "कौन्तेयः" (कुन्ती का पुत्र) शब्द निष्पन्न होता है।', 'Kunti + dhak yields Kaunteyah.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000009-0003-4000-8000-000000000013', 'bseb-10-sil-san', 'bseb-10-san-ch11', 'Exam Pool: लेखक पहचान', 'EXAM_ONLY', 'MCQ', 'BOARD', 'BSEB 2022',
    'हितोपदेश (जिससे व्याघ्रपथिककथा संकलित है) के रचनाकार कौन हैं?',
    'Who is the author of Hitopadesha?',
    $json$[{"key":"A","text_hi":"नारायण पण्डित","text_en":"Narayana Pandita"},{"key":"B","text_hi":"विष्णु शर्मा","text_en":"Vishnu Sharma"},{"key":"C","text_hi":"भास","text_en":"Bhasa"},{"key":"D","text_hi":"विद्यापति","text_en":"Vidyapati"}]$json$::jsonb, 'A',
    'पञ्चतन्त्र के बाद प्रसिद्ध नीतिकथा संग्रह।', 'Composed Hitopadesha with Mitralabha section.',
    'हितोपदेश के रचयिता **नारायण पण्डित** हैं।', 'Narayana Pandita authored Hitopadesha.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000009-0003-4000-8000-000000000014', 'bseb-10-sil-san', 'bseb-10-san-ch11', 'Exam Pool: विनाश का कारण', 'EXAM_ONLY', 'MCQ', 'TOPPER', 'BSEB 2024',
    'व्याघ्रपथिककथा में पथिक की मृत्यु का मूल कारण क्या था?',
    'What was the root cause of the traveller’s death in Vyaghrapathikakatha?',
    $json$[{"key":"A","text_hi":"अधिक परिश्रम","text_en":"Hard work"},{"key":"B","text_hi":"दया","text_en":"Pity"},{"key":"C","text_hi":"लोभ (कङ्गन का लालच)","text_en":"Greed (for the golden bangle)"},{"key":"D","text_hi":"अज्ञानता केवल","text_en":"Total ignorance of tigers"}]$json$::jsonb, 'C',
    '"_____ तु लोभेन मग्नः पङ्के सुदुस्तरे"।', 'Overcame his initial caution.',
    'राहगीर ने स्वयं सोचा था कि बाघ हिंसक है, फिर भी **कङ्गन के लोभ** ने उसकी मति हर ली और वह कीचड़ में फँसकर मारा गया।', 'Greed (*Lobha*) for the golden bangle blinded him and caused his death.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000009-0003-4000-8000-000000000015', 'bseb-10-sil-san', 'bseb-10-san-ch11', 'लघु उत्तरीय (2 अंक)', 'PRACTICE', 'SHORT_2M', 'BOARD', 'BSEB 2024',
    'व्याघ्रपथिककथा पाठ से हमें क्या शिक्षा मिलती है? (हिंदी में लिखें)',
    'What moral lesson does Vyaghrapathikakatha teach us?',
    NULL, NULL,
    'लोभ से बचने, दुष्ट/हिंसक की मीठी बातों पर आँख मूँदकर भरोसा न करने और ज्ञान के व्यावहारिक प्रयोग को लिखें।', 'Highlight avoiding greed, checking deceptive offers, and applying knowledge.',
    NULL, NULL,
    'नारायण पण्डित रचित **"व्याघ्रपथिककथा"** हमें यह अमूल्य शिक्षा देती है कि **लोभ (लालच) सदैव विनाश का कारण बनता है**। हमें किसी दुष्ट या हिंसक स्वभाव वाले व्यक्ति के मीठे और धार्मिक आडम्बर से भरे वचनों पर बिना सोचे विश्वास नहीं करना चाहिए, तथा **अपने ज्ञान का व्यावहारिक उपयोग** (*ज्ञानं भारः क्रियां विना*) करना चाहिए।', '**"Vyaghrapathikakatha"** teaches that **greed leads straight to destruction**. One must never blindly trust sweet, pious-sounding promises from untrustworthy sources, and must apply knowledge wisely in action (*jnanam bharah kriyam vina*).',
    $json$[{"cue_hi":"लोभ विनाश का कारण (सुवर्णकङ्कण लोभ)","cue_en":"Greed brings ruin"},{"cue_hi":"कपटी पर अविश्वास व व्यावहारिक ज्ञान","cue_en":"Reject false piety; apply wisdom"}]$json$::jsonb,
    $json$[{"step_no":1,"marks":1,"criterion_hi":"लोभ से होने वाले विनाश का स्पष्ट उल्लेख","criterion_en":"States greed causes destruction"},{"step_no":2,"marks":1,"criterion_hi":"कपटी वचनों से सावधानी व व्यावहारिक ज्ञान की शिक्षा पर","criterion_en":"Mentions caution & applied wisdom"}]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000009-0003-4000-8000-000000000016', 'bseb-10-sil-san', 'bseb-10-san-ch11', 'दीर्घ / कथा-सारांश (5 अंक)', 'PRACTICE', 'LONG_5M', 'TOPPER', 'BSEB 2023',
    'हितोपदेश की "व्याघ्रपथिककथा" का सारांश अपने शब्दों में लिखते हुए इस कथा की प्रासंगिकता स्पष्ट करें।',
    'Summarize Hitopadesha’s Vyaghrapathikakatha and explain its relevance today.',
    NULL, NULL,
    'नारायण पण्डित, बूढ़े बाघ का कुश-कङ्गन जाल, धर्मोपदेश, सरोवर महापङ्क और सूक्तियों सहित निष्कर्ष लिखें।', 'Cover author, golden bait, pious quotes, mud trap, and contemporary relevance.',
    NULL, NULL,
    '**"व्याघ्रपथिककथा"** नारायण पण्डित रचित *हितोपदेश* के *मित्रलाभ* खण्ड की शिक्षाप्रद कहानी है:

1. **बाघ का प्रलोभन:** एक बूढ़ा, नख-दन्तहीन बाघ स्नान करके हाथ में कुश और **सोने का कङ्गन** लेकर तालाब किनारे बैठा था और पथिकों को मुफ्त दान लेने को पुकारता था।
2. **छलपूर्ण धर्मोपदेश:** पथिक ने पहले हिंसक जीव पर संदेह किया, किन्तु बाघ ने जवानी के पापों के प्रायश्चित व *"दरिद्रान् भर कौन्तेय"* जैसे श्लोक सुनाकर उसका विश्वास जीत लिया।
3. **महापङ्क में मृत्यु:** कङ्गन के लोभ में सरोवर में स्नान करने उतरा पथिक **गहरे कीचड़ (महापङ्क)** में फँस गया और बाघ ने सहायता का ढोंग कर उसे खा लिया।
4. **आज की प्रासंगिकता:** आज भी अनजान मुफ़्त उपहार व मीठे झूठ के जाल में फँसकर लोग ठगी का शिकार होते हैं। कथा हमें **लोभ त्यागने, विवेक जाँचने और आचरणयुक्त ज्ञान** की सीख देती है।', '**"Vyaghrapathikakatha"** from Narayana Pandita’s *Hitopadesha* warns against blind greed:

1. **The Bait:** A toothless tiger holding Kusha grass and a golden bangle called out by a pond offering free charity.
2. **The Trick:** Though initially suspicious, the traveller was swayed by the tiger’s pious quotes about helping the poor.
3. **The Trap:** Stepping into the pond to bathe before receiving the bangle, he sank into deep mud and was devoured.
4. **Relevance:** Just like modern "free prize" scams, greed destroys common sense; true wisdom lies in disciplined action.',
    $json$[{"cue_hi":"नारायण पण्डित · हितोपदेश (मित्रलाभ)","cue_en":"Author & book"},{"cue_hi":"कुश + सोने का कङ्गन + झूठा प्रायश्चित","cue_en":"Golden bait & pious lie"},{"cue_hi":"महापङ्क में फँसना व मृत्यु","cue_en":"Deep mud & doom"},{"cue_hi":"लोभ-त्याग व ज्ञानं भारः क्रियां विना","cue_en":"Modern moral & proverb"}]$json$::jsonb,
    $json$[{"step_no":1,"marks":1,"criterion_hi":"लेखक (नारायण पण्डित), ग्रन्थ (हितोपदेश) व जाल की भूमिका","criterion_en":"Author, book & tiger’s setup"},{"step_no":2,"marks":1.5,"criterion_hi":"बाघ का धर्म-ढोंग व पथिक की आरम्भिक शंका","criterion_en":"Pious deception & initial doubt"},{"step_no":3,"marks":1.5,"criterion_hi":"लोभ से सरोवर प्रवेश, महापङ्क पतन व वध","criterion_en":"Mud trap & tragic end"},{"step_no":4,"marks":1,"criterion_hi":"नीति-सूक्ति व वर्तमान प्रासंगिकता","criterion_en":"Moral maxim & modern relevance"}]$json$::jsonb,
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
-- CHAPTER 12: BSEB-10-SAN-CH12 — Karnasya Danavirata (Karna’s Heroic Generosity — Mahakavi Bhasa)
-- #############################################################################

INSERT INTO public.chapter_notes (
  chapter_id, mindmap_json, sections_json, board_capsule_json, quality_checks_json, status, version
) VALUES (
  'bseb-10-san-ch12',
  $json${
  "title_hi": "30-सेकंड माइंडमैप: कर्णस्य दानवीरता (भास)",
  "title_en": "30-Second Mindmap: Karna’s Heroic Charity",
  "read_time_seconds": 30,
  "central_node": {
    "id": "san12-root",
    "label_hi": "कर्णस्य दानवीरता",
    "label_en": "Karnasya Danavirata (Drama)",
    "subtitle_hi": "पीयूषम्-2, पाठ 12 · नाटककार: भास (एकाङ्की: कर्णभारम्)",
    "subtitle_en": "Piyusham-2, Ch 12 · Playwright: Bhasa (Karnabharam)"
  },
  "branches": [
    {
      "id": "san12-b1",
      "label_hi": "1. नाटककार, स्रोत व उद्देश्य",
      "label_en": "1. Playwright & Secret Plot",
      "color": "#1E3A8A",
      "children": [
        {
          "id": "san12-b1a",
          "label_hi": "रचयिता: महाकवि भास (13 नाटकों में से \"कर्णभारम्\" से संकलित; आधार: महाभारत)",
          "label_en": "Bhasa’s one-act play \"Karnabharam\" (based on Mahabharata)"
        },
        {
          "id": "san12-b1b",
          "label_hi": "ब्राह्मण वेश में शक्र (इन्द्र): अर्जुन की रक्षा हेतु कर्ण के जन्मजात कवच-कुण्डल माँगने आए!",
          "label_en": "Indra (Shakra) came disguised as a Brahmin to take Karna’s invincible armour for Arjuna"
        }
      ]
    },
    {
      "id": "san12-b2",
      "label_hi": "2. कर्ण के 7 क्रमशः दान-प्रस्ताव",
      "label_en": "2. Karna’s 7 Escalating Offers",
      "color": "#059669",
      "children": [
        {
          "id": "san12-b2a",
          "label_hi": "1. गोसहस्रम् (हज़ार गाय) · 2. बहुसहस्रं वाजिनाम् (घोड़े) · 3. वारणानाम् वृन्दम् (हाथी) · 4. अपर्याप्तं कनकम् (सोना)",
          "label_en": "Cows -> Horses -> Elephants -> Limitless Gold"
        },
        {
          "id": "san12-b2b",
          "label_hi": "5. जित्वा पृथ्वी (पृथ्वी) · 6. अग्निष्टोम फलम् · 7. मच्छिरः (मेरा सिर) — शक्र हर बार बोले: \"नेच्छामि!\"",
          "label_en": "Earth -> Yajna-fruit -> Own head — Shakra kept saying \"Nechchhami!\""
        }
      ]
    },
    {
      "id": "san12-b3",
      "label_hi": "3. कवच-कुण्डल दान व शल्य चेतावनी",
      "label_en": "3. Armour Gift & Shalya’s Warning",
      "color": "#D97706",
      "children": [
        {
          "id": "san12-b3a",
          "label_hi": "कवच-कुण्डल = कर्ण के देह के साथ जन्मे (सहजम्), जो देवासुर संग्राम में भी अभेद्य थे",
          "label_en": "Born attached to Karna’s body, impenetrable even to gods and demons"
        },
        {
          "id": "san12-b3b",
          "label_hi": "अंगराज कर्ण के सारथी \"शल्य\" ने रोका (\"न दातव्यम्!\"), पर कृष्ण-सदृश वचन से न डिगे",
          "label_en": "Charioteer Shalya pleaded \"Do not give!\", yet Karna stood firm on truth"
        }
      ]
    },
    {
      "id": "san12-b4",
      "label_hi": "4. अमर दान-श्लोक (\"हुतं च दत्तं च...\")",
      "label_en": "4. Immortal Closing Verse",
      "color": "#7C3AED",
      "children": [
        {
          "id": "san12-b4a",
          "label_hi": "\"शिक्षा क्षयं गच्छति कालपर्ययात्, सुबद्धमूला निपतन्ति पादपाः\"",
          "label_en": "Learning fades with time; firmly rooted trees fall; reservoirs dry up..."
        },
        {
          "id": "san12-b4b",
          "label_hi": "\"हुतं च दत्तं च तथैव तिष्ठति\" — यज्ञ और दान सदा अमर रहते हैं!",
          "label_en": "Only sacrifice and genuine charity endure eternally!"
        }
      ]
    }
  ]
}$json$::jsonb,
  $json$[
  {
    "id": "san12-sec1",
    "order": 1,
    "heading_hi": "1. ब्राह्मण रूपधारी शक्र की \"महत्तरा भिक्षा\" और कर्ण के सात अद्भुत दान-प्रस्ताव",
    "heading_en": "1. Disguised Indra’s \"Great Alms\" & Karna’s Escalating Generosity",
    "analogy_hi": "सोचिए किसी दरवाज़े पर कोई याचक आकर कहे — *\"हे राजा, मुझे बहुत बड़ी भिक्षा चाहिए!\"* एक सामान्य व्यक्ति एक रुपया दे, बड़ा दानी हज़ार रुपये दे — पर महाभारत के **दानवीर कर्ण (अंगदेश — आज के भागलपुर-मुंगेर क्षेत्र के राजा!)** ने गाय, घोड़े, हाथी, अपार सोना, पूरी धरती और अपना सिर तक दे देने को कहा — पर **शक्र (इन्द्र)** को तो केवल एक ही चीज़ चाहिए थी: कर्ण की जान बचाने वाले **कवच और कुण्डल**!",
    "analogy_en": "Remember how **Karna** ruled *Anga-desha* (right in Bihar’s Bhagalpur-Munger belt)! When disguised **Lord Indra (Shakra)** asked him for *\"mahattaram bhiksham\"*, Karna offered cows, horses, elephants, endless gold, the earth, and his own head — before joyfully cutting off his invincible body-armour (*Kavacha-Kundala*)!",
    "visual_diagram": {
      "type": "FLOWCHART",
      "title_hi": "कर्ण के दान-प्रस्तावों की 7 सीढ़ियाँ (हर बार इन्द्र का उत्तर: \"नेच्छामि!\")",
      "title_en": "Karna’s 7-Step Escalation vs Indra’s \"Nechchhami\" (I Do Not Want It)",
      "direction": "LR",
      "steps": [
        {
          "id": "kd-1",
          "label_hi": "1–2. गोसहस्र व वाजि",
          "label_en": "1–2. Cows & Horses",
          "detail_hi": "अग्निष्टोम फल वाली 1000 गायें व अनेक हज़ार घोड़े — शक्र: नेच्छामि",
          "detail_en": "1,000 cows & thousands of horses — Shakra: \"Nechchhami\"",
          "accent": "slate"
        },
        {
          "id": "kd-2",
          "label_hi": "3–4. वारण व कनक",
          "label_en": "3–4. Elephants & Gold",
          "detail_hi": "हाथियों का झुंड (वारणानाम् वृन्दम्) व अपर्याप्त सोना — शक्र: नेच्छामि",
          "detail_en": "Elephant herds & boundless gold — Shakra: \"Nechchhami\"",
          "accent": "amber"
        },
        {
          "id": "kd-3",
          "label_hi": "5–7. पृथ्वी, यज्ञ-फल, सिर",
          "label_en": "5–7. Earth, Merit, Head",
          "detail_hi": "पृथ्वी, अग्निष्टोम फल और अपना सिर तक — शक्र: नेच्छामि!",
          "detail_en": "Conquered earth, Yajna fruit & own head — Shakra: \"Nechchhami!\"",
          "accent": "indigo"
        },
        {
          "id": "kd-4",
          "label_hi": "8. देहसहज कवच-कुण्डल",
          "label_en": "8. Kavacha-Kundala",
          "detail_hi": "कर्ण ने तुरंत कहा: \"मेरा सहज कवच और कुण्डल सहर्ष ले लें (गृह्यताम्)!\"",
          "detail_en": "Karna instantly offered his innate protective armour & earrings!",
          "accent": "emerald"
        }
      ],
      "edges": [
        {
          "from": "kd-1",
          "to": "kd-2",
          "label_hi": "नेच्छामि",
          "label_en": "Refused"
        },
        {
          "from": "kd-2",
          "to": "kd-3",
          "label_hi": "नेच्छामि",
          "label_en": "Refused"
        },
        {
          "from": "kd-3",
          "to": "kd-4",
          "label_hi": "प्रसन्न शक्र",
          "label_en": "Goal reached"
        }
      ]
    },
    "concept_md_hi": "### नाटक के मुख्य संवाद (संस्कृत + हिंदी)\n- **शक्र का प्रवेश:** *\"भो कर्ण! महत्तरां भिक्षां याचे।\"* (हे कर्ण! मैं बहुत बड़ी भिक्षा माँगता हूँ।)\n- **कर्ण का सत्कार:** *\"सप्रीतोऽस्मि भगवन्! नमस्करोमि... किं दातव्यम्?\"* (हे भगवन्, मैं प्रसन्न हूँ; आपको प्रणाम, क्या दूँ?)\n- **दो प्रमुख आशीर्वाद-शंका (अति-महत्वपूर्ण MCQ):** जब शक्र केवल *भिक्षा* कहते हैं तो अन्य ऋषि *\"दीर्घायु हो\"* कहते हैं, पर शक्र **चुप** रहते हैं और मन में सोचते हैं — यदि *\"दीर्घायु हो\"* कह दिया तो कर्ण मरेगा नहीं, और न कहूँ तो वह मुझे मूर्ख समझेगा — अतः शक्र बोले: **\"सूर्य इव, चन्द्र इव, हिमवानिव, सागर इव तिष्ठतु ते यशः!\"** (तुम्हारा यश सूर्य, चन्द्र, हिमालय व समुद्र जैसा अमर रहे!) — आयु का नहीं, बल्कि **यश** का आशीर्वाद दिया!\n- **शील और सत्य:** शक्र ने पूछा *\"यदि कवच-कुण्डल न दोगे?\"* — पर कर्ण ने अपने सारथी **शल्यराज** के *\"अङ्गराज! न दातव्यम्, न दातव्यम्\"* रोकने पर भी दान दे दिया!",
    "concept_md_en": "### Subtle Dramatic Mastery of Bhasa\n- **Clever Blessing:** Shakra carefully avoided blessing Karna with *\"long life\"* (since he wanted Arjuna to defeat Karna) and instead blessed him: *\"May your fame endure like the Sun, Moon, Himalayas, and Ocean!\"*\n- **Charioteer Shalya’s Warning:** Realizing Indra’s trick, King Shalya cried *\"Angaraja! Do not give them!\"*, yet Karna chose immortal honour over mortal safety.",
    "exam_tip_hi": "पक्के बिहार बोर्ड प्रश्न: (1) **\"महत्तरां भिक्षां याचे\"** किसकी उक्ति है? → **शक्र (इन्द्र) की**! (2) **\"न दातव्यम्, न दातव्यम्\"** किसने कहा? → **शल्य ने**! (3) शक्र ने कर्ण को **\"दीर्घायु\"** की जगह किसका आशीर्वाद दिया? → **यश (कीर्ति) अमर रहने का**!",
    "exam_tip_en": "Lock all 3 quotes: *\"Mahattaram bhiksham yache\"* = **Shakra**; *\"Na datavyam\"* = **Shalya**; Blessing given = **Immortal Fame (Yashah)**, NOT long life!",
    "glossary_terms": [
      {
        "term_hi": "शक्रः (श-क्रः)",
        "term_en": "Shakrah",
        "pronunciation_hi": "शक्रः",
        "definition_hi": "देवराज इन्द्र (जो कर्ण से कवच-कुण्डल माँगने ब्राह्मण बनकर आए)।",
        "definition_en": "Lord Indra (disguised as a Brahmin)."
      },
      {
        "term_hi": "नेच्छामि (ने-च्छा-मि)",
        "term_en": "Nechchhami",
        "pronunciation_hi": "न + इच्छामि",
        "definition_hi": "नहीं चाहता हूँ (शक्र का बार-बार उत्तर)।",
        "definition_en": "I do not desire it (*Na + ichchhami*)."
      },
      {
        "term_hi": "वारणानाम् (वा-र-णा-नाम्)",
        "term_en": "Varananam",
        "pronunciation_hi": "वारणानाम्",
        "definition_hi": "हाथियों का (कर्ण अनेक हाथी दान करने को तैयार थे)।",
        "definition_en": "Of elephants."
      }
    ],
    "quick_check": {
      "q_hi": "कर्ण किस देश का राजा था और कर्ण की ओर से किसे रोकने की चेतावनी दी गई?",
      "q_en": "Karna was king of which region, and who tried to stop him from giving the Kavacha-Kundala?",
      "answer_hi": "कर्ण **अङ्गदेश (अङ्गराज)** का राजा था (सूर्यपुत्र व कुन्तीपुत्र); सारथी **शल्य** ने मना किया।",
      "answer_en": "Karna was **Angaraja** (king of Anga); **Shalya** tried to stop him."
    }
  },
  {
    "id": "san12-sec2",
    "order": 2,
    "heading_hi": "2. अमर दान-श्लोक (\"शिक्षा क्षयं गच्छति...\") — पदच्छेद, अन्वय व भावार्थ",
    "heading_en": "2. Karna’s Immortal Verse on Charity Beyond Time",
    "analogy_hi": "जब शल्य ने कहा कि कपटी इन्द्र तुम्हारा कवच लेकर तुम्हें युद्ध में मरवा देगा, तब कर्ण ने संसार के सबसे सुंदर श्लोकों में से एक कहा: *\"समय बीतने पर पढ़ाई भी भूल जाती है, बड़ी जड़ों वाले विशाल पेड़ भी गिर जाते हैं, तालाबों का पानी सूख जाता है — लेकिन किसी सुपात्र को दिया गया **सच्चा दान और होम (यज्ञ)** समय के साथ कभी नष्ट नहीं होता!\"*",
    "analogy_en": "To Shalya’s practical fear, Karna answered with immortal philosophy: book-learning decays, deep-rooted trees fall, lakes dry — **only true sacrifice and charity (*hutam cha dattam cha*) remain forever**!",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "कर्ण के अंतिम श्लोक की तुलना: क्या नश्वर है बनाम क्या अमर है?",
      "title_en": "Temporal vs Eternal in Karna’s Concluding Verse",
      "headers_hi": [
        "वस्तु / कर्म",
        "अवस्था (संस्कृत पद)",
        "अर्थ"
      ],
      "headers_en": [
        "Subject",
        "Fate in Verse",
        "Meaning"
      ],
      "rows": [
        {
          "cells_hi": [
            "शिक्षा (विद्या/अभ्यास)",
            "क्षयं गच्छति कालपर्ययात्",
            "समय बीतने पर क्षीण (कम/नष्ट) हो जाती है"
          ],
          "cells_en": [
            "Learning (Shiksha)",
            "Kshayam gachchhati",
            "Fades with the passage of time"
          ]
        },
        {
          "cells_hi": [
            "सुबद्धमूल वृक्ष (पादपाः)",
            "निपतन्ति (गिर जाते हैं)",
            "मजबूत जड़ वाले पेड़ भी समय से गिर जाते हैं"
          ],
          "cells_en": [
            "Deep-rooted Trees",
            "Nipatanti",
            "Eventually fall down"
          ]
        },
        {
          "cells_hi": [
            "जलाशय का जल (जलम्)",
            "शुष्यति जलस्थानगतम्",
            "तालाब-सरोवर में स्थित जल भी सूख जाता है"
          ],
          "cells_en": [
            "Water in Lakes",
            "Shushyati",
            "Dries up over time"
          ]
        },
        {
          "cells_hi": [
            "हुतं च दत्तं च (हवन व दान)",
            "तथैव तिष्ठति (अमर)",
            "यज्ञ और दान सदैव ज्यों का त्यों अमर रहता है!"
          ],
          "cells_en": [
            "Sacrifice & Charity",
            "Tathaiva tishthati",
            "Endures intact forever!"
          ]
        }
      ]
    },
    "concept_md_hi": "### कर्णस्य दानवीरता का सर्वप्रसिद्ध श्लोक (100% कंठस्थ करें)\n> **शिक्षा क्षयं गच्छति कालपर्ययात्**\n> **सुबद्धमूला निपतन्ति पादपाः।**\n> **जलं जलस्थानगतं च शुष्यति**\n> **हुतं च दत्तं च तथैव तिष्ठति।।**\n- **पदच्छेद:** शिक्षा क्षयं गच्छति काल-पर्ययात्, सुबद्धमूलाः निपतन्ति पादपाः। जलं जलस्थान-गतं च शुष्यति, हुतं च दत्तं च **तथा + एव** तिष्ठति।\n- **अन्वय:** कालपर्ययात् शिक्षा क्षयं गच्छति, सुबद्धमूलाः पादपाः निपतन्ति, जलस्थानगतं जलं च शुष्यति; (परं) हुतं च दत्तं च तथा एव तिष्ठति।\n- **भावार्थ:** समय के बीत जाने पर शिक्षा नष्ट (क्षीण) हो जाती है, अत्यधिक मजबूत जड़ों वाले वृक्ष भी गिर जाते हैं, जलाशय का जल भी सूख जाता है — परन्तु **यज्ञ (हुतम्) और दिया हुआ दान (दत्तम्) सदा वैसे ही अमर रहते हैं!** इसलिए *कवच व कुण्डल ग्रहण करें (गृह्यताम्)!*",
    "concept_md_en": "### The Immortal Shloka\n- *Shiksha kshayam gachchhati kalaparyayat, subaddhamula nipatanti padapah; Jalam jalasthanagatam cha shushyati, hutam cha dattam cha tathaiva tishthati.*\n- Karna then cheerfully removes his innate armour and earrings and hands them over to Shakra with *\"Grihyatam!\"*",
    "exam_tip_hi": "बार-बार पूछा गया श्लोक-प्रश्न: **समय बीतने पर किसका क्षय हो जाता है?** → **शिक्षा (विद्या)** का; और **अमर क्या रहता है?** → **हुतं च दत्तं च (हवन व दान)**!",
    "exam_tip_en": "Board favorite: Time erodes **Shiksha (learning)**; **Hutam & Dattam (sacrifice & charity)** endure forever!",
    "glossary_terms": [
      {
        "term_hi": "कालपर्ययात् (का-ल-प-र्य-या-त्)",
        "term_en": "Kalaparyayat",
        "pronunciation_hi": "कालपर्ययात्",
        "definition_hi": "समय के परिवर्तन / बीत जाने से।",
        "definition_en": "With the passage/turn of time."
      },
      {
        "term_hi": "तथैव (त-थै-व)",
        "term_en": "Tathaiva",
        "pronunciation_hi": "तथा + एव",
        "definition_hi": "वैसे ही / उसी रूप में (वृद्धि स्वर संधि)।",
        "definition_en": "Even so / remains unchanged."
      }
    ],
    "quick_check": {
      "q_hi": "\"कर्णभारम्\" नाटक किस महाकवि की रचना है और यह किस महाकाव्य पर आधारित है?",
      "q_en": "Who wrote the drama \"Karnabharam\", and on which epic is it based?",
      "answer_hi": "महाकवि **भास** की रचना है (उनके 13 रूपकों में से एक), तथा **महाभारत** पर आधारित है।",
      "answer_en": "By **Mahakavi Bhasa** (among his 13 plays), based on the **Mahabharata**."
    }
  },
  {
    "id": "san12-sec3",
    "order": 3,
    "heading_hi": "3. पाठगत प्रमुख संधि-विच्छेद, समास एवं नाट्य शब्दावली",
    "heading_en": "3. Key Sandhi, Samasa & Drama Grammar in Chapter 12",
    "analogy_hi": "महाकवि भास का नाटक छोटे, चुस्त संवादों के लिए प्रसिद्ध है — जैसे **मच्छिरः** (*मत् + शिरः*), **सप्रीतोऽस्मि** (*सप्रीतः + अस्मि*), **नेच्छामि** (*न + इच्छामि*), **तथैव** (*तथा + एव*)। परीक्षा में यह सीधे व्याकरण प्रश्नों में पूछे जाते हैं!",
    "analogy_en": "Bhasa’s crisp dramatic dialogues contain top-frequency Sandhis (*Nechchhami, Tathaiva, Machchhirah, Saprito-smi*) tested directly in grammar MCQs.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "कर्णस्य दानवीरता के प्रमुख संधि-विच्छेद व शब्द-विश्लेषण",
      "title_en": "Key Sandhis & Compounds in Chapter 12",
      "headers_hi": [
        "संयुक्त पद",
        "विच्छेद / विग्रह",
        "व्याकरण प्रकार"
      ],
      "headers_en": [
        "Word",
        "Split / Breakdown",
        "Grammar Type"
      ],
      "rows": [
        {
          "cells_hi": [
            "नेच्छामि",
            "न + इच्छामि",
            "गुण स्वर संधि (अ + इ = ए)"
          ],
          "cells_en": [
            "Nechchhami",
            "Na + ichchhami",
            "Guna Svara Sandhi"
          ]
        },
        {
          "cells_hi": [
            "तथैव",
            "तथा + एव",
            "वृद्धि स्वर संधि (आ + ए = ऐ)"
          ],
          "cells_en": [
            "Tathaiva",
            "Tatha + eva",
            "Vriddhi Svara Sandhi"
          ]
        },
        {
          "cells_hi": [
            "मच्छिरः",
            "मत् + शिरः (मेरा सिर)",
            "श्चुत्व व छत्व व्यंजन संधि"
          ],
          "cells_en": [
            "Machchhirah",
            "Mat + shirah",
            "Chhatva Consonant Sandhi"
          ]
        },
        {
          "cells_hi": [
            "सप्रीतोऽस्मि",
            "सप्रीतः + अस्मि",
            "विसर्ग + पूर्वरूप संधि"
          ],
          "cells_en": [
            "Saprito-smi",
            "Sapritah + asmi",
            "Visarga + Purvarupa"
          ]
        },
        {
          "cells_hi": [
            "दानवीरः",
            "दाने वीरः (दान में वीर)",
            "सप्तमी तत्पुरुष समास"
          ],
          "cells_en": [
            "Danavirah",
            "Dane virah",
            "Saptami Tatpurusha"
          ]
        }
      ]
    },
    "concept_md_hi": "### नाटक के महत्वपूर्ण पात्र एवं गुण\n- **कर्ण किसका पक्षधर था?** → **कौरव पक्ष** (दुर्योधन का मित्र) से युद्ध करता था।\n- **कर्ण के माता-पिता:** माता **कुन्ती**, पिता **सूर्य** (*अतः वह सूर्यपुत्र और कुन्तीपुत्र कहलाता है*)।\n- **कवच-कुण्डल की विशेषता:** शरीर के साथ ही उत्पन्न (*देहेन सहैव उत्पन्नम् = सहजम्*) और देवासुरों से भी अभेद्य थे!",
    "concept_md_en": "### Essential Character Context\n- Fighting on the **Kaurava** side, **Karna** was the son of **Kunti and Surya**, protected by *Sahaja* (inborn) **Kavacha and Kundala**.",
    "exam_tip_hi": "पक्के जोड़े: **गोसहस्रम्** (हज़ार गाय) → **नेच्छामि**; **अग्निष्टोम फल** → **वाजि/गो दान**; **कर्ण किस पक्ष से युद्ध करता था?** → **कौरव पक्ष से**!",
    "exam_tip_en": "Lock: Karna fought on the **Kaurava** side; he was son of **Kunti** and **Surya**.",
    "glossary_terms": [
      {
        "term_hi": "सहजम् (स-ह-जम्)",
        "term_en": "Sahajam",
        "pronunciation_hi": "सहजम्",
        "definition_hi": "शरीर के साथ ही जन्म से उत्पन्न (कवच व कुण्डल)।",
        "definition_en": "Innate / born together with the body."
      },
      {
        "term_hi": "पादपाः (पा-द-पाः)",
        "term_en": "Padapah",
        "pronunciation_hi": "पादपाः",
        "definition_hi": "वृक्ष / पेड़ (पैरों अर्थात् जड़ों से जल पीने वाले)।",
        "definition_en": "Trees."
      }
    ],
    "quick_check": {
      "q_hi": "\"नेच्छामि\" और \"तथैव\" किस संधि के उदाहरण हैं?",
      "q_en": "Which Sandhi rules apply to \"Nechchhami\" and \"Tathaiva\"?",
      "answer_hi": "नेच्छामि (**न + इच्छामि**) = **गुण स्वर संधि**; तथैव (**तथा + एव**) = **वृद्धि स्वर संधि**।",
      "answer_en": "Nechchhami = **Guna Sandhi**; Tathaiva = **Vriddhi Sandhi**."
    }
  },
  {
    "id": "san12-sec4",
    "order": 4,
    "heading_hi": "4. बिहार बोर्ड 2-अंकीय व 5-अंकीय उत्तर-निर्माण (दानवीर कर्ण)",
    "heading_en": "4. BSEB 2-Mark & 5-Mark Strategy on Karna’s Heroic Charity",
    "analogy_hi": "बिहार के अपने अङ्गप्रदेश (भागलपुर-मुंगेर) से जुड़े अंगराज कर्ण पर 2 या 5 अंक का प्रश्न लगभग हर साल आता है — यदि आप **क्रम से 6 प्रस्ताव + कवच-कुण्डल + \"शिक्षा क्षयं गच्छति\" श्लोक** लिखें, तो उत्तर 10/10 बन जाता है!",
    "analogy_en": "Listing the sequence of offers, Indra’s purpose, Shalya’s objection, and the closing verse turns any Karna essay into a 5/5 masterpiece.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "कर्णस्य दानवीरता के प्रमुख बोर्ड प्रश्नोत्तर बिंदु",
      "title_en": "Key Q&A Structure for Chapter 12",
      "headers_hi": [
        "बोर्ड प्रश्न",
        "2 सटीक उत्तर बिंदु"
      ],
      "headers_en": [
        "Question",
        "2 Key Points"
      ],
      "rows": [
        {
          "cells_hi": [
            "इन्द्र (शक्र) कर्ण के पास कवच-कुण्डल लेने क्यों आए थे?",
            "1. अर्जुन की सहायता करने (ताकि युद्ध में कर्ण अभेद्य न रहे)। 2. इसलिए उन्होंने ब्राह्मण का छद्म वेश धारण किया।"
          ],
          "cells_en": [
            "Why did Indra come disguised?",
            "1. To help Arjuna by stripping Karna’s invincible protection. 2. Came disguised as a Brahmin beggar."
          ]
        },
        {
          "cells_hi": [
            "कर्ण ने दान में शक्र को क्या-क्या देना चाहा व अंततः क्या दिया?",
            "1. गोसहस्र, घोड़े, हाथी, सोना, पृथ्वी, अग्निष्टोम फल और सिर — सब पर \"नेच्छामि\"। 2. अंत में अपने जन्मजात कवच-कुण्डल दान कर दिए।"
          ],
          "cells_en": [
            "What did Karna offer & finally give?",
            "1. Cows, horses, elephants, gold, earth & head — all refused. 2. Finally gave his innate Kavacha-Kundala."
          ]
        }
      ]
    },
    "concept_md_hi": "### 2-अंकीय मॉडल उत्तर\n- **प्रश्न: कवच और कुण्डल की क्या विशेषता थी?**\n  - **उत्तर:** कर्ण के कवच और कुण्डल **उनके शरीर के साथ ही जन्म से उत्पन्न (सहज)** थे। वे इतने शक्तिशाली और अभेद्य थे कि उनके रहते देवताओं और असुरों द्वारा भी **कर्ण का वध नहीं किया जा सकता था**। फिर भी याचक इन्द्र के माँगने पर कर्ण ने उन्हें सहर्ष दान कर दिया।",
    "concept_md_en": "### Model Note\n- The Kavacha and Kundala were *deha-sahaja* (inborn with Karna’s skin) and impenetrable to even gods and demons.",
    "exam_tip_hi": "नाम कभी न भूलें: नाटक का नाम = **कर्णभारम्**, रचयिता = **भास**, कर्ण का राज्य = **अङ्गदेश**, याचक = **शक्र (इन्द्र)**, सारथी = **शल्य**!",
    "exam_tip_en": "Check every character name: Play = **Karnabharam**, Author = **Bhasa**, Beggar = **Shakra/Indra**, Charioteer = **Shalya**.",
    "glossary_terms": [
      {
        "term_hi": "अभेद्यम् (अ-भे-द्यम्)",
        "term_en": "Abhedyam",
        "pronunciation_hi": "अभेद्यम्",
        "definition_hi": "जिसे भेदा (काटा या तोड़ा) न जा सके।",
        "definition_en": "Impenetrable / invincible."
      },
      {
        "term_hi": "याचकः (या-च-कः)",
        "term_en": "Yachakah",
        "pronunciation_hi": "याचकः",
        "definition_hi": "भिक्षा माँगने वाला (यहाँ छद्मवेशी शक्र/इन्द्र)।",
        "definition_en": "Beggar / seeker."
      }
    ],
    "quick_check": {
      "q_hi": "दानवीर कर्ण ने शक्र को सबसे पहले क्या देना चाहा और अंतिम रूप से क्या दिया?",
      "q_en": "What was Karna’s first offer to Shakra, and what did he finally donate?",
      "answer_hi": "सबसे पहले **हज़ार गायें (गोसहस्रम्)** देना चाहा और अंततः अपने **कवच और कुण्डल** दान किए।",
      "answer_en": "First offered **a thousand cows (Gosahasram)**; finally gave his **Kavacha and Kundala**."
    }
  }
]$json$::jsonb,
  $json${
  "important_formulas": [],
  "key_dates_or_facts": [
    {
      "tag": "नाटक व कवि",
      "fact_hi": "रचयिता: महाकवि भास (13 रूपकों में प्रसिद्ध एकाङ्की \"कर्णभारम्\" से संकलित)।",
      "fact_en": "By Mahakavi Bhasa, from his play Karnabharam."
    },
    {
      "tag": "पात्र परिचय",
      "fact_hi": "कर्ण (अङ्गराज, कुन्ती-सूर्यपुत्र, कौरव पक्ष); याचक = शक्र (इन्द्र); सारथी = शल्य।",
      "fact_en": "Karna (Kaurava side), Shakra (Indra), Shalya (charioteer)."
    },
    {
      "tag": "भिक्षा संवाद",
      "fact_hi": "शक्र: \"महत्तरां भिक्षां याचे\" → गाय, घोड़े, हाथी, कनक, पृथ्वी, सिर सब पर \"नेच्छामि\" → अंत में कवच-कुण्डल।",
      "fact_en": "7 offers refused (\"Nechchhami\") until Kavacha-Kundala."
    },
    {
      "tag": "आशीर्वाद रहस्य",
      "fact_hi": "इन्द्र ने \"दीर्घायु\" न कहकर सूर्य-चन्द्र-हिमालय-सागर समान \"यश\" स्थिर रहने का आशीर्वाद दिया।",
      "fact_en": "Indra blessed fame (Yashah), avoiding \"long life\"."
    },
    {
      "tag": "अमर श्लोक",
      "fact_hi": "\"शिक्षा क्षयं गच्छति... हुतं च दत्तं च तथैव तिष्ठति।\" — यज्ञ और दान अमर रहते हैं।",
      "fact_en": "Learning fades with time; sacrifice and charity endure forever."
    }
  ],
  "common_bseb_mistakes": [
    {
      "mistake_hi": "कर्ण को \"पाण्डव पक्ष\" का योद्धा लिख देना (कुन्तीपुत्र होने के भ्रम में)।",
      "mistake_en": "Stating Karna fought on the Pandava side because Kunti was his mother.",
      "fix_hi": "जन्म कुन्ती से हुआ पर महाभारत युद्ध में कर्ण **कौरव पक्ष (दुर्योधन के मित्र)** से लड़ते थे!",
      "fix_en": "Karna was Kunti’s son, yet fought on the **Kaurava** side as Duryodhana’s friend!"
    },
    {
      "mistake_hi": "\"कर्णभारम्\" का लेखक कालिदास या व्यास लिख देना।",
      "mistake_en": "Attributing Karnabharam to Kalidasa or Vyasa.",
      "fix_hi": "कथा महाभारत की है, पर **\"कर्णभारम्\" नाटक के रचयिता महाकवि भास** हैं!",
      "fix_en": "The play *Karnabharam* was written by **Mahakavi Bhasa**!"
    }
  ],
  "high_yield_pyq_topics": [
    {
      "topic_hi": "दानवीर कर्ण द्वारा कवच-कुण्डल दान व शक्र का उद्देश्य",
      "topic_en": "Karna’s Kavacha-Kundala Donation & Indra’s Motive",
      "years": [
        "2021",
        "2023",
        "2024"
      ],
      "expected_marks": 5
    },
    {
      "topic_hi": "भास (कर्णभारम्), शल्य-रोक, और \"शिक्षा क्षयं गच्छति...\" श्लोक",
      "topic_en": "Bhasa, Shalya & Concluding Verse on Charity",
      "years": [
        "2020",
        "2022",
        "2024"
      ],
      "expected_marks": 2
    }
  ]
}$json$::jsonb,
  $json${"hindi_reviewed":true,"english_reviewed":true,"visuals_count":4,"analogy_count":4,"bseb_pyq_mapped":true,"syllabus_year":"2026-27"}$json$::jsonb,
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
  'bseb-10-san-ch12',
  2,
  'छात्र "कर्णभारम्" नाटक के संवाद-अभिनय द्वारा कर्ण की दानवीरता, भास की नाट्य-कला व अमर दान-श्लोक की व्याख्या कर सकेंगे।',
  'Students will enact Bhasa’s dramatic dialogue, trace Karna’s 7 escalating offers, and analyze the closing verse.',
  $json$[
  {
    "period_no": 1,
    "duration_mins": 40,
    "phase_hi": "महाकवि भास परिचय, नाट्य-पाठ व शक्र का रहस्य",
    "phase_en": "Introducing Bhasa, Karnabharam & Disguised Indra",
    "teacher_action_hi": "बताएँ कि अङ्गदेश (भागलपुर क्षेत्र) के राजा कर्ण से जुड़े भास के नाटक में कैसे देवराज इन्द्र अर्जुन की खातिर भिक्षु बने। तीन छात्रों (कर्ण, शक्र, शल्य) से नाटक के आरम्भिक संवाद पढ़वाएँ।",
    "teacher_action_en": "Mention Anga-desha’s link to Bihar, introduce Bhasa, and have 3 students read the opening lines of Karna, Shakra, and Shalya.",
    "student_check_hi": "पूछें: \"इन्द्र ने कर्ण को दीर्घायु होने का आशीर्वाद क्यों नहीं दिया?\"",
    "student_check_en": "Ask why Indra avoided blessing Karna with long life."
  },
  {
    "period_no": 2,
    "duration_mins": 40,
    "phase_hi": "दान-प्रस्ताव सीढ़ी, \"शिक्षा क्षयं गच्छति\" श्लोक व 5M लेखन",
    "phase_en": "Escalation Ladder, Immortal Verse & Exam Prep",
    "teacher_action_hi": "बोर्ड पर गोसहस्र से कवच-कुण्डल तक 7-8 चरण बनाएँ। \"शिक्षा क्षयं गच्छति...\" श्लोक का सस्वर पाठ कराकर अर्थ समझाएँ कि केवल ज्ञान ही नहीं, परोपकार व दान ही जीवन को अमर बनाते हैं।",
    "teacher_action_en": "Map Karna’s escalating offers on board, chant the final shloka, and guide 2M/5M answers.",
    "student_check_hi": "अंतिम पंक्ति दोहरवाएँ: \"हुतं च दत्तं च तथैव तिष्ठति\"।",
    "student_check_en": "Have class recite and translate \"Hutam cha dattam cha tathaiva tishthati\"."
  }
]$json$::jsonb,
  $json$[
  {
    "heading_hi": "ब्लैकबोर्ड कर्णस्य दानवीरता सार",
    "heading_en": "Blackboard Chapter 12 Reference",
    "points_hi": [
      "नाटककार: महाकवि भास | नाटक: कर्णभारम् | महाभारत कथा (कर्ण = कौरव पक्ष, कुन्ती-सूर्यपुत्र)",
      "याचक: ब्राह्मण वेश में शक्र (इन्द्र) — अर्जुन की सहायता हेतु | सारथी: शल्य (बोले: न दातव्यम्)",
      "प्रस्ताव: गोसहस्र → घोड़े → हाथी → कनक → पृथ्वी → अग्निष्टोम फल → सिर → कवच-कुण्डल (सहज)",
      "सन्देश: \"हुतं च दत्तं च तथैव तिष्ठति\" | संधि: नेच्छामि = न + इच्छामि, तथैव = तथा + एव"
    ],
    "points_en": [
      "Bhasa | Karnabharam | Karna (Kaurava side), Indra (Shakra), Shalya",
      "Offers refused until innate Kavacha-Kundala",
      "Verse: Learning fades, sacrifice & charity endure forever"
    ]
  }
]$json$::jsonb,
  $json$[
  {
    "title_hi": "कर्णभारम् एकाङ्की कक्षा-मंचन (3 पात्र: कर्ण, शक्र, शल्य)",
    "title_en": "3-Character Classroom Enactment of Karnabharam",
    "materials_hi": "पाठ्यपुस्तक के संवाद",
    "materials_en": "Textbook dialogue lines",
    "steps_hi": "तीन छात्र आगे आकर \"महत्तरां भिक्षां याचे\" से \"गृह्यताम्\" तक नाटक बोलें; कक्षा हर प्रस्ताव पर एक स्वर में \"नेच्छामि\" बोले!",
    "steps_en": "3 students play Karna, Shakra, and Shalya while the class echoes \"Nechchhami\" until Kavacha-Kundala."
  }
]$json$::jsonb,
  $json$[
  {
    "level": "FOUNDATION",
    "task_hi": "\"शिक्षा क्षयं गच्छति...\" श्लोक को कंठस्थ कर शुद्ध लिखें तथा उसका हिंदी भावार्थ लिखें।",
    "task_en": "Write the \"Shiksha kshayam gachchhati...\" verse cleanly with its Hindi meaning."
  },
  {
    "level": "BOARD",
    "task_hi": "\"शक्र कौन थे और क्या लेकर गए?\" तथा \"नेच्छामि/तथैव\" की संधि कर 2-अंकीय उत्तर लिखें।",
    "task_en": "Answer who Shakra was, split Nechchhami/Tathaiva, and solve a 2-mark question."
  },
  {
    "level": "CHALLENGE",
    "task_hi": "महाकवि भास की नाट्य-कला के आधार पर \"दानवीर कर्ण\" का 5-अंकीय चरित्र-चित्रण लिखें।",
    "task_en": "Write a 5-mark character sketch of Danavira Karna."
  }
]$json$::jsonb,
  $json$[
  {
    "misconception_hi": "छात्र समझते हैं कि कर्ण कवच-कुण्डल के बदले धन या राज्य चाहते थे।",
    "misconception_en": "Students think Karna bargained for something in return.",
    "correction_hi": "स्पष्ट बताएँ: याचक का सत्कार करते हुए कर्ण ने निःस्वार्थ व बिना किसी बदले की आशा के अपना प्राण-रक्षक कवच दान किया!",
    "correction_en": "Clarify: Karna asked for nothing in return; he sacrificed life-saving armour purely to keep his vow of generosity."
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
    '10000009-0004-4000-8000-000000000001', 'bseb-10-sil-san', 'bseb-10-san-ch12', 'नाटक व पात्र परिचय', 'PRACTICE', 'FLASHCARD', 'FOUNDATION', 'BSEB 2023',
    'कर्णस्य दानवीरता के नाटककार, नाटक, याचक और सारथी कौन हैं?',
    'Name the playwright, play, disguised beggar, and Karna’s charioteer in Chapter 12.',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "FLASHCARD",
  "front_hi": "कर्णस्य दानवीरता किस नाटक से है, लेखक कौन हैं, तथा ब्राह्मण-याचक और सारथी कौन थे?",
  "front_en": "Identify playwright, play, disguised beggar, and charioteer in Chapter 12.",
  "back_hi": "नाटककार: महाकवि भास · नाटक: कर्णभारम् · याचक: शक्र (इन्द्र, ब्राह्मण वेश में) · सारथी: शल्य।",
  "back_en": "Playwright: Bhasa · Play: Karnabharam · Beggar: Shakra (Indra) · Charioteer: Shalya.",
  "pronunciation_hi": "म-हा-क-वि भा-स · क-र्ण-भा-र-म् · श-क्रः (इ-न्द्रः) · श-ल्यः",
  "mnemonic_hi": "भास ने रचा \"कर्णभारम्\"; इन्द्र माँगने आए; शल्य ने रोका!",
  "mnemonic_en": "Bhasa -> Karnabharam; Shakra begged; Shalya warned!"
}$json$::jsonb,
    true
  ),
  (
    '10000009-0004-4000-8000-000000000002', 'bseb-10-sil-san', 'bseb-10-san-ch12', 'अमर दान-श्लोक', 'PRACTICE', 'FLASHCARD', 'FOUNDATION', NULL,
    'कर्ण के अनुसार समय के साथ क्या क्षीण होता है और क्या सदैव बना रहता है?',
    'What decays with time, and what remains permanent according to Karna’s concluding verse?',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "FLASHCARD",
  "front_hi": "\"शिक्षा क्षयं गच्छति...\" श्लोक के अनुसार समय से क्या नष्ट होता है और क्या हमेशा रहता है?",
  "front_en": "Contrast what perishes vs what endures forever in Karna’s closing verse.",
  "back_hi": "नष्ट/क्षीण: शिक्षा, जड़ वाले पेड़ (पादपाः) व जलाशय का जल · अमर/स्थायी: हुतं च दत्तं च (हवन/यज्ञ तथा सच्चा दान)।",
  "back_en": "Fades/perishes: learning, trees & reservoir water · Endures forever: sacrifice (Hutam) & charity (Dattam).",
  "pronunciation_hi": "हु-तं च द-त्तं च त-थै-व ति-ष्ठ-ति",
  "mnemonic_hi": "सब सूखे-गिरेगा, पर \"हुतं च दत्तं च तथैव तिष्ठति\" (दान सदा अमर रहेगा)!",
  "mnemonic_en": "Only \"Hutam cha dattam cha\" stays forever!"
}$json$::jsonb,
    true
  ),
  (
    '10000009-0004-4000-8000-000000000003', 'bseb-10-sil-san', 'bseb-10-san-ch12', 'संवाद एवं पात्र मिलान', 'PRACTICE', 'MATCH_PAIRS', 'FOUNDATION', 'BSEB 2024',
    'कर्णस्य दानवीरता के प्रमुख संवादों को उनके सही वक्ता/अर्थ से मिलाएँ:',
    'Match each famous quote or term from Chapter 12 with its exact speaker/meaning:',
    NULL, NULL,
    'महत्तरां भिक्षां याचे, न दातव्यम्, गोसहस्र व हुतं च दत्तं च देखें।', 'Match Shakra, Shalya, first offer, and closing moral.',
    'शक्र = महत्तरां भिक्षां याचे + नेच्छामि, शल्य = न दातव्यम्, प्रथम प्रस्ताव = गोसहस्र, अमर = हुतं च दत्तं च।', 'All 4 match Mahakavi Bhasa’s Karnabharam.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "MATCH_PAIRS",
  "instruction_hi": "सही जोड़े मिलाएँ",
  "instruction_en": "Match dialogues & details of Karnasya Danavirata",
  "pairs": [
    {
      "id": "s12-m1",
      "left_hi": "शक्रः (ब्राह्मणवेशी इन्द्रः)",
      "left_en": "Shakra (Indra)",
      "right_hi": "महत्तरां भिक्षां याचे / नेच्छामि",
      "right_en": "Requested great alms / refused prior offers"
    },
    {
      "id": "s12-m2",
      "left_hi": "शल्यः (सारथी)",
      "left_en": "Shalya (Charioteer)",
      "right_hi": "अङ्गराज! न दातव्यम्, न दातव्यम्",
      "right_en": "Warned Karna: Do not give it!"
    },
    {
      "id": "s12-m3",
      "left_hi": "कर्णस्य प्रथमः प्रस्तावः",
      "left_en": "Karna’s 1st Offer",
      "right_hi": "गोसहस्रम् (अग्निष्टोम फल सहित 1000 गायें)",
      "right_en": "1,000 cows (Gosahasram)"
    },
    {
      "id": "s12-m4",
      "left_hi": "हुतं च दत्तं च",
      "left_en": "Hutam cha dattam cha",
      "right_hi": "तथैव तिष्ठति (यज्ञ व दान सदा अमर)",
      "right_en": "Endures forever intact"
    }
  ]
}$json$::jsonb,
    true
  ),
  (
    '10000009-0004-4000-8000-000000000004', 'bseb-10-sil-san', 'bseb-10-san-ch12', 'अमर श्लोकांश 1', 'PRACTICE', 'SENTENCE_BUILDER', 'FOUNDATION', 'BSEB 2023',
    'अमर दान-पंक्ति सजाएँ: "यज्ञ (हवन) और दान वैसे ही (अमर) रहते हैं।"',
    'Assemble the immortal closing phrase: "Sacrifice and charity endure just as they are."',
    NULL, NULL,
    'अंतिम चरण के शब्द "हुतं च दत्तं च तथा एव तिष्ठति" क्रम से जोड़ें।', 'Order: "हुतं च दत्तं च तथा एव तिष्ठति".',
    'मूल पंक्ति: "हुतं च दत्तं च तथा एव तिष्ठति" (संधि: तथैव)।', 'Exact closing line: "हुतं च दत्तं च तथा एव तिष्ठति".',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SENTENCE_BUILDER",
  "prompt_hi": "यज्ञ और दान सदा वैसे ही अमर रहते हैं।",
  "prompt_en": "Build the final half-line of Karna’s immortal verse",
  "grammar_formula": "कृदन्त (हुतम्) + च + दत्तम् + च + अव्यय (तथा एव) + क्रिया (तिष्ठति)",
  "tokens": [
    "हुतं",
    "च",
    "दत्तं",
    "च",
    "तथा",
    "एव",
    "तिष्ठति"
  ],
  "distractors": [
    "क्षयति",
    "नश्यति"
  ],
  "correct_sentence": "हुतं च दत्तं च तथा एव तिष्ठति",
  "pronunciation_hi": "हु-तं च द-त्तं च त-थै-व ति-ष्ठ-ति"
}$json$::jsonb,
    true
  ),
  (
    '10000009-0004-4000-8000-000000000005', 'bseb-10-sil-san', 'bseb-10-san-ch12', 'नाट्य संवाद 2', 'PRACTICE', 'SENTENCE_BUILDER', 'BOARD', NULL,
    'शक्र का प्रसिद्ध संवाद बनाएँ: "हे कर्ण! मैं बहुत बड़ी भिक्षा माँगता हूँ।"',
    'Arrange Shakra’s opening appeal to Karna:',
    NULL, NULL,
    'सम्बोधन "भो कर्ण" से आरम्भ कर "महत्तरां भिक्षां याचे" रखें।', 'Order: "भो कर्ण महत्तरां भिक्षां याचे".',
    'सही नाटकीय संवाद: "भो कर्ण महत्तरां भिक्षां याचे"।', 'Exact opening request: "भो कर्ण महत्तरां भिक्षां याचे".',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SENTENCE_BUILDER",
  "prompt_hi": "हे कर्ण! मैं अत्यन्त बड़ी भिक्षा माँगता हूँ।",
  "prompt_en": "Build Shakra’s opening dialogue from Karnabharam",
  "grammar_formula": "सम्बोधन (भो कर्ण) + विशेषण (महत्तराम्) + कर्म (भिक्षाम्) + क्रिया (याचे)",
  "tokens": [
    "भो",
    "कर्ण",
    "महत्तरां",
    "भिक्षां",
    "याचे"
  ],
  "distractors": [
    "अल्पाम्",
    "ददामि"
  ],
  "correct_sentence": "भो कर्ण महत्तरां भिक्षां याचे",
  "pronunciation_hi": "भो क-र्ण म-ह-त्त-रां भि-क्षां या-चे"
}$json$::jsonb,
    true
  ),
  (
    '10000009-0004-4000-8000-000000000006', 'bseb-10-sil-san', 'bseb-10-san-ch12', 'नाट्य विश्लेषण लैब', 'PRACTICE', 'SCENARIO_LAB', 'BOARD', 'BSEB 2024',
    'कवच-कुण्डल माँगने आए छद्मवेशी शक्र (इन्द्र) ने कर्ण को "दीर्घायु हो" आशीर्वाद क्यों नहीं दिया?',
    'Why did disguised Shakra carefully avoid blessing Karna with "May you live long"?',
    NULL, NULL,
    'युद्ध में अर्जुन की विजय सुनिश्चित करना तथा झूठा आशीर्वाद न देना सोचें।', 'Consider Indra’s goal to let Arjuna defeat Karna in war.',
    'शक्र जानते थे कि "दीर्घायु" कहने से कर्ण युद्ध में अवध्य रहेगा और अर्जुन की विजय नहीं हो पाएगी; इसलिए उन्होंने सूर्य-चन्द्र जैसा "यश" स्थिर रहने का आशीर्वाद दिया।', 'Blessing long life would thwart Arjuna; silence would expose him — so Indra blessed immortal fame instead.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SCENARIO_LAB",
  "variant": "PICTURE_GRAMMAR",
  "scene_title_hi": "महाकवि भास की सूक्ष्म नाट्य-बुद्धि: आशीर्वाद का रहस्य",
  "scene_title_en": "Bhasa’s Dramatic Subtext: Why No Blessing of Long Life?",
  "prompt_hi": "शक्र (इन्द्र) ने दीर्घायु का आशीर्वाद न देकर कर्ण को क्या कहा और क्यों?",
  "prompt_en": "Select the accurate explanation of Shakra’s clever blessing:",
  "scene_diagram": null,
  "choices": [
    {
      "id": "c1",
      "icon": "FileText",
      "label_hi": "शक्र को संस्कृत में \"दीर्घायु\" बोलना नहीं आता था।",
      "label_en": "Shakra forgot the word for long life."
    },
    {
      "id": "c2",
      "icon": "PenTool",
      "label_hi": "कर्ण ने स्वयं कहा था कि मुझे कोई भी आशीर्वाद नहीं चाहिए।",
      "label_en": "Karna strictly refused all blessings."
    },
    {
      "id": "c3",
      "icon": "MessageSquare",
      "label_hi": "शक्र कर्ण को दीर्घायु बनाकर कौरवों को जिताना चाहते थे।",
      "label_en": "Indra wanted the Kauravas to win the war."
    },
    {
      "id": "c4",
      "icon": "Sparkles",
      "label_hi": "दीर्घायु होने पर कर्ण मारा न जाता, इसलिए अर्जुन के हित में शक्र ने सूर्य-चन्द्र समान \"यश\" रहने का आशीर्वाद दिया।",
      "label_en": "To help Arjuna, Indra avoided long life and instead blessed Karna’s fame to shine like Sun and Moon."
    }
  ],
  "correct_choice_id": "c4"
}$json$::jsonb,
    true
  ),
  (
    '10000009-0004-4000-8000-000000000007', 'bseb-10-sil-san', 'bseb-10-san-ch12', 'नाटककार MCQ', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB 2023',
    'कर्णस्य दानवीरता पाठ किस नाटक से और किस महाकवि की रचना से लिया गया है?',
    'Which poet wrote the play from which "Karnasya Danavirata" is taken?',
    $json$[{"key":"A","text_hi":"कालिदास (अभिज्ञानशाकुन्तलम्)","text_en":"Kalidasa"},{"key":"B","text_hi":"महाकवि भास (कर्णभारम्)","text_en":"Mahakavi Bhasa (Karnabharam)"},{"key":"C","text_hi":"भवभूति (उत्तररामचरितम्)","text_en":"Bhavabhuti"},{"key":"D","text_hi":"शूद्रक (मृच्छकटिकम्)","text_en":"Shudraka"}]$json$::jsonb, 'B',
    '13 प्रसिद्ध संस्कृत नाटकों के रचयिता का एकाङ्की।', 'Composed 13 classical Sanskrit dramas including Karnabharam.',
    'कर्णस्य दानवीरता महाकवि **भास** रचित **"कर्णभारम्"** एकाङ्की नाटक का अंश है।', 'It comes from Mahakavi Bhasa’s play Karnabharam.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000009-0004-4000-8000-000000000008', 'bseb-10-sil-san', 'bseb-10-san-ch12', 'अन्तिम दान MCQ', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB 2022',
    'कर्ण ने याचक शक्र (इन्द्र) को अंत में क्या दान कर दिया?',
    'What did Karna finally gift to Shakra (Indra)?',
    $json$[{"key":"A","text_hi":"केवल एक हज़ार गायें","text_en":"Only 1,000 cows"},{"key":"B","text_hi":"केवल अपना रथ","text_en":"Only his chariot"},{"key":"C","text_hi":"अपने जन्मजात कवच और कुण्डल","text_en":"His inborn Kavacha and Kundala"},{"key":"D","text_hi":"केवल सुवर्णकङ्कण","text_en":"Golden bangle only"}]$json$::jsonb, 'C',
    'जो उनके शरीर के साथ ही जन्मे थे और देवासुरों से भी अभेद्य थे।', 'His innate protective armour and earrings.',
    'सात प्रस्ताव ठुकराए जाने के बाद कर्ण ने अपने शरीर के सहज **कवच और कुण्डल** दान में दे दिए।', 'Karna generously donated his innate Kavacha and Kundala.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000009-0004-4000-8000-000000000009', 'bseb-10-sil-san', 'bseb-10-san-ch12', 'भिक्षुक रूप MCQ', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2024',
    'कवच-कुण्डल माँगने के लिए इन्द्र (शक्र) किस वेश में कर्ण के पास आए थे?',
    'In what disguise did Indra approach Karna to beg for his Kavacha and Kundala?',
    $json$[{"key":"A","text_hi":"ब्राह्मण के वेश में","text_en":"Disguised as a Brahmin"},{"key":"B","text_hi":"सैनिक के वेश में","text_en":"As a soldier"},{"key":"C","text_hi":"राजा के वेश में","text_en":"As a king"},{"key":"D","text_hi":"व्यापारी के वेश में","text_en":"As a merchant"}]$json$::jsonb, 'A',
    'नाट्य निर्देश में "ब्राह्मणरूपेण शक्रः प्रविशति" लिखा है।', 'Stage direction: "Brahmanarupena Shakrah".',
    'इन्द्र देवराज होते हुए भी याचक **ब्राह्मण के छद्म वेश** में प्रवेश करते हैं।', 'Indra entered disguised as a Brahmin beggar.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000009-0004-4000-8000-000000000010', 'bseb-10-sil-san', 'bseb-10-san-ch12', 'शल्य चेतावनी MCQ', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2021',
    '"अङ्गराज! न दातव्यम्, न दातव्यम्" (हे अंगराज! मत दीजिए) — यह कर्ण से किसने कहा?',
    'Who urged Karna "Do not give! Do not give!" when he prepared to gift his armour?',
    $json$[{"key":"A","text_hi":"दुर्योधन ने","text_en":"Duryodhana"},{"key":"B","text_hi":"द्रोणाचार्य ने","text_en":"Dronacharya"},{"key":"C","text_hi":"भीष्म ने","text_en":"Bhishma"},{"key":"D","text_hi":"शल्य ने","text_en":"Shalya"}]$json$::jsonb, 'D',
    'युद्धभूमि में कर्ण के रथ के सारथी बने मद्रराज।', 'Karna’s charioteer King Shalya.',
    'कर्ण के सारथी **शल्य** ने शक्र का कपट भाँपकर कहा — *"न दातव्यम्, न दातव्यम्"*!', 'Charioteer Shalya begged him not to give away his armour.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000009-0004-4000-8000-000000000011', 'bseb-10-sil-san', 'bseb-10-san-ch12', 'युद्ध पक्ष व कुल MCQ', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2023',
    'महाभारत युद्ध में कर्ण किसके पक्ष से युद्ध लड़ते थे?',
    'On whose side did Karna fight in the Mahabharata war?',
    $json$[{"key":"A","text_hi":"पाण्डव पक्ष से","text_en":"Pandavas"},{"key":"B","text_hi":"कौरव पक्ष से","text_en":"Kauravas"},{"key":"C","text_hi":"मगध पक्ष से","text_en":"Magadha"},{"key":"D","text_hi":"किसी भी पक्ष से नहीं","text_en":"Neither side"}]$json$::jsonb, 'B',
    'दुर्योधन ने उन्हें अंगदेश का राजा बनाया था; इसी कारण शक्र अर्जुन की मदद करने आए।', 'Friend of Duryodhana and rival of Arjuna.',
    'कर्ण कुन्तीपुत्र होते हुए भी मित्रता के कारण **कौरव पक्ष** से युद्ध करते थे।', 'Karna fought on the Kaurava side.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000009-0004-4000-8000-000000000012', 'bseb-10-sil-san', 'bseb-10-san-ch12', 'संधि व श्लोक MCQ', 'PRACTICE', 'MCQ', 'TOPPER', 'BSEB 2024',
    'कर्ण के अनुसार समय बीतने पर (कालपर्ययात्) क्या क्षीण हो जाती है और क्या ज्यों का त्यों रहता है?',
    'What decays with time, whereas sacrifice and charity remain intact?',
    $json$[{"key":"A","text_hi":"शिक्षा क्षीण हो जाती है; हुतं व दत्तं (यज्ञ व दान) स्थिर रहता है","text_en":"Learning decays; Sacrifice & charity remain forever"},{"key":"B","text_hi":"दान क्षीण होता है; धन स्थिर रहता है","text_en":"Charity fades; money stays"},{"key":"C","text_hi":"हवन नष्ट होता है; वृक्ष अमर रहते हैं","text_en":"Trees stay forever"},{"key":"D","text_hi":"समुद्र बढ़ता है; कीर्ति मिटती है","text_en":"Fame fades"}]$json$::jsonb, 'A',
    '"शिक्षा क्षयं गच्छति कालपर्ययात्... हुतं च दत्तं च तथैव तिष्ठति"।', 'Match the first quarter and last quarter of the concluding verse.',
    'श्लोक के अनुसार समय के साथ **शिक्षा** क्षय हो जाती है, जबकि **यज्ञ (हुतम्) और दान (दत्तम्)** सदैव अमर रहते हैं।', 'Time erodes learning (*Shiksha*), whereas *Hutam* and *Dattam* endure forever.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000009-0004-4000-8000-000000000013', 'bseb-10-sil-san', 'bseb-10-san-ch12', 'Exam Pool: प्रथम दान', 'EXAM_ONLY', 'MCQ', 'BOARD', 'BSEB 2022',
    'शक्र के भिक्षा माँगने पर कर्ण ने सबसे पहले क्या देने की पेशकश की थी?',
    'What was the very first gift Karna offered when Shakra asked for alms?',
    $json$[{"key":"A","text_hi":"पृथ्वी","text_en":"Whole earth"},{"key":"B","text_hi":"अपना सिर","text_en":"His own head"},{"key":"C","text_hi":"गोसहस्रम् (हज़ार गायें)","text_en":"1,000 cows (Gosahasram)"},{"key":"D","text_hi":"हाथियों का झुंड","text_en":"Herd of elephants"}]$json$::jsonb, 'C',
    'अग्निष्टोम फल देने वाली एक हज़ार गायें ("गोसहस्रं ददामि")!', 'One thousand cows carrying Agnishtoma merit.',
    'कर्ण ने सर्वप्रथम **"गोसहस्रम्"** (हज़ार गायें) देने का प्रस्ताव रखा।', 'Karna first offered 1,000 cows (Gosahasram).',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000009-0004-4000-8000-000000000014', 'bseb-10-sil-san', 'bseb-10-san-ch12', 'Exam Pool: नेच्छामि संधि', 'EXAM_ONLY', 'MCQ', 'TOPPER', 'BSEB 2024',
    'शक्र बार-बार "नेच्छामि" बोलते रहे — "नेच्छामि" शब्द का सही संधि-विच्छेद क्या है?',
    'What is the exact Sandhi split of Shakra’s repeated reply "Nechchhami"?',
    $json$[{"key":"A","text_hi":"ने + इच्छामि","text_en":"Ne + ichchhami"},{"key":"B","text_hi":"न + च्छामि","text_en":"Na + chchhami"},{"key":"C","text_hi":"नै + इच्छामि","text_en":"Nai + ichchhami"},{"key":"D","text_hi":"न + इच्छामि","text_en":"Na + ichchhami"}]$json$::jsonb, 'D',
    'अ + इ = ए (गुण स्वर संधि — "नहीं चाहता हूँ")।', 'Guna Svara Sandhi (अ + इ = ए).',
    'न + इच्छामि में आद्गुणः से अ + इ = ए होकर "नेच्छामि" बनता है।', 'Na + ichchhami forms Nechchhami via Guna Sandhi.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000009-0004-4000-8000-000000000015', 'bseb-10-sil-san', 'bseb-10-san-ch12', 'लघु उत्तरीय (2 अंक)', 'PRACTICE', 'SHORT_2M', 'BOARD', 'BSEB 2024',
    'दानवीर कर्ण ने शक्र (इन्द्र) को कवच और कुण्डल क्यों दे दिए, जबकि शल्य ने उन्हें रोका था?',
    'Why did generous Karna still give his Kavacha and Kundala to Shakra despite Shalya’s warning?',
    NULL, NULL,
    'याचक को निराश न करने के व्रत और "हुतं च दत्तं च तथैव तिष्ठति" सिद्धांत को लिखें।', 'Mention his vow of charity and belief that sacrifice & charity endure past mortality.',
    NULL, NULL,
    'कर्ण एक सच्चे दानवीर थे। जब शक्र ने भिक्षा में कुछ भी स्वीकार न किया और केवल जन्मजात कवच-कुण्डल चाहे, तब सारथी शल्य के मना करने पर भी कर्ण ने कहा — **समय के साथ शिक्षा, वृक्ष और जल सब नष्ट हो जाते हैं, किन्तु यज्ञ (हुतम्) और दिया गया दान (दत्तम्) सदैव अमर रहते हैं।** अपने यश और दान-व्रत की रक्षा के लिए उन्होंने अपने प्राणों की परवाह न कर कवच-कुण्डल दान कर दिए।', 'Even though Shalya warned him of Indra’s trick, Karna valued his vow of charity and immortal fame above physical safety. Quoting that learning, trees, and lakes vanish while **sacrifice (*hutam*) and charity (*dattam*) endure forever**, he gladly surrendered his invincible Kavacha and Kundala.',
    $json$[{"cue_hi":"दानवीर का प्रण: याचक को खाली हाथ न भेजना","cue_en":"Never refuse a genuine beggar"},{"cue_hi":"हुतं च दत्तं च तथैव तिष्ठति","cue_en":"Charity endures forever"}]$json$::jsonb,
    $json$[{"step_no":1,"marks":1,"criterion_hi":"कर्ण के दानव्रत व शल्य के निषेध के बावजूद निर्णय का उल्लेख","criterion_en":"Mentions Karna’s vow despite Shalya’s plea"},{"step_no":2,"marks":1,"criterion_hi":"\"शिक्षा क्षयं गच्छति... हुतं च दत्तं च\" सिद्धांत लिखने पर","criterion_en":"Explains immortality of charity"}]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000009-0004-4000-8000-000000000016', 'bseb-10-sil-san', 'bseb-10-san-ch12', 'दीर्घ / चरित्र-चित्रण (5 अंक)', 'PRACTICE', 'LONG_5M', 'TOPPER', 'BSEB 2023',
    '"कर्णस्य दानवीरता" पाठ के आधार पर कर्ण की दानशीलता का सविस्तार वर्णन करें।',
    'Give a detailed account of Karna’s heroic generosity based on Bhasa’s Karnasya Danavirata.',
    NULL, NULL,
    'भास (कर्णभारम्), इन्द्र का छल, गो-अश्व-हाथी-कनक-पृथ्वी-सिर प्रस्ताव, शल्य-रोक, कवच-कुण्डल दान व अंतिम श्लोक लिखें।', 'Include Bhasa’s play, Indra’s disguise, the 7 offers, Shalya, armour gift & closing verse.',
    NULL, NULL,
    'महाकवि **भास** रचित **"कर्णभारम्"** एकाङ्की से संकलित **"कर्णस्य दानवीरता"** पाठ में अङ्गराज कर्ण के महादानी चरित्र का अद्भुत वर्णन है:

1. **इन्द्र की कूटनीति:** महाभारत युद्ध में अर्जुन की रक्षा के लिए इन्द्र ब्राह्मण वेश में कर्ण के पास जाकर *"महत्तरां भिक्षां याचे"* कहते हैं।
2. **निःसंकोच दान-प्रस्ताव:** कर्ण याचक को खाली न भेजते हुए क्रमशः **एक हज़ार गायें, अनेक घोड़े, हाथियों के झुण्ड, अपार सोना, जीती हुई पृथ्वी, अग्निष्टोम फल और अपना सिर** तक देने को तत्पर हो जाते हैं — पर शक्र हर बार *"नेच्छामि"* कहकर मना करते हैं।
3. **कवच-कुण्डल का महादान:** अंत में कर्ण जब अपने देह के साथ जन्मे अभेद्य **कवच और कुण्डल** देने लगते हैं, तब सारथी **शल्य** उन्हें रोकते हैं।
4. **अमर जीवन-दर्शन:** कर्ण *"शिक्षा क्षयं गच्छति... हुतं च दत्तं च तथैव तिष्ठति"* कहते हुए समझाते हैं कि सब कुछ नाशवान है, केवल यज्ञ और दान अमर रहते हैं — और हँसते हुए अपने कवच-कुण्डल इन्द्र को सौंप देते हैं।', 'Extracted from Mahakavi **Bhasa’s** play *Karnabharam*, **"Karnasya Danavirata"** immortalizes Karna’s peerless generosity:

1. **Indra’s Plot:** Disguised as a Brahmin beggar (*Shakra*), Indra approaches Karna on Arjuna’s behalf demanding a massive alms.
2. **Escalating Offers:** Karna spontaneously offers 1,000 cows, horses, elephants, endless gold, the earth, Yajna fruit, and even his own head — Indra rejects all (*"Nechchhami"*).
3. **Ultimate Sacrifice:** Ignoring charioteer Shalya’s urgent plea (*"Na datavyam"*), Karna joyfully removes his inborn impenetrable Kavacha and Kundala.
4. **Philosophy:** Declaring *"Learning fades, trees fall, waters dry, yet sacrifice and charity stand forever"*, Karna earns eternal glory as Danavira.',
    $json$[{"cue_hi":"भास (कर्णभारम्) + ब्राह्मणवेशी शक्र","cue_en":"Playwright & disguised Indra"},{"cue_hi":"गाय से सिर तक 7 प्रस्ताव + नेच्छामि","cue_en":"7 escalating offers"},{"cue_hi":"शल्य की चेतावनी व अभेद्य कवच-कुण्डल दान","cue_en":"Shalya & armour gift"},{"cue_hi":"हुतं च दत्तं च तथैव तिष्ठति","cue_en":"Immortal charity verse"}]$json$::jsonb,
    $json$[{"step_no":1,"marks":1,"criterion_hi":"भास, कर्णभारम् व शक्र के आने का उद्देश्य","criterion_en":"Author, play & Indra’s motive"},{"step_no":2,"marks":1.5,"criterion_hi":"गाय-घोड़े-हाथी-सोना-पृथ्वी-सिर प्रस्तावों का क्रम","criterion_en":"Sequence of escalating offers"},{"step_no":3,"marks":1.5,"criterion_hi":"शल्य की रोक के बाद भी कवच-कुण्डल दान","criterion_en":"Shalya’s warning & armour sacrifice"},{"step_no":4,"marks":1,"criterion_hi":"\"शिक्षा क्षयं गच्छति...\" श्लोक भाव व निष्कर्ष","criterion_en":"Closing verse philosophy"}]$json$::jsonb,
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
-- CHAPTER 13: BSEB-10-SAN-CH13 — Vishwashantih (World Peace, Vasudhaiva Kutumbakam & Non-Enmity)
-- #############################################################################

INSERT INTO public.chapter_notes (
  chapter_id, mindmap_json, sections_json, board_capsule_json, quality_checks_json, status, version
) VALUES (
  'bseb-10-san-ch13',
  $json${
  "title_hi": "30-सेकंड माइंडमैप: विश्वशान्तिः",
  "title_en": "30-Second Mindmap: World Peace (Vishwashantih)",
  "read_time_seconds": 30,
  "central_node": {
    "id": "san13-root",
    "label_hi": "विश्वशान्तिः",
    "label_en": "World Peace & Global Family",
    "subtitle_hi": "पीयूषम्-2, पाठ 13 · आदर्श: \"वसुधैव कुटुम्बकम्\"",
    "subtitle_en": "Piyusham-2, Ch 13 · Ideal: \"Vasudhaiva Kutumbakam\""
  },
  "branches": [
    {
      "id": "san13-b1",
      "label_hi": "1. अशान्ति के 2 मूल कारण",
      "label_en": "1. Two Root Causes of Unrest",
      "color": "#1E3A8A",
      "children": [
        {
          "id": "san13-b1a",
          "label_hi": "द्वेष (नफ़रत/वैर) और असहिष्णुता (दूसरों की उन्नति न सह पाना) — ईर्ष्या की जननी!",
          "label_en": "Hatred (Dvesha) and Intolerance (Asahishnuta) — breeding jealousy & conflict"
        },
        {
          "id": "san13-b1b",
          "label_hi": "शान्ति-विरोधी शस्त्र: स्वार्थ (स्वार्थपरता), अभिमान व अहंकार — महाविध्वंसक अस्त्रों की होड़",
          "label_en": "Selfishness & arms race threaten global peace"
        }
      ]
    },
    {
      "id": "san13-b2",
      "label_hi": "2. भगवान बुद्ध का उपदेश",
      "label_en": "2. Lord Buddha’s Prescription",
      "color": "#059669",
      "children": [
        {
          "id": "san13-b2a",
          "label_hi": "\"वैरेण वैरस्य शमनम् असम्भवम्\" — बैर से बैर कभी शान्त नहीं होता!",
          "label_en": "Enmity can never be calmed by enmity"
        },
        {
          "id": "san13-b2b",
          "label_hi": "\"अवैरेण, करुणया, मैत्रीभावेन च वैरस्य शान्तिः भवति\" — प्रेम, करुणा व मित्रता से शान्ति!",
          "label_en": "Only non-enmity, compassion & friendliness bring peace"
        }
      ]
    },
    {
      "id": "san13-b3",
      "label_hi": "3. वसुधैव कुटुम्बकम् श्लोक",
      "label_en": "3. Vasudhaiva Kutumbakam",
      "color": "#D97706",
      "children": [
        {
          "id": "san13-b3a",
          "label_hi": "\"अयं निजः परो वेति गणना लघुचेतसाम्\" (यह मेरा, वह पराया — छोटे मन वालों की सोच)",
          "label_en": "\"Mine vs theirs\" is the calculation of narrow-minded people"
        },
        {
          "id": "san13-b3b",
          "label_hi": "\"उदारचरितानां तु वसुधैव कुटुम्बकम्\" (उदार हृदयों के लिए पूरी पृथ्वी ही परिवार है!)",
          "label_en": "For noble hearts, the entire Earth is one family!"
        }
      ]
    },
    {
      "id": "san13-b4",
      "label_hi": "4. विश्वशान्ति के व्यावहारिक उपाय",
      "label_en": "4. Practical Paths to Peace",
      "color": "#7C3AED",
      "children": [
        {
          "id": "san13-b4a",
          "label_hi": "संकटकाल में एक देश द्वारा दूसरे देश को सहायता (सहायता सामग्री व ज्ञान का प्रेषण)",
          "label_en": "Mutual aid among nations during disasters"
        },
        {
          "id": "san13-b4b",
          "label_hi": "केवल उपदेश नहीं, बल्कि जीवन में आचरण (आचरणं विना ज्ञानं निष्फलम्) व संयुक्त राष्ट्र प्रयास",
          "label_en": "Practice over mere preaching + global cooperation (UN)"
        }
      ]
    }
  ]
}$json$::jsonb,
  $json$[
  {
    "id": "san13-sec1",
    "order": 1,
    "heading_hi": "1. वर्तमान विश्व का संकट: अशान्ति के दो कारण (द्वेष एवं असहिष्णुता) व ईर्ष्या",
    "heading_en": "1. Twin Causes of Unrest (Hatred & Intolerance) and Cycle of Jealousy",
    "analogy_hi": "आज दुनिया में हर देश अपने पड़ोसी से डरता है और घातक हथियार बना रहा है — ठीक वैसे ही जैसे दो पड़ोसी एक-दूसरे की तरक्की से जलें! पाठ **विश्वशान्तिः** साफ बताता है कि विश्व में अशान्ति का कारण **बन्दूक या पैसा नहीं**, बल्कि मनुष्य के भीतर के दो ज़हर हैं: **द्वेष (दुश्मनी)** और **असहिष्णुता (दूसरों की उन्नति न देख पाना)**!",
    "analogy_en": "Nations stockpile deadly weapons not because the Earth lacks resources, but due to two inner poisons identified cleanly in Chapter 13: **Dvesha (enmity/hatred)** and **Asahishnuta (intolerance)**!",
    "visual_diagram": {
      "type": "FLOWCHART",
      "title_hi": "अशान्ति का विष-चक्र बनाम विश्वशान्ति का समाधान-चक्र",
      "title_en": "Cycle of Unrest vs Solution Path of Peace",
      "direction": "LR",
      "steps": [
        {
          "id": "vs-1",
          "label_hi": "1. द्वेष व असहिष्णुता",
          "label_en": "1. Hatred & Intolerance",
          "detail_hi": "एक देश दूसरे देश की उन्नति देख सह नहीं पाता (असहिष्णुता)",
          "detail_en": "Inability to bear another nation’s progress",
          "accent": "amber"
        },
        {
          "id": "vs-2",
          "label_hi": "2. ईर्ष्या व स्वार्थपरता",
          "label_en": "2. Jealousy & Selfishness",
          "detail_hi": "असहिष्णुता ईर्ष्या को जन्म देती है और अहंकार बढ़ाती है",
          "detail_en": "Intolerance breeds envy and blind self-interest",
          "accent": "slate"
        },
        {
          "id": "vs-3",
          "label_hi": "3. बुद्ध का उपदेश",
          "label_en": "3. Non-Enmity Remedy",
          "detail_hi": "अवैरेण, करुणया मैत्रीभावेन च वैरस्य शमनम् (प्रेम से बैर मिटाना)",
          "detail_en": "Overcome hatred via compassion and friendship",
          "accent": "indigo"
        },
        {
          "id": "vs-4",
          "label_hi": "4. वसुधैव कुटुम्बकम्",
          "label_en": "4. One Global Family",
          "detail_hi": "परोपकार और संकटकाल में परस्पर सहायता से विश्व-शान्ति",
          "detail_en": "Selfless mutual aid unites the whole Earth",
          "accent": "emerald"
        }
      ],
      "edges": [
        {
          "from": "vs-1",
          "to": "vs-2",
          "label_hi": "बढ़ता तनाव",
          "label_en": "Escalation"
        },
        {
          "from": "vs-2",
          "to": "vs-3",
          "label_hi": "समाधान",
          "label_en": "Remedy"
        },
        {
          "from": "vs-3",
          "to": "vs-4",
          "label_hi": "स्थायी शान्ति",
          "label_en": "Peace"
        }
      ]
    },
    "concept_md_hi": "### पाठ के मूल संस्कृत वाक्य एवं अर्थ\n- **अशान्ति के दो कारण:** *\"वस्तुतः अशान्तेः द्वे कारणे स्तः — द्वेषः असहिष्णुता च।\"* (अशान्ति के दो कारण हैं — **द्वेष और असहिष्णुता**)।\n- **असहिष्णुता का जन्म:** *\"एकः देशः अपरस्य देशस्य उत्कर्षं दृष्ट्वा द्वेष्टि... परस्य उत्कर्षम् असहमानाः...\"* — एक देश दूसरे की उन्नति को सहन नहीं करता, यही असहिष्णुता को जन्म देती है और दोनों **ईर्ष्या** से भर जाते हैं।\n- **विनाशक अस्त्रों का भय:** विश्व में विध्वंसक अस्त्रों की होड़ के कारण आज **मानवता के विनाश (मानवतायाः नाशस्य भयम्)** का संकट खड़ा है।",
    "concept_md_en": "### Root Causes Analyzed in Prose\n- Text states explicitly: *Ashanteh dve karane stah — Dveshah Asahishnuta cha.*\n- One nation envying another’s progress fuels mutual hatred and an arms race endangering humanity itself.",
    "exam_tip_hi": "100% गारंटीड बोर्ड प्रश्न: **अशान्ति के कितने कारण हैं?** → **दो (द्वेष और असहिष्णुता)**! और **ईर्ष्या किसे जन्म देती है?** → **असहिष्णुता को (या द्वेष से असहिष्णुता जन्म लेती है)**!",
    "exam_tip_en": "Top MCQ anchor: **2 causes of unrest** = **Dvesha (Hatred)** and **Asahishnuta (Intolerance)**.",
    "glossary_terms": [
      {
        "term_hi": "असहिष्णुता (अ-स-हि-ष्णु-ता)",
        "term_en": "Asahishnuta",
        "pronunciation_hi": "असहिष्णुता",
        "definition_hi": "दूसरे की बात या उन्नति को सहन न करने की प्रवृत्ति (अ + सहिष्णुता)।",
        "definition_en": "Intolerance / inability to endure another’s success."
      },
      {
        "term_hi": "उत्कर्षः (उ-त्क-र्षः)",
        "term_en": "Utkarsh",
        "pronunciation_hi": "उत्कर्षः",
        "definition_hi": "उन्नति / प्रगति (एक देश दूसरे के उत्कर्ष से द्वेष करता है)।",
        "definition_en": "Progress / prosperity / rise."
      }
    ],
    "quick_check": {
      "q_hi": "विश्वशान्तिः पाठ के अनुसार अशान्ति के दो मूल कारण कौन-कौन से हैं?",
      "q_en": "According to Vishwashantih, what are the two main causes of global unrest?",
      "answer_hi": "**द्वेष (वैर)** और **असहिष्णुता**।",
      "answer_en": "**Dvesha (hatred)** and **Asahishnuta (intolerance)**."
    }
  },
  {
    "id": "san13-sec2",
    "order": 2,
    "heading_hi": "2. \"वसुधैव कुटुम्बकम्\" श्लोक — पदच्छेद, अन्वय, शब्दार्थ व भगवान बुद्ध का उपदेश",
    "heading_en": "2. \"Vasudhaiva Kutumbakam\" Shloka & Lord Buddha’s Golden Remedy",
    "analogy_hi": "भारत की संसद व जी-20 जैसे अंतर्राष्ट्रीय मंचों पर गूँजने वाला कालजयी श्लोक **\"अयं निजः परो वेति... वसुधैव कुटुम्बकम्\"** इसी पाठ का हृदय है! जब आप अपने गाँव-मोहल्ले से लेकर पूरे विश्व को **अपना परिवार** मान लेते हैं, तभी वैर खत्म होता है — और भगवान बुद्ध कहते हैं: *\"नफ़रत को नफ़रत से नहीं, केवल प्रेम व करुणा से मिटाया जा सकता है!\"*",
    "analogy_en": "India’s timeless global motto **\"Vasudhaiva Kutumbakam\"** sits at the center of this chapter — reminding every student that dividing the world into *\"mine vs stranger\"* is small-minded, while noble souls treat Earth as one family.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "संकुचित सोच बनाम उदार विश्व-दृष्टि (\"वसुधैव कुटुम्बकम्\")",
      "title_en": "Narrow Thinking vs Noble Vision in Vishwashantih",
      "headers_hi": [
        "तुलना बिन्दु",
        "लघुचेतस् (छोटी सोच वाले)",
        "उदारचरित (महान हृदय वाले)"
      ],
      "headers_en": [
        "Dimension",
        "Small-Minded (Laghuchenas)",
        "Noble-Hearted (Udaracharita)"
      ],
      "rows": [
        {
          "cells_hi": [
            "दृष्टिकोण",
            "\"अयं निजः परो वा\" (यह मेरा, वह पराया)",
            "\"वसुधैव कुटुम्बकम्\" (पूरी धरती ही परिवार)"
          ],
          "cells_en": [
            "Worldview",
            "\"This is mine, that is another’s\"",
            "\"The whole Earth is my family\""
          ]
        },
        {
          "cells_hi": [
            "वैर का उत्तर",
            "बैर का बदला बैर से (अशान्ति बढ़ेगी)",
            "अवैर, करुणा और मैत्रीभाव (बुद्ध का मार्ग)"
          ],
          "cells_en": [
            "Response to Enmity",
            "Retaliation & arms escalation",
            "Non-enmity, compassion & amity (Buddha)"
          ]
        },
        {
          "cells_hi": [
            "संकट में कर्म",
            "स्वार्थपरता व उपेक्षा",
            "परोपकार और दूसरे राष्ट्र को सहायता सामग्री भेजना"
          ],
          "cells_en": [
            "Crisis Action",
            "Selfishness & indifference",
            "Selfless relief aid to suffering nations"
          ]
        }
      ]
    },
    "concept_md_hi": "### प्रसिद्ध श्लोक (पदच्छेद, अन्वय व भावार्थ)\n> **अयं निजः परो वेति गणना लघुचेतसाम्।**\n> **उदारचरितानां तु वसुधैव कुटुम्बकम्।।**\n- **पदच्छेद:** अयम् निजः परः **वा + इति** गणना लघु-चेतसाम्। उदार-चरितानाम् तु **वसुधा + एव** कुटुम्बकम्।\n- **अन्वय:** अयं निजः (अस्ति) परः वा (अस्ति) इति गणना लघुचेतसाम् (भवति); उदारचरितानां तु वसुधा एव कुटुम्बकम् (भवति)।\n- **भावार्थ:** \"यह अपना है और वह पराया है\" — ऐसी गिनती तो **छोटे मन (संकुचित हृदय) वाले लोगों** की होती है; किंतु **उदार चरित्र वाले महापुरुषों** के लिए तो **संपूर्ण पृथ्वी ही एक परिवार (वसुधैव कुटुम्बकम्)** है!\n\n### भगवान बुद्ध व महापुरुषों का उपदेश\n- *\"वैरेण वैरस्य शमनम् असम्भवम्, अवैरेण करुणया मैत्रीभावेन च वैरस्य शान्तिः भवति\"* — वैर से वैर का शमन असंभव है; **अवैर (मित्रता व करुणा)** से ही वैर शांत होता है।\n- **निष्कर्ष संदेश:** *परोपकारः शान्तेः कारणम्* — संकट के समय एक देश द्वारा दूसरे देश को सहायता भेजना विश्वशान्ति का व्यावहारिक मार्ग है!",
    "concept_md_en": "### The Verse & Buddha’s Teaching\n- *Ayam nijah paro veti ganana laghuchetasam. Udaracharitanam tu vasudhaiva kutumbakam.*\n- True peace comes not from weapons or speeches, but from practicing **non-enmity (*avaira*)**, **compassion (*karuna*)**, **friendship (*maitribhava*)**, and **selfless help (*paropakara*)** in crises.",
    "exam_tip_hi": "दो सबसे पक्के ऑब्जेक्टिव प्रश्न: **(1) \"अयं निजः परो वेति\" किसकी गणना है?** → **लघुचेतसाम् (छोटी बुद्धि वालों की)**! **(2) \"वैरेण वैरस्य शमनम्...\" किसने कहा?** → **भगवान् बुद्ध ने**!",
    "exam_tip_en": "Locked MCQs: *\"Mine vs Stranger\"* = **Laghuchetasam**; *\"Enmity cannot end enmity\"* = **Lord Buddha**!",
    "glossary_terms": [
      {
        "term_hi": "वसुधैव (व-सु-धै-व)",
        "term_en": "Vasudhaiva",
        "pronunciation_hi": "वसुधा + एव",
        "definition_hi": "संपूर्ण पृथ्वी ही (वृद्धि स्वर संधि: आ + ए = ऐ)।",
        "definition_en": "The entire Earth itself."
      },
      {
        "term_hi": "लघुचेतसाम्",
        "term_en": "Laghuchetasam",
        "pronunciation_hi": "लघुचेतसाम्",
        "definition_hi": "संकुचित हृदय / छोटी सोच वालों की।",
        "definition_en": "Of narrow-minded people."
      },
      {
        "term_hi": "निजः / परः",
        "term_en": "Nijah / Parah",
        "pronunciation_hi": "निजः / परः",
        "definition_hi": "अपना / पराया (दूसरा)।",
        "definition_en": "One’s own / stranger."
      }
    ],
    "quick_check": {
      "q_hi": "किसके लिए संपूर्ण पृथ्वी ही परिवार (वसुधैव कुटुम्बकम्) के समान है?",
      "q_en": "For whom is the entire Earth like one family (\"Vasudhaiva Kutumbakam\")?",
      "answer_hi": "**उदारचरित (विशाल हृदय वाले)** लोगों के लिए।",
      "answer_en": "For the **noble-hearted (Udaracharitanam)**."
    }
  },
  {
    "id": "san13-sec3",
    "order": 3,
    "heading_hi": "3. पाठगत प्रमुख संधि-विच्छेद, समास एवं व्याकरण",
    "heading_en": "3. Grammar Mastery (Sandhi & Samasa) in Vishwashantih",
    "analogy_hi": "\"वसुधैव\" और \"वेति\" दोनों **वृद्धि और गुण स्वर संधि** के सबसे प्रिय बोर्ड उदाहरण हैं — इन्हें सीधे पाठ के श्लोक से याद करें!",
    "analogy_en": "*Vasudhaiva* (Vriddhi) and *Veti* (Guna) sit in almost every grammar paper!",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "विश्वशान्तिः के प्रमुख संधि-विच्छेद एवं समास",
      "title_en": "Key Sandhis & Samasas in Chapter 13",
      "headers_hi": [
        "संयुक्त पद",
        "संधि / विग्रह",
        "प्रकार"
      ],
      "headers_en": [
        "Word",
        "Split / Dissolve",
        "Type"
      ],
      "rows": [
        {
          "cells_hi": [
            "वसुधैव",
            "वसुधा + एव",
            "वृद्धि स्वर संधि (आ + ए = ऐ)"
          ],
          "cells_en": [
            "Vasudhaiva",
            "Vasudha + eva",
            "Vriddhi Svara Sandhi"
          ]
        },
        {
          "cells_hi": [
            "वेति",
            "वा + इति",
            "गुण स्वर संधि (आ + इ = ए)"
          ],
          "cells_en": [
            "Veti",
            "Va + iti",
            "Guna Svara Sandhi"
          ]
        },
        {
          "cells_hi": [
            "असहिष्णुता / अवैरेण",
            "न सहिष्णुता / न वैरम्",
            "नञ् तत्पुरुष समास"
          ],
          "cells_en": [
            "Asahishnuta / Avaira",
            "Na sahishnuta / Na vaira",
            "Nan-Tatpurusha Samasa"
          ]
        },
        {
          "cells_hi": [
            "परोपकारः",
            "परस्य उपकारः (पर + उपकारः)",
            "षष्ठी तत्पुरुष + गुण संधि"
          ],
          "cells_en": [
            "Paropakarah",
            "Parasya upakarah",
            "Tatpurusha + Guna Sandhi"
          ]
        },
        {
          "cells_hi": [
            "विश्वशान्तिः",
            "विश्वस्य शान्तिः",
            "षष्ठी तत्पुरुष समास"
          ],
          "cells_en": [
            "Vishwashantih",
            "Vishvasya shantih",
            "Shashthi Tatpurusha"
          ]
        }
      ]
    },
    "concept_md_hi": "### व्याकरण टिप्पणी\n- **द्वे कारणे** = दो कारण (नपुंसकलिंग द्विवचन — *कारणम्, कारणे, कारणानि*)!\n- **वसुधा** (पृथ्वी) के पर्यायवाची: धरा, भूमिः, मही, पृथ्वी, अवनिः।",
    "concept_md_en": "### Grammar Check\n- *Dve karane* demonstrates dual neuter agreement (*karanam -> karane*).",
    "exam_tip_hi": "अति-प्रचलित संधि: **परोपकारः** = **पर + उपकारः** (गुण संधि) और **वसुधैव** = **वसुधा + एव** (वृद्धि संधि)!",
    "exam_tip_en": "Fast check: *Paropakarah* = **Guna**; *Vasudhaiva* = **Vriddhi**.",
    "glossary_terms": [
      {
        "term_hi": "परोपकारः",
        "term_en": "Paropakarah",
        "pronunciation_hi": "पर + उपकारः",
        "definition_hi": "दूसरों की भलाई करना (शान्ति का प्रमुख कारण)।",
        "definition_en": "Helping others / altruism."
      },
      {
        "term_hi": "विद्वेषः (वि-द्वे-षः)",
        "term_en": "Vidveshah",
        "pronunciation_hi": "विद्वेषः",
        "definition_hi": "गहरी शत्रुता / घृणा।",
        "definition_en": "Intense hostility / enmity."
      }
    ],
    "quick_check": {
      "q_hi": "\"परोपकारः\" और \"वसुधैव\" का संधि-विच्छेद बताइए।",
      "q_en": "Split the Sandhi of \"Paropakarah\" and \"Vasudhaiva\".",
      "answer_hi": "परोपकारः = **पर + उपकारः** (गुण संधि); वसुधैव = **वसुधा + एव** (वृद्धि संधि)।",
      "answer_en": "Paropakarah = **Para + upakarah**; Vasudhaiva = **Vasudha + eva**."
    }
  },
  {
    "id": "san13-sec4",
    "order": 4,
    "heading_hi": "4. बिहार बोर्ड 2-अंकीय व 5-अंकीय विश्वशान्ति लेखन अभ्यास",
    "heading_en": "4. BSEB 2-Mark & 5-Mark Strategy on Global Peace",
    "analogy_hi": "इस पाठ के तीन मुख्य बिंदु हमेशा लिखें: (1) कारण: **द्वेष व असहिष्णुता**, (2) सिद्धांत: **अवैर, करुणा, परोपकार**, और (3) सूत्र: **वसुधैव कुटुम्बकम्**!",
    "analogy_en": "Anchor every essay cleanly on 3 concepts: **Causes (Hatred/Intolerance)** -> **Remedy (Non-enmity/Aid)** -> **Motto (Vasudhaiva Kutumbakam)**.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "विश्वशान्तिः के प्रमुख 2M प्रश्नोत्तर",
      "title_en": "High-Probability 2M Board Questions",
      "headers_hi": [
        "बोर्ड प्रश्न",
        "सटीक उत्तर बिंदु"
      ],
      "headers_en": [
        "Question",
        "Scoring Points"
      ],
      "rows": [
        {
          "cells_hi": [
            "विश्व में अशान्ति के मुख्य कारण क्या हैं?",
            "द्वेष (वैर) और असहिष्णुता (दूसरे की उन्नति न सह पाना), जिससे ईर्ष्या व शस्त्र-होड़ बढ़ती है।"
          ],
          "cells_en": [
            "Root causes of global unrest?",
            "Hatred (Dvesha) & Intolerance (Asahishnuta), fueling envy and conflict."
          ]
        },
        {
          "cells_hi": [
            "विश्वशान्ति की स्थापना कैसे हो सकती है?",
            "अवैर, करुणा, मैत्रीभाव, परोपकार और संकटकाल में परस्पर राष्ट्रों द्वारा निःस्वार्थ सहायता से।"
          ],
          "cells_en": [
            "How can world peace be built?",
            "Non-enmity, compassion, altruism, mutual disaster relief, and Vasudhaiva Kutumbakam."
          ]
        }
      ]
    },
    "concept_md_hi": "### 2-अंकीय मॉडल उत्तर\n- **प्रश्न: वर्तमान विश्व के अनेक राष्ट्रों में परस्पर द्वेष क्यों बढ़ रहा है?**\n  - **उत्तर:** आज एक राष्ट्र दूसरे राष्ट्र की उन्नति (उत्कर्ष) को देखकर **असहिष्णुता और ईर्ष्या** का अनुभव करता है तथा संकीर्ण **स्वार्थ** के कारण अपने वर्चस्व को बढ़ाने हेतु घातक अस्त्र जमा कर रहा है। इसी असहिष्णुता और स्वार्थ के कारण परस्पर द्वेष बढ़ रहा है।",
    "concept_md_en": "### Model Note\n- Mutual envy over another nation’s rise coupled with narrow selfishness drives rivalry and global anxiety.",
    "exam_tip_hi": "ध्यान रखें: पाठ में केवल \"संयुक्त राष्ट्र संघ\" जैसे प्रयासों के साथ-साथ व्यक्तिगत जीवन में **आचरण (करुणा व परोपकार)** पर जोर दिया गया है!",
    "exam_tip_en": "Remember: Genuine peace requires **practical behavior**, not mere speeches.",
    "glossary_terms": [
      {
        "term_hi": "संकीर्णस्वार्थः",
        "term_en": "Sankirnasvarthah",
        "pronunciation_hi": "संकीर्णस्वार्थः",
        "definition_hi": "ओछा / छोटा स्वार्थ (अशान्ति बढ़ाने वाला)।",
        "definition_en": "Narrow selfishness."
      },
      {
        "term_hi": "मैत्रीभावः",
        "term_en": "Maitribhavah",
        "pronunciation_hi": "मैत्रीभावः",
        "definition_hi": "मित्रता और भाईचारे की भावना।",
        "definition_en": "Spirit of friendliness."
      }
    ],
    "quick_check": {
      "q_hi": "भगवान बुद्ध के अनुसार वैर का शमन किससे होता है?",
      "q_en": "How is enmity pacified according to Lord Buddha?",
      "answer_hi": "**अवैर (मित्रता), करुणा और मैत्रीभाव** से।",
      "answer_en": "By **non-enmity (Avaira), compassion (Karuna), and friendship (Maitribhava)**."
    }
  }
]$json$::jsonb,
  $json${
  "important_formulas": [],
  "key_dates_or_facts": [
    {
      "tag": "अशान्ति के कारण",
      "fact_hi": "विश्व में अशान्ति के दो मूल कारण: द्वेष (वैर) एवं असहिष्णुता।",
      "fact_en": "Two root causes: Hatred (Dvesha) & Intolerance (Asahishnuta)."
    },
    {
      "tag": "ईर्ष्या व स्वार्थ",
      "fact_hi": "एक देश दूसरे के उत्कर्ष को न सहकर ईर्ष्या करता है; स्वार्थ वैर को बढ़ाता है।",
      "fact_en": "Intolerance breeds envy; selfishness fuels enmity."
    },
    {
      "tag": "बुद्ध-वचन",
      "fact_hi": "\"वैरेण वैरस्य शमनम् असम्भवम्\" — अवैरेण, करुणया मैत्रीभावेन च शान्तिः।",
      "fact_en": "Enmity ends through non-enmity, compassion, and amity."
    },
    {
      "tag": "अमर श्लोक",
      "fact_hi": "\"अयं निजः परो वेति गणना लघुचेतसाम्। उदारचरितानां तु वसुधैव कुटुम्बकम्।।\"",
      "fact_en": "For the noble-hearted, the entire world is one family."
    },
    {
      "tag": "व्यावहारिक उपाय",
      "fact_hi": "संकटकाल में राष्ट्रों की सहायता व परोपकार शान्ति का आधार हैं।",
      "fact_en": "Altruism and disaster aid build global peace."
    }
  ],
  "common_bseb_mistakes": [
    {
      "mistake_hi": "अशान्ति के कारण \"गरीबी या जनसंख्या\" लिखकर संस्कृत पाठ के दो सटीक शब्द छोड़ देना।",
      "mistake_en": "Writing generic causes instead of the chapter’s exact pair.",
      "fix_hi": "पाठ का स्पष्ट वाक्य याद रखें: **द्वेषः असहिष्णुता च** — ये दो मूल शब्द हर उत्तर में ज़रूर लिखें!",
      "fix_en": "Always name **Dvesha (hatred)** and **Asahishnuta (intolerance)**!"
    },
    {
      "mistake_hi": "\"वसुधैव\" का विच्छेद \"वसु + धैव\" लिख देना।",
      "mistake_en": "Incorrectly splitting Vasudhaiva as Vasu + dhaiva.",
      "fix_hi": "शुद्ध विच्छेद: **वसुधा + एव** (वृद्धि स्वर संधि — आ + ए = ऐ)!",
      "fix_en": "Exact split: **Vasudha + eva** (Vriddhi Sandhi)!"
    }
  ],
  "high_yield_pyq_topics": [
    {
      "topic_hi": "अशान्ति के दो कारण व शान्ति स्थापित करने के उपाय",
      "topic_en": "Two Causes of Unrest & Remedies",
      "years": [
        "2021",
        "2023",
        "2024"
      ],
      "expected_marks": 5
    },
    {
      "topic_hi": "\"वसुधैव कुटुम्बकम्\" श्लोक भाव एवं भगवान बुद्ध उपदेश",
      "topic_en": "Vasudhaiva Kutumbakam & Buddha’s Teaching",
      "years": [
        "2020",
        "2022",
        "2024"
      ],
      "expected_marks": 2
    }
  ]
}$json$::jsonb,
  $json${"hindi_reviewed":true,"english_reviewed":true,"visuals_count":4,"analogy_count":4,"bseb_pyq_mapped":true,"syllabus_year":"2026-27"}$json$::jsonb,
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
  'bseb-10-san-ch13',
  2,
  'छात्र विश्व में अशान्ति के दोनों कारणों, भगवान बुद्ध के अवैर-सिद्धांत और "वसुधैव कुटुम्बकम्" श्लोक की व्याख्या कर सकेंगे।',
  'Students will explain the twin causes of unrest, Buddha’s remedy, and Vasudhaiva Kutumbakam.',
  $json$[
  {
    "period_no": 1,
    "duration_mins": 40,
    "phase_hi": "समसामयिक युद्ध-उदाहरण, द्वेष-असहिष्णुता और ईर्ष्या चक्र",
    "phase_en": "Current Events Hook, Hatred-Intolerance & Jealousy Cycle",
    "teacher_action_hi": "आज विश्व के युद्धों का संक्षिप्त संदर्भ देकर पूछें कि झगड़े की जड़ क्या है। बोर्ड पर \"द्वेषः + असहिष्णुता\" लिखें और एक देश द्वारा दूसरे के उत्कर्ष से ईर्ष्या को स्पष्ट करें।",
    "teacher_action_en": "Connect modern conflicts to the chapter’s two roots: Dvesha and Asahishnuta.",
    "student_check_hi": "पूछें: \"अशान्ति के मुख्य कितने और कौन-कौन कारण हैं?\"",
    "student_check_en": "Check: Name the two root causes of global unrest."
  },
  {
    "period_no": 2,
    "duration_mins": 40,
    "phase_hi": "बुद्ध उपदेश, \"वसुधैव कुटुम्बकम्\" श्लोक वाचन व संधि अभ्यास",
    "phase_en": "Buddha’s Teaching, Vasudhaiva Kutumbakam & Grammar",
    "teacher_action_hi": "\"अयं निजः परो वेति...\" का सामूहिक सस्वर वाचन कराएँ। वसुधा + एव, वा + इति व पर + उपकारः का संधि-विच्छेद सिखाएँ और 2M उत्तर लिखवाएँ।",
    "teacher_action_en": "Chant the Vasudhaiva Kutumbakam verse, practice Sandhi splits, and write 2-mark answers.",
    "student_check_hi": "पूछें: \"बैर को किससे शान्त किया जा सकता है?\" (अवैर/करुणा/मैत्रीभाव)।",
    "student_check_en": "Ask how enmity is calmed (non-enmity, compassion & amity)."
  }
]$json$::jsonb,
  $json$[
  {
    "heading_hi": "ब्लैकबोर्ड विश्वशान्तिः सूत्र",
    "heading_en": "Blackboard Chapter 13 Box",
    "points_hi": [
      "अशान्ति के 2 कारण: द्वेष (वैर) और असहिष्णुता (दूसरों की उन्नति न सह पाना)",
      "बुद्ध-वचन: \"वैरेण वैरस्य शमनम् असम्भवम्\" → उपाय: अवैरेण, करुणया, मैत्रीभावेन",
      "श्लोक: लघुचेतसाम् = निजः परः वा | उदारचरितानाम् = वसुधैव कुटुम्बकम्",
      "संधि: वसुधैव (वसुधा + एव) | वेति (वा + इति) | परोपकारः (पर + उपकारः)"
    ],
    "points_en": [
      "2 Causes: Dvesha & Asahishnuta",
      "Buddha: Non-enmity, compassion & friendliness calm hatred",
      "Narrow mind: mine vs stranger | Noble heart: Vasudhaiva Kutumbakam"
    ]
  }
]$json$::jsonb,
  $json$[
  {
    "title_hi": "संवाद अभ्यास: \"बैर बनाम अवैर\" शान्ति-प्रस्ताव",
    "title_en": "School-Level Peace Resolution Charter",
    "materials_hi": "ब्लैकबोर्ड व कॉपी",
    "materials_en": "Chalkboard & notebook",
    "steps_hi": "छात्र अपनी कक्षा या गाँव में आपसी झगड़े कम करने के लिए पाठ से 3 संस्कृत उपाय (अवैर, करुणा, परोपकार) चुनकर 1-1 उदाहरण दें।",
    "steps_en": "Students share practical examples of non-enmity, compassion, and helping peers at school."
  }
]$json$::jsonb,
  $json$[
  {
    "level": "FOUNDATION",
    "task_hi": "\"अयं निजः परो वेति...\" श्लोक लिखकर इसका अन्वय व हिंदी अर्थ लिखें।",
    "task_en": "Write the Vasudhaiva Kutumbakam shloka with anvaya and Hindi meaning."
  },
  {
    "level": "BOARD",
    "task_hi": "\"अशान्ति के दो कारण\" और \"शान्ति के उपाय\" दोनों पर 2-अंकीय हिंदी उत्तर लिखें।",
    "task_en": "Write 2-mark answers on causes of unrest and paths to peace."
  },
  {
    "level": "CHALLENGE",
    "task_hi": "\"वसुधैव कुटुम्बकम्\" विषय पर 5 सरल संस्कृत वाक्य लिखें।",
    "task_en": "Write 5 simple Sanskrit sentences on Vasudhaiva Kutumbakam."
  }
]$json$::jsonb,
  $json$[
  {
    "misconception_hi": "छात्र \"लघुचेतसाम्\" को \"बड़े हृदय वालों\" और \"उदारचरितानाम्\" को \"कठोर\" समझ लेते हैं।",
    "misconception_en": "Students confuse Laghuchetasam and Udaracharitanam.",
    "correction_hi": "लघु = छोटा (संकुचित मन); **उदार** = बड़ा/विशाल हृदय! अतः वसुधैव कुटुम्बकम् **उदारचरितानाम्** की सोच है।",
    "correction_en": "*Laghu* = narrow/small mind; **Udara** = generous/broad-hearted."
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
    '10000009-0005-4000-8000-000000000001', 'bseb-10-sil-san', 'bseb-10-san-ch13', 'अशान्ति के दो कारण', 'PRACTICE', 'FLASHCARD', 'FOUNDATION', 'BSEB 2023',
    'विश्व में अशान्ति के दो मूल कारण कौन-कौन से हैं?',
    'What are the two root causes of global unrest in Vishwashantih?',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "FLASHCARD",
  "front_hi": "विश्वशान्तिः पाठ के अनुसार संसार में अशान्ति के मुख्य दो कारण क्या हैं?",
  "front_en": "Identify the two root causes of world unrest stated in Chapter 13.",
  "back_hi": "1. द्वेष (वैर/नफ़रत) · 2. असहिष्णुता (दूसरों की उन्नति सहन न कर पाना)।",
  "back_en": "1. Dvesha (Hatred/Enmity) · 2. Asahishnuta (Intolerance).",
  "pronunciation_hi": "द्वे-षः · अ-स-हि-ष्णु-ता",
  "mnemonic_hi": "दो शब्द पक्के याद करें: \"द्वेष और असहिष्णुता\"!",
  "mnemonic_en": "Remember the twin root words: Dvesha & Asahishnuta!"
}$json$::jsonb,
    true
  ),
  (
    '10000009-0005-4000-8000-000000000002', 'bseb-10-sil-san', 'bseb-10-san-ch13', 'वसुधैव कुटुम्बकम् व संधि', 'PRACTICE', 'FLASHCARD', 'FOUNDATION', NULL,
    'वसुधैव कुटुम्बकम् किसका विचार है और वसुधैव की संधि क्या है?',
    'Whose worldview is "Vasudhaiva Kutumbakam" and what is its Sandhi split?',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "FLASHCARD",
  "front_hi": "\"वसुधैव कुटुम्बकम्\" किन लोगों का विचार है और \"वसुधैव\" का संधि-विच्छेद क्या है?",
  "front_en": "Who holds Earth as one family, and how does \"Vasudhaiva\" split?",
  "back_hi": "विचार: उदारचरितानाम् (उदार हृदय वालों का) · संधि: वसुधा + एव (वृद्धि स्वर संधि)।",
  "back_en": "Worldview of Udaracharitanam (noble hearts) · Split: Vasudha + eva (Vriddhi Sandhi).",
  "pronunciation_hi": "व-सु-धै-व कु-टु-म्ब-क-म् (उ-दा-र-च-रि-ता-ना-म्)",
  "mnemonic_hi": "निज-पर = लघुचेतस्; वसुधा + एव (वसुधैव) = उदारचरित!",
  "mnemonic_en": "Narrow = Laghuchetas; Noble = Udaracharita -> Vasudha + eva!"
}$json$::jsonb,
    true
  ),
  (
    '10000009-0005-4000-8000-000000000003', 'bseb-10-sil-san', 'bseb-10-san-ch13', 'शान्ति एवं अशान्ति मिलान', 'PRACTICE', 'MATCH_PAIRS', 'FOUNDATION', 'BSEB 2024',
    'विश्वशान्तिः के प्रमुख पदों को उनके सही भाव/उत्तर से मिलाएँ:',
    'Match each concept in Column A with its right partner in Column B:',
    NULL, NULL,
    'अशान्ति के कारण, बुद्ध का उपाय, लघुचेतस् व उदारचरित जोड़ें।', 'Match unrest, Buddha’s remedy, narrow mind & noble heart.',
    'अशान्ति = द्वेष व असहिष्णुता, वैर-शमन = अवैरेण, लघुचेतस् = अयं निजः परो वा, उदारचरित = वसुधैव कुटुम्बकम्।', 'All 4 match Chapter 13 directly.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "MATCH_PAIRS",
  "instruction_hi": "सही जोड़े मिलाएँ",
  "instruction_en": "Match Vishwashantih concepts",
  "pairs": [
    {
      "id": "s13-m1",
      "left_hi": "अशान्तेः द्वे कारणे",
      "left_en": "Two causes of unrest",
      "right_hi": "द्वेषः असहिष्णुता च",
      "right_en": "Hatred and intolerance"
    },
    {
      "id": "s13-m2",
      "left_hi": "वैरस्य शमनम् (बुद्ध)",
      "left_en": "Pacifying enmity",
      "right_hi": "अवैरेण करुणया मैत्रीभावेन च",
      "right_en": "Through non-enmity & compassion"
    },
    {
      "id": "s13-m3",
      "left_hi": "अयं निजः परो वा इति गणना",
      "left_en": "Mine vs stranger thinking",
      "right_hi": "लघुचेतसाम् (छोटी सोच वालों की)",
      "right_en": "Of narrow-minded people"
    },
    {
      "id": "s13-m4",
      "left_hi": "वसुधैव कुटुम्बकम्",
      "left_en": "Whole Earth is one family",
      "right_hi": "उदारचरितानाम् (उदार हृदयों का भाव)",
      "right_en": "Of the noble-hearted"
    }
  ]
}$json$::jsonb,
    true
  ),
  (
    '10000009-0005-4000-8000-000000000004', 'bseb-10-sil-san', 'bseb-10-san-ch13', 'अमर श्लोकांश 1', 'PRACTICE', 'SENTENCE_BUILDER', 'FOUNDATION', 'BSEB 2023',
    'सुप्रसिद्ध श्लोकांश बनाएँ: "उदार चरित्र वालों के लिए तो पूरी पृथ्वी ही परिवार है।"',
    'Build the iconic Sanskrit maxim: "For the noble-hearted, the entire Earth is one family."',
    NULL, NULL,
    'षष्ठी बहुवचन "उदारचरितानाम्" से शुरू करें।', 'Order: "उदारचरितानां तु वसुधा एव कुटुम्बकम्".',
    'सही श्लोक चरण: "उदारचरितानां तु वसुधा एव कुटुम्बकम्" (संधि रूप: वसुधैव)।', 'Exact quote: "उदारचरितानां तु वसुधा एव कुटुम्बकम्".',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SENTENCE_BUILDER",
  "prompt_hi": "उदार चरित्र वालों के लिए तो वसुधा (पृथ्वी) ही परिवार है।",
  "prompt_en": "Assemble the second half of the Vasudhaiva Kutumbakam verse",
  "grammar_formula": "षष्ठी (उदारचरितानाम्) + अव्यय (तु) + कर्ता (वसुधा एव) + कुटुम्बकम्",
  "tokens": [
    "उदारचरितानां",
    "तु",
    "वसुधा",
    "एव",
    "कुटुम्बकम्"
  ],
  "distractors": [
    "लघुचेतसाम्",
    "शत्रुः"
  ],
  "correct_sentence": "उदारचरितानां तु वसुधा एव कुटुम्बकम्",
  "pronunciation_hi": "उ-दा-र-च-रि-ता-नां तु व-सु-धै-व कु-टु-म्ब-क-म्"
}$json$::jsonb,
    true
  ),
  (
    '10000009-0005-4000-8000-000000000005', 'bseb-10-sil-san', 'bseb-10-san-ch13', 'बुद्ध उपदेश वाक्य 2', 'PRACTICE', 'SENTENCE_BUILDER', 'BOARD', NULL,
    'संस्कृत वाक्य सजाएँ: "अवैर (मित्रता) से ही वैर की शान्ति होती है।"',
    'Build the Buddha-inspired peace maxim: "Enmity is pacified through non-enmity."',
    NULL, NULL,
    'तृतीया "अवैरेण" के बाद "वैरस्य" और अंत में "शान्तिः भवति" जोड़ें।', 'Order: "अवैरेण वैरस्य शान्तिः भवति".',
    'सही संस्कृत वाक्य: "अवैरेण वैरस्य शान्तिः भवति"।', 'Exact maxim: "अवैरेण वैरस्य शान्तिः भवति".',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SENTENCE_BUILDER",
  "prompt_hi": "अवैर (प्रेम व मित्रता) से वैर की शान्ति होती है।",
  "prompt_en": "Assemble the core peace principle of Vishwashantih",
  "grammar_formula": "तृतीया करण (अवैरेण) + षष्ठी (वैरस्य) + कर्ता (शान्तिः) + क्रिया (भवति)",
  "tokens": [
    "अवैरेण",
    "वैरस्य",
    "शान्तिः",
    "भवति"
  ],
  "distractors": [
    "वैरेण",
    "अशान्तिः"
  ],
  "correct_sentence": "अवैरेण वैरस्य शान्तिः भवति",
  "pronunciation_hi": "अ-वै-रे-ण वै-र-स्य शा-न्तिः भ-व-ति"
}$json$::jsonb,
    true
  ),
  (
    '10000009-0005-4000-8000-000000000006', 'bseb-10-sil-san', 'bseb-10-san-ch13', 'विश्वशान्ति प्रयोगशाला', 'PRACTICE', 'SCENARIO_LAB', 'BOARD', 'BSEB 2024',
    'विश्वशान्तिः पाठ के अनुसार वैर को बढ़ाने वाला नहीं बल्कि शान्त करने वाला वास्तविक मार्ग कौन-सा है?',
    'Pick the practical peace-building path prescribed in Chapter 13:',
    NULL, NULL,
    'परोपकार, संकटकाल में देशों को सहायता व केवल उपदेश की बजाय आचरण पर ध्यान दें।', 'Look for non-enmity, mutual disaster aid, and practice.',
    'संकट के समय एक देश द्वारा दूसरे देश को सहायता भेजना, परोपकार, अवैर व करुणा का वास्तविक आचरण ही विश्वशान्ति लाता है।', 'Practical compassion, mutual relief in disasters, and abandoning narrow selfishness create peace.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SCENARIO_LAB",
  "variant": "WRITING_TEMPLATE",
  "scene_title_hi": "शान्ति समाधान चयन: केवल भाषण या वास्तविक आचरण?",
  "scene_title_en": "Peace Strategy Check: Real Action vs Empty Rhetoric",
  "prompt_hi": "आज विश्व में शान्ति स्थापित करने हेतु सबसे व्यावहारिक एवं पाठसम्मत उपाय कौन-सा है?",
  "prompt_en": "Select the accurate peace strategy from Vishwashantih:",
  "scene_diagram": null,
  "choices": [
    {
      "id": "c1",
      "icon": "Sparkles",
      "label_hi": "अवैर, करुणा व परोपकार को आचरण में लाना तथा संकटकाल में एक देश द्वारा दूसरे देश की सहायता करना।",
      "label_en": "Practicing non-enmity, compassion, and sending selfless relief aid to nations in crisis."
    },
    {
      "id": "c2",
      "icon": "FileText",
      "label_hi": "हर देश द्वारा अधिक से अधिक विध्वंसक परमाणु अस्त्र तैयार कर लेना।",
      "label_en": "Building more destructive weapons for fear."
    },
    {
      "id": "c3",
      "icon": "PenTool",
      "label_hi": "दूसरे देशों की उन्नति से ईर्ष्या करके उनका व्यापार पूरी तरह रोक देना।",
      "label_en": "Envying other nations’ rise."
    },
    {
      "id": "c4",
      "icon": "MessageSquare",
      "label_hi": "केवल बड़े सम्मेलन में उपदेश देना और संकट में मुँह मोड़ लेना।",
      "label_en": "Giving speeches while ignoring suffering nations."
    }
  ],
  "correct_choice_id": "c1"
}$json$::jsonb,
    true
  ),
  (
    '10000009-0005-4000-8000-000000000007', 'bseb-10-sil-san', 'bseb-10-san-ch13', 'अशान्ति कारण संख्या MCQ', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB 2023',
    'अशान्ति के मुख्य रूप से कितने कारण बताए गए हैं?',
    'How many primary causes of unrest are identified in Vishwashantih?',
    $json$[{"key":"A","text_hi":"एक","text_en":"One"},{"key":"B","text_hi":"दो (द्वेष और असहिष्णुता)","text_en":"Two (Hatred & Intolerance)"},{"key":"C","text_hi":"चार","text_en":"Four"},{"key":"D","text_hi":"छह","text_en":"Six"}]$json$::jsonb, 'B',
    '"अशान्तेः द्वे कारणे स्तः..."।', '"Dve karane" = two causes.',
    'विश्वशान्तिः पाठ के अनुसार अशान्ति के **दो** मूल कारण हैं — द्वेष एवं असहिष्णुता।', 'Two causes: Dvesha and Asahishnuta.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000009-0005-4000-8000-000000000008', 'bseb-10-sil-san', 'bseb-10-san-ch13', 'ईर्ष्या व असहिष्णुता MCQ', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB 2022',
    'एक देश दूसरे देश की उन्नति (उत्कर्ष) को देखकर क्या सहन नहीं कर पाता, जिससे किसका जन्म होता है?',
    'Not tolerating another country’s progress breeds what negative attitude?',
    $json$[{"key":"A","text_hi":"ईर्ष्या और असहिष्णुता का","text_en":"Jealousy & Intolerance"},{"key":"B","text_hi":"परोपकार का","text_en":"Altruism"},{"key":"C","text_hi":"दया का","text_en":"Compassion"},{"key":"D","text_hi":"मैत्रीभाव का","text_en":"Amity"}]$json$::jsonb, 'A',
    '"एकः देशः अपरस्य देशस्य उत्कर्षं दृष्ट्वा द्वेष्टि" से जन्म लेने वाला दोष।', 'Envy and intolerance.',
    'दूसरे की उन्नति न सह पाने से **ईर्ष्या और असहिष्णुता** उत्पन्न होती है।', 'Envy and intolerance arise from resenting another’s success.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000009-0005-4000-8000-000000000009', 'bseb-10-sil-san', 'bseb-10-san-ch13', 'लघुचेतस् श्लोक MCQ', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2024',
    '"अयं निजः परो वेति" — यह किसकी गणना है?',
    'Who calculates in terms of "This is mine, that belongs to a stranger"?',
    $json$[{"key":"A","text_hi":"विद्वानों की","text_en":"Scholars"},{"key":"B","text_hi":"सज्जनों की","text_en":"Saints"},{"key":"C","text_hi":"लघुचेतसाम् (संकीर्ण मन वालों की)","text_en":"Narrow-minded persons (Laghuchetasam)"},{"key":"D","text_hi":"उदारचरितानाम् की","text_en":"Noble-hearted persons"}]$json$::jsonb, 'C',
    'श्लोक का अंतिम शब्द: "गणना _____"।', 'Complete the line: "ganana _____".',
    'अयं निजः परो वेति गणना **लघुचेतसाम्** (छोटी सोच वालों की) होती है।', 'Narrow-minded people (*Laghuchetasam*) divide mine vs stranger.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000009-0005-4000-8000-000000000010', 'bseb-10-sil-san', 'bseb-10-san-ch13', 'वैर शमन MCQ', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2021',
    'बैर से बैर का शमन क्या है?',
    'Trying to end enmity through further enmity is:',
    $json$[{"key":"A","text_hi":"सरल","text_en":"Easy"},{"key":"B","text_hi":"निश्चित","text_en":"Certain"},{"key":"C","text_hi":"श्रेष्ठ","text_en":"Best"},{"key":"D","text_hi":"असम्भव (असम्भवम्)","text_en":"Impossible (Asambhavam)"}]$json$::jsonb, 'D',
    '"वैरेण वैरस्य शमनम् _____" — भगवान बुद्ध का कथन।', 'Finish Buddha’s maxim: "Vairena vairasya shamanam _____"!',
    'भगवान बुद्ध के अनुसार वैर से वैर की शान्ति **असम्भव** है।', 'Quenching hatred with hatred is impossible (*Asambhavam*).',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000009-0005-4000-8000-000000000011', 'bseb-10-sil-san', 'bseb-10-san-ch13', 'परोपकार व शान्ति MCQ', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2023',
    'दुःख (अशान्ति) का सबसे प्रमुख व्यावहारिक निवारण क्या बताया गया है?',
    'What is emphasized as the supreme cause of peace alongside non-enmity?',
    $json$[{"key":"A","text_hi":"स्वार्थ","text_en":"Selfishness"},{"key":"B","text_hi":"क्रोध","text_en":"Anger"},{"key":"C","text_hi":"लोभ","text_en":"Greed"},{"key":"D","text_hi":"परोपकार और करुणा","text_en":"Altruism (Paropakara) & Compassion"}]$json$::jsonb, 'D',
    'दूसरों की भलाई करना व संकट में सहायता सामग्री भेजना।', 'Selfless help to suffering fellow beings.',
    '**परोपकार** और **करुणा-मैत्रीभाव** से ही विश्व में वास्तविक शान्ति स्थापित हो सकती है।', 'Altruism (*Paropakara*) and compassion create genuine peace.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000009-0005-4000-8000-000000000012', 'bseb-10-sil-san', 'bseb-10-san-ch13', 'संधि पहचान MCQ', 'PRACTICE', 'MCQ', 'TOPPER', 'BSEB 2024',
    '"वसुधैव" शब्द का शुद्ध संधि-विच्छेद एवं संधि का नाम क्या है?',
    'Choose the exact split and Sandhi name of "Vasudhaiva":',
    $json$[{"key":"A","text_hi":"वसुधा + एव (वृद्धि स्वर संधि)","text_en":"Vasudha + eva (Vriddhi Svara Sandhi)"},{"key":"B","text_hi":"वसुधा + इव (गुण संधि)","text_en":"Vasudha + iva (Guna)"},{"key":"C","text_hi":"वसु + धैव (दीर्घ संधि)","text_en":"Vasu + dhaiva (Dirgha)"},{"key":"D","text_hi":"वसुध + एव (यण् संधि)","text_en":"Vasudha + eva (Yan)"}]$json$::jsonb, 'A',
    '"आ" + "ए" = "ऐ" — वृद्धिरेचि सूत्र!', 'आ + ए = ऐ (Vriddhi rule).',
    'वसुधा + एव में वृद्धिरेचि सूत्र से आ + ए = ऐ होकर "वसुधैव" बनता है।', 'Vasudha + eva becomes Vasudhaiva via Vriddhi Svara Sandhi.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000009-0005-4000-8000-000000000013', 'bseb-10-sil-san', 'bseb-10-san-ch13', 'Exam Pool: उदारचरित', 'EXAM_ONLY', 'MCQ', 'BOARD', 'BSEB 2022',
    '"वसुधैव कुटुम्बकम्" (पूरी पृथ्वी ही परिवार है) — यह भाव किनका होता है?',
    'Whose noble mindset views the entire Earth as one family?',
    $json$[{"key":"A","text_hi":"लघुचेतस् लोगों का","text_en":"Narrow-minded people"},{"key":"B","text_hi":"उदारचरित लोगों का","text_en":"Noble-hearted people (Udaracharitanam)"},{"key":"C","text_hi":"अहंकारी लोगों का","text_en":"Arrogant people"},{"key":"D","text_hi":"स्वार्थी लोगों का","text_en":"Selfish people"}]$json$::jsonb, 'B',
    'श्लोक की दूसरी पंक्ति के आरम्भ का शब्द।', 'First word of line 2 of the shloka.',
    '**उदारचरितानाम्** (उदार हृदय वालों) के लिए संपूर्ण वसुधा ही कुटुम्ब है।', 'For the noble-hearted (Udaracharitanam), the Earth is one family.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000009-0005-4000-8000-000000000014', 'bseb-10-sil-san', 'bseb-10-san-ch13', 'Exam Pool: शान्ति-संकट', 'EXAM_ONLY', 'MCQ', 'TOPPER', 'BSEB 2024',
    'संकट के समय एक देश को दूसरे देश के प्रति क्या कर्तव्य निभाना चाहिए जैसा पाठ में कहा गया है?',
    'What duty should a nation fulfill toward another nation during crisis?',
    $json$[{"key":"A","text_hi":"अस्त्रों की बिक्री बढ़ाना","text_en":"Sell more weapons"},{"key":"B","text_hi":"सीमा पूरी तरह बंद कर देना","text_en":"Seal borders completely"},{"key":"C","text_hi":"सहायता सामग्री व ज्ञान भेजकर मदद करना","text_en":"Send relief material & aid generously"},{"key":"D","text_hi":"उस पर आक्रमण कर देना","text_en":"Attack during weakness"}]$json$::jsonb, 'C',
    '"सङ्कटकाले एकः देशः अन्यस्य देशस्य सहायतां प्रेषयति"।', 'Think of selfless disaster assistance.',
    'संकटकाल में एक देश को दूसरे देश की निःस्वार्थ सहायता (सहायता-राशि व सामग्री) करनी चाहिए — यही विश्वबन्धुत्व है।', 'Sending relief and assistance during crisis upholds global fraternity.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000009-0005-4000-8000-000000000015', 'bseb-10-sil-san', 'bseb-10-san-ch13', 'लघु उत्तरीय (2 अंक)', 'PRACTICE', 'SHORT_2M', 'BOARD', 'BSEB 2024',
    'विश्व में अशान्ति के मुख्य कारण क्या हैं और इसे दूर करने के क्या उपाय हैं? (हिंदी में लिखें)',
    'What are the main causes of unrest in the world, and how can they be removed?',
    NULL, NULL,
    'द्वेष व असहिष्णुता कारण लिखें तथा अवैर, करुणा, मैत्रीभाव व परोपकार उपाय लिखें।', 'State Dvesha & Asahishnuta as causes, and non-enmity/compassion/aid as remedies.',
    NULL, NULL,
    'विश्वशान्तिः पाठ के अनुसार विश्व में अशान्ति के दो मूल कारण हैं — **द्वेष** और **असहिष्णुता** (एक देश का दूसरे की उन्नति से ईर्ष्या करना व स्वार्थपरता)। इसे दूर करने के लिए भगवान बुद्ध के उपदेशानुसार **अवैर, करुणा, मैत्रीभाव, परोपकार** तथा **संकटकाल में राष्ट्रों द्वारा एक-दूसरे की सहायता** एवं *"वसुधैव कुटुम्बकम्"* की भावना को आचरण में लाना होगा।', 'The two root causes of global unrest are **hatred (Dvesha)** and **intolerance (Asahishnuta)** compounded by national selfishness. Peace can be restored through **non-enmity, compassion, amity, altruism, mutual disaster relief**, and living by **"Vasudhaiva Kutumbakam"**.',
    $json$[{"cue_hi":"दो कारण: द्वेष व असहिष्णुता","cue_en":"Causes: Hatred & Intolerance"},{"cue_hi":"उपाय: अवैर, करुणा, परोपकार, सहायता","cue_en":"Remedies: Non-enmity & aid"}]$json$::jsonb,
    $json$[{"step_no":1,"marks":1,"criterion_hi":"अशान्ति के दोनों कारण (द्वेष व असहिष्णुता) लिखने पर","criterion_en":"Names Dvesha & Asahishnuta"},{"step_no":2,"marks":1,"criterion_hi":"अवैर, करुणा, परोपकार व सहायता उपाय लिखने पर","criterion_en":"States non-enmity, compassion & mutual help"}]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000009-0005-4000-8000-000000000016', 'bseb-10-sil-san', 'bseb-10-san-ch13', 'दीर्घ / निबन्धात्मक (5 अंक)', 'PRACTICE', 'LONG_5M', 'TOPPER', 'BSEB 2023',
    '"विश्वशान्तिः" पाठ का सारांश लिखते हुए "वसुधैव कुटुम्बकम्" के महत्व पर प्रकाश डालें।',
    'Summarize Vishwashantih and highlight the significance of "Vasudhaiva Kutumbakam".',
    NULL, NULL,
    'अशान्ति के कारण (द्वेष/असहिष्णुता), शस्त्र-होड़ संकट, बुद्ध-वचन, परोपकार व श्लोक व्याख्या लिखें।', 'Include twin causes, arms race danger, Buddha’s quote, aid & full verse meaning.',
    NULL, NULL,
    '**"विश्वशान्तिः"** आधुनिक विश्व की सबसे बड़ी आवश्यकता "शान्ति" का मार्ग दिखाने वाला निबंध है:

1. **अशान्ति का स्वरूप व कारण:** आज विध्वंसक अस्त्रों की होड़ से मानवता के अस्तित्व पर संकट है। इसके पीछे दो मूल कारण हैं — **द्वेष** और **असहिष्णुता**, जो ईर्ष्या और स्वार्थ से जन्म लेते हैं।
2. **महापुरुषों व बुद्ध का समाधान:** भगवान बुद्ध ने स्पष्ट कहा है कि *वैर से वैर कभी शान्त नहीं होता* — केवल **अवैर, करुणा और मैत्रीभाव** से शान्ति आती है।
3. **व्यावहारिक परोपकार:** संकट के समय एक राष्ट्र को दूसरे राष्ट्र की निस्वार्थ सहायता करनी चाहिए तथा उपदेश के बजाय आचरण पर बल देना चाहिए।
4. **वसुधैव कुटुम्बकम्:** *"अयं निजः परो वेति गणना लघुचेतसाम्..."* — संकुचित स्वार्थ त्यागकर सम्पूर्ण विश्व को अपना परिवार मानना ही विश्वशान्ति का अचूक मंत्र है।', '**"Vishwashantih"** diagnoses modern global strife and prescribes timeless remedies:

1. **Crisis & Roots:** Lethal arms races arise from two root poisons — **hatred (Dvesha)** and **intolerance (Asahishnuta)**.
2. **Buddha’s Teaching:** Enmity can never extinguish enmity; only **non-enmity, compassion, and friendship** heal conflict.
3. **Practical Action:** Nations must practice selfless **altruism and disaster aid** rather than empty rhetoric.
4. **Vasudhaiva Kutumbakam:** Rising above "mine vs stranger" to treat the whole Earth as one family is the ultimate foundation of lasting world peace.',
    $json$[{"cue_hi":"द्वेष, असहिष्णुता व शस्त्र-भय","cue_en":"Twin causes & weapons threat"},{"cue_hi":"अवैरेण वैरस्य शान्तिः (बुद्ध)","cue_en":"Buddha’s non-enmity principle"},{"cue_hi":"परोपकार व संकटकाल सहायता","cue_en":"Altruism & disaster aid"},{"cue_hi":"वसुधैव कुटुम्बकम् श्लोक भाव","cue_en":"Global family ideal"}]$json$::jsonb,
    $json$[{"step_no":1,"marks":1.5,"criterion_hi":"अशान्ति के दो कारण (द्वेष/असहिष्णुता) व ईर्ष्या","criterion_en":"Twin causes & envy cycle"},{"step_no":2,"marks":1,"criterion_hi":"भगवान बुद्ध का अवैर व करुणा सिद्धांत","criterion_en":"Buddha’s non-enmity remedy"},{"step_no":3,"marks":1,"criterion_hi":"परोपकार व संकट में राष्ट्रों की सहायता","criterion_en":"Mutual crisis aid & practice"},{"step_no":4,"marks":1.5,"criterion_hi":"\"वसुधैव कुटुम्बकम्\" श्लोक की व्याख्या व निष्कर्ष","criterion_en":"Vasudhaiva Kutumbakam verse"}]$json$::jsonb,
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
-- CHAPTER 14: BSEB-10-SAN-CH14 — Shastrakarah (Founders of India’s Classical Sciences & Philosophy)
-- #############################################################################

INSERT INTO public.chapter_notes (
  chapter_id, mindmap_json, sections_json, board_capsule_json, quality_checks_json, status, version
) VALUES (
  'bseb-10-san-ch14',
  $json${
  "title_hi": "30-सेकंड माइंडमैप: शास्त्रकाराः (वेदाङ्ग, दर्शन व विज्ञान)",
  "title_en": "30-Second Mindmap: Shastrakarah (Ancient Indian Sciences)",
  "read_time_seconds": 30,
  "central_node": {
    "id": "san14-root",
    "label_hi": "शास्त्रकाराः (ज्ञान-विज्ञान)",
    "label_en": "Shastrakarah (Sciences & Philosophy)",
    "subtitle_hi": "पीयूषम्-2, पाठ 14 · विधा: संवाद (अध्यापक-छात्र)",
    "subtitle_en": "Piyusham-2, Ch 14 · Teacher-Student Dialogue"
  },
  "branches": [
    {
      "id": "san14-b1",
      "label_hi": "1. शास्त्र परिचय (नित्य बनाम कृतक)",
      "label_en": "1. What is Shastra?",
      "color": "#1E3A8A",
      "children": [
        {
          "id": "san14-b1a",
          "label_hi": "अभिप्राय: जो कर्तव्य व अकर्तव्य की शिक्षा दे (शासयति इति शास्त्रम्) | नित्य = वेद; कृतक = ऋषिप्रणीत",
          "label_en": "Educates on duty & restraint; Vedas = eternal, Rishi works = authored"
        },
        {
          "id": "san14-b1b",
          "label_hi": "विषय: मानवानां कर्तव्याकर्तव्य-विषयिणी शिक्षा (विश्व में भारत का गौरव)",
          "label_en": "Teaches right duty & scientific discipline"
        }
      ]
    },
    {
      "id": "san14-b2",
      "label_hi": "2. षड् वेदाङ्ग (6 Vedangas)",
      "label_en": "2. The 6 Vedangas & Authors",
      "color": "#059669",
      "children": [
        {
          "id": "san14-b2a",
          "label_hi": "शिक्षा (पाणिनि — उच्चारण) · कल्प (बौधायन/भारद्वाज/गौतम/वसिष्ठ) · व्याकरण (पाणिनि — अष्टाध्यायी)",
          "label_en": "Shiksha (Panini), Kalpa (Baudhayana et al.), Vyakarana (Panini)"
        },
        {
          "id": "san14-b2b",
          "label_hi": "निरुक्त (यास्क — वेदार्थ) · छन्द (पिङ्गल) · ज्योतिष (लगध)",
          "label_en": "Nirukta (Yaska), Chhanda (Pingala), Jyotisha (Lagadha)"
        }
      ]
    },
    {
      "id": "san14-b3",
      "label_hi": "3. षड्दर्शन (6 Philosophy Schools)",
      "label_en": "3. The 6 Darshanas (Founders)",
      "color": "#D97706",
      "children": [
        {
          "id": "san14-b3a",
          "label_hi": "सांख्य = कपिल · योग = पतञ्जलि · न्याय = गौतम",
          "label_en": "Sankhya = Kapila | Yoga = Patanjali | Nyaya = Gautama"
        },
        {
          "id": "san14-b3b",
          "label_hi": "वैशेषिक = कणाद · मीमांसा = जैमिनि · वेदान्त = बादरायण",
          "label_en": "Vaisheshika = Kanada | Mimamsa = Jaimini | Vedanta = Badarayana"
        }
      ]
    },
    {
      "id": "san14-b4",
      "label_hi": "4. चिकित्सा, खगोल व कृषि विज्ञान",
      "label_en": "4. Medicine, Astronomy & Farming",
      "color": "#7C3AED",
      "children": [
        {
          "id": "san14-b4a",
          "label_hi": "आयुर्वेद: चरकसंहिता (चरक), सुश्रुतसंहिता (सुश्रुत — शल्यक्रिया/Surgery)",
          "label_en": "Charaka Samhita & Sushruta Samhita (Ancient Medicine & Surgery)"
        },
        {
          "id": "san14-b4b",
          "label_hi": "खगोल व गणित: आर्यभटीयम् (आर्यभट — बिहार), बृहत्संहिता (वराहमिहिर), कृषिविज्ञान (पराशर)",
          "label_en": "Aryabhatiyam (Aryabhata), Brihatsamhita (Varahamihira), Krishi-Vijnana (Parashara)"
        }
      ]
    }
  ]
}$json$::jsonb,
  $json$[
  {
    "id": "san14-sec1",
    "order": 1,
    "heading_hi": "1. शास्त्र क्या है? और 6 वेदाङ्गों (शिक्षा, कल्प, व्याकरण, निरुक्त, छन्द, ज्योतिष) के आचार्य",
    "heading_en": "1. Defining Shastra & Master Table of the 6 Vedangas",
    "analogy_hi": "कक्षा में छात्र \"अभिनव\" ने शिक्षक से पूछा — *\"सर, आखिर शास्त्र क्या होता है?\"* शिक्षक ने बताया: जो विज्ञान या ज्ञान हमें जीवन भर **क्या करना चाहिए (कर्तव्य)** और **क्या नहीं करना चाहिए (अकर्तव्य)** सिखाए, वही **शास्त्र** है! आज के Physics, Chemistry, Medicine, Grammar की ही तरह प्राचीन भारत में **6 वेदाङ्ग**, **6 दर्शन** और **विज्ञान ग्रन्थ** लिखे गए थे!",
    "analogy_en": "Think of **Shastras** not merely as religious texts, but as India’s complete scientific, linguistic, medical, astronomical, and philosophical disciplines — structured around **6 Vedangas**, **6 Darshanas**, and applied sciences!",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "छह वेदाङ्ग (षड् वेदाङ्गानि) — विषय एवं प्रणेता आचार्य (100% बोर्ड चार्ट)",
      "title_en": "The 6 Vedangas — Subject Matter & Principal Founders",
      "headers_hi": [
        "वेदाङ्ग",
        "प्रमुख कार्य / विषय",
        "प्रसिद्ध आचार्य / ग्रन्थ"
      ],
      "headers_en": [
        "Vedanga",
        "Core Focus",
        "Founder / Work"
      ],
      "rows": [
        {
          "cells_hi": [
            "1. शिक्षा",
            "उच्चारण प्रक्रिया का बोध",
            "पाणिनीय शिक्षा (पाणिनि)"
          ],
          "cells_en": [
            "1. Shiksha",
            "Science of phonetics/pronunciation",
            "Paniniya Shiksha"
          ]
        },
        {
          "cells_hi": [
            "2. कल्पः",
            "कर्मकाण्ड व सूत्रात्मक विधि",
            "बौधायन, भारद्वाज, गौतम, वसिष्ठ"
          ],
          "cells_en": [
            "2. Kalpa",
            "Ritual & civic procedure sutras",
            "Baudhayana, Gautama, Vasishtha"
          ]
        },
        {
          "cells_hi": [
            "3. व्याकरणम्",
            "शब्द, प्रकृति-प्रत्यय व वाक्य अनुशासन",
            "पाणिनि (प्रसिद्ध कृति: अष्टाध्यायी)"
          ],
          "cells_en": [
            "3. Vyakarana",
            "Sanskrit grammar & linguistics",
            "Panini (Ashtadhyayi)"
          ]
        },
        {
          "cells_hi": [
            "4. निरुक्तम्",
            "वेदमन्त्रों के कठिन शब्दों का अर्थ-बोध",
            "यास्क (ग्रन्थ: निरुक्तम्)"
          ],
          "cells_en": [
            "4. Nirukta",
            "Vedic etymology & word-meaning",
            "Yaska (Nirukta)"
          ]
        },
        {
          "cells_hi": [
            "5. छन्दः",
            "श्लोकों की मात्रा व पाद-नियम",
            "आचार्य पिङ्गल (छन्दःसूत्रम्)"
          ],
          "cells_en": [
            "5. Chhanda",
            "Prosody & verse meters",
            "Acharya Pingala"
          ]
        },
        {
          "cells_hi": [
            "6. ज्योतिषम्",
            "ग्रह-नक्षत्र एवं काल-गणना विज्ञान",
            "आचार्य लगध (वेदाङ्गज्योतिषम्)"
          ],
          "cells_en": [
            "6. Jyotisha",
            "Astronomy & calendar calculation",
            "Lagadha"
          ]
        }
      ]
    },
    "concept_md_hi": "### कक्षा-संवाद के आरम्भिक तथ्य\n- **नित्य और कृतक शास्त्र:** वेद **नित्य** (ईश्वरीय/शाश्वत) माने जाते हैं; ऋषियों तथा विद्वानों द्वारा रचित अन्य शास्त्र **कृतक** (मानव/ऋषि रचित) कहलाते हैं।\n- **भारतवर्षस्य कीर्तिः:** *शास्त्राणां महती परम्परा* — शास्त्र हमारे देश की गौरवशाली धरोहर हैं।\n- आज आधुनिक वैज्ञानिक उपकरण (यन्त्र, कंप्यूटर आदि) जो काम करते हैं, उनकी वैचारिक नींव प्राचीन आचार्यों ने **संस्कृत शास्त्रों** में रखी थी।",
    "concept_md_en": "### Classroom Dialogue Foundations\n- **Eternal vs Authored:** *Vedas* are eternal (*Nitya*); Rishi-composed treatises (*Shastras*) are authored (*Kritaka*).\n- Students *Abhinava* and peers learn how India pioneered grammar, etymology, prosody, and astronomy.",
    "exam_tip_hi": "बार-बार आने वाले 3 जोड़े: **निरुक्त = यास्क** · **छन्द = पिङ्गल** · **व्याकरण = पाणिनि (अष्टाध्यायी)**!",
    "exam_tip_en": "Top 3 Vedanga MCQ locks: **Nirukta = Yaska** · **Chhanda = Pingala** · **Vyakarana = Panini**!",
    "glossary_terms": [
      {
        "term_hi": "कृतकम् (कृ-त-कम्)",
        "term_en": "Kritakam",
        "pronunciation_hi": "कृतकम्",
        "definition_hi": "ऋषियों/विद्वानों द्वारा निर्मित (जबकि वेद नित्य हैं)।",
        "definition_en": "Composed / authored by sages (contrasted with eternal Vedas)."
      },
      {
        "term_hi": "वेदाङ्गानि (वे-दा-ङ्गा-नि)",
        "term_en": "Vedangani",
        "pronunciation_hi": "वेदाङ्गानि",
        "definition_hi": "वेदों को समझने के छह सहायक अंग (षड् वेदाङ्ग)।",
        "definition_en": "Six auxiliary limbs for understanding the Vedas."
      }
    ],
    "quick_check": {
      "q_hi": "निरुक्त के रचयिता कौन हैं और उसका मुख्य कार्य क्या है?",
      "q_en": "Who composed Nirukta, and what is its main function?",
      "answer_hi": "**आचार्य यास्क**; इसका कार्य **वेदार्थ-बोध (वेदों के शब्दों का अर्थ स्पष्ट करना)** है।",
      "answer_en": "**Acharya Yaska**; its role is **explaining Vedic word-meanings (Vedarthabodha)**."
    }
  },
  {
    "id": "san14-sec2",
    "order": 2,
    "heading_hi": "2. भारत के \"षड्दर्शन\" (6 दर्शन) और प्राचीन विज्ञान: आयुर्वेद, खगोल, गणित व कृषि",
    "heading_en": "2. All 6 Philosophical Darshanas & Ancient Indian Sciences (Medicine, Astronomy, Farming)",
    "analogy_hi": "क्या आप जानते हैं कि **आर्यभट** बिहार (कुसुमपुर/पटना!) के ही महान खगोलशास्त्री और गणितज्ञ थे? और महर्षि **सुश्रुत** को आज पूरी दुनिया में **प्लास्टिक सर्जरी और शल्य चिकित्सा का जनक** माना जाता है! साथ ही **योग** आज अंतरराष्ट्रीय योग दिवस बनकर विश्वभर में पहुँचा — जिसके प्रवर्तक **महर्षि पतञ्जलि** थे!",
    "analogy_en": "Notice Bihar’s direct scientific pride: **Aryabhata** worked right at Kusumapura (Patna); **Sushruta** pioneered ancient surgery; **Patanjali** systematized Yoga — and all appear together in Chapter 14!",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "षड्दर्शन (6 प्रमुख भारतीय दर्शन) एवं उनके प्रवर्तक (100% गारंटीड प्रश्न)",
      "title_en": "The 6 Classical Darshanas & Their Founders (Board Must-Know)",
      "headers_hi": [
        "दर्शन का नाम",
        "प्रवर्तक महर्षि",
        "याद रखने का आसान सूत्र"
      ],
      "headers_en": [
        "Darshana School",
        "Founder Sage",
        "Memory Hook"
      ],
      "rows": [
        {
          "cells_hi": [
            "1. सांख्यदर्शनम्",
            "कपिलः (महर्षि कपिल)",
            "सां-क (सांख्य = कपिल)"
          ],
          "cells_en": [
            "1. Sankhya",
            "Kapila",
            "Sankhya -> Kapila"
          ]
        },
        {
          "cells_hi": [
            "2. योगदर्शनम्",
            "पतञ्जलिः (महर्षि पतञ्जलि)",
            "यो-प (योग = पतञ्जलि)"
          ],
          "cells_en": [
            "2. Yoga",
            "Patanjali",
            "Yoga -> Patanjali"
          ]
        },
        {
          "cells_hi": [
            "3. न्यायदर्शनम्",
            "गौतमः (महर्षि गौतम)",
            "न्या-गौ (न्याय = गौतम)"
          ],
          "cells_en": [
            "3. Nyaya",
            "Gautama",
            "Nyaya -> Gautama"
          ]
        },
        {
          "cells_hi": [
            "4. वैशेषिकदर्शनम्",
            "कणादः (महर्षि कणाद — परमाणु सिद्धांत)",
            "वै-क (वैशेषिक = कणाद / कण-परमाणु)"
          ],
          "cells_en": [
            "4. Vaisheshika",
            "Kanada",
            "Kanada -> Atom (Kana)"
          ]
        },
        {
          "cells_hi": [
            "5. मीमांसादर्शनम्",
            "जैमिनिः (महर्षि जैमिनि)",
            "मी-जै (मीमांसा = जैमिनि)"
          ],
          "cells_en": [
            "5. Mimamsa",
            "Jaimini",
            "Mimamsa -> Jaimini"
          ]
        },
        {
          "cells_hi": [
            "6. वेदान्तदर्शनम्",
            "बादरायणः (महर्षि बादरायण / व्यास)",
            "वे-बा (वेदान्त = बादरायण)"
          ],
          "cells_en": [
            "6. Vedanta",
            "Badarayana",
            "Vedanta -> Badarayana"
          ]
        }
      ]
    },
    "concept_md_hi": "### प्राचीन भारत के प्रसिद्ध वैज्ञानिक व उनके ग्रन्थ\n- **आयुर्वेदशास्त्र (चिकित्सा विज्ञान):** **चरकसंहिता** (आचार्य चरक) तथा **सुश्रुतसंहिता** (आचार्य सुश्रुत — शल्यक्रिया/सर्जरी के जनक)। इसी में रसायनविज्ञान (Chemistry) और वनस्पतिविज्ञान (Botany) भी समाहित हैं।\n- **ज्योतिष / खगोल व गणित:** **आर्यभट** (*आर्यभटीयम्*), **वराहमिहिर** (*बृहत्संहिता* — खगोल, वास्तु व अनेक विद्याएँ)।\n- **वास्तुशास्त्र व कृषिविज्ञान:** **कृषिविज्ञान** के प्रवर्तक **महर्षि पराशर** (*कृषिपराशर*)।",
    "concept_md_en": "### Scientific Treatises Listed in Shastrakarah\n- **Ayurveda (Medicine & Surgery):** *Charaka Samhita* (Charaka) & *Sushruta Samhita* (Sushruta, pioneering surgery, botany, and chemistry links).\n- **Astronomy & Maths:** *Aryabhatiyam* (Aryabhata) & *Brihatsamhita* (Varahamihira).\n- **Agricultural Science:** *Krishi-Vijnana* by **Maharshi Parashara**.",
    "exam_tip_hi": "ये 4 वैज्ञानिक-ग्रन्थ जोड़े कभी गलत न करें: **(1) चरक संहिता**, **(2) सुश्रुत संहिता**, **(3) आर्यभटीयम् (आर्यभट)**, **(4) बृहत्संहिता (वराहमिहिर)**, **(5) कृषिविज्ञान (पराशर)**!",
    "exam_tip_en": "Science locks: **Charaka/Sushruta = Ayurveda**, **Aryabhata = Aryabhatiyam**, **Varahamihira = Brihatsamhita**, **Parashara = Agriculture**!",
    "glossary_terms": [
      {
        "term_hi": "षड्दर्शनम् (ष-ड्-द-र्श-नम्)",
        "term_en": "Shaddarshanam",
        "pronunciation_hi": "षड्दर्शनम्",
        "definition_hi": "भारत के छह प्रमुख आस्तिक दर्शन शास्त्र।",
        "definition_en": "Six classical schools of Indian philosophy."
      },
      {
        "term_hi": "कृषिविज्ञानम्",
        "term_en": "Krishivijnanam",
        "pronunciation_hi": "कृषिविज्ञानम्",
        "definition_hi": "खेती-किसानी का विज्ञान (प्रवर्तक: महर्षि पराशर)।",
        "definition_en": "Science of agriculture (founded by Parashara)."
      }
    ],
    "quick_check": {
      "q_hi": "सांख्यदर्शन, न्यायदर्शन और कृषिविज्ञान के प्रवर्तक क्रमशः कौन-कौन हैं?",
      "q_en": "Who are the respective founders of Sankhya, Nyaya, and Agricultural Science?",
      "answer_hi": "सांख्य = **कपिल**, न्याय = **गौतम**, तथा कृषिविज्ञान = **पराशर**।",
      "answer_en": "Sankhya = **Kapila**, Nyaya = **Gautama**, Agriculture = **Parashara**."
    }
  },
  {
    "id": "san14-sec3",
    "order": 3,
    "heading_hi": "3. पाठगत व्याकरण, संधि-समास व स्मरण सूत्र",
    "heading_en": "3. Grammar Notes & Memory Hooks in Chapter 14",
    "analogy_hi": "**षड्दर्शनम्** (षट् + दर्शनम्), **कर्तव्याकर्तव्य** (कर्तव्य + अकर्तव्य), **वेदार्थबोधः** (वेद + अर्थ + बोधः) — सभी प्रमुख शब्द जश्त्व और दीर्घ संधि से बने हैं!",
    "analogy_en": "Notice how *Shaddarshanam* (`ट्` -> `ड्` Jashtva) and *Shadvedangani* mirror grammar rules tested in Ch 15.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "शास्त्रकाराः पाठ के प्रमुख संधि एवं समास शब्द",
      "title_en": "Sandhi & Samasa Highlights in Shastrakarah",
      "headers_hi": [
        "संयुक्त पद",
        "विच्छेद / विग्रह",
        "व्याकरण प्रकार"
      ],
      "headers_en": [
        "Word",
        "Analysis",
        "Grammar Type"
      ],
      "rows": [
        {
          "cells_hi": [
            "षड्दर्शनम् / वेदाङ्गानि",
            "षट् + दर्शनम् / वेद + अङ्गानि",
            "जश्त्व व्यंजन संधि / द्विगु समास"
          ],
          "cells_en": [
            "Shaddarshanam",
            "Shat + darshanam",
            "Jashtva + Dvigu Samasa"
          ]
        },
        {
          "cells_hi": [
            "शास्त्रकाराः",
            "शास्त्रं कुर्वन्ति इति (कृ + अण्)",
            "उपपद तत्पुरुष (शास्त्र के रचयिता)"
          ],
          "cells_en": [
            "Shastrakarah",
            "Makers of Shastras",
            "Upapada Tatpurusha"
          ]
        },
        {
          "cells_hi": [
            "बृहत्संहिता",
            "बृहती च असौ संहिता",
            "कर्मधारय समास (वराहमिहिर कृत)"
          ],
          "cells_en": [
            "Brihatsamhita",
            "Great Compendium",
            "Karmadharaya (Varahamihira)"
          ]
        },
        {
          "cells_hi": [
            "नित्यानि / कृतकानि",
            "नित्य (शाश्वत) / कृ + क्त + क",
            "विलोम जोड़ा (वेद बनाम शास्त्र)"
          ],
          "cells_en": [
            "Nityani / Kritakani",
            "Eternal vs Authored",
            "Antonym pair"
          ]
        }
      ]
    },
    "concept_md_hi": "### 12 नामों को 30 सेकंड में याद करने की ट्रिक\n- **6 वेदाङ्ग:** *शि-क-व्या-नि-छ-ज्यो* → पाणिनि (शिक्षा/व्याकरण), यास्क (निरुक्त), पिङ्गल (छन्द), लगध (ज्योतिष)।\n- **6 दर्शन:** *सां-क, यो-प, न्या-गौ, वै-क, मी-जै, वे-बा* (कपिल, पतञ्जलि, गौतम, कणाद, जैमिनि, बादरायण)!",
    "concept_md_en": "### 30-Second Memory Hooks\n- **6 Darshanas:** *Sankhya-Kapila, Yoga-Patanjali, Nyaya-Gautama, Vaisheshika-Kanada, Mimamsa-Jaimini, Vedanta-Badarayana*!",
    "exam_tip_hi": "ध्यान दें: **पिङ्गल** ने **छन्दःशास्त्र** लिखा, **पाणिनि** ने **व्याकरण (अष्टाध्यायी)** और **यास्क** ने **निरुक्त**!",
    "exam_tip_en": "Keep straight: **Pingala = Chhanda**, **Panini = Vyakarana**, **Yaska = Nirukta**.",
    "glossary_terms": [
      {
        "term_hi": "बृहत्संहिता",
        "term_en": "Brihatsamhita",
        "pronunciation_hi": "बृहत्संहिता",
        "definition_hi": "आचार्य वराहमिहिर रचित विशाल खगोल व विज्ञान विश्वकोश।",
        "definition_en": "Encyclopaedic astronomical & scientific treatise by Varahamihira."
      },
      {
        "term_hi": "शल्यक्रिया",
        "term_en": "Shalyakriya",
        "pronunciation_hi": "शल्यक्रिया",
        "definition_hi": "सर्जरी / ऑपरेशन विज्ञान (सुश्रुतसंहिता में वर्णित)।",
        "definition_en": "Surgical science (detailed in Sushruta Samhita)."
      }
    ],
    "quick_check": {
      "q_hi": "\"आर्यभटीयम्\" और \"बृहत्संहिता\" के रचयिता कौन-कौन हैं?",
      "q_en": "Who authored \"Aryabhatiyam\" and \"Brihatsamhita\"?",
      "answer_hi": "आर्यभटीयम् = **आर्यभट**; बृहत्संहिता = **वराहमिहिर**।",
      "answer_en": "Aryabhatiyam = **Aryabhata**; Brihatsamhita = **Varahamihira**."
    }
  },
  {
    "id": "san14-sec4",
    "order": 4,
    "heading_hi": "4. बिहार बोर्ड 2-अंकीय व 5-अंकीय शास्त्र-संकलन उत्तर",
    "heading_en": "4. BSEB 2-Mark & 5-Mark Strategy on Shastrakarah",
    "analogy_hi": "यह अध्याय Objective परीक्षा के लिए सोने की खदान है — लगभग हर वर्ष 2 से 4 MCQ केवल 6 वेदाङ्गों व 6 दर्शनों के प्रवर्तकों से आ जाते हैं!",
    "analogy_en": "Shastrakarah is an Objective goldmine — expecting 2–4 MCQs on the 6 Vedangas, 6 Darshanas, and scientific authors.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "शास्त्रकाराः के मुख्य 2-अंकीय बोर्ड प्रश्न-उत्तर",
      "title_en": "High-Probability 2M Board Answers",
      "headers_hi": [
        "बोर्ड प्रश्न",
        "सटीक उत्तर बिंदु"
      ],
      "headers_en": [
        "Question",
        "Scoring Points"
      ],
      "rows": [
        {
          "cells_hi": [
            "शास्त्र किसे कहते हैं और वेदाङ्ग कितने हैं?",
            "1. जो मानव को कर्तव्य व अकर्तव्य का ज्ञान कराए वह शास्त्र है। 2. वेदाङ्ग 6 हैं — शिक्षा, कल्प, व्याकरण, निरुक्त, छन्द, ज्योतिष।"
          ],
          "cells_en": [
            "What is Shastra & count of Vedangas?",
            "1. Guides humans on right/wrong duty. 2. Six Vedangas: Shiksha, Kalpa, Vyakarana, Nirukta, Chhanda, Jyotisha."
          ]
        },
        {
          "cells_hi": [
            "प्राचीन भारत के 4 वैज्ञानिक शास्त्र व आचार्यों के नाम लिखें।",
            "चरकसंहिता (चरक), सुश्रुतसंहिता (सुश्रुत), आर्यभटीयम् (आर्यभट), बृहत्संहिता (वराहमिहिर), कृषिविज्ञान (पराशर)।"
          ],
          "cells_en": [
            "Name 4 scientific texts & founders:",
            "Charaka, Sushruta, Aryabhata, Varahamihira, Parashara."
          ]
        }
      ]
    },
    "concept_md_hi": "### 2-अंकीय मॉडल उत्तर\n- **प्रश्न: वेदाङ्ग कितने हैं? सभी के नाम व किन्हीं तीन के रचयिता लिखें।**\n  - **उत्तर:** वेदाङ्ग **छह (6)** हैं — **शिक्षा, कल्प, व्याकरण, निरुक्त, छन्द तथा ज्योतिष**। इनमें व्याकरण के प्रसिद्ध आचार्य **पाणिनि**, निरुक्त के **यास्क** तथा छन्द के **पिङ्गल** हैं।",
    "concept_md_en": "### Model Quick Answer\n- 6 Vedangas: Shiksha (Panini), Kalpa (Baudhayana/Gautama), Vyakarana (Panini), Nirukta (Yaska), Chhanda (Pingala), Jyotisha (Lagadha).",
    "exam_tip_hi": "ध्यान रहे: इस पाठ में सबसे प्रसिद्ध 4 प्रश्न — **सांख्य (कपिल)**, **न्याय (गौतम)**, **योग (पतञ्जलि)**, **कृषिविज्ञान (पराशर)**!",
    "exam_tip_en": "Never miss these 4 top hits: **Sankhya-Kapila**, **Nyaya-Gautama**, **Yoga-Patanjali**, **Krishi-Parashara**!",
    "glossary_terms": [
      {
        "term_hi": "कर्तव्याकर्तव्यम्",
        "term_en": "Kartavyakartavyam",
        "pronunciation_hi": "कर्तव्य + अकर्तव्यम्",
        "definition_hi": "क्या करना चाहिए (कर्तव्य) और क्या नहीं करना चाहिए (अकर्तव्य)।",
        "definition_en": "What ought to be done and avoided."
      },
      {
        "term_hi": "अष्टाध्यायी",
        "term_en": "Ashtadhyayi",
        "pronunciation_hi": "अष्टाध्यायी",
        "definition_hi": "पाणिनि मुनि रचित संसार का सर्वश्रेष्ठ आठ अध्यायों वाला संस्कृत व्याकरण ग्रन्थ।",
        "definition_en": "Panini’s 8-chapter foundational Sanskrit grammar."
      }
    ],
    "quick_check": {
      "q_hi": "षड्दर्शन कौन-कौन से हैं?",
      "q_en": "List all six schools of Shaddarshana.",
      "answer_hi": "**सांख्य, योग, न्याय, वैशेषिक, मीमांसा** और **वेदान्त**।",
      "answer_en": "**Sankhya, Yoga, Nyaya, Vaisheshika, Mimamsa, and Vedanta**."
    }
  }
]$json$::jsonb,
  $json${
  "important_formulas": [],
  "key_dates_or_facts": [
    {
      "tag": "शास्त्र परिभाषा",
      "fact_hi": "मनुष्यों को कर्तव्य-अकर्तव्य की शिक्षा देने वाला; वेद = नित्य, ऋषि-शास्त्र = कृतक।",
      "fact_en": "Teaches duty/restraint; Vedas = eternal, Shastras = authored."
    },
    {
      "tag": "6 वेदाङ्ग",
      "fact_hi": "शिक्षा (पाणिनि), कल्प (बौधायन/गौतम), व्याकरण (पाणिनि), निरुक्त (यास्क), छन्द (पिङ्गल), ज्योतिष (लगध)।",
      "fact_en": "Shiksha, Kalpa, Vyakarana, Nirukta, Chhanda, Jyotisha."
    },
    {
      "tag": "षड्दर्शन",
      "fact_hi": "सांख्य-कपिल | योग-पतञ्जलि | न्याय-गौतम | वैशेषिक-कणाद | मीमांसा-जैमिनि | वेदान्त-बादरायण।",
      "fact_en": "Kapila, Patanjali, Gautama, Kanada, Jaimini, Badarayana."
    },
    {
      "tag": "विज्ञान व चिकित्सा",
      "fact_hi": "चरकसंहिता (चरक), सुश्रुतसंहिता (सुश्रुत), आर्यभटीयम् (आर्यभट), बृहत्संहिता (वराहमिहिर), कृषिविज्ञान (पराशर)।",
      "fact_en": "Charaka, Sushruta, Aryabhata, Varahamihira, Parashara."
    }
  ],
  "common_bseb_mistakes": [
    {
      "mistake_hi": "सांख्य (कपिल) और वैशेषिक (कणाद) या मीमांसा (जैमिनि) और वेदान्त (बादरायण) के प्रवर्तक बदल देना।",
      "mistake_en": "Swapping founders of the 6 Darshanas.",
      "fix_hi": "कपिल = **सांख्य**, कणाद = **वैशेषिक**, जैमिनि = **मीमांसा**, बादरायण = **वेदान्त**!",
      "fix_en": "Kapila = Sankhya, Kanada = Vaisheshika, Jaimini = Mimamsa, Badarayana = Vedanta."
    },
    {
      "mistake_hi": "निरुक्त (यास्क) और छन्द (पिङ्गल) को आपस में मिला देना।",
      "mistake_en": "Swapping Yaska and Pingala.",
      "fix_hi": "**यास्क = निरुक्तम्** (वेदार्थ); **पिङ्गल = छन्दःसूत्रम्**!",
      "fix_en": "**Yaska = Nirukta**; **Pingala = Chhanda**."
    }
  ],
  "high_yield_pyq_topics": [
    {
      "topic_hi": "छह वेदाङ्ग और षड्दर्शन के प्रवर्तक आचार्यों की सूची",
      "topic_en": "6 Vedangas & 6 Darshana Founders",
      "years": [
        "2021",
        "2023",
        "2024"
      ],
      "expected_marks": 5
    },
    {
      "topic_hi": "आयुर्वेद (चरक/सुश्रुत), आर्यभटीयम्, बृहत्संहिता व कृषिविज्ञान",
      "topic_en": "Classical Indian Science Texts",
      "years": [
        "2020",
        "2022",
        "2024"
      ],
      "expected_marks": 2
    }
  ]
}$json$::jsonb,
  $json${"hindi_reviewed":true,"english_reviewed":true,"visuals_count":4,"analogy_count":4,"bseb_pyq_mapped":true,"syllabus_year":"2026-27"}$json$::jsonb,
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
  'bseb-10-san-ch14',
  2,
  'छात्र सभी 6 वेदाङ्गों, षड्दर्शन के आचार्यों तथा प्राचीन भारतीय वैज्ञानिकों (चरक, सुश्रुत, आर्यभट, पराशर) के ग्रन्थों को सटीक याद कर सकेंगे।',
  'Students will recall all 6 Vedangas, 6 Darshana founders, and key ancient scientific works accurately.',
  $json$[
  {
    "period_no": 1,
    "duration_mins": 40,
    "phase_hi": "शास्त्र परिभाषा (नित्य/कृतक) एवं 6 वेदाङ्ग तालिका",
    "phase_en": "Defining Shastra & The 6 Vedangas Matrix",
    "teacher_action_hi": "अभिनव और शिक्षक के कक्षा-संवाद को दो छात्रों से पढ़वाएँ। नित्य (वेद) और कृतक (शास्त्र) का भेद बताएँ तथा बोर्ड पर 6 वेदाङ्गों व उनके आचार्यों की तालिका बनाएँ।",
    "teacher_action_en": "Read the classroom dialogue aloud, distinguish Nitya vs Kritaka, and chart all 6 Vedangas on board.",
    "student_check_hi": "पूछें: \"निरुक्त किसने रचा?\" (यास्क) और \"छन्दःशास्त्र किसने?\" (पिङ्गल)।",
    "student_check_en": "Check: Author of Nirukta (Yaska)? Author of Chhanda (Pingala)?"
  },
  {
    "period_no": 2,
    "duration_mins": 40,
    "phase_hi": "षड्दर्शन स्मरण-ट्रिक (सां-क, यो-प...) एवं विज्ञान ग्रन्थ अभ्यास",
    "phase_en": "6 Darshana Memory Hooks & Ancient Science Treatises",
    "teacher_action_hi": "सां-क, यो-प, न्या-गौ, वै-क, मी-जै, वे-बा कोड से 6 दर्शन 2 मिनट में याद कराएँ। फिर आर्यभट (बिहार), चरक-सुश्रुत व पराशर पर रैपिड-फायर प्रश्न पूछें।",
    "teacher_action_en": "Use memory pairs for the 6 Darshanas and conduct rapid-fire quizzes on Charaka, Sushruta, Aryabhata & Parashara.",
    "student_check_hi": "कमज़ोर छात्रों से पूछें: \"कृषिविज्ञान किसने लिखा?\" (पराशर) व \"योगदर्शन?\" (पतञ्जलि)।",
    "student_check_en": "Check Agriculture (Parashara) and Yoga (Patanjali)."
  }
]$json$::jsonb,
  $json$[
  {
    "heading_hi": "ब्लैकबोर्ड शास्त्रकाराः महासारणी",
    "heading_en": "Blackboard Master Table (Ch 14)",
    "points_hi": [
      "6 वेदाङ्ग: शिक्षा (पाणिनि), कल्प (बौधायन/गौतम), व्याकरण (पाणिनि), निरुक्त (यास्क), छन्द (पिङ्गल), ज्योतिष (लगध)",
      "षड्दर्शन: सांख्य (कपिल), योग (पतञ्जलि), न्याय (गौतम), वैशेषिक (कणाद), मीमांसा (जैमिनि), वेदान्त (बादरायण)",
      "आयुर्वेद: चरकसंहिता (चरक), सुश्रुतसंहिता (सुश्रुत — शल्यक्रिया)",
      "विज्ञान: आर्यभटीयम् (आर्यभट), बृहत्संहिता (वराहमिहिर), कृषिविज्ञान (पराशर)"
    ],
    "points_en": [
      "6 Vedangas: Shiksha, Kalpa, Vyakarana (Panini), Nirukta (Yaska), Chhanda (Pingala), Jyotisha (Lagadha)",
      "6 Darshanas: Kapila, Patanjali, Gautama, Kanada, Jaimini, Badarayana",
      "Sciences: Charaka, Sushruta, Aryabhata, Varahamihira, Parashara"
    ]
  }
]$json$::jsonb,
  $json$[
  {
    "title_hi": "आचार्य-ग्रन्थ रैपिड-फायर (5-मिनट वर्ग जोड़ी खेल)",
    "title_en": "5-Minute Guru-Text Rapid Relay",
    "materials_hi": "12 नामों की बोर्ड सूची",
    "materials_en": "List of 12 scholars on board",
    "steps_hi": "शिक्षक कोई दर्शन या विज्ञान बोलें (\"सांख्य\", \"निरुक्त\", \"बृहत्संहिता\", \"वैशेषिक\", \"कृषि\") और छात्र 2 सेकंड में आचार्य का नाम बोलें।",
    "steps_en": "Teacher calls out a discipline; teams reply instantly with its founder."
  }
]$json$::jsonb,
  $json$[
  {
    "level": "FOUNDATION",
    "task_hi": "6 वेदाङ्ग व षड्दर्शन के आचार्यों के नाम दो सुंदर तालिकाओं में लिखें।",
    "task_en": "Write neat tables of all 6 Vedangas and 6 Darshanas with founders."
  },
  {
    "level": "BOARD",
    "task_hi": "\"शास्त्र किसे कहते हैं?\" तथा \"प्राचीन भारत में विज्ञान व चिकित्सा पर रचित 5 ग्रन्थों\" का 2-अंकीय उत्तर लिखें।",
    "task_en": "Answer what Shastra means and list 5 scientific works."
  },
  {
    "level": "CHALLENGE",
    "task_hi": "\"आधुनिक विज्ञान से पहले भारत की शास्त्र-परम्परा\" विषय पर 5-अंकीय लेख लिखें।",
    "task_en": "Write a 5-mark essay showcasing India’s classical knowledge traditions."
  }
]$json$::jsonb,
  $json$[
  {
    "misconception_hi": "छात्र वेदों को भी ऋषियों द्वारा बनाया हुआ (\"कृतक\") मान लेते हैं।",
    "misconception_en": "Students classify Vedas alongside Rishis’ authored texts.",
    "correction_hi": "पाठ स्पष्ट भेद करता है: **वेदाः नित्याः** (वेद नित्य हैं), जबकि व्याकरण-दर्शन-विज्ञान शास्त्र **ऋषिप्रणीत (कृतक)** हैं!",
    "correction_en": "Clarify the textbook distinction: **Vedas are eternal (Nitya)**; Shastras are **authored by sages (Kritaka)**."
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
    '10000009-0006-4000-8000-000000000001', 'bseb-10-sil-san', 'bseb-10-san-ch14', 'छह वेदाङ्ग व प्रवर्तक', 'PRACTICE', 'FLASHCARD', 'FOUNDATION', 'BSEB 2023',
    'छह वेदाङ्ग कौन-कौन से हैं और व्याकरण, निरुक्त व छन्द के आचार्य कौन हैं?',
    'Name the 6 Vedangas and the founders of Vyakarana, Nirukta, and Chhanda.',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "FLASHCARD",
  "front_hi": "षड् वेदाङ्ग (6 वेदाङ्ग) के नाम बताएँ तथा व्याकरण, निरुक्त और छन्द के प्रवर्तक लिखें।",
  "front_en": "List all 6 Vedangas and the founders of Vyakarana, Nirukta, and Chhanda.",
  "back_hi": "6 वेदाङ्ग: शिक्षा, कल्प, व्याकरण (पाणिनि), निरुक्त (यास्क), छन्द (पिङ्गल), ज्योतिष (लगध)।",
  "back_en": "Shiksha, Kalpa, Vyakarana (Panini), Nirukta (Yaska), Chhanda (Pingala), Jyotisha (Lagadha).",
  "pronunciation_hi": "पा-णि-नि · या-स्क · पि-ङ्ग-ल · ल-ग-ध",
  "mnemonic_hi": "व्या-पा (पाणिनि), नि-या (यास्क), छ-पि (पिङ्गल), ज्यो-ल (लगध)!",
  "mnemonic_en": "Pairs: Panini-Grammar, Yaska-Nirukta, Pingala-Chhanda, Lagadha-Jyotisha!"
}$json$::jsonb,
    true
  ),
  (
    '10000009-0006-4000-8000-000000000002', 'bseb-10-sil-san', 'bseb-10-san-ch14', 'षड्दर्शन व प्रवर्तक', 'PRACTICE', 'FLASHCARD', 'FOUNDATION', NULL,
    'भारत के छह दर्शन (षड्दर्शन) और उनके प्रवर्तक महर्षि कौन हैं?',
    'List all 6 Darshanas and their founding sages.',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "FLASHCARD",
  "front_hi": "षड्दर्शन के सभी 6 नाम व उनके प्रवर्तक ऋषि बताइए।",
  "front_en": "Name all 6 Darshana philosophy schools and their founders.",
  "back_hi": "सांख्य (कपिल) · योग (पतञ्जलि) · न्याय (गौतम) · वैशेषिक (कणाद) · मीमांसा (जैमिनि) · वेदान्त (बादरायण)।",
  "back_en": "Sankhya (Kapila), Yoga (Patanjali), Nyaya (Gautama), Vaisheshika (Kanada), Mimamsa (Jaimini), Vedanta (Badarayana).",
  "pronunciation_hi": "क-पि-ल · प-त-ञ्ज-लि · गौ-त-म · क-णा-द · जै-मि-नि · बा-द-रा-य-ण",
  "mnemonic_hi": "क-प-गौ-क-जै-बा (कपिल, पतञ्जलि, गौतम, कणाद, जैमिनि, बादरायण)!",
  "mnemonic_en": "6 Sages: Kapila, Patanjali, Gautama, Kanada, Jaimini, Badarayana!"
}$json$::jsonb,
    true
  ),
  (
    '10000009-0006-4000-8000-000000000003', 'bseb-10-sil-san', 'bseb-10-san-ch14', 'आचार्य एवं शास्त्र मिलान', 'PRACTICE', 'MATCH_PAIRS', 'FOUNDATION', 'BSEB 2024',
    'स्तंभ A के आचार्य को स्तंभ B के उनके प्रसिद्ध शास्त्र/दर्शन से मिलाएँ:',
    'Match each classical scholar in Column A with their exact Shastra in Column B:',
    NULL, NULL,
    'कपिल, पतञ्जलि, वराहमिहिर और पराशर को जोड़ें।', 'Pair Kapila, Patanjali, Varahamihira, and Parashara.',
    'कपिल = सांख्य, पतञ्जलि = योग, वराहमिहिर = बृहत्संहिता, पराशर = कृषिविज्ञान।', 'All 4 match Chapter 14 cleanly.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "MATCH_PAIRS",
  "instruction_hi": "आचार्य और शास्त्र मिलाएँ",
  "instruction_en": "Match scholars to their Shastras",
  "pairs": [
    {
      "id": "s14-m1",
      "left_hi": "महर्षि कपिलः",
      "left_en": "Kapila",
      "right_hi": "सांख्यदर्शनम्",
      "right_en": "Sankhya Philosophy"
    },
    {
      "id": "s14-m2",
      "left_hi": "महर्षि पतञ्जलिः",
      "left_en": "Patanjali",
      "right_hi": "योगदर्शनम्",
      "right_en": "Yoga Philosophy"
    },
    {
      "id": "s14-m3",
      "left_hi": "वराहमिहिरः",
      "left_en": "Varahamihira",
      "right_hi": "बृहत्संहिता (विविध विद्या ग्रन्थ)",
      "right_en": "Brihatsamhita"
    },
    {
      "id": "s14-m4",
      "left_hi": "महर्षि पराशरः",
      "left_en": "Parashara",
      "right_hi": "कृषिविज्ञानम् (कृषि शास्त्र)",
      "right_en": "Krishi-Vijnana (Agriculture)"
    }
  ]
}$json$::jsonb,
    true
  ),
  (
    '10000009-0006-4000-8000-000000000004', 'bseb-10-sil-san', 'bseb-10-san-ch14', 'शास्त्र परिभाषा 1', 'PRACTICE', 'SENTENCE_BUILDER', 'FOUNDATION', 'BSEB 2023',
    'सही संस्कृत वाक्य बनाएँ: "भारतवर्ष में शास्त्रों की बड़ी परम्परा सुनी जाती है।"',
    'Assemble the textbook opening: "In India, a grand tradition of Shastras is heard of."',
    NULL, NULL,
    '"भारतवर्षे" (सप्तमी) से आरम्भ कर "शास्त्राणां महती परम्परा श्रूयते" जोड़ें।', 'Order: "भारतवर्षे शास्त्राणां महती परम्परा श्रूयते".',
    'पाठ का प्रथम वाक्य: "भारतवर्षे शास्त्राणां महती परम्परा श्रूयते"।', 'Opening line: "भारतवर्षे शास्त्राणां महती परम्परा श्रूयते".',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SENTENCE_BUILDER",
  "prompt_hi": "भारतवर्ष में शास्त्रों की महती (महान) परम्परा सुनी जाती है।",
  "prompt_en": "Build the opening statement of Shastrakarah",
  "grammar_formula": "सप्तमी (भारतवर्षे) + षष्ठी (शास्त्राणाम्) + विशेषण (महती) + परम्परा + श्रूयते",
  "tokens": [
    "भारतवर्षे",
    "शास्त्राणां",
    "महती",
    "परम्परा",
    "श्रूयते"
  ],
  "distractors": [
    "अल्पका",
    "लिखति"
  ],
  "correct_sentence": "भारतवर्षे शास्त्राणां महती परम्परा श्रूयते",
  "pronunciation_hi": "भा-र-त-व-र्षे शा-स्त्रा-णां म-ह-ती प-र-म्प-रा श्रू-य-ते"
}$json$::jsonb,
    true
  ),
  (
    '10000009-0006-4000-8000-000000000005', 'bseb-10-sil-san', 'bseb-10-san-ch14', 'वेदाङ्ग वाक्य 2', 'PRACTICE', 'SENTENCE_BUILDER', 'BOARD', NULL,
    'सही वाक्य सजाएँ: "आर्यभट रचित आर्यभटीयम् ग्रन्थ प्रसिद्ध है।"',
    'Arrange the Sanskrit line about Aryabhata: "Aryabhatiyam composed by Aryabhata is famous."',
    NULL, NULL,
    '"आर्यभटस्य" से आरम्भ कर "आर्यभटीयं नाम ग्रन्थः प्रसिद्धः अस्ति" जोड़ें।', 'Order: "आर्यभटस्य आर्यभटीयं नाम ग्रन्थः प्रसिद्धः अस्ति".',
    'सही वाक्य: "आर्यभटस्य आर्यभटीयं नाम ग्रन्थः प्रसिद्धः अस्ति"।', 'Exact line: "आर्यभटस्य आर्यभटीयं नाम ग्रन्थः प्रसिद्धः अस्ति".',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SENTENCE_BUILDER",
  "prompt_hi": "आर्यभट का \"आर्यभटीयम्\" नामक ग्रन्थ प्रसिद्ध है।",
  "prompt_en": "Build the Sanskrit sentence honoring Bihar’s mathematician Aryabhata",
  "grammar_formula": "षष्ठी (आर्यभटस्य) + आर्यभटीयम् + नाम + ग्रन्थः + प्रसिद्धः + अस्ति",
  "tokens": [
    "आर्यभटस्य",
    "आर्यभटीयं",
    "नाम",
    "ग्रन्थः",
    "प्रसिद्धः",
    "अस्ति"
  ],
  "distractors": [
    "पाणिनिः",
    "कपिलस्य"
  ],
  "correct_sentence": "आर्यभटस्य आर्यभटीयं नाम ग्रन्थः प्रसिद्धः अस्ति",
  "pronunciation_hi": "आ-र्य-भ-ट-स्य आ-र्य-भ-टी-यं ना-म ग्र-न्थः प्र-सि-द्धः अ-स्ति"
}$json$::jsonb,
    true
  ),
  (
    '10000009-0006-4000-8000-000000000006', 'bseb-10-sil-san', 'bseb-10-san-ch14', 'आचार्य-ग्रन्थ सत्यापन लैब', 'PRACTICE', 'SCENARIO_LAB', 'BOARD', 'BSEB 2024',
    'निम्नलिखित में से वह विकल्प चुनें जहाँ सभी तीनों प्राचीन वैज्ञानिक/दार्शनिक और उनके ग्रन्थ 100% सही जुड़े हों:',
    'Pick the ONLY option where all three ancient founders and their texts match 100% accurately:',
    NULL, NULL,
    'अष्टाध्यायी, बृहत्संहिता और कृषिविज्ञान के प्रवर्तक जाँचें।', 'Verify Panini, Varahamihira, and Parashara together.',
    'पाणिनि = व्याकरण (अष्टाध्यायी), यास्क = निरुक्तम्, और वराहमिहिर = बृहत्संहिता — ये तीनों जोड़े 100% शुद्ध हैं।', 'Panini -> Vyakarana, Yaska -> Nirukta, and Varahamihira -> Brihatsamhita.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SCENARIO_LAB",
  "variant": "PICTURE_GRAMMAR",
  "scene_title_hi": "प्राचीन भारतीय शास्त्र सत्यापन जाँच (100% शुद्ध समूह चुनें)",
  "scene_title_en": "Classical Texts Audit: Spot the Error-Free Trio",
  "prompt_hi": "किस विकल्प में तीनों आचार्य व ग्रन्थ/शास्त्र बिल्कुल सही सुमेलित हैं?",
  "prompt_en": "Select the completely accurate match of scholars and treatises:",
  "scene_diagram": null,
  "choices": [
    {
      "id": "c1",
      "icon": "FileText",
      "label_hi": "पाणिनि = छन्दःसूत्र, यास्क = योगदर्शन, कपिल = आयुर्वेद।",
      "label_en": "Panini = Chhanda, Yaska = Yoga, Kapila = Ayurveda."
    },
    {
      "id": "c2",
      "icon": "Sparkles",
      "label_hi": "पाणिनि = व्याकरण (अष्टाध्यायी), यास्क = निरुक्तम्, वराहमिहिर = बृहत्संहिता।",
      "label_en": "Panini = Vyakarana, Yaska = Nirukta, Varahamihira = Brihatsamhita."
    },
    {
      "id": "c3",
      "icon": "PenTool",
      "label_hi": "गौतम = सांख्यदर्शन, कणाद = न्यायदर्शन, पिङ्गल = कृषिविज्ञान।",
      "label_en": "Gautama = Sankhya, Kanada = Nyaya, Pingala = Agriculture."
    },
    {
      "id": "c4",
      "icon": "Search",
      "label_hi": "चरक = वेदान्त, पतञ्जलि = ज्योतिष, जैमिनि = शल्यक्रिया।",
      "label_en": "Charaka = Vedanta, Patanjali = Jyotisha, Jaimini = Surgery."
    }
  ],
  "correct_choice_id": "c2"
}$json$::jsonb,
    true
  ),
  (
    '10000009-0006-4000-8000-000000000007', 'bseb-10-sil-san', 'bseb-10-san-ch14', 'वेदाङ्ग संख्या MCQ', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB 2023',
    'वेदाङ्ग कितने हैं?',
    'How many Vedangas are there in total?',
    $json$[{"key":"A","text_hi":"चार","text_en":"Four"},{"key":"B","text_hi":"पाँच","text_en":"Five"},{"key":"C","text_hi":"छह (षड्)","text_en":"Six"},{"key":"D","text_hi":"आठ","text_en":"Eight"}]$json$::jsonb, 'C',
    'शिक्षा, कल्प, व्याकरण, निरुक्त, छन्द, ज्योतिष — गिनें!', 'Shiksha, Kalpa, Vyakarana, Nirukta, Chhanda, Jyotisha.',
    'वेदाङ्ग **छह (6)** हैं।', 'There are 6 Vedangas.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000009-0006-4000-8000-000000000008', 'bseb-10-sil-san', 'bseb-10-san-ch14', 'सांख्य दर्शन MCQ', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB 2022',
    'सांख्यदर्शन के प्रवर्तक आचार्य कौन हैं?',
    'Who is the founder of Sankhya philosophy (Sankhya Darshana)?',
    $json$[{"key":"A","text_hi":"महर्षि जैमिनि","text_en":"Maharshi Jaimini"},{"key":"B","text_hi":"महर्षि गौतम","text_en":"Maharshi Gautama"},{"key":"C","text_hi":"महर्षि कणाद","text_en":"Maharshi Kanada"},{"key":"D","text_hi":"महर्षि कपिल","text_en":"Maharshi Kapila"}]$json$::jsonb, 'D',
    'ट्रिक याद करें: "सां-क"!', 'Recall the Kapila-Sankhya pair.',
    'सांख्यदर्शन के प्रवर्तक आचार्य **कपिल** हैं।', 'Maharshi Kapila founded Sankhya Darshana.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000009-0006-4000-8000-000000000009', 'bseb-10-sil-san', 'bseb-10-san-ch14', 'न्याय व योग MCQ', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2024',
    'न्यायदर्शन के प्रवर्तक कौन हैं?',
    'Who founded Nyaya philosophy (Nyaya Darshana)?',
    $json$[{"key":"A","text_hi":"कणाद","text_en":"Kanada"},{"key":"B","text_hi":"गौतम","text_en":"Gautama"},{"key":"C","text_hi":"पतञ्जलि","text_en":"Patanjali"},{"key":"D","text_hi":"बादरायण","text_en":"Badarayana"}]$json$::jsonb, 'B',
    'तर्क और न्याय के प्रसिद्ध महर्षि ("न्या-गौ")।', 'Also mentioned under Kalpa sutras.',
    'न्यायदर्शन के प्रवर्तक महर्षि **गौतम** हैं।', 'Maharshi Gautama founded Nyaya Darshana.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000009-0006-4000-8000-000000000010', 'bseb-10-sil-san', 'bseb-10-san-ch14', 'कृषिविज्ञान MCQ', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2021',
    'कृषिविज्ञान (कृषि शास्त्र) किसके द्वारा रचा गया है?',
    'Who composed the ancient treatise on Agricultural Science (Krishivijnana)?',
    $json$[{"key":"A","text_hi":"चरक द्वारा","text_en":"Charaka"},{"key":"B","text_hi":"सुश्रुत द्वारा","text_en":"Sushruta"},{"key":"C","text_hi":"यास्क द्वारा","text_en":"Yaska"},{"key":"D","text_hi":"पराशर द्वारा","text_en":"Parashara"}]$json$::jsonb, 'D',
    '"कृषिविज्ञानं च पराशरेण रचितम्"।', 'Recall "Parasharena rachitam".',
    'प्राचीन कृषिविज्ञान के रचयिता महर्षि **पराशर** हैं।', 'Maharshi Parashara authored Krishivijnana.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000009-0006-4000-8000-000000000011', 'bseb-10-sil-san', 'bseb-10-san-ch14', 'बृहत्संहिता MCQ', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2023',
    '"बृहत्संहिता" किस प्रसिद्ध आचार्य का विशाल ग्रन्थ है जिसमें नाना विषयों का समावेश है?',
    'Who authored the encyclopaedic work "Brihatsamhita"?',
    $json$[{"key":"A","text_hi":"वराहमिहिर","text_en":"Varahamihira"},{"key":"B","text_hi":"आर्यभट","text_en":"Aryabhata"},{"key":"C","text_hi":"पिङ्गल","text_en":"Pingala"},{"key":"D","text_hi":"बौधायन","text_en":"Baudhayana"}]$json$::jsonb, 'A',
    'वराहमिहिर रचित खगोल, वास्तु व नक्षत्र विज्ञान का विशाल ग्रन्थ।', 'Great classical astronomer who authored Brihatsamhita.',
    '**वराहमिहिर** ने "बृहत्संहिता" की रचना की थी।', 'Varahamihira authored Brihatsamhita.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000009-0006-4000-8000-000000000012', 'bseb-10-sil-san', 'bseb-10-san-ch14', 'वेदाङ्ग छन्द व निरुक्त MCQ', 'PRACTICE', 'MCQ', 'TOPPER', 'BSEB 2024',
    'निरुक्त का कार्य क्या है और उसके रचयिता कौन हैं?',
    'What is the function of Nirukta, and who wrote it?',
    $json$[{"key":"A","text_hi":"उच्चारण शिक्षा — पाणिनि","text_en":"Pronunciation — Panini"},{"key":"B","text_hi":"कर्मकाण्ड — गौतम","text_en":"Ritual — Gautama"},{"key":"C","text_hi":"वेदार्थ-बोध (वेदों के शब्दों का अर्थ) — यास्क","text_en":"Explaining Vedic word-meanings — Yaska"},{"key":"D","text_hi":"ज्योतिष — लगध","text_en":"Astronomy — Lagadha"}]$json$::jsonb, 'C',
    '"निरुक्तस्य कार्यं वेदार्थबोधः — तस्य रचयिता यास्कः"।', 'Match Vedartha-bodha with Yaska.',
    'निरुक्त का मुख्य कार्य **वेदार्थ-बोध** (वेदमन्त्रों के कठिन पदों की व्युत्पत्ति व अर्थ) है और इसके रचयिता **यास्क** हैं।', 'Nirukta clarifies Vedic word meanings and was authored by Yaska.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000009-0006-4000-8000-000000000013', 'bseb-10-sil-san', 'bseb-10-san-ch14', 'Exam Pool: नित्य वेद', 'EXAM_ONLY', 'MCQ', 'BOARD', 'BSEB 2022',
    'शास्त्रकाराः पाठ के अनुसार नित्य (शाश्वत) क्या हैं, जबकि अन्य शास्त्र ऋषि-कृतक हैं?',
    'What is declared eternal (Nitya) in Shastrakarah, unlike sage-authored treatises?',
    $json$[{"key":"A","text_hi":"वेदाः (वेद)","text_en":"The Vedas (Vedah)"},{"key":"B","text_hi":"काव्यग्रन्थाः","text_en":"Poetry collections"},{"key":"C","text_hi":"नाटकाः","text_en":"Dramas"},{"key":"D","text_hi":"आधुनिक यन्त्राणि","text_en":"Modern machines"}]$json$::jsonb, 'A',
    'शिक्षक का कथन: "वेदाः तावत् नित्याः सन्ति..."।', 'Vedas are Nitya (eternal); Shastras are Kritaka (authored).',
    'पाठ के अनुसार **वेद नित्य (वेदाः नित्याः)** हैं और ऋषियों द्वारा रचित शास्त्र कृतक हैं।', 'The Vedas are eternal (Nitya).',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000009-0006-4000-8000-000000000014', 'bseb-10-sil-san', 'bseb-10-san-ch14', 'Exam Pool: योग व वैशेषिक', 'EXAM_ONLY', 'MCQ', 'TOPPER', 'BSEB 2024',
    'वैशेषिकदर्शन और मीमांसादर्शन के प्रवर्तक क्रमशः कौन हैं?',
    'Who are the founders of Vaisheshika and Mimamsa Darshana respectively?',
    $json$[{"key":"A","text_hi":"कपिल और गौतम","text_en":"Kapila and Gautama"},{"key":"B","text_hi":"कणाद और जैमिनि","text_en":"Kanada and Jaimini"},{"key":"C","text_hi":"पतञ्जलि और यास्क","text_en":"Patanjali and Yaska"},{"key":"D","text_hi":"बादरायण और पाणिनि","text_en":"Badarayana and Panini"}]$json$::jsonb, 'B',
    'कण (परमाणु) → कणाद; मीमांसा → जैमिनि।', 'Vaisheshika -> Kanada; Mimamsa -> Jaimini.',
    'वैशेषिकदर्शन के प्रवर्तक **कणाद** और मीमांसादर्शन के प्रवर्तक **जैमिनि** हैं।', 'Kanada founded Vaisheshika and Jaimini founded Mimamsa.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000009-0006-4000-8000-000000000015', 'bseb-10-sil-san', 'bseb-10-san-ch14', 'लघु उत्तरीय (2 अंक)', 'PRACTICE', 'SHORT_2M', 'BOARD', 'BSEB 2024',
    'शास्त्र किसे कहते हैं? भारतीय षड्दर्शन व उनके प्रवर्तकों के नाम लिखें।',
    'Define Shastra and name the 6 Darshanas with their founding sages.',
    NULL, NULL,
    'कर्तव्य-अकर्तव्य बोध परिभाषा + सभी 6 दर्शन-ऋषि जोड़े लिखें।', 'Include definition + all 6 Darshana-Sage pairs.',
    NULL, NULL,
    'जो ज्ञान या अनुशासन मानव को **कर्तव्य (क्या करना चाहिए) और अकर्तव्य (क्या नहीं करना चाहिए)** का बोध कराता है, उसे **शास्त्र** कहते हैं।
**षड्दर्शन व उनके प्रवर्तक:** (1) **सांख्य** — कपिल, (2) **योग** — पतञ्जलि, (3) **न्याय** — गौतम, (4) **वैशेषिक** — कणाद, (5) **मीमांसा** — जैमिनि, (6) **वेदान्त** — बादरायण।', '**Shastra** is knowledge that instructs humanity on duty (*kartavya*) and restraint (*akartavya*).
**The 6 Darshanas & Founders:** (1) Sankhya — Kapila, (2) Yoga — Patanjali, (3) Nyaya — Gautama, (4) Vaisheshika — Kanada, (5) Mimamsa — Jaimini, (6) Vedanta — Badarayana.',
    $json$[{"cue_hi":"परिभाषा: कर्तव्य-अकर्तव्य की शिक्षा","cue_en":"Guides duty vs non-duty"},{"cue_hi":"6 दर्शन व 6 ऋषि नाम","cue_en":"All 6 Darshanas & Sages"}]$json$::jsonb,
    $json$[{"step_no":1,"marks":1,"criterion_hi":"शास्त्र की सटीक परिभाषा लिखने पर","criterion_en":"Accurate definition of Shastra"},{"step_no":2,"marks":1,"criterion_hi":"षड्दर्शन के सभी 6 नाम व आचार्यों के नाम लिखने पर","criterion_en":"Names all 6 Darshanas & founders"}]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000009-0006-4000-8000-000000000016', 'bseb-10-sil-san', 'bseb-10-san-ch14', 'दीर्घ / निबन्धात्मक (5 अंक)', 'PRACTICE', 'LONG_5M', 'TOPPER', 'BSEB 2023',
    '"शास्त्रकाराः" पाठ के आधार पर वेदाङ्ग, षड्दर्शन तथा प्राचीन भारतीय विज्ञान-शास्त्रों का सविस्तार परिचय दें।',
    'Provide a comprehensive overview of the Vedangas, Darshanas, and ancient Indian scientific treatises based on Shastrakarah.',
    NULL, NULL,
    'परिभाषा (नित्य-कृतक), 6 वेदाङ्ग + आचार्य, 6 दर्शन + ऋषि, और आयुर्वेद-खगोल-कृषि लिखें।', 'Organize neatly into Definition, 6 Vedangas, 6 Darshanas, and Scientific Sciences.',
    NULL, NULL,
    '**"शास्त्रकाराः"** पाठ में शिक्षक-छात्र संवाद द्वारा भारत की प्राचीन ज्ञान-विज्ञान परम्परा का वर्णन है:

1. **शास्त्र का अर्थ:** शास्त्र मानव को कर्तव्य-अकर्तव्य की शिक्षा देते हैं। वेद नित्य हैं, जबकि ऋषि-रचित शास्त्र कृतक हैं।
2. **छह वेदाङ्ग:** (1) शिक्षा (पाणिनि — उच्चारण), (2) कल्प (बौधायन, गौतम आदि — कर्मकाण्ड), (3) व्याकरण (पाणिनि *अष्टाध्यायी*), (4) निरुक्त (यास्क — वेदार्थ), (5) छन्द (पिङ्गल), (6) ज्योतिष (लगध)।
3. **षड्दर्शन (6 दर्शन):** सांख्य (कपिल), योग (पतञ्जलि), न्याय (गौतम), वैशेषिक (कणाद), मीमांसा (जैमिनि) एवं वेदान्त (बादरायण)।
4. **विज्ञान, चिकित्सा व कृषि:** आयुर्वेद में **चरकसंहिता** (चरक) व **सुश्रुतसंहिता** (सुश्रुत), खगोल-गणित में **आर्यभटीयम्** (आर्यभट) व **बृहत्संहिता** (वराहमिहिर) तथा कृषिविज्ञान में **महर्षि पराशर** के ग्रन्थ विश्वप्रसिद्ध हैं।', '**"Shastrakarah"** surveys India’s rich scientific and philosophical heritage:

1. **Definition:** Shastras teach right duty and restraint; Vedas are eternal (*nitya*) while Shastras are sage-authored (*kritaka*).
2. **Six Vedangas:** Shiksha (Panini), Kalpa (Baudhayana/Gautama), Vyakarana (Panini’s *Ashtadhyayi*), Nirukta (Yaska), Chhanda (Pingala), Jyotisha (Lagadha).
3. **Six Darshanas:** Sankhya (Kapila), Yoga (Patanjali), Nyaya (Gautama), Vaisheshika (Kanada), Mimamsa (Jaimini), Vedanta (Badarayana).
4. **Applied Sciences:** Ayurveda (*Charaka & Sushruta Samhitas*), Astronomy & Mathematics (*Aryabhatiyam* by Aryabhata, *Brihatsamhita* by Varahamihira), and Agriculture (*Parashara*).',
    $json$[{"cue_hi":"शास्त्र परिभाषा (नित्य वेद / कृतक शास्त्र)","cue_en":"Nitya vs Kritaka"},{"cue_hi":"6 वेदाङ्ग व प्रणेता","cue_en":"6 Vedangas & scholars"},{"cue_hi":"6 दर्शन व महर्षि","cue_en":"6 Darshanas & founders"},{"cue_hi":"चरक, सुश्रुत, आर्यभट, वराहमिहिर, पराशर","cue_en":"Ancient scientists"}]$json$::jsonb,
    $json$[{"step_no":1,"marks":1,"criterion_hi":"शास्त्र परिभाषा व नित्य-कृतक भेद","criterion_en":"Definition & Nitya/Kritaka distinction"},{"step_no":2,"marks":1.5,"criterion_hi":"सभी 6 वेदाङ्ग व प्रमुख आचार्य","criterion_en":"6 Vedangas & authors"},{"step_no":3,"marks":1.5,"criterion_hi":"षड्दर्शन व उनके छह महर्षि","criterion_en":"6 Darshanas & sages"},{"step_no":4,"marks":1,"criterion_hi":"आयुर्वेद, खगोल, गणित व कृषि विज्ञान का वर्णन","criterion_en":"Medicine, astronomy & agriculture"}]$json$::jsonb,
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
-- CHAPTER 15: BSEB-10-SAN-CH15 — Sanskrit Grammar Mastery: Sandhi, Samasa, Karaka, Upasarga & Pratyaya (25+ Marks)
-- #############################################################################

INSERT INTO public.chapter_notes (
  chapter_id, mindmap_json, sections_json, board_capsule_json, quality_checks_json, status, version
) VALUES (
  'bseb-10-san-ch15',
  $json${
  "title_hi": "30-सेकंड माइंडमैप: संस्कृत व्याकरण मास्टरी (25+ अंक)",
  "title_en": "30-Second Mindmap: High-Yield Sanskrit Vyakarana",
  "read_time_seconds": 30,
  "central_node": {
    "id": "san15-root",
    "label_hi": "संस्कृत व्याकरण (25+ अंक)",
    "label_en": "Sanskrit Vyakarana Mastery",
    "subtitle_hi": "संधि · समास · कारक-विभक्ति · उपसर्ग · प्रत्यय",
    "subtitle_en": "5 High-Yield Pillars for BSEB Section A"
  },
  "branches": [
    {
      "id": "san15-b1",
      "label_hi": "1. संधि (3 प्रमुख भेद)",
      "label_en": "1. Sandhi (3 Types)",
      "color": "#1E3A8A",
      "children": [
        {
          "id": "san15-b1a",
          "label_hi": "स्वर संधि: दीर्घ (अ+अ=आ), गुण (अ+इ=ए, उ=ओ), वृद्धि (अ+ए=ऐ, ओ=औ), यण् (इ->य्, उ->व्), अयादि (ने+अन=नयन)",
          "label_en": "Svara: Dirgha, Guna, Vriddhi, Yan, Ayadi"
        },
        {
          "id": "san15-b1b",
          "label_hi": "व्यंजन (जश्त्व क्->ग्, त्->द्: वागीशः, दिगम्बरः) व विसर्ग (नमः+ते=नमस्ते, निः+रोगः=नीरोगः)",
          "label_en": "Vyanjana (Jashtva: Vagishah) & Visarga (Namaste, Nirogah)"
        }
      ]
    },
    {
      "id": "san15-b2",
      "label_hi": "2. समास (प्रमुख भेद व पहचान)",
      "label_en": "2. Samasa (Compounds)",
      "color": "#059669",
      "children": [
        {
          "id": "san15-b2a",
          "label_hi": "अव्ययीभाव (उपगङ्गम्, यथाशक्ति), द्विगु (पञ्चवटी, त्रिभुवनम्), द्वन्द्व (रामलक्ष्मणौ, मातापितरौ)",
          "label_en": "Avyayibhava (Yathashakti), Dvigu (Numbers), Dvandva (Both)"
        },
        {
          "id": "san15-b2b",
          "label_hi": "तत्पुरुष (राजपुरुषः), कर्मधारय (नीलकमलम्), बहुव्रीहि (पीताम्बरः, दशाननः), नञ् (अधर्मः, अनाहूतः)",
          "label_en": "Tatpurusha, Karmadharaya, Bahuvrihi (3rd meaning), Nan (Negative)"
        }
      ]
    },
    {
      "id": "san15-b3",
      "label_hi": "3. कारक व उपपद विभक्ति सूत्र",
      "label_en": "3. Karaka & Upapada Sutras",
      "color": "#D97706",
      "children": [
        {
          "id": "san15-b3a",
          "label_hi": "सहार्थे तृतीया (रामेण सह), येनाङ्गविकारः तृतीया (पृष्ठेन कुब्जः), इत्थम्भूतलक्षणे (जटाभिः तापसः)",
          "label_en": "Tritiya: Saha, body-defect, distinguishing mark"
        },
        {
          "id": "san15-b3b",
          "label_hi": "रुच्यर्थानां चतुर्थी (मोदकं रोचते), नमः योगे चतुर्थी, भीत्रार्थानां पञ्चमी (व्याघ्रात् बिभेति), अभितः/परितः द्वितीया",
          "label_en": "Chaturthi: Ruch/Namah; Panchami: Fear; Dvitiya: Abhitah/Paritah"
        }
      ]
    },
    {
      "id": "san15-b4",
      "label_hi": "4. उपसर्ग (22) व प्रत्यय (कृत्-तद्धित-स्त्री)",
      "label_en": "4. 22 Upasargas & Key Pratyayas",
      "color": "#7C3AED",
      "children": [
        {
          "id": "san15-b4a",
          "label_hi": "प्र, परा, अप, सम्, अनु... कुल 22 उपसर्ग (आरम्भ में जुड़कर अर्थ बदलते हैं)",
          "label_en": "22 prefixes (Pra, Para, Apa, Sam, Anu...) before verbs/nouns"
        },
        {
          "id": "san15-b4b",
          "label_hi": "कृत्: क्त्वा (पठित्वा), ल्यप् (विहाय), तुमुन् (पठितुम्), क्त, शतृ | तद्धित: ठक्, त्व, तल् | स्त्री: टाप्, ङीप्",
          "label_en": "Krit (-tva, -ya, -tum), Taddhita (-ika, -tva, -ta), Stri (Tap, Ngip)"
        }
      ]
    }
  ]
}$json$::jsonb,
  $json$[
  {
    "id": "san15-sec1",
    "order": 1,
    "heading_hi": "1. संधि के अचूक सूत्र (स्वर, व्यंजन एवं विसर्ग संधि — 8 से 10 MCQ)",
    "heading_en": "1. Sandhi Mastery (Svara, Vyanjana & Visarga Rules)",
    "analogy_hi": "बिहार बोर्ड में संधि रटने से नहीं, **बीच के जोड़ (संधि-बिन्दु)** को पहचानने से हल होती है! जैसे: बीच में **\"आ / ई / ऊ\"** दिखे तो **दीर्घ संधि**, ऊपर **एक मात्रा (ए / ओ)** दिखे तो **गुण संधि**, **दो मात्राएँ (ऐ / औ)** दिखें तो **वृद्धि संधि**, **य् / व्** से पहले आधा अक्षर हो तो **यण् संधि**!",
    "analogy_en": "Spot the middle vowel/consonant pattern in 2 seconds: long vowel -> **Dirgha**, single e/o -> **Guna**, double ai/au -> **Vriddhi**, half consonant before y/v -> **Yan**!",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "BSEB कक्षा 10 संस्कृत संधि मास्टर तालिका (सूत्र व बोर्ड उदाहरण)",
      "title_en": "BSEB Class 10 Sandhi Master Reference Table",
      "headers_hi": [
        "संधि का नाम",
        "सूत्र व पहचान ट्रिक",
        "प्रमुख बोर्ड उदाहरण"
      ],
      "headers_en": [
        "Sandhi Type",
        "Rule & Quick Trick",
        "Top Board Examples"
      ],
      "rows": [
        {
          "cells_hi": [
            "दीर्घ स्वर संधि",
            "अकः सवर्णे दीर्घः (आ, ई, ऊ, ऋ)",
            "विद्या + आलयः = विद्यालयः · मुनि + इन्द्रः = मुनीन्द्रः · भानु + उदयः = भानूदयः"
          ],
          "cells_en": [
            "Dirgha",
            "Similar vowels lengthen",
            "Vidyalaya, Munindra, Bhanudaya"
          ]
        },
        {
          "cells_hi": [
            "गुण स्वर संधि",
            "आद्गुणः (अ/आ + इ=ए, उ=ओ, ऋ=अर्)",
            "देव + इन्द्रः = देवेन्द्रः · सूर्य + उदयः = सूर्योदयः · महा + ऋषिः = महर्षिः"
          ],
          "cells_en": [
            "Guna",
            "a + i->e, a + u->o, a + ri->ar",
            "Devendra, Suryodaya, Maharshi"
          ]
        },
        {
          "cells_hi": [
            "वृद्धि स्वर संधि",
            "वृद्धिरेचि (अ/आ + ए/ऐ=ऐ, ओ/औ=औ)",
            "तथा + एव = तथैव · एक + एकम् = एकैकम् · जल + ओघः = जलौघः"
          ],
          "cells_en": [
            "Vriddhi",
            "a + e->ai, a + o->au",
            "Tathaiva, Ekaikam, Jalaughah"
          ]
        },
        {
          "cells_hi": [
            "यण् व अयादि",
            "इ->य्, उ->व्, ऋ->र् | ए->अय्, ऐ->आय्, ओ->अव्",
            "इति + आदि = इत्यादि · प्रति + एकम् = प्रत्येकम् · ने + अनम् = नयनम् · पौ + अकः = पावकः"
          ],
          "cells_en": [
            "Yan & Ayadi",
            "i->y, u->v | e->ay, o->av",
            "Ityadi, Pratyekam, Nayanam, Pavakah"
          ]
        },
        {
          "cells_hi": [
            "व्यंजन (जश्त्व/श्चुत्व)",
            "प्रथम वर्ण (क,च,ट,त,प) -> तृतीय (ग,ज,ड,द,ब)",
            "वाक् + ईशः = वागीशः · जगत् + ईशः = जगदीशः · तत् + लीनः = तल्लीनः"
          ],
          "cells_en": [
            "Vyanjana",
            "1st -> 3rd consonant voicing",
            "Vagishah, Jagadishah, Tallinah"
          ]
        },
        {
          "cells_hi": [
            "विसर्ग संधि",
            "ः -> ओ, र्, स्/श्/ष्, या लोप (दीर्घ)",
            "मनः + रथः = मनोरथः · निः + धनः = निर्धनः · नमः + ते = नमस्ते · निः + रोगः = नीरोगः"
          ],
          "cells_en": [
            "Visarga",
            "ः -> o, r, s, or drop",
            "Manorathah, Nirdhanah, Namaste, Nirogah"
          ]
        }
      ]
    },
    "concept_md_hi": "### संधि के 3 सबसे प्रसिद्ध अपवाद / कठिन बोर्ड प्रश्न\n1. **पौ + अकः = पावकः**, जबकि **पो + अनः = पवनः** (*अयादि संधि*)!\n2. **निः + रोगः = नीरोगः** (विसर्ग का लोप होकर पूर्व का ह्रस्व \"नि\" दीर्घ \"नी\" हो जाता है!)\n3. **मनः + रथः = मनोरथः**, जबकि **दुः + जनः = दुर्जनः** (यहाँ **मनः** के \"अः\" के बाद र/ह् आदि हश् वर्ण से **ओ** होता है, जबकि अ/आ के अतिरिक्त स्वर से **र्** होता है)!",
    "concept_md_en": "### Top 3 Board Traps in Sandhi\n- *Pau + akah* = **Pavakah** (Ayadi) vs *Po + anah* = **Pavanah**.\n- *Nih + rogah* = **Nirogah** (Visarga drops, *i* lengthens to *i*!).\n- *Manah + rathah* = **Manorathah** vs *Duh + janah* = **Durjanah**.",
    "exam_tip_hi": "**इत्यादि** (इति + आदि — यण् संधि), **वागीशः** (वाक् + ईशः — व्यंजन), और **मनोरथः** (मनः + रथः — विसर्ग) लगभग हर वर्ष आते हैं!",
    "exam_tip_en": "Triple board hit: **Ityadi** (Yan), **Vagishah** (Jashtva), **Manorathah** (Visarga).",
    "glossary_terms": [
      {
        "term_hi": "जश्त्व संधि (वागीशः)",
        "term_en": "Jashtva Sandhi",
        "pronunciation_hi": "वाक् + ईशः",
        "definition_hi": "प्रथम वर्ण (क्, च्, ट्, त्, प्) का अपने ही वर्ग के तीसरे वर्ण (ग्, ज्, ड्, द्, ब्) में बदलना।",
        "definition_en": "Voicing of unvoiced stop (1st -> 3rd consonant of same varga)."
      },
      {
        "term_hi": "अयादि संधि (नयनम् / पावकः)",
        "term_en": "Ayadi Sandhi",
        "pronunciation_hi": "ने + अनम्",
        "definition_hi": "ए→अय्, ऐ→आय्, ओ→अव्, औ→आव् में परिवर्तन।",
        "definition_en": "Vowel-glide substitution: e->ay, ai->ay, o->av, au->av."
      }
    ],
    "quick_check": {
      "q_hi": "\"इत्यादि\" और \"वागीशः\" का संधि-विच्छेद व संधि-नाम बताइए।",
      "q_en": "Split and name the Sandhi in \"Ityadi\" and \"Vagishah\".",
      "answer_hi": "इत्यादि = **इति + आदि** (**यण्** स्वर संधि); वागीशः = **वाक् + ईशः** (**व्यंजन/जश्त्व** संधि)।",
      "answer_en": "Ityadi = **Iti + adi (Yan)**; Vagishah = **Vak + ishah (Jashtva consonant)**."
    }
  },
  {
    "id": "san15-sec2",
    "order": 2,
    "heading_hi": "2. सभी 7 समासों की अचूक पहचान एवं विग्रह (6 से 8 MCQ)",
    "heading_en": "2. All 7 Sanskrit Samasas (Compounds) with Exact Vigraha",
    "analogy_hi": "समास पहचानने का सबसे सरल सूत्र याद करें — पहला पद देखे बगैर कभी तुक्का न लगाएँ:\n- पहला पद **उपसर्ग/अव्यय** (उप, प्रति, यथा, अनु) = **अव्ययीभाव**\n- पहला पद **संख्या** (त्रि, पञ्च, चतुर्, सप्त) = **द्विगु**\n- पहला पद **अ / अन् (नकार)** = **नञ्**\n- दोनों पद **प्रधान (च से विग्रह)** = **द्वन्द्व**\n- **तीसरा ही विशेष अर्थ** (जैसे दशानन = रावण) = **बहुव्रीहि**!",
    "analogy_en": "Identify any Samasa in seconds using the 5 structural checks: Prefix/Indeclinable -> **Avyayibhava**, Number -> **Dvigu**, Negative a-/an- -> **Nan**, Both equal (`cha`) -> **Dvandva**, External 3rd meaning -> **Bahuvrihi**!",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "संस्कृत के सातों समास — पहचान, विग्रह एवं बोर्ड उदाहरण",
      "title_en": "All 7 Sanskrit Samasas for BSEB Matric",
      "headers_hi": [
        "समास का नाम",
        "प्रमुख पहचान लक्षण",
        "प्रसिद्ध बोर्ड उदाहरण व विग्रह"
      ],
      "headers_en": [
        "Samasa Name",
        "Key Marker",
        "Board Examples & Vigraha"
      ],
      "rows": [
        {
          "cells_hi": [
            "1. अव्ययीभाव समास",
            "प्रथम पद अव्यय/उपसर्ग (यथा, उप, प्रति, अनु); नपुंसकलिंग एकवचन",
            "यथाशक्ति (शक्तिम् अनतिक्रम्य) · उपगङ्गम् (गङ्गायाः समीपम्) · प्रतिदिनम्"
          ],
          "cells_en": [
            "Avyayibhava",
            "1st word indeclinable/prefix",
            "Yathashakti, Upagangam, Pratidinam"
          ]
        },
        {
          "cells_hi": [
            "2. तत्पुरुष समास",
            "द्वितीय पद प्रधान; विग्रह में विभक्ति-चिह्न (को, से, के लिए, का)",
            "राजपुरुषः (राज्ञः पुरुषः) · विद्याहीनः (विद्यया हीनः) · देवालयः (देवाय आलयः)"
          ],
          "cells_en": [
            "Tatpurusha",
            "2nd word dominant; case drops",
            "Rajapurushah, Vidyahinah, Devalayah"
          ]
        },
        {
          "cells_hi": [
            "3. कर्मधारय समास",
            "विशेषण-विशेष्य या उपमान-उपमेय संबंध (कैसा है?)",
            "नीलकमलम् (नीलं च तत् कमलम्) · महात्मा (महान् च असौ आत्मा) · घनश्यामः"
          ],
          "cells_en": [
            "Karmadharaya",
            "Adjective-Noun / Simile",
            "Nilakamalam, Mahatma, Ghanashyamah"
          ]
        },
        {
          "cells_hi": [
            "4. द्विगु समास",
            "प्रथम पद संख्यावाची (समूह अर्थ — समाहार)",
            "त्रिभुवनम् (त्रयाणां भुवनानां समाहारः) · पञ्चवटी · सप्तपदी · चतुर्वेदः"
          ],
          "cells_en": [
            "Dvigu",
            "1st word is a number (group)",
            "Tribhuvanam, Panchavati, Saptapadi"
          ]
        },
        {
          "cells_hi": [
            "5. द्वन्द्व समास",
            "दोनों पद प्रधान; विग्रह में \"च\" (और)",
            "रामलक्ष्मणौ (रामश्च लक्ष्मणश्च) · मातापितरौ · सुखदुःखम् · अहर्निशम्"
          ],
          "cells_en": [
            "Dvandva",
            "Both equal (joined by \"cha\")",
            "Ramalakshmanau, Matapitarau"
          ]
        },
        {
          "cells_hi": [
            "6. बहुव्रीहि समास",
            "दोनों पद छोड़कर तीसरा (अन्य) अर्थ प्रधान (यस्य सः)",
            "पीताम्बरः (पीतम् अम्बरं यस्य सः — विष्णुः) · दशाननः (रावणः) · वीणापाणिः (सरस्वती)"
          ],
          "cells_en": [
            "Bahuvrihi",
            "Points to a 3rd entity",
            "Pitambarah (Vishnu), Dashananah (Ravana)"
          ]
        },
        {
          "cells_hi": [
            "7. नञ् समास",
            "आरम्भ में अ / अन् (\"न\" — निषेध अर्थ में)",
            "अधर्मः (न धर्मः) · अनाहूतः (न आहूतः) · असत्यम् (न सत्यम्) · अनर्थः (न अर्थः)"
          ],
          "cells_en": [
            "Nan",
            "Starts with negative a-/an-",
            "Adharmah, Anahutah, Anarthah"
          ]
        }
      ]
    },
    "concept_md_hi": "### बहुव्रीहि बनाम कर्मधारय का सूक्ष्म अंतर (Topper Tip)\n- **पीताम्बरम्** (*पीतम् च तत् अम्बरम्* = पीला कपड़ा) → **कर्मधारय**, जबकि **पीताम्बरः** (*पीतम् अम्बरं यस्य सः* = पीले वस्त्र वाले श्रीकृष्ण/विष्णु) → **बहुव्रीहि**!\n- इसी तरह **दशाननः** में संख्या \"दश\" होने पर भी चूँकि यह **रावण** के लिए रूढ़ है, इसलिए यह द्विगु नहीं बल्कि **बहुव्रीहि समास** है!",
    "concept_md_en": "### Topper Distinction\n- **Dashananah** begins with number *10*, yet refers specifically to **Ravana** (*ten heads whose*) — making it **Bahuvrihi**, NOT Dvigu!\n- **Pitambaram** (yellow cloth) = Karmadharaya; **Pitambarah** (one clad in yellow, Vishnu) = Bahuvrihi.",
    "exam_tip_hi": "बार-बार आने वाले 4 बोर्ड शब्द: **यथाशक्ति** (अव्ययीभाव), **त्रिभुवनम् / पञ्चवटी** (द्विगु), **रामलक्ष्मणौ / मातापितरौ** (द्वन्द्व), **अधर्मः / अनाहूतः** (नञ्)!",
    "exam_tip_en": "Classic 4: *Yathashakti* (Avyayibhava), *Panchavati* (Dvigu), *Matapitarau* (Dvandva), *Anahutah* (Nan).",
    "glossary_terms": [
      {
        "term_hi": "समस्तपदम् / विग्रहः",
        "term_en": "Samastapadam / Vigrahah",
        "pronunciation_hi": "स-म-स्त-प-दम्",
        "definition_hi": "संधि-समास से बना संक्षिप्त शब्द (समस्तपद) और उसका विस्तृत रूप (विग्रह)।",
        "definition_en": "Compound word vs its expanded analytical phrase."
      },
      {
        "term_hi": "समाहारः (स-मा-हा-रः)",
        "term_en": "Samaharah",
        "pronunciation_hi": "समाहारः",
        "definition_hi": "समूह (द्विगु व समाहार द्वन्द्व समास में प्रयुक्त)।",
        "definition_en": "Aggregate / collection (used in Dvigu vigraha)."
      }
    ],
    "quick_check": {
      "q_hi": "\"उपगङ्गम्\", \"अनाहूतः\" और \"वीणापाणिः\" में क्रमशः कौन-कौन से समास हैं?",
      "q_en": "Identify the Samasas in \"Upagangam\", \"Anahutah\", and \"Vinapanih\".",
      "answer_hi": "उपगङ्गम् = **अव्ययीभाव** · अनाहूतः = **नञ्** · वीणापाणिः (सरस्वती) = **बहुव्रीहि**।",
      "answer_en": "Upagangam = **Avyayibhava** · Anahutah = **Nan** · Vinapanih = **Bahuvrihi**."
    }
  },
  {
    "id": "san15-sec3",
    "order": 3,
    "heading_hi": "3. प्रमुख कारक एवं उपपद विभक्ति सूत्र (8 से 10 पक्के बोर्ड प्रश्न)",
    "heading_en": "3. High-Yield Karaka & Upapada Vibhakti Sutras",
    "analogy_hi": "हिंदी में तो केवल कारक-चिह्न (ने, को, से, के लिए) देखकर विभक्ति लग जाती है, पर संस्कृत में कुछ खास **शब्दों (उपपदों)** के साथ निश्चित विभक्तियाँ लगती हैं! जैसे **\"नमः\"** देखते ही आँख बंद करके **चतुर्थी (गणेशाय नमः, शिवाय नमः)** और **\"सह\"** देखते ही **तृतीया (रामेण सह सीता)** लगाइए — यह पूरे 8–10 अंक मुफ्त दिलाते हैं!",
    "analogy_en": "In Sanskrit, certain special verbs and indeclinables override general rules (*Upapada Vibhakti*)! Spotting *Namah* locks **4th (Chaturthi)**, *Saha* locks **3rd (Tritiya)**, and *Bhi* (fear) locks **5th (Panchami)**!",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "बिहार बोर्ड के 8 सबसे महत्वपूर्ण कारक-विभक्ति सूत्र (100% गारंटीड)",
      "title_en": "8 Guaranteed BSEB Karaka & Upapada Vibhakti Sutras",
      "headers_hi": [
        "पाणिनीय सूत्र",
        "लगने वाली विभक्ति",
        "प्रसिद्ध बोर्ड उदाहरण"
      ],
      "headers_en": [
        "Sutra Name",
        "Required Case",
        "Board Exam Example"
      ],
      "rows": [
        {
          "cells_hi": [
            "अभितः, परितः, सर्वतः, उभयतः",
            "द्वितीया विभक्ति (2nd)",
            "ग्रामम् अभितः/परितः वृक्षाः सन्ति (गाँव के चारों ओर पेड़ हैं)।"
          ],
          "cells_en": [
            "Abhitah/Paritah",
            "Dvitiya (Accusative)",
            "Gramam paritah vrikshah santi."
          ]
        },
        {
          "cells_hi": [
            "सहार्थे तृतीया (सहयुक्तेऽप्रधाने)",
            "तृतीया विभक्ति (3rd)",
            "रामेण सह सीता वनं गच्छति (राम के साथ सीता जाती है)।"
          ],
          "cells_en": [
            "Saharthe Tritiya",
            "Tritiya (Instrumental)",
            "Ramena saha Sita gachchhati."
          ]
        },
        {
          "cells_hi": [
            "येनाङ्गविकारः (अंग में दोष)",
            "तृतीया विभक्ति (3rd)",
            "सः नेत्रेण काणः / पादेन खञ्जः / पृष्ठेन कुब्जः अस्ति।"
          ],
          "cells_en": [
            "Yenanga-vikarah",
            "Tritiya (Instrumental)",
            "Netrena kanah / Padena khanjah."
          ]
        },
        {
          "cells_hi": [
            "इत्थम्भूतलक्षणे (चिह्न/पहचान)",
            "तृतीया विभक्ति (3rd)",
            "सः जटाभिः तापसः प्रतीयते (जटाओं से तपस्वी लगता है)।"
          ],
          "cells_en": [
            "Itthambhuta-lakshane",
            "Tritiya (Instrumental)",
            "Jatabhih tapasah pratiyate."
          ]
        },
        {
          "cells_hi": [
            "रुच्यर्थानां प्रीयमाणः (अच्छा लगना)",
            "चतुर्थी विभक्ति (4th)",
            "बालकाय मोदकं रोचते (लड़के को लड्डू अच्छा लगता है)।"
          ],
          "cells_en": [
            "Ruchyartha",
            "Chaturthi (Dative)",
            "Balakaya modakam rochate."
          ]
        },
        {
          "cells_hi": [
            "नमः स्वस्ति स्वाहा अलं वषट्",
            "चतुर्थी विभक्ति (4th)",
            "श्रीगणेशाय नमः · गुरवे नमः · तस्मै नमः।"
          ],
          "cells_en": [
            "Namah/Svasti",
            "Chaturthi (Dative)",
            "Shri Ganeshaya namah / Gurave namah."
          ]
        },
        {
          "cells_hi": [
            "भीत्रार्थानां भयहेतुः (डरना/बचाना)",
            "पञ्चमी विभक्ति (5th)",
            "बालकः सिंहात् / चौरात् / सर्पात् बिभेति (डरता है)।"
          ],
          "cells_en": [
            "Bhitrarthanam",
            "Panchami (Ablative)",
            "Balakah simhat bibheti."
          ]
        },
        {
          "cells_hi": [
            "यतश्च निर्धारणम् (समूह में श्रेष्ठ)",
            "षष्ठी या सप्तमी (6th / 7th)",
            "कवीनां / कविषु कालिदासः श्रेष्ठः (कवियों में कालिदास श्रेष्ठ हैं)।"
          ],
          "cells_en": [
            "Nirdharana",
            "Shashthi or Saptami",
            "Kavishu / Kavinam Kalidasah shreshthah."
          ]
        }
      ]
    },
    "concept_md_hi": "### दो अन्य सुपर-हिट विभक्ति सूत्र\n- **दानाय चतुर्थी (*कर्मणा यमभिप्रैति स सम्प्रदानम्*):** जिसे कुछ दान दिया जाए उसमें चतुर्थी — जैसे **नृपः विप्राय गां ददाति** (राजा ब्राह्मण को गाय देता है) या **दरिद्रेभ्यः धनं देहि**!\n- **भुवः प्रभवः (उत्पत्ति स्थान):** जहाँ से कोई वस्तु या नदी निकले, उसमें पञ्चमी — जैसे **हिमालयात् गङ्गा प्रभवति** (हिमालय से गंगा निकलती है)!",
    "concept_md_en": "### Two Extra High-Frequency Formulas\n- **Dative of Charity (*Danarthe Chaturthi*):** *Vipraya gam dadati* (gives to the Brahmin).\n- **Ablative of Source (*Bhuvah Prabhavah*):** *Himalayat Ganga prabhavati* (Ganga originates from the Himalayas).",
    "exam_tip_hi": "देखते ही उत्तर मारें: **रुच् (रोचते) / नमः / दान** = **चतुर्थी**; **भी (बिभेति) / प्रभवति** = **पञ्चमी**; **सह / अङ्गविकार (काणः, खञ्जः)** = **तृतीया**!",
    "exam_tip_en": "Instant key: **Rochate/Namah/Danam -> 4th** | **Bibheti/Prabhavati -> 5th** | **Saha/Khanjah -> 3rd**!",
    "glossary_terms": [
      {
        "term_hi": "येनाङ्गविकारः",
        "term_en": "Yenanga-vikarah",
        "pronunciation_hi": "येनाङ्गविकारः",
        "definition_hi": "शरीर के जिस अंग में विकार (लँगड़ा, काना, कूबड़) हो, उसमें तृतीया विभक्ति लगती है।",
        "definition_en": "Sutra assigning Instrumental case to a defective body part."
      },
      {
        "term_hi": "निर्धारणम्",
        "term_en": "Nirdharanam",
        "pronunciation_hi": "निर्धारणम्",
        "definition_hi": "समूह में से एक को श्रेष्ठ बताना (षष्ठी वा सप्तमी विभक्ति)।",
        "definition_en": "Selecting one superior member from a group (Genitive/Locative)."
      }
    ],
    "quick_check": {
      "q_hi": "\"बालकाय मोदकं रोचते\" और \"सिंहात् बिभेति\" किन-किन सूत्रों के उदाहरण हैं?",
      "q_en": "Which grammatical Sutras explain \"Balakaya modakam rochate\" and \"Simhat bibheti\"?",
      "answer_hi": "मोदकं रोचते = **रुच्यर्थानां प्रीयमाणः (चतुर्थी)**; सिंहात् बिभेति = **भीत्रार्थानां भयहेतुः (पञ्चमी)**।",
      "answer_en": "Modakam rochate = **Ruchyarthanam priyamanah (4th)**; Simhat bibheti = **Bhitrarthanam bhayahetuh (5th)**."
    }
  },
  {
    "id": "san15-sec4",
    "order": 4,
    "heading_hi": "4. सभी 22 उपसर्ग और प्रमुख कृत्, तद्धित एवं स्त्री प्रत्यय (6 से 8 MCQ)",
    "heading_en": "4. All 22 Upasargas & Essential Krit, Taddhita, Stri Pratyayas",
    "analogy_hi": "उपसर्ग शब्द के **आगे** (जैसे रेलगाड़ी का इंजन) लगता है, और प्रत्यय शब्द या धातु के **पीछे** (जैसे डिब्बा)! संस्कृत में उपसर्ग निश्चित **22 (द्वाविंशतिः)** हैं, और मैट्रिक में सबसे ज़्यादा **क्त्वा, ल्यप्, तुमुन्, क्त, शतृ, अनीयर्, ठक्, त्व, तल्, टाप्, ङीप्** पूछे जाते हैं!",
    "analogy_en": "**Upasargas** (strictly **22** in Sanskrit) attach at the **front** like a train engine; **Pratyayas** attach at the **end** like coaches!",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "BSEB कक्षा 10 प्रमुख प्रत्यय मास्टर सारणी (अवशेष व उदाहरण सहित)",
      "title_en": "Master Pratyaya Reference Table for BSEB Matric",
      "headers_hi": [
        "प्रत्यय वर्ग व नाम",
        "अंत में क्या शेष बचता है?",
        "बोर्ड परीक्षा के प्रमुख उदाहरण"
      ],
      "headers_en": [
        "Suffix & Category",
        "Ending Marker",
        "Key Board Examples"
      ],
      "rows": [
        {
          "cells_hi": [
            "क्त्वा (कृत् — \"कर\" अर्थ)",
            "-त्वा (इट् आगम पर -इत्वा)",
            "पठ्+क्त्वा = पठित्वा · गम्+क्त्वा = गत्वा · भू+क्त्वा = भूत्वा · दृश्+क्त्वा = दृष्ट्वा"
          ],
          "cells_en": [
            "Ktva (\"having done\")",
            "-tva / -itva",
            "Pathitva, Gatva, Bhutva, Drishtva"
          ]
        },
        {
          "cells_hi": [
            "ल्यप् (उपसर्ग + धातु + ल्यप्)",
            "-य (आगे उपसर्ग अनिवार्य)",
            "वि+हा+ल्यप् = विहाय · प्र+नम्+ल्यप् = प्रणम्य · आ+गम्+ल्यप् = आगत्य"
          ],
          "cells_en": [
            "Lyap (Prefix + Root)",
            "-ya (prefix required)",
            "Vihaya, Pranamya, Agatya"
          ]
        },
        {
          "cells_hi": [
            "तुमुन् (कृत् — \"के लिए\")",
            "-तुम् / -इतुम्",
            "पठ्+तुमुन् = पठितुम् · गम्+तुमुन् = गन्तुम् · दा+तुमुन् = दातुम्"
          ],
          "cells_en": [
            "Tumun (\"in order to\")",
            "-tum / -itum",
            "Pathitum, Gantum, Datum"
          ]
        },
        {
          "cells_hi": [
            "क्त / क्तवतु (भूतकाल)",
            "-तः,-ता,-तम् / -वान्,-वती",
            "गम्+क्त = गतः · कृ+क्त = कृतः · पठ्+क्तवतु = पठितवान्"
          ],
          "cells_en": [
            "Kta / Ktavatu (Past)",
            "-tah / -van",
            "Gatah, Kritah, Pathitavan"
          ]
        },
        {
          "cells_hi": [
            "तव्यत् / अनीयर् (योग्य/चाहिए)",
            "-तव्यम् / -अनीयम्",
            "पठ्+तव्यत् = पठितव्यम् · कृ+अनीयर् = करणीयम् · पूज्+अनीयर् = पूजनीयम्"
          ],
          "cells_en": [
            "Tavyat / Aniyar",
            "-tavyam / -aniyam",
            "Pathitavyam, Karaniyam, Pujaniyam"
          ]
        },
        {
          "cells_hi": [
            "तद्धित: ठक् / मतुप् / त्व / तल्",
            "-इकः / -वान्,-मान् / -त्वम् / -ता",
            "धर्म+ठक् = धार्मिकः · धन+मतुप् = धनवान् · मनुष्य+त्व = मनुष्यत्वम् · सुन्दर+तल् = सुन्दरता"
          ],
          "cells_en": [
            "Taddhita (Noun->Adj/Abs)",
            "-ikah / -van / -tvam / -ta",
            "Dharmikah, Dhanavan, Manushyatvam, Sundarata"
          ]
        },
        {
          "cells_hi": [
            "स्त्री प्रत्यय: टाप् / ङीप्",
            "-आ (टाप्) / -ई (ङीप्)",
            "बाल+टाप् = बाला · अज+टाप् = अजा · राजन्+ङीप् = रागी · कुमारी / नदी / देवीं (ङीप्)"
          ],
          "cells_en": [
            "Stri (Feminine)",
            "-a (Tap) / -i (Ngip)",
            "Bala, Aja, Rajni, Kumari, Nadi"
          ]
        }
      ]
    },
    "concept_md_hi": "### 22 संस्कृत उपसर्ग (100% कंठस्थ करें)\n**प्र, परा, अप, सम्, अनु, अव, निस्, निर्, दुस्, दुर्, वि, आङ् (आ), नि, अधि, अपि, अति, सु, उत् (उद्), अभि, प्रति, परि, उप।**\n- *उदाहरण:* **प्रभवति** में उपसर्ग = **प्र**; **उपकारः** में उपसर्ग = **उप**; **अधिकारः** में = **अधि**; **दुष्करम्/निर्धनः** में = **दुस्/निर्**; **पराजयः** में = **परा**; **संस्कारः** में = **सम्**!",
    "concept_md_en": "### All 22 Sanskrit Upasargas\n*Pra, Para, Apa, Sam, Anu, Ava, Nis, Nir, Dus, Dur, Vi, Ang (A), Ni, Adhi, Api, Ati, Su, Ut, Abhi, Prati, Pari, Upa.* Recognising them at word-starts gives instant 2–3 MCQ marks!",
    "exam_tip_hi": "दो सबसे प्रिय प्रत्यय प्रश्न: **(1) \"पठितुम्\"** में प्रत्यय = **तुमुन्**; **(2) \"गत्वा\"** में = **क्त्वा**; **(3) \"सुन्दरता / लघुता\"** में (-ता अंत) = **तल् प्रत्यय**; **(4) \"धार्मिकः / सामाजिकः\"** (-इकः अंत) = **ठक् प्रत्यय**!",
    "exam_tip_en": "Fast markers: **-tum -> Tumun** · **-tva -> Ktva** · **-ta (noun) -> Tal** · **-ika -> Thak** · **-a (fem) -> Tap**!",
    "glossary_terms": [
      {
        "term_hi": "कृत् व तद्धित प्रत्यय",
        "term_en": "Krit vs Taddhita",
        "pronunciation_hi": "कृत् / तद्धित",
        "definition_hi": "धातु (क्रिया) से जुड़ने वाले कृत् प्रत्यय; संज्ञा/सर्वनाम से जुड़ने वाले तद्धित प्रत्यय।",
        "definition_en": "Krit attaches to verb roots; Taddhita attaches to nouns/adjectives."
      },
      {
        "term_hi": "तल् प्रत्यय (अवशेष: -ता)",
        "term_en": "Tal Pratyaya",
        "pronunciation_hi": "तल् (-ता)",
        "definition_hi": "भाववाचक संज्ञा बनाने पर शब्द के अंत में \"-ता\" जुड़ता है और स्त्रीलिंग होता है (मित्रता, सुन्दरता)।",
        "definition_en": "Abstract noun suffix yielding \"-ta\" (feminine)."
      }
    ],
    "quick_check": {
      "q_hi": "संस्कृत में कुल कितने उपसर्ग हैं? \"संस्कारः\" व \"धार्मिकः\" में क्रमशः उपसर्ग व प्रत्यय बताइए।",
      "q_en": "How many Upasargas are in Sanskrit? Name the prefix in \"Samskarah\" and suffix in \"Dharmikah\".",
      "answer_hi": "कुल **22** उपसर्ग हैं; **संस्कारः** में उपसर्ग = **सम्**, तथा **धार्मिकः** (*धर्म + ठक्*) में प्रत्यय = **ठक्**।",
      "answer_en": "**22** Upasargas; *Samskarah* has prefix **Sam**, and *Dharmikah* has suffix **Thak**."
    }
  }
]$json$::jsonb,
  $json${
  "important_formulas": [],
  "key_dates_or_facts": [
    {
      "tag": "संधि ट्रिक",
      "fact_hi": "दीर्घ (आ,ई,ऊ) · गुण (ए,ओ,अर्) · वृद्धि (ऐ,औ) · यण् (य्,व्,र्) · अयादि (पवन/पावक) · जश्त्व (वागीशः)।",
      "fact_en": "Check vowel lengthening, guṇa, vriddhi, semivowel or voicing."
    },
    {
      "tag": "समास पहचान",
      "fact_hi": "अव्ययीभाव (उपसर्ग/अव्यय), द्विगु (संख्या), द्वन्द्व (च/दोनों), बहुव्रीहि (तीसरा अर्थ), नञ् (न अर्थ)।",
      "fact_en": "Prefix=Avyayibhava, Number=Dvigu, Both=Dvandva, 3rd=Bahuvrihi, Neg=Nan."
    },
    {
      "tag": "विभक्ति सूत्र",
      "fact_hi": "अभितः/परितः (2nd), सह/येनाङ्गविकारः (3rd), नमः/रुच्/दान (4th), भी/प्रभव (5th), निर्धारण (6th/7th)।",
      "fact_en": "Paritah(2), Saha/Anga(3), Namah/Ruch(4), Fear/Source(5), Nirdharana(6/7)."
    },
    {
      "tag": "प्रत्यय पहचान",
      "fact_hi": "-त्वा=क्त्वा · उपसर्ग+-य=ल्यप् · -तुम्=तुमुन् · -अनीयम्=अनीयर् · -इकः=ठक् · -ता=तल् · -आ=टाप् · -ई=ङीप्।",
      "fact_en": "-tva=Ktva, -ya=Lyap, -tum=Tumun, -ika=Thak, -ta=Tal, -a=Tap, -i=Ngip."
    }
  ],
  "common_bseb_mistakes": [
    {
      "mistake_hi": "\"दशाननः\" में दस गिनकर द्विगु समास लगा देना।",
      "mistake_en": "Labeling Dashananah as Dvigu because of \"ten\".",
      "fix_hi": "जहाँ संख्या मिलकर **किसी विशेष व्यक्ति (रावण = दशाननः, विष्णु = चतुर्भुजः)** का नाम बने, वहाँ **बहुव्रीहि समास** होता है!",
      "fix_en": "When a numeral compound names a specific third deity/person (Ravana), it is **Bahuvrihi**, NOT Dvigu!"
    },
    {
      "mistake_hi": "\"गत्वा\" में ल्यप् या \"विहाय\" में क्त्वा लिख देना।",
      "mistake_en": "Confusing Ktva and Lyap.",
      "fix_hi": "आगे **उपसर्ग न हो (-त्वा)** तो **क्त्वा** (*गत्वा*); आगे **उपसर्ग हो (-य)** तो **ल्यप्** (*विहाय, आदाय, प्रणम्य*)!",
      "fix_en": "No prefix + -tva = **Ktva**; Prefix + -ya = **Lyap**!"
    }
  ],
  "high_yield_pyq_topics": [
    {
      "topic_hi": "संधि व समास विच्छेद-पहचान (15+ Objective MCQs)",
      "topic_en": "Sandhi & Samasa Identification",
      "years": [
        "2021",
        "2023",
        "2024"
      ],
      "expected_marks": 15
    },
    {
      "topic_hi": "उपपद विभक्ति सूत्र (नमः, सह, रुच्, भी) एवं प्रत्यय (ठक्, तल्, तुमुन्)",
      "topic_en": "Vibhakti Sutras & Pratyaya Suffixes",
      "years": [
        "2020",
        "2022",
        "2024"
      ],
      "expected_marks": 10
    }
  ]
}$json$::jsonb,
  $json${"hindi_reviewed":true,"english_reviewed":true,"visuals_count":4,"analogy_count":4,"bseb_pyq_mapped":true,"syllabus_year":"2026-27"}$json$::jsonb,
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
  'bseb-10-san-ch15',
  3,
  'छात्र संधि, समास, कारक-विभक्ति सूत्र, 22 उपसर्ग तथा कृत्-तद्धित-स्त्री प्रत्ययों को नियमपूर्वक पहचानकर 25+ बोर्ड अंक अर्जित कर सकेंगे।',
  'Students will apply Sandhi, Samasa, Karaka Sutras, 22 Upasargas, and Pratyayas systematically to solve 25+ board MCQs.',
  $json$[
  {
    "period_no": 1,
    "duration_mins": 40,
    "phase_hi": "स्वर-व्यंजन-विसर्ग संधि एवं सातों समासों का पहचान-वृक्ष",
    "phase_en": "Period 1: Sandhi Pattern Matrix & 7-Samasa Visual Tree",
    "teacher_action_hi": "बोर्ड पर स्वर संधि के 5 मात्रा-चिह्न (आ, ए/ओ, ऐ/औ, य्/व्, अय्/आव्) समझाएँ। जश्त्व (वागीशः) और विसर्ग (मनोरथः, नीरोगः) हल कराएँ। फिर समास पहचान के 5 नियम देकर पीताम्बरम् बनाम पीताम्बरः का भेद दिखाएँ।",
    "teacher_action_en": "Teach vowel-marker shortcuts for all 5 Svara Sandhis, Jashtva/Visarga classics, and the 5-step Samasa identification tree.",
    "student_check_hi": "बोर्ड पर दो शब्द दें: \"दशाननः\" (बहुव्रीहि) और \"पञ्चवटी\" (द्विगु) — कारण पूछें।",
    "student_check_en": "Contrast Dashananah (Bahuvrihi) vs Panchavati (Dvigu) with students."
  },
  {
    "period_no": 2,
    "duration_mins": 40,
    "phase_hi": "8 अचूक कारक-विभक्ति सूत्र एवं 22 उपसर्ग अभ्यास",
    "phase_en": "Period 2: 8 Paninian Vibhakti Sutras & 22 Upasargas",
    "teacher_action_hi": "प्रत्येक छात्र को 8 उपपद शब्द (अभितः, सह, काणः, रोचते, नमः, बिभेति, प्रभवति, श्रेष्ठः) लिखवाकर उनकी विभक्ति याद नहीं बल्कि प्रयोग से सिद्ध कराएँ। 22 उपसर्ग लय से पढ़वाएँ।",
    "teacher_action_en": "Drill the 8 high-yield trigger words for Upapada Vibhakti using live sentences and recite all 22 Upasargas.",
    "student_check_hi": "बोलें: \"गङ्गा ____ प्रभवति (हिमालय)\" व \"शिष्यः ____ नमः (गुरु)\" — छात्र विभक्ति भरें।",
    "student_check_en": "Cold-call fill-in: Himalayat (5th) & Gurave (4th)."
  },
  {
    "period_no": 3,
    "duration_mins": 40,
    "phase_hi": "कृत्-तद्धित-स्त्री प्रत्यय एवं 25-प्रश्न बोर्ड मॉक क्विज़",
    "phase_en": "Period 3: Krit/Taddhita/Stri Pratyayas & 25-MCQ Rapid Drill",
    "teacher_action_hi": "क्त्वा vs ल्यप् का उपसर्ग अंतर, ठक् (-इकः), तल् (-ता), त्व (-त्वम्), टाप् (-आ), ङीप् (-ई) बोर्ड तालिका से अभ्यास कराकर 15 PYQ मौखिक हल कराएँ।",
    "teacher_action_en": "Contrast Ktva vs Lyap, drill Taddhita & Stri endings, and run a 15-question PYQ rapid quiz.",
    "student_check_hi": "पाँच शब्द दें: पठित्वा, आदाय, धार्मिकः, मनुष्यत्वम्, अजा — प्रत्येक का प्रत्यय जाँचें।",
    "student_check_en": "Verify suffixes for Pathitva, Adaya, Dharmikah, Manushyatvam, and Aja."
  }
]$json$::jsonb,
  $json$[
  {
    "heading_hi": "ब्लैकबोर्ड 25-अंक व्याकरण ब्रह्मास्त्र",
    "heading_en": "Blackboard 25-Mark Grammar Master Key",
    "points_hi": [
      "संधि: दीर्घ (आ/ई/ऊ), गुण (ए/ओ), वृद्धि (ऐ/औ), यण् (य्/व्), अयादि (नयन/पावक), जश्त्व (वागीशः), विसर्ग (नीरोगः/मनोरथः)",
      "समास: अव्ययीभाव (उपसर्ग/यथा), द्विगु (संख्या समूह), द्वन्द्व (दोनों/च), बहुव्रीहि (तीसरा अर्थ), नञ् (न)",
      "विभक्ति: अभितः/परितः (2) | सह/काणः/खञ्जः (3) | नमः/रोचते/दा (4) | भी/प्रभवति (5) | श्रेष्ठः (6/7)",
      "प्रत्यय: -त्वा (क्त्वा), उपसर्ग+-य (ल्यप्), -तुम् (तुमुन्), -इकः (ठक्), -ता (तल्), -आ (टाप्), -ई (ङीप्)"
    ],
    "points_en": [
      "Sandhi vowel/consonant markers & key Visarga cases",
      "Samasa identifiers: Avyayibhava, Dvigu, Dvandva, Bahuvrihi, Nan",
      "Vibhakti triggers: Paritah(2), Saha/Anga(3), Namah/Ruch(4), Bhaya(5)",
      "Pratyaya endings: -tva, -ya, -tum, -ika, -ta, -a, -i"
    ]
  }
]$json$::jsonb,
  $json$[
  {
    "title_hi": "प्रत्यय व विभक्ति फ्लैश-कार्ड रेस (5-मिनट टीम गेम)",
    "title_en": "Pratyaya & Vibhakti Flash-Card Relay",
    "materials_hi": "बोर्ड पर लिखे 10 व्याकरण शब्द व 5 विभक्ति वाक्य",
    "materials_en": "Chalkboard prompts",
    "steps_hi": "कक्षा को दो टीमों में बाँटकर हर शब्द का उपसर्ग/प्रत्यय/समास पूछें; 5 सेकंड में उत्तर देने पर 1 अंक!",
    "steps_en": "Divide class into 2 teams; each team gets 5 seconds to identify the Samasa, Sandhi, or Pratyaya."
  }
]$json$::jsonb,
  $json$[
  {
    "level": "FOUNDATION",
    "task_hi": "सभी 22 उपसर्ग और प्रत्येक समास के 2-2 उदाहरण विग्रह सहित लिखें।",
    "task_en": "Write all 22 Upasargas and 2 Vigraha examples per Samasa."
  },
  {
    "level": "BOARD",
    "task_hi": "8 कारक सूत्रों के 1-1 शुद्ध संस्कृत वाक्य और 10 संधि-विच्छेद कॉपी में हल करें।",
    "task_en": "Write 1 example sentence for each of the 8 Karaka Sutras + 10 Sandhis."
  },
  {
    "level": "CHALLENGE",
    "task_hi": "पाठ 1 से 14 के श्लोकों में से 10 कठिन शब्द छाँटकर उनका संधि-समास-प्रत्यय विश्लेषण करें।",
    "task_en": "Extract 10 complex words from Ch 1–14 and analyze their Sandhi/Samasa/Pratyaya."
  }
]$json$::jsonb,
  $json$[
  {
    "misconception_hi": "छात्र \"रामेण सह\" में \"सह\" को तृतीया के बजाय द्वितीया या षष्ठी (\"राम के साथ\") समझकर \"रामस्य सह\" लिख देते हैं।",
    "misconception_en": "Students translate \"with Rama\" literally using Genitive *Ramasya saha*.",
    "correction_hi": "यह सबसे बड़ा बोर्ड दोष है! सिखाएँ कि हिंदी \"के साथ\" होने पर भी संस्कृत में **सह के योग में सदैव तृतीया** (*रामेण सह*) लगती है।",
    "correction_en": "Correct firmly: Hindi \"के साथ\" always takes **3rd case (Tritiya)** in Sanskrit (*Ramena saha*)."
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
    '10000009-0007-4000-8000-000000000001', 'bseb-10-sil-san', 'bseb-10-san-ch15', 'कारक-विभक्ति सूत्र', 'PRACTICE', 'FLASHCARD', 'FOUNDATION', 'BSEB 2023',
    'सह, नमः, रोचते, बिभेति और काणः शब्दों के साथ कौन-सी विभक्ति लगती है?',
    'Which Vibhaktis are triggered by Saha, Namah, Rochate, Bibheti, and Kanah?',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "FLASHCARD",
  "front_hi": "इन 5 बोर्ड शब्दों की अनिवार्य विभक्ति बताइए: सह · नमः · रोचते · बिभेति · काणः/खञ्जः।",
  "front_en": "State the required Vibhakti for: Saha, Namah, Rochate, Bibheti, Kanah.",
  "back_hi": "सह = तृतीया (रामेण सह) · नमः = चतुर्थी (गुरवे नमः) · रोचते = चतुर्थी (बालकाय) · बिभेति = पञ्चमी (सिंहात्) · काणः/खञ्जः = तृतीया (येनाङ्गविकारः)।",
  "back_en": "Saha = 3rd · Namah = 4th · Rochate = 4th · Bibheti = 5th · Kanah/Khanjah = 3rd.",
  "pronunciation_hi": "तृ-ती-या · च-तु-र्थी · प-ञ्च-मी",
  "mnemonic_hi": "सह-अंग = 3 | नमः-रुच् = 4 | भय = 5 | परितः = 2!",
  "mnemonic_en": "Code: Paritah(2), Saha/Defect(3), Namah/Ruch(4), Fear(5)!"
}$json$::jsonb,
    true
  ),
  (
    '10000009-0007-4000-8000-000000000002', 'bseb-10-sil-san', 'bseb-10-san-ch15', 'प्रत्यय पहचान सूत्र', 'PRACTICE', 'FLASHCARD', 'FOUNDATION', NULL,
    'ठक्, तल्, क्त्वा, ल्यप् और टाप् प्रत्ययों की अंतिम पहचान क्या है?',
    'What are the ending markers of Thak, Tal, Ktva, Lyap, and Tap Pratyayas?',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "FLASHCARD",
  "front_hi": "ठक् · तल् · क्त्वा · ल्यप् · टाप् — प्रत्यय पहचान और एक-एक उदाहरण बताइए।",
  "front_en": "Give ending markers and examples of Thak, Tal, Ktva, Lyap, and Tap.",
  "back_hi": "ठक् = -इकः (धार्मिकः) · तल् = -ता (सुन्दरता) · क्त्वा = -त्वा (पठित्वा) · ल्यप् = उपसर्ग+-य (विहाय) · टाप् = -आ (अजा/बाला)।",
  "back_en": "Thak = -ikah (Dharmikah) · Tal = -ta (Sundarata) · Ktva = -tva (Pathitva) · Lyap = prefix+-ya (Vihaya) · Tap = -a (Bala).",
  "pronunciation_hi": "ठ-क् (-इ-कः) · त-ल् (-ता) · क्त्वा (-त्वा) · ल्य-प् (-य) · टा-प् (-आ)",
  "mnemonic_hi": "-ता आए तो तल्, -इक आए तो ठक्, उपसर्ग+-य आए तो ल्यप्!",
  "mnemonic_en": "Suffix shortcuts: -ta -> Tal | -ika -> Thak | Prefix+-ya -> Lyap!"
}$json$::jsonb,
    true
  ),
  (
    '10000009-0007-4000-8000-000000000003', 'bseb-10-sil-san', 'bseb-10-san-ch15', 'व्याकरण सूत्र मिलान', 'PRACTICE', 'MATCH_PAIRS', 'FOUNDATION', 'BSEB 2024',
    'प्रमुख व्याकरण उदाहरणों को उनके सही नियम से सुमेलित करें:',
    'Match each classic grammar item with its exact Sutra/Rule:',
    NULL, NULL,
    'संधि, समास, विभक्ति और प्रत्यय के चार पक्के नियम जोड़ें।', 'Connect Sandhi, Samasa, Vibhakti, and Pratyaya accurately.',
    'वागीशः = व्यंजन संधि, दशाननः = बहुव्रीहि, मोदकं रोचते = चतुर्थी, पठितुम् = तुमुन्।', 'All 4 represent peak BSEB Class 10 grammar rules.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "MATCH_PAIRS",
  "instruction_hi": "सही व्याकरण नियम चुनें",
  "instruction_en": "Match examples to grammar rules",
  "pairs": [
    {
      "id": "s15-m1",
      "left_hi": "वाक् + ईशः = वागीशः",
      "left_en": "Vak + ishah = Vagishah",
      "right_hi": "जश्त्व व्यंजन संधि (क् → ग्)",
      "right_en": "Jashtva Consonant Sandhi"
    },
    {
      "id": "s15-m2",
      "left_hi": "दशाननः (दश आननानि यस्य सः)",
      "left_en": "Dashananah (Ravana)",
      "right_hi": "बहुव्रीहि समास (अन्य पद प्रधान)",
      "right_en": "Bahuvrihi Samasa"
    },
    {
      "id": "s15-m3",
      "left_hi": "गणेशाय नमः / बालकाय रोचते",
      "left_en": "Ganeshaya namah",
      "right_hi": "चतुर्थी विभक्ति (नमः व रुच्यर्थ)",
      "right_en": "Chaturthi Vibhakti"
    },
    {
      "id": "s15-m4",
      "left_hi": "पठ् + तुमुन् = पठितुम्",
      "left_en": "Path + tumun = Pathitum",
      "right_hi": "तुमुन् कृत् प्रत्यय (पढ़ने के लिए)",
      "right_en": "Tumun Pratyaya (\"to read\")"
    }
  ]
}$json$::jsonb,
    true
  ),
  (
    '10000009-0007-4000-8000-000000000004', 'bseb-10-sil-san', 'bseb-10-san-ch15', 'उपपद विभक्ति वाक्य 1', 'PRACTICE', 'SENTENCE_BUILDER', 'FOUNDATION', 'BSEB 2023',
    'शुद्ध कारक-वाक्य बनाएँ: "राम के साथ सीता वन जाती है।"',
    'Build the textbook Saharthe-Tritiya sentence: "Sita goes to the forest with Rama."',
    NULL, NULL,
    '"सह" के योग में "रामेण" (तृतीया विभक्ति) का प्रयोग करें!', 'Use Tritiya "रामेण" with "सह" followed by "सीता वनं गच्छति".',
    'सहयुक्तेऽप्रधाने सूत्र से "रामेण सह सीता वनं गच्छति" शुद्ध है।', 'Correct Sutra application: "रामेण सह सीता वनं गच्छति".',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SENTENCE_BUILDER",
  "prompt_hi": "राम के साथ सीता वन जाती हैं। (सहार्थे तृतीया सूत्र)",
  "prompt_en": "Assemble this Saharthe Tritiya example sentence",
  "grammar_formula": "तृतीया (रामेण) + अव्यय (सह) + कर्ता (सीता) + कर्म (वनम्) + क्रिया (गच्छति)",
  "tokens": [
    "रामेण",
    "सह",
    "सीता",
    "वनं",
    "गच्छति"
  ],
  "distractors": [
    "रामस्य",
    "गच्छन्ति"
  ],
  "correct_sentence": "रामेण सह सीता वनं गच्छति",
  "pronunciation_hi": "रा-मे-ण स-ह सी-ता व-नं ग-च्छ-ति"
}$json$::jsonb,
    true
  ),
  (
    '10000009-0007-4000-8000-000000000005', 'bseb-10-sil-san', 'bseb-10-san-ch15', 'उपपद विभक्ति वाक्य 2', 'PRACTICE', 'SENTENCE_BUILDER', 'BOARD', NULL,
    'शुद्ध संस्कृत वाक्य सजाएँ: "हिमालय से गंगा निकलती है।" (भुवः प्रभवः सूत्र)',
    'Build the Ablative-of-Source sentence: "The Ganga originates from the Himalayas."',
    NULL, NULL,
    'उत्पत्ति स्थान "हिमालयात्" (पञ्चमी विभक्ति) से वाक्य शुरू करें।', 'Order: "हिमालयात् गङ्गा प्रभवति".',
    'भुवः प्रभवः सूत्र से उत्पत्ति स्थान में पञ्चमी विभक्ति लगती है: "हिमालयात् गङ्गा प्रभवति"।', 'Bhuvah Prabhavah assigns Panchami: "हिमालयात् गङ्गा प्रभवति".',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SENTENCE_BUILDER",
  "prompt_hi": "हिमालय से गंगा निकलती है। (भुवः प्रभवः — पञ्चमी विभक्ति)",
  "prompt_en": "Build the Ganga-origin sentence using Panchami Vibhakti",
  "grammar_formula": "पञ्चमी अपादान (हिमालयात्) + कर्ता (गङ्गा) + क्रिया (प्र + भवति)",
  "tokens": [
    "हिमालयात्",
    "गङ्गा",
    "प्रभवति"
  ],
  "distractors": [
    "हिमालये",
    "गच्छन्ति"
  ],
  "correct_sentence": "हिमालयात् गङ्गा प्रभवति",
  "pronunciation_hi": "हि-मा-ल-या-त् ग-ङ्गा प्र-भ-व-ति"
}$json$::jsonb,
    true
  ),
  (
    '10000009-0007-4000-8000-000000000006', 'bseb-10-sil-san', 'bseb-10-san-ch15', 'व्याकरण त्रुटि शोधन लैब', 'PRACTICE', 'SCENARIO_LAB', 'BOARD', 'BSEB 2024',
    'चार संस्कृत वाक्यों में से कौन-सा वाक्य "येनाङ्गविकारः", "रुच्यर्थानां प्रीयमाणः" और "भीत्रार्थानाम्" नियमों के अनुसार 100% शुद्ध है?',
    'Spot the ONLY grammatically error-free Sanskrit sentence matching Karaka Vibhakti rules:',
    NULL, NULL,
    'भय में पञ्चमी (व्याघ्रात्), अङ्गविकार में तृतीया (पादेन), और अच्छा लगने में चतुर्थी (मह्यम्) जाँचें।', 'Verify Tritiya on "foot", Chaturthi on "to me", and Panchami on "from tiger".',
    '"बालकः पादेन खञ्जः अस्ति" में पाद (पैर) अंग-विकार होने के कारण तृतीया विभक्ति (पादेन) 100% शुद्ध है।', '"Balakah padena khanjah asti" properly applies Yenanga-vikarah (Tritiya).',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SCENARIO_LAB",
  "variant": "PICTURE_GRAMMAR",
  "scene_title_hi": "संस्कृत वाक्य शुद्धि जाँच: कारक व उपपद विभक्ति परीक्षा",
  "scene_title_en": "Grammar Detective: Find the 100% Pure Sanskrit Sentence",
  "prompt_hi": "निम्नलिखित में से केवल एक ही वाक्य व्याकरण की दृष्टि से पूर्णतः शुद्ध है — उसे चुनें:",
  "prompt_en": "Select the ONLY grammatically correct Sanskrit sentence:",
  "scene_diagram": null,
  "choices": [
    {
      "id": "c1",
      "icon": "FileText",
      "label_hi": "रामेण सह सीता वनं गच्छन्ति। (गलत वचन)",
      "label_en": "Ramena saha Sita vanam gachchhanti."
    },
    {
      "id": "c2",
      "icon": "PenTool",
      "label_hi": "श्रीगणेशस्य नमः। (नमः के साथ षष्ठी)",
      "label_en": "Shri Ganeshaya missing (Ganeshashya namah)."
    },
    {
      "id": "c3",
      "icon": "Sparkles",
      "label_hi": "बालकः पादेन खञ्जः अस्ति। (येनाङ्गविकारः — तृतीया)",
      "label_en": "Balakah padena khanjah asti (Yenanga-vikarah)."
    },
    {
      "id": "c4",
      "icon": "Search",
      "label_hi": "बालकः सिंहेन बिभेति। (भी में तृतीया)",
      "label_en": "Balakah simhena bibheti."
    }
  ],
  "correct_choice_id": "c3"
}$json$::jsonb,
    true
  ),
  (
    '10000009-0007-4000-8000-000000000007', 'bseb-10-sil-san', 'bseb-10-san-ch15', 'संधि विच्छेद MCQ', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB 2023',
    '"मनोरथः" शब्द का शुद्ध संधि-विच्छेद क्या है?',
    'What is the exact Sandhi split of "Manorathah"?',
    $json$[{"key":"A","text_hi":"मनो + रथः","text_en":"Mano + rathah"},{"key":"B","text_hi":"मनः + रथः","text_en":"Manah + rathah"},{"key":"C","text_hi":"मन् + रथः","text_en":"Man + rathah"},{"key":"D","text_hi":"मना + रथः","text_en":"Mana + rathah"}]$json$::jsonb, 'B',
    'उत्व विसर्ग संधि ("मनस्/मनः" के विसर्ग का "ओ")।', 'Visarga Utva Sandhi.',
    'मनः + रथः (विसर्ग संधि) से "मनोरथः" शब्द बनता है।', 'Manah + rathah combines by Visarga Sandhi into Manorathah.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000009-0007-4000-8000-000000000008', 'bseb-10-sil-san', 'bseb-10-san-ch15', 'समास पहचान MCQ', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB 2022',
    '"त्रिभुवनम्" (तीन लोकों का समूह) किस समास का उदाहरण है?',
    '"Tribhuvanam" is a classic example of which Samasa?',
    $json$[{"key":"A","text_hi":"द्विगु समास","text_en":"Dvigu Samasa"},{"key":"B","text_hi":"द्वन्द्व समास","text_en":"Dvandva Samasa"},{"key":"C","text_hi":"अव्ययीभाव समास","text_en":"Avyayibhava Samasa"},{"key":"D","text_hi":"नञ् समास","text_en":"Nan Samasa"}]$json$::jsonb, 'A',
    '"संख्यापूर्वो द्विगुः" — पहला पद संख्यावाची "त्रि" (3)!', 'Starts with numeral "Tri-" forming a collective whole.',
    'पहला पद संख्यावाची होने और समूह (समाहार) का बोध कराने के कारण "त्रिभुवनम्" **द्विगु समास** है।', 'Tribhuvanam is Dvigu Samasa.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000009-0007-4000-8000-000000000009', 'bseb-10-sil-san', 'bseb-10-san-ch15', 'उपपद विभक्ति MCQ', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2024',
    '"सः पृष्ठेन कुब्जः अस्ति" (वह पीठ से कुबड़ा है) — यहाँ "पृष्ठेन" में तृतीया विभक्ति किस सूत्र से हुई है?',
    'Which Sutra explains Tritiya Vibhakti in "Sah prishthena kubjah asti"?',
    $json$[{"key":"A","text_hi":"रुच्यर्थानां प्रीयमाणः","text_en":"Ruchyarthanam priyamanah"},{"key":"B","text_hi":"भीत्रार्थानां भयहेतुः","text_en":"Bhitrarthanam bhayahetuh"},{"key":"C","text_hi":"येनाङ्गविकारः","text_en":"Yenanga-vikarah"},{"key":"D","text_hi":"कालाध्वनोरत्यन्तसंयोगे","text_en":"Kaladhvanoratyantasamyoge"}]$json$::jsonb, 'C',
    'शरीर के किसी अंग में विकार (कुबड़ा, लँगड़ा, काना) होने पर।', 'Physical defect in a limb or body part.',
    '**येनाङ्गविकारः** सूत्र से विकृत अंग में तृतीया विभक्ति होती है।', 'Yenanga-vikarah governs Tritiya on defective body parts.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000009-0007-4000-8000-000000000010', 'bseb-10-sil-san', 'bseb-10-san-ch15', 'उपसर्ग संख्या व पहचान MCQ', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2021',
    '"निर्वहति" या "निर्गतः" शब्द में कौन-सा उपसर्ग प्रयुक्त हुआ है?',
    'Which Upasarga (prefix) is used in "Nirgatah"?',
    $json$[{"key":"A","text_hi":"नि","text_en":"Ni"},{"key":"B","text_hi":"निस्","text_en":"Nis"},{"key":"C","text_hi":"दुर्","text_en":"Dur"},{"key":"D","text_hi":"निर्","text_en":"Nir"}]$json$::jsonb, 'D',
    '22 उपसर्गों में रेफ़ युक्त "निर्" (बिना/बाहर अर्थ)।', 'Choose "Nir" (with halant र).',
    'निर्गतः में **निर्** उपसर्ग है (निर् + गतः)।', 'Nirgatah begins with Upasarga "Nir".',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000009-0007-4000-8000-000000000011', 'bseb-10-sil-san', 'bseb-10-san-ch15', 'प्रत्यय MCQ', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2023',
    '"धार्मिकः" शब्द में कौन-सा तद्धित प्रत्यय लगा है?',
    'Which Taddhita Pratyaya forms the word "Dharmikah"?',
    $json$[{"key":"A","text_hi":"तल्","text_en":"Tal"},{"key":"B","text_hi":"मतुप्","text_en":"Matup"},{"key":"C","text_hi":"ठक् (धर्म + ठक्)","text_en":"Thak"},{"key":"D","text_hi":"त्व","text_en":"Tva"}]$json$::jsonb, 'C',
    '"ठस्येकः" सूत्र से आदि स्वर की वृद्धि और अंत में "-इकः" जुड़ता है!', 'Yields "-ikah" ending and initial vowel strengthening.',
    'धर्म + ठक् (ठ के स्थान पर इक आदेश व आ वृद्धि) = **धार्मिकः**।', 'Dharma + Thak forms Dharmikah.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000009-0007-4000-8000-000000000012', 'bseb-10-sil-san', 'bseb-10-san-ch15', 'अयादि संधि व स्त्री प्रत्यय MCQ', 'PRACTICE', 'MCQ', 'TOPPER', 'BSEB 2024',
    '"पौ + अकः" की शुद्ध संधि और "अज + टाप्" का शुद्ध स्त्रीलिंग रूप क्रमशः क्या हैं?',
    'Choose the exact Sandhi of "Pau + akah" and feminine form of "Aja + Tap":',
    $json$[{"key":"A","text_hi":"पावकः और अजा","text_en":"Pavakah and Aja"},{"key":"B","text_hi":"पवकः और अजी","text_en":"Pavakah and Aji"},{"key":"C","text_hi":"पोवकः और अज्या","text_en":"Povakah and Ajya"},{"key":"D","text_hi":"पौकः और अजाः","text_en":"Paukah and Ajah"}]$json$::jsonb, 'A',
    '"औ" के स्थान पर "आव्" आदेश और "टाप्" का केवल "आ" शेष रहता है!', 'au -> av (Ayadi) and Tap -> -a.',
    'पौ + अकः = **पावकः** (अयादि संधि), और अज + टाप् = **अजा** (बकरी)!', 'Pau + akah = Pavakah; Aja + Tap = Aja.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000009-0007-4000-8000-000000000013', 'bseb-10-sil-san', 'bseb-10-san-ch15', 'Exam Pool: अष्टाध्यायी / द्विगु / बहुव्रीहि', 'EXAM_ONLY', 'MCQ', 'BOARD', 'BSEB 2022',
    '"पीताम्बरः" (पीला है वस्त्र जिसका अर्थात् श्रीविष्णु) किस समास का उदाहरण है?',
    '"Pitambarah" (whose garment is yellow, i.e., Lord Vishnu) belongs to which Samasa?',
    $json$[{"key":"A","text_hi":"द्वन्द्व","text_en":"Dvandva"},{"key":"B","text_hi":"द्विगु","text_en":"Dvigu"},{"key":"C","text_hi":"अव्ययीभाव","text_en":"Avyayibhava"},{"key":"D","text_hi":"बहुव्रीहि","text_en":"Bahuvrihi"}]$json$::jsonb, 'D',
    'अन्य (तीसरा) पद श्रीविष्णु/श्रीकृष्ण प्रधान है।', 'Points to a third entity (*yasya sah*).',
    'जहाँ अन्य पद (विष्णु) प्रधान हो और विग्रह *"पीतम् अम्बरं यस्य सः"* हो, वहाँ **बहुव्रीहि समास** होता है।', 'Pitambarah is Bahuvrihi Samasa.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000009-0007-4000-8000-000000000014', 'bseb-10-sil-san', 'bseb-10-san-ch15', 'Exam Pool: उपपद विभक्ति पञ्चमी', 'EXAM_ONLY', 'MCQ', 'TOPPER', 'BSEB 2024',
    '"बालकः व्याघ्रात् बिभेति" — यहाँ "व्याघ्रात्" में पञ्चमी विभक्ति किस सूत्र से हुई है?',
    'Which Sutra explains Panchami Vibhakti in "Balakah vyaghrat bibheti"?',
    $json$[{"key":"A","text_hi":"सहार्थे तृतीया","text_en":"Saharthe Tritiya"},{"key":"B","text_hi":"भीत्रार्थानां भयहेतुः","text_en":"Bhitrarthanam bhayahetuh"},{"key":"C","text_hi":"कर्मणि द्वितीया","text_en":"Karmani Dvitiya"},{"key":"D","text_hi":"अपादाने सप्तमी","text_en":"Saptami"}]$json$::jsonb, 'B',
    'डरने (भी) व रक्षा करने (त्रा) के अर्थ में भय के कारण में पञ्चमी!', 'Sutra specifically governing verbs of fear (*bhi*) and protection (*tra*).',
    'डर व रक्षा के अर्थ वाले धातुओं के योग में भय के कारण में **भीत्रार्थानां भयहेतुः** से पञ्चमी विभक्ति होती है।', 'Bhitrarthanam bhayahetuh assigns Panchami to the source of fear.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000009-0007-4000-8000-000000000015', 'bseb-10-sil-san', 'bseb-10-san-ch15', 'लघु उत्तरीय व्याकरण (2 अंक)', 'PRACTICE', 'SHORT_2M', 'BOARD', 'BSEB 2024',
    '"येनाङ्गविकारः" तथा "रुच्यर्थानां प्रीयमाणः" सूत्रों को एक-एक संस्कृत उदाहरण सहित स्पष्ट करें।',
    'Explain the Sutras "Yenanga-vikarah" and "Ruchyarthanam priyamanah" with one Sanskrit example each.',
    NULL, NULL,
    'प्रत्येक की विभक्ति (तृतीया व चतुर्थी) और एक शुद्ध वाक्य लिखें।', 'State exact Vibhaktis (3rd & 4th) with clean sentences.',
    NULL, NULL,
    '1. **येनाङ्गविकारः (तृतीया विभक्ति):** शरीर के जिस अंग में कोई विकार या दोष दिखता है, उस अंगवाची शब्द में **तृतीया विभक्ति** लगती है। *उदाहरण:* **सः पादेन खञ्जः अस्ति** (वह पैर से लँगड़ा है)।
2. **रुच्यर्थानां प्रीयमाणः (चतुर्थी विभक्ति):** "रुच्" (अच्छा लगना) अर्थ वाली धातुओं के योग में जिसे कोई वस्तु प्रिय लगे, उसमें **चतुर्थी विभक्ति** होती है। *उदाहरण:* **बालकाय मोदकं रोचते** (बालक को लड्डू अच्छा लगता है)।', '1. **Yenanga-vikarah (3rd Case):** Assigns Instrumental case to any body part showing physical defect. *Example:* **Sah padena khanjah asti**.
2. **Ruchyarthanam priyamanah (4th Case):** Assigns Dative case to the person pleased in *ruch* ("liking") constructions. *Example:* **Balakaya modakam rochate**.',
    $json$[{"cue_hi":"येनाङ्गविकारः → तृतीया (पादेन खञ्जः)","cue_en":"Physical defect -> 3rd"},{"cue_hi":"रुच्यर्थ → चतुर्थी (बालकाय रोचते)","cue_en":"Liking -> 4th"}]$json$::jsonb,
    $json$[{"step_no":1,"marks":1,"criterion_hi":"येनाङ्गविकारः की परिभाषा (तृतीया) व शुद्ध उदाहरण","criterion_en":"Defines Yenanga-vikarah with example"},{"step_no":2,"marks":1,"criterion_hi":"रुच्यर्थ की परिभाषा (चतुर्थी) व शुद्ध उदाहरण","criterion_en":"Defines Ruchyartha with example"}]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000009-0007-4000-8000-000000000016', 'bseb-10-sil-san', 'bseb-10-san-ch15', 'दीर्घ / व्याकरण अनुप्रयोग (5 अंक)', 'PRACTICE', 'LONG_5M', 'TOPPER', 'BSEB 2023',
    'उदाहरण सहित पाँच प्रमुख संस्कृत समासों (अव्ययीभाव, द्विगु, द्वन्द्व, कर्मधारय, बहुव्रीहि) की पहचान और विग्रह लिखें।',
    'Explain 5 major Sanskrit Samasas (Avyayibhava, Dvigu, Dvandva, Karmadharaya, Bahuvrihi) with rules and Vigraha examples.',
    NULL, NULL,
    'प्रत्येक समास का मुख्य पद, एक शब्द, उसका संस्कृत विग्रह और हिंदी अर्थ लिखें।', 'Provide rule, Sanskrit Vigraha, and meaning for all 5.',
    NULL, NULL,
    'संस्कृत में संक्षिप्तीकरण की प्रक्रिया **समास** कहलाती है। पाँच प्रमुख भेद इस प्रकार हैं:

1. **अव्ययीभाव (पूर्वपद प्रधान व अव्यय):** प्रथम पद अव्यय/उपसर्ग होता है। *उदा.* **यथाशक्ति** (शक्तिम् अनतिक्रम्य), **उपगङ्गम्** (गङ्गायाः समीपम्)।
2. **द्विगु (प्रथम पद संख्यावाची — समाहार):** *उदा.* **त्रिभुवनम्** (त्रयाणां भुवनानां समाहारः — तीन भुवनों का समूह), **पञ्चवटी**।
3. **द्वन्द्व (उभयपद प्रधान):** विग्रह में "च" जुड़ता है। *उदा.* **रामलक्ष्मणौ** (रामश्च लक्ष्मणश्च), **मातापितरौ**।
4. **कर्मधारय (विशेषण-विशेष्य संबंध):** *उदा.* **नीलकमलम्** (नीलं च तत् कमलम्), **महात्मा**।
5. **बहुव्रीहि (अन्यपद प्रधान):** तीसरे अर्थ का बोध। *उदा.* **पीताम्बरः** (पीतम् अम्बरं यस्य सः — श्रीविष्णुः), **दशाननः** (रावणः)।', 'Five major Sanskrit Samasa classifications with Vigraha:

1. **Avyayibhava:** 1st term is indeclinable/prefix — *Yathashakti* (*shaktim anatikramya*), *Upagangam*.
2. **Dvigu:** Numeral 1st term expressing a collective — *Tribhuvanam* (*trayanam bhuvananam samaharah*), *Panchavati*.
3. **Dvandva:** Both components equal — *Ramalakshmanau* (*Ramashcha Lakshmanashcha*), *Matapitarau*.
4. **Karmadharaya:** Adjective-noun / comparison — *Nilakamalam* (*nilam cha tat kamalam*).
5. **Bahuvrihi:** External 3rd meaning dominates — *Pitambarah* (*pitam ambaram yasya sah — Vishnu*), *Dashananah*.',
    $json$[{"cue_hi":"अव्ययीभाव = प्रथम अव्यय (यथाशक्ति)","cue_en":"Avyayibhava = Prefix/Indeclinable"},{"cue_hi":"द्विगु = संख्या समूह (त्रिभुवनम्)","cue_en":"Dvigu = Numeral group"},{"cue_hi":"द्वन्द्व = दोनों प्रधान \"च\" (मातापितरौ)","cue_en":"Dvandva = Both (\"cha\")"},{"cue_hi":"कर्मधारय व बहुव्रीहि अंतर (पीताम्बरः)","cue_en":"Karmadharaya vs Bahuvrihi"}]$json$::jsonb,
    $json$[{"step_no":1,"marks":1,"criterion_hi":"अव्ययीभाव की परिभाषा व विग्रह सहित उदाहरण","criterion_en":"Avyayibhava rule & Vigraha"},{"step_no":2,"marks":1,"criterion_hi":"द्विगु की परिभाषा व विग्रह सहित उदाहरण","criterion_en":"Dvigu rule & Vigraha"},{"step_no":3,"marks":1,"criterion_hi":"द्वन्द्व की परिभाषा व विग्रह सहित उदाहरण","criterion_en":"Dvandva rule & Vigraha"},{"step_no":4,"marks":2,"criterion_hi":"कर्मधारय एवं बहुव्रीहि के अंतर व शुद्ध विग्रह","criterion_en":"Karmadharaya & Bahuvrihi rules + Vigraha"}]$json$::jsonb,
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
-- CHAPTER 16: BSEB-10-SAN-CH16 — Sanskrit Translation, Letter Writing, 7-Line Paragraph & Unseen Passage (34 Marks)
-- #############################################################################

INSERT INTO public.chapter_notes (
  chapter_id, mindmap_json, sections_json, board_capsule_json, quality_checks_json, status, version
) VALUES (
  'bseb-10-san-ch16',
  $json${
  "title_hi": "30-सेकंड माइंडमैप: 34-अंकीय रचनात्मक संस्कृत (खंड-ब)",
  "title_en": "30-Second Mindmap: 34-Mark Composition Blueprint",
  "read_time_seconds": 30,
  "central_node": {
    "id": "san16-root",
    "label_hi": "रचनात्मक संस्कृत (34 अंक)",
    "label_en": "Sanskrit Composition (34M)",
    "subtitle_hi": "गद्यांश (13M) + पत्र (8M) + अनुच्छेद (7M) + अनुवाद (6M)",
    "subtitle_en": "Unseen (13M) + Letters (8M) + Essay (7M) + Translation (6M)"
  },
  "branches": [
    {
      "id": "san16-b1",
      "label_hi": "1. अनुवाद (6 अंक — 5 लकार चक्र)",
      "label_en": "1. Translation (6M — 5 Lakaras)",
      "color": "#1E3A8A",
      "children": [
        {
          "id": "san16-b1a",
          "label_hi": "लट् (पठति), लृट् (पठिष्यति), लङ् (अपठत्), लोट् (पठतु — आज्ञा), विधिलिङ् (पठेत् — चाहिए)",
          "label_en": "Present, Future, Past, Imperative, Potential moods"
        },
        {
          "id": "san16-b1b",
          "label_hi": "महामंत्र: सः -> ति, तौ -> तः, ते -> न्ति | त्वम् -> सि, युवाम् -> थः | अहम् -> मि, वयम् -> मः",
          "label_en": "9-Cell rule: Subject person-number MUST match Verb person-number!"
        }
      ]
    },
    {
      "id": "san16-b2",
      "label_hi": "2. पत्र-लेखन (8 अंक = 2 × 4 अंक)",
      "label_en": "2. Letter Writing (8M = 2 × 4M)",
      "color": "#059669",
      "children": [
        {
          "id": "san16-b2a",
          "label_hi": "प्रधानाध्यापक को अवकाश/शुल्क-माफ़ी पत्र (\"सेवायां, श्रीमन्तः प्रधानाध्यापकमहोदयाः...\")",
          "label_en": "Principal application: Sevayam, Shrimantah Pradhanadhyapakah..."
        },
        {
          "id": "san16-b2b",
          "label_hi": "पिताजी को पुस्तक क्रयार्थ (पूज्य पितृवर, सादरं प्रणामाः) व मित्र को पत्र (\"प्रिय मित्र...\")",
          "label_en": "Formal/Personal formats: Pujya Pitrivara (father), Priya Mitra (friend)"
        }
      ]
    },
    {
      "id": "san16-b3",
      "label_hi": "3. अनुच्छेद-लेखन (7 अंक = 7 वाक्य)",
      "label_en": "3. Paragraph Writing (7M = 7 Lines)",
      "color": "#D97706",
      "children": [
        {
          "id": "san16-b3a",
          "label_hi": "केवल 7 छोटे, शुद्ध संस्कृत वाक्य लिखने पर पूरे 7/7 अंक मिलते हैं!",
          "label_en": "Exactly 7 clean, short grammatical sentences earn full 7/7!"
        },
        {
          "id": "san16-b3b",
          "label_hi": "अति-संभावित 5 विषय: अस्माकं विद्यालयः, गङ्गा नदी, पाटलिपुत्रम्, हिमालयः, मम प्रियः कविः कालिदासः",
          "label_en": "Top 5 topics: School, Ganga, Patna, Himalayas, Kalidasa"
        }
      ]
    },
    {
      "id": "san16-b4",
      "label_hi": "4. अपठित गद्यांश (13 अंक = Free Score!)",
      "label_en": "4. Unseen Passage (13M Strategy)",
      "color": "#7C3AED",
      "children": [
        {
          "id": "san16-b4a",
          "label_hi": "एकपदेन उत्तरम् (1 शब्द में), पूर्णवाक्येन उत्तरम् (गद्यांश से हुबहू शुद्ध वाक्य) + समुचित शीर्षक",
          "label_en": "One-word answer, full-sentence from passage + suitable title"
        },
        {
          "id": "san16-b4b",
          "label_hi": "प्रश्न में जो विभक्ति हो (कस्य/कस्मै/कुत्र), उत्तर भी उसी विभक्ति में लिखें!",
          "label_en": "Golden rule: Match the exact Vibhakti of the question word!"
        }
      ]
    }
  ]
}$json$::jsonb,
  $json$[
  {
    "id": "san16-sec1",
    "order": 1,
    "heading_hi": "1. अनुवाद (6 अंक) की जादुई कुञ्जी: 9-खाना कर्ता-क्रिया चक्र एवं 5 लकार",
    "heading_en": "1. The 9-Cell Subject-Verb Engine Across 5 Lakaras (6-Mark Translation)",
    "analogy_hi": "संस्कृत अनुवाद दुनिया का सबसे सरल गणित है! बस **9 डिब्बों** को नंबर दे दीजिए (1 से 9 तक): यदि कर्ता डिब्बा **#7 (अहम् = मैं)** है, तो क्रिया भी डिब्बा **#7 (-आमि)** से उठाइए (**अहं पठामि**)! कभी कोई लिंग की गलती नहीं होगी — लड़का बोले या लड़की, \"अहं पठामि\" दोनों के लिए एक ही रहेगा!",
    "analogy_en": "Sanskrit translation is pure 3×3 grid matching! Match Box #1 (*Sah*) with Box #1 (*Pathati*), Box #4 (*Tvam*) with Box #4 (*Pathasi*), and Box #7 (*Aham*) with Box #7 (*Pathami*) — zero gender confusion on verbs!",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "9-खाना कर्ता-क्रिया महाचक्र (\"पठ्\" धातु — लट्, लृट् एवं लङ् लकार)",
      "title_en": "9-Cell Subject-Verb Matrix (Lat, Lrit & Lang Lakara)",
      "headers_hi": [
        "पुरुष",
        "एकवचन (1)",
        "द्विवचन (2)",
        "बहुवचन (3+)"
      ],
      "headers_en": [
        "Person",
        "Singular",
        "Dual",
        "Plural"
      ],
      "rows": [
        {
          "cells_hi": [
            "प्रथम पुरुष (वह/वे)",
            "सः/सा — पठति / पठिष्यति / अपठत्",
            "तौ/ते — पठतः / पठिष्यतः / अपठताम्",
            "ते/ताः — पठन्ति / पठिष्यन्ति / अपठन्"
          ],
          "cells_en": [
            "3rd (He/She/They)",
            "Sah: pathati / pathishyati / apathat",
            "Tau: pathatah / apathatam",
            "Te: pathanti / apathan"
          ]
        },
        {
          "cells_hi": [
            "मध्यम पुरुष (तुम)",
            "त्वम् — पठसि / पठिष्यसि / अपठः",
            "युवाम् — पठथः / पठिष्यथः / अपठतम्",
            "यूयम् — पठथ / पठिष्यथ / अपठत"
          ],
          "cells_en": [
            "2nd (You)",
            "Tvam: pathasi / apathah",
            "Yuvam: pathathah",
            "Yuyam: pathatha"
          ]
        },
        {
          "cells_hi": [
            "उत्तम पुरुष (मैं/हम)",
            "अहम् — पठामि / पठिष्यामि / अपठम्",
            "आवाम् — पठावः / पठिष्यावः / अपठाव",
            "वयम् — पठामः / पठिष्यामः / अपठाम"
          ],
          "cells_en": [
            "1st (I/We)",
            "Aham: pathami / apatham",
            "Avam: pathavah",
            "Vayam: pathamah"
          ]
        }
      ]
    },
    "concept_md_hi": "### लोट् (आज्ञा) एवं विधिलिङ् (चाहिए) + 12 गारंटीड बोर्ड अनुवाद\n- **लोट् लकार (आज्ञा):** *सः पठतु, त्वं पठ (तुम पढ़ो), अहं पठानि, वयं पठाम।*\n- **विधिलिङ् लकार (चाहिए):** *सः पठेत् (उसे पढ़ना चाहिए), त्वं पठेः, अहं पठेयम्, वयं पठेम।*\n\n#### हर साल बोर्ड में आने वाले प्रमुख अनुवाद अभ्यास:\n1. गंगा हिमालय से निकलती है। → **गङ्गा हिमालयात् प्रभवति।**\n2. वह संस्कृत पढ़ता है। → **सः संस्कृतं पठति।**\n3. राम के साथ सीता वन गई। → **रामेण सह सीता वनम् अगच्छत्।**\n4. कवियों में कालिदास श्रेष्ठ हैं। → **कवीनां (कविषु) कालिदासः श्रेष्ठः अस्ति।**\n5. गाँव के चारों ओर वृक्ष हैं। → **ग्रामं परितः वृक्षाः सन्ति।**\n6. मुझे संस्कृत अच्छी लगती है। → **मह्यं संस्कृतं रोचते।**\n7. तुम्हें प्रतिदिन पढ़ना चाहिए। → **त्वं प्रतिदिनं पठेः।**\n8. भारतवर्ष हमारा देश है। → **भारतवर्षम् अस्माकं देशः अस्ति।**",
    "concept_md_en": "### Imperative (Lot) & Potential (Vidhiling) + Guaranteed Translations\n- **Lot:** *Tvam patha* (Read!), *Sah pathatu*.\n- **Vidhiling (\"Should\"):** *Sah pathet*, *Vayam pathema* (We should read).\n- Practising these 8 Karaka-based translations unlocks instant 6/6 marks in Section B.",
    "exam_tip_hi": "**एक खास ट्रिक:** यदि वाक्य में **\"गए / गए थे\"** (भूतकाल) हो तो **लङ् लकार** (अगच्छत्) या आसान **\"गतः/गता\"** (क्त प्रत्यय) दोनों सही माने जाते हैं!",
    "exam_tip_en": "For past tense sentences, both Lang Lakara (*agachchhat*) and Kta suffix (*gatah*) earn full marks.",
    "glossary_terms": [
      {
        "term_hi": "उत्तम पुरुषः (अहम् / आवाम् / वयम्)",
        "term_en": "Uttama Purusha",
        "pronunciation_hi": "उत्तम पुरुषः",
        "definition_hi": "मैं, हम दोनों, हम सब (हमेशा उत्तम पुरुष -मि/-वः/-मः)।",
        "definition_en": "1st person pronouns (I / we two / all of us)."
      },
      {
        "term_hi": "लृट् / लङ् / लोट् / विधिलिङ्",
        "term_en": "5 Main Lakaras",
        "pronunciation_hi": "पञ्च लकार",
        "definition_hi": "लट्=वर्तमान, लृट्=भविष्यत्, लङ्=भूत, लोट्=आज्ञा, विधिलिङ्=चाहिए।",
        "definition_en": "Present, Future, Past, Imperative, Potential."
      }
    ],
    "quick_check": {
      "q_hi": "\"तुम सब पढ़ते हो\" और \"हम लोग संस्कृत पढ़ते हैं\" का शुद्ध संस्कृत अनुवाद क्या होगा?",
      "q_en": "Translate \"You all read\" and \"We read Sanskrit\" into pure Sanskrit.",
      "answer_hi": "तुम सब पढ़ते हो = **यूयं पठथ।** · हम लोग संस्कृत पढ़ते हैं = **वयं संस्कृतं पठामः।**",
      "answer_en": "**Yuyam pathatha.** · **Vayam Sanskritam pathamah.**"
    }
  },
  {
    "id": "san16-sec2",
    "order": 2,
    "heading_hi": "2. संस्कृत पत्र-लेखन (8 अंक = 2 × 4 अंक): प्रधानाध्यापक, पिता व मित्र के पूर्ण टेम्पलेट",
    "heading_en": "2. Sanskrit Letter Writing (8 Marks): 3 Ready Board-Approved Formats",
    "analogy_hi": "बिहार बोर्ड में चार विकल्पों में से **दो पत्र** लिखने होते हैं (4 + 4 = 8 अंक)। खास बात यह है कि लगभग हर साल या तो **प्रधानाध्यापक को छुट्टी/फीस माफ़ी का आवेदन** आता है, या **पिताजी को पुस्तक खरीदने/परीक्षा की तैयारी हेतु पत्र**, या **मित्र को आमंत्रण/बधाई**! नीचे दिए 3 पूर्ण प्रारूप याद कर लें तो पूरे 8/8 अंक जेब में समझें!",
    "analogy_en": "BSEB asks you to write 2 Sanskrit letters out of 4 choices (4+4 = 8 marks). Mastering these 3 clean, mistake-free formats covers over 90% of board papers!",
    "visual_diagram": {
      "type": "FLOWCHART",
      "title_hi": "संस्कृत पत्र-लेखन के 4 आवश्यक अंग (एक भी न छोड़ें — हर अंग पर अंक!)",
      "title_en": "4 Essential Parts of a Full-Mark Sanskrit Letter (4/4 Rubric)",
      "direction": "LR",
      "steps": [
        {
          "id": "lt-1",
          "label_hi": "1. सेवायाम् / स्थान व तिथि",
          "label_en": "1. Address & Date (1M)",
          "detail_hi": "सेवायाम् + श्रीमन्तः प्रधानाध्यापकमहोदयाः... अथवा परीक्षाभवनात् + दिनांकः",
          "detail_en": "Clean addressee / Parikshabhavanat + date on top right",
          "accent": "indigo"
        },
        {
          "id": "lt-2",
          "label_hi": "2. विषयः व सम्बोधनम्",
          "label_en": "2. Subject & Salutation (1M)",
          "detail_hi": "विषयः (अवकाशार्थम् / पुस्तकक्रयार्थम्) + महोदय / पूज्य पितृवर",
          "detail_en": "Crisp subject line + respectful greeting",
          "accent": "amber"
        },
        {
          "id": "lt-3",
          "label_hi": "3. मुख्य विषय-वस्तु (3 वाक्य)",
          "label_en": "3. Main Body (1.5M)",
          "detail_hi": "सविनयं निवेदनम् अस्ति यत्... (केवल 3 सरल शुद्ध वाक्य)",
          "detail_en": "3 error-free, clear body sentences",
          "accent": "emerald"
        },
        {
          "id": "lt-4",
          "label_hi": "4. समापन व हस्ताक्षर",
          "label_en": "4. Sign-off (0.5M)",
          "detail_hi": "भवतः आज्ञाकारी शिष्यः / पुत्रः + नाम + कक्षा दशमी",
          "detail_en": "Bhavatah ajnakari shishyah / putrah + class",
          "accent": "slate"
        }
      ],
      "edges": [
        {
          "from": "lt-1",
          "to": "lt-2",
          "label_hi": "प्रारूप",
          "label_en": "Header"
        },
        {
          "from": "lt-2",
          "to": "lt-3",
          "label_hi": "मूल संदेश",
          "label_en": "Body"
        },
        {
          "from": "lt-3",
          "to": "lt-4",
          "label_hi": "विनीत अन्त",
          "label_en": "Closing"
        }
      ]
    },
    "concept_md_hi": "### प्रारूप 1: प्रधानाध्यापक को 2 दिन के अवकाश हेतु आवेदन पत्र (4 अंक)\n- **सेवायाम्,**\n  **श्रीमन्तः प्रधानाध्यापकमहोदयाः,**\n  *उच्च माध्यमिक विद्यालयः, कापरपुरा।*\n- **विषयः — दिनद्वयस्य अवकाशार्थम् आवेदनपत्रम्।**\n- **महाशय,**\n  सविनयं निवेदनम् अस्ति यत् अहं गतरात्रेः ज्वरेण पीड़ितः अस्मि। अतः अद्य विद्यालयम् आगन्तुम् असमर्थः अस्मि। कृपया दिनद्वयस्य (दो दिन का) अवकाशं दत्त्वा माम् अनुगृह्णन्तु।\n- **सधन्यवादः।** | **भवतः आज्ञाकारी शिष्यः:** क, ख, ग (कक्षा — दशमी, दिनांकः)।\n\n### प्रारूप 2: पिताजी को पुस्तक खरीदने के लिए रुपये मँगवाने हेतु पत्र (4 अंक)\n- **परीक्षाभवनात्**, *दिनांकः — ....*\n- **पूज्य पितृवर, सादरं प्रणामाः।**\n- अत्र कुशलं तत्रास्तु। मम वार्षिकपरीक्षा समीपे अस्ति। संस्कृत-पुस्तकानि क्रेतुं पञ्चशत-रूप्यकाणाम् आवश्यकता वर्तते। अतः कृपया शीघ्रं धनं प्रेषयन्तु। मातृचरणयोः मम प्रणामः।\n- **भवतः प्रियः पुत्रः:** क, ख, ग।",
    "concept_md_en": "### Two Ready Templates Explained\n- Always write **परीक्षाभवनात्** and placeholder initials (*क, ख, ग* or *रामः*) instead of real personal roll numbers in board exams.\n- Keep each sentence short (5–7 words) so zero Halant/Visarga slips creep in!",
    "exam_tip_hi": "**नियम:** \"सेवायाम्\" (सप्तमी विभक्ति) तथा **\"प्रधानाध्यापकमहोदयाः\"** में विसर्ग व **\"अस्मि\"** के साथ सदा **\"अहम्\"** का प्रयोग सुनिश्चित करें!",
    "exam_tip_en": "Always write **Sevayam** (with halant `म्`) and pair **Aham** with **asmi** (\"I am\").",
    "glossary_terms": [
      {
        "term_hi": "अनुगृह्णन्तु (अ-नु-गृ-ह्ण-न्तु)",
        "term_en": "Anugrihnantu",
        "pronunciation_hi": "अनुगृह्णन्तु",
        "definition_hi": "कृपा करें / उपकृत करें (आदरार्थक बहुवचन लोट् लकार — अवकाश पत्र का अंतिम शब्द)।",
        "definition_en": "Kindly oblige / grant favour."
      },
      {
        "term_hi": "क्रेतुम् (क्रे-तुम्)",
        "term_en": "Kretum",
        "pronunciation_hi": "क्रेतुम्",
        "definition_hi": "खरीदने के लिए (क्री + तुमुन् प्रत्यय)।",
        "definition_en": "In order to buy."
      }
    ],
    "quick_check": {
      "q_hi": "\"दो दिन की छुट्टी के लिए आवेदन-पत्र\" की संस्कृत विषय-पंक्ति क्या लिखेंगे?",
      "q_en": "How do you write the Sanskrit Subject line for a 2-day leave application?",
      "answer_hi": "**विषयः — दिनद्वयस्य अवकाशार्थम् आवेदनपत्रम्।**",
      "answer_en": "**Vishayah — Dinadvayasya avakashartham avedanapatram.**"
    }
  },
  {
    "id": "san16-sec3",
    "order": 3,
    "heading_hi": "3. 7-अंकीय संस्कृत अनुच्छेद-लेखन (5 पक्के विषय) एवं 13-अंकीय अपठित गद्यांश",
    "heading_en": "3. Ready 7-Sentence Paragraphs (7M) & Unseen Passage Technique (13M)",
    "analogy_hi": "अनुच्छेद-लेखन में परीक्षक गिनकर **7 छोटे और शुद्ध वाक्य** देखता है — एक शुद्ध वाक्य पर पूरा **1 अंक**! बहुत लम्बे और कठिन वाक्य लिखने की गलती कभी न करें। और **अपठित गद्यांश (13 अंक)** तो पूरा बोनस है क्योंकि उत्तर गद्यांश के अंदर ही छिपा रहता है — बस प्रश्न की **विभक्ति (कः, किम्, कस्य, कुत्र)** पहचाननी है!",
    "analogy_en": "In Paragraph Writing, 7 short clean sentences score 7/7 — never risk complex sentences! In the 13-mark Unseen Passage, every answer sits inside the passage: match the case ending of the question word!",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "अपठित गद्यांश (13 अंक) में प्रश्नवाचक शब्दों से सटीक उत्तर पकड़ने की कुञ्जी",
      "title_en": "Unseen Passage Question-Word Matching Key (13 Marks)",
      "headers_hi": [
        "संस्कृत प्रश्नवाचक शब्द",
        "अर्थ",
        "गद्यांश में उत्तर की विभक्ति"
      ],
      "headers_en": [
        "Question Word",
        "Meaning",
        "Target Case in Answer"
      ],
      "rows": [
        {
          "cells_hi": [
            "कः / का / किम् / के?",
            "कौन / क्या?",
            "प्रथमा या द्वितीया विभक्ति (कर्ता या कर्म एक-दो शब्द)"
          ],
          "cells_en": [
            "Kah / Ka / Kim?",
            "Who / What?",
            "Nominative or Accusative"
          ]
        },
        {
          "cells_hi": [
            "कस्य / कस्याः / केषाम्?",
            "किसका / किनका?",
            "षष्ठी विभक्ति (-स्य / -आः / -आनाम् अंत वाले शब्द)"
          ],
          "cells_en": [
            "Kasya / Kasyah?",
            "Whose?",
            "Genitive (-sya / -nam)"
          ]
        },
        {
          "cells_hi": [
            "कुत्र / कस्मिन्?",
            "कहाँ / किसमें?",
            "सप्तमी विभक्ति (-ए / -आयाम् / -ईषु अंत वाला स्थान)"
          ],
          "cells_en": [
            "Kutra / Kasmin?",
            "Where?",
            "Locative (-e / -ayam)"
          ]
        },
        {
          "cells_hi": [
            "कस्मात् / कुतः?",
            "कहाँ से / क्यों?",
            "पञ्चमी विभक्ति (-आत् / -तः अंत वाला शब्द)"
          ],
          "cells_en": [
            "Kasmat / Kutah?",
            "From where?",
            "Ablative (-at / -tah)"
          ]
        },
        {
          "cells_hi": [
            "अस्य गद्यांशस्य उचितं शीर्षकं लिखत",
            "सही शीर्षक दें",
            "पूरा अनुच्छेद जिस मुख्य विषय (जैसे विद्या, परोपकारः, गङ्गा) पर हो!"
          ],
          "cells_en": [
            "Suitable Title",
            "Heading",
            "Short noun phrase summarizing central topic"
          ]
        }
      ]
    },
    "concept_md_hi": "### दो सुपर-हिट 7-वाक्य संस्कृत अनुच्छेद (7/7 अंक के लिए तैयार)\n#### 1. अस्माकं विद्यालयः (हमारा विद्यालय)\n1. **मम विद्यालयः ग्रामस्य समीपे अस्ति।**\n2. **अयं बिहारस्य एकः आदर्शः विद्यालयः वर्तते।**\n3. **अत्र पञ्चदश योग्याः शिक्षकाः पाठयन्ति।**\n4. **अस्माकं प्रधानाध्यापकः अतीव विनम्रः विद्वान् च अस्ति।**\n5. **विद्यालये एकः विशालः पुस्तकालयः क्रीडाक्षेत्रं च स्तः।**\n6. **सर्वे छात्राः अनुशासनेन पठन्ति क्रीडन्ति च।**\n7. **मह्यं मम विद्यालयः अतीव रोचते।**\n\n#### 2. गङ्गा नदी / हिमालयः (मुख्य वाक्य-सेट)\n1. **गङ्गा भारतस्य पवित्रा पवित्रतमा च नदी अस्ति।**\n2. **इयं हिमालयात् प्रभवति बङ्गोपसागरे च पतति।**\n3. **गङ्गायाः जलं निर्मलं पवित्रं च वर्तते।**\n4. **अस्याः तटे पाटलिपुत्र-काशी-हरिद्वार-नगराणि स्थितानि सन्ति।**\n5. **कृषकाः अस्याः जलेन क्षेत्राणि सिञ्चन्ति।**\n6. **अस्यां नद्यां नौकाः अपि चलन्ति।**\n7. **जनाः गङ्गां मातरमिव पूजयन्ति।**",
    "concept_md_en": "### Ready 7-Line Paragraph Sets\n- Both *Asmakam Vidyalayah* and *Ganga Nadi* use simple Present Tense (*Lat Lakara*) sentences of 5–7 words — maximizing accuracy for full 7/7 scores.",
    "exam_tip_hi": "गद्यांश में **एकपदेन उत्तरम्** हमेशा **केवल एक पद (1 शब्द)** में लिखें, और **पूर्णवाक्येन उत्तरम्** पूरे वाक्य के साथ लिखें — निर्देश ध्यान से पढ़ें!",
    "exam_tip_en": "Strictly obey Passage instructions: **Ekapadena** = strictly ONE word; **Purnavakyena** = complete sentence ending in `।`!",
    "glossary_terms": [
      {
        "term_hi": "एकपदेन / पूर्णवाक्येन",
        "term_en": "Ekapadena / Purnavakyena",
        "pronunciation_hi": "ए-क-प-दे-न",
        "definition_hi": "एक शब्द में उत्तर देना / पूरे वाक्य में उत्तर देना (अपठित गद्यांश नियम)।",
        "definition_en": "One-word answer vs full-sentence answer."
      },
      {
        "term_hi": "समुचितं शीर्षकम्",
        "term_en": "Samuchitam Shirshakam",
        "pronunciation_hi": "शी-र्ष-क-म्",
        "definition_hi": "गद्यांश का उपयुक्त शीर्षक (हेडिंग)।",
        "definition_en": "Appropriate title for the unseen passage."
      }
    ],
    "quick_check": {
      "q_hi": "यदि गद्यांश में प्रश्न हो — \"कस्याः जलं पवित्रम् अस्ति?\" और पाठ में लिखा हो \"गङ्गायाः जलं पवित्रम् अस्ति\", तो एकपदेन उत्तर क्या होगा?",
      "q_en": "If the passage says \"Gangayah jalam pavitram asti\", what is the one-word answer to \"Kasyah jalam pavitram asti?\"",
      "answer_hi": "केवल एक पद उसी षष्ठी विभक्ति में: **गङ्गायाः**!",
      "answer_en": "Strictly one word matching Genitive feminine: **Gangayah**!"
    }
  },
  {
    "id": "san16-sec4",
    "order": 4,
    "heading_hi": "4. मम प्रियः कविः (कालिदासः), हिमालयः तथा परीक्षा-कक्ष 50/50 रणनीति",
    "heading_en": "4. Essay on Kalidasa / Himalayas & Section-B Full-Marks Checklist",
    "analogy_hi": "पूरा पेपर कैसे हल करें कि 95+ अंक पक्के आएँ? पहले **खंड-अ (OMR)** के 100 में से केवल वे **50 सबसे आसान** प्रश्न चुनें जिनमें 100% विश्वास हो (पाठ्यपुस्तक के 25 सीधे तथ्य + व्याकरण के 25 सरल प्रश्न)। फिर **खंड-ब** में साफ़-सुथरा अनुच्छेद, 2 पत्र, 6 आसान अनुवाद और 8 हिंदी लघु उत्तर लिखें!",
    "analogy_en": "Smart Exam Strategy: Out of 100 OMR MCQs, pick the 50 clearest ones you are 100% sure of; then write clean, concise Section-B answers with accurate Visarga/Halant!",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "BSEB कक्षा 10 संस्कृत (कोड 105) — पूर्ण 100-अंकीय परीक्षा ब्लूप्रिंट",
      "title_en": "BSEB Class 10 Sanskrit (Code 105) 100-Mark Exam Blueprint",
      "headers_hi": [
        "खण्ड व प्रश्न प्रकार",
        "प्रश्नों की संख्या (विकल्प सहित)",
        "कुल अंक"
      ],
      "headers_en": [
        "Section & Task",
        "Questions Attempted",
        "Marks"
      ],
      "rows": [
        {
          "cells_hi": [
            "खण्ड-अ: वस्तुनिष्ठ प्रश्न (OMR)",
            "100 में से कोई 50 प्रश्न (किताब + व्याकरण)",
            "50 अंक"
          ],
          "cells_en": [
            "Section A: Objective MCQs",
            "Any 50 out of 100",
            "50 Marks"
          ]
        },
        {
          "cells_hi": [
            "खण्ड-ब (1): अपठित गद्यांश",
            "दो गद्यांश (7 + 6 अंक, क व ख)",
            "13 अंक"
          ],
          "cells_en": [
            "Section B(1): Unseen Passages",
            "2 passages (7+6)",
            "13 Marks"
          ]
        },
        {
          "cells_hi": [
            "खण्ड-ब (2): संस्कृत पत्र-लेखन",
            "4 में से कोई 2 पत्र (4 + 4 अंक)",
            "8 अंक"
          ],
          "cells_en": [
            "Section B(2): Letter Writing",
            "Any 2 out of 4",
            "8 Marks"
          ]
        },
        {
          "cells_hi": [
            "खण्ड-ब (3): अनुच्छेद-लेखन",
            "5 विषयों में से 1 पर 7 संस्कृत वाक्य",
            "7 अंक"
          ],
          "cells_en": [
            "Section B(3): Essay (7 lines)",
            "1 topic out of 5",
            "7 Marks"
          ]
        },
        {
          "cells_hi": [
            "खण्ड-ब (4): हिन्दी से संस्कृत अनुवाद",
            "12 में से कोई 6 वाक्य",
            "6 अंक"
          ],
          "cells_en": [
            "Section B(4): Translation",
            "Any 6 out of 12",
            "6 Marks"
          ]
        },
        {
          "cells_hi": [
            "खण्ड-ब (5): लघु उत्तरीय प्रश्न (हिंदी में)",
            "16 में से कोई 8 प्रश्न (पीयूषम्-2 से)",
            "16 अंक"
          ],
          "cells_en": [
            "Section B(5): Short Qs (Hindi)",
            "Any 8 out of 16",
            "16 Marks"
          ]
        }
      ]
    },
    "concept_md_hi": "### 7-वाक्य अनुच्छेद — मम प्रियः कविः (कालिदासः)\n1. **मम प्रियः कविः महाकविः कालिदासः अस्ति।**\n2. **सः संस्कृतसाहित्यस्य सर्वश्रेष्ठः कविः आसीत्।**\n3. **कालिदासः महाराज-विक्रमादित्यस्य राजकविः आसीत्।**\n4. **तेन अभिज्ञानशाकुन्तलम् इति विश्वप्रसिद्धं नाटकं रचितम्।**\n5. **रघुवंशं कुमारसम्भवञ्च तस्य द्वे महाकाव्ये स्तः।**\n6. **मेघदूतं ऋतुसंहारञ्च तस्य गीतिकाव्ये स्तः।**\n7. **उपमा कालिदासस्य इति उक्तिः सर्वत्र प्रसिद्धा अस्ति।**",
    "concept_md_en": "### Final 7-Line Template: My Favourite Poet (Kalidasa)\n- Notice how every sentence uses clean *Asit*, *Asti*, or *Stah* verbs with zero risk of grammatical errors!",
    "exam_tip_hi": "अंतिम गोल्डन टिप: **लघु उत्तरीय (16 अंक)** संस्कृत में नहीं बल्कि **हिंदी** में लिखने होते हैं — समय बचाकर 2-अंकीय हिंदी उत्तर साफ़ व बिंदुवार लिखें!",
    "exam_tip_en": "Crucial reminder: The 8 × 2-mark textbook questions in Section B(5) are answered in **Hindi**, saving plenty of exam time!",
    "glossary_terms": [
      {
        "term_hi": "सविनयं निवेदनम्",
        "term_en": "Savinayam nivedanam",
        "pronunciation_hi": "स-वि-न-यम्",
        "definition_hi": "विनम्र निवेदन है (हर औपचारिक संस्कृत पत्र की आरम्भिक पंक्ति)।",
        "definition_en": "Humble submission / respectful request."
      },
      {
        "term_hi": "बङ्गोपसागरः",
        "term_en": "Bangopasagarah",
        "pronunciation_hi": "बङ्गोपसागरः",
        "definition_hi": "बंगाल की खाड़ी (गङ्गा नदी अनुच्छेद हेतु उपयोगी)।",
        "definition_en": "Bay of Bengal."
      }
    ],
    "quick_check": {
      "q_hi": "बिहार बोर्ड कक्षा 10 संस्कृत परीक्षा में अनुच्छेद-लेखन कितने अंकों का होता है और उसमें कितने वाक्य लिखने होते हैं?",
      "q_en": "How many marks and sentences are required for Sanskrit Paragraph Writing in BSEB Class 10?",
      "answer_hi": "**7 अंक** का होता है और उसमें **7 शुद्ध संस्कृत वाक्य** लिखने होते हैं।",
      "answer_en": "**7 marks** requiring **7 clean Sanskrit sentences**."
    }
  }
]$json$::jsonb,
  $json${
  "important_formulas": [],
  "key_dates_or_facts": [
    {
      "tag": "परीक्षा संरचना",
      "fact_hi": "कुल 100 अंक = खण्ड-अ (50M OMR) + खण्ड-ब (13M गद्यांश + 8M पत्र + 7M अनुच्छेद + 6M अनुवाद + 16M हिंदी लघु प्रश्न)।",
      "fact_en": "50M Objective + 50M Subjective (13+8+7+6+16)."
    },
    {
      "tag": "कर्ता-क्रिया मेल",
      "fact_hi": "सः/बालकः -> त्/ति, तौ -> तः, ते -> न्ति | त्वम् -> सि | अहम् -> मि | वयम् -> मः।",
      "fact_en": "Person & Number of verb must strictly match subject."
    },
    {
      "tag": "पत्र-लेखन मंत्र",
      "fact_hi": "प्रधानाध्यापक: सेवायाम्... महोदय/सविनयं निवेदनम् | पिता: पूज्य पितृवर, सादरं प्रणामाः।",
      "fact_en": "Use standard salutations and short 3-line body."
    },
    {
      "tag": "अपठित गद्यांश",
      "fact_hi": "एकपदेन = 1 शब्द; पूर्णवाक्येन = गद्यांश का पूरा वाक्य; प्रश्न की विभक्ति के समान उत्तर की विभक्ति।",
      "fact_en": "Match question Vibhakti strictly in Ekapadena/Purnavakyena."
    }
  ],
  "common_bseb_mistakes": [
    {
      "mistake_hi": "\"अहम्\" के साथ प्रथम पुरुष (\"अहं पठति\" या \"अहं अस्ति\") लगा देना।",
      "mistake_en": "Pairing \"Aham\" with 3rd person \"pathati/asti\".",
      "fix_hi": "अहम् (मैं) के साथ सदैव **उत्तम पुरुष एकवचन (-मि)** लगता है → **अहं पठामि / अहम् अस्मि**!",
      "fix_en": "\"Aham\" ALWAYS takes 1st person singular (-mi): **Aham pathami / asmi**!"
    },
    {
      "mistake_hi": "एकपदेन उत्तर में भी पूरा बड़ा पैराग्राफ या वाक्य लिख देना।",
      "mistake_en": "Writing full sentences under Ekapadena.",
      "fix_hi": "**एकपदेन** में केवल **1 शब्द** लिखें; **पूर्णवाक्येन** में ही पूरा वाक्य लिखें!",
      "fix_en": "Ekapadena = 1 word ONLY; Purnavakyena = full sentence."
    }
  ],
  "high_yield_pyq_topics": [
    {
      "topic_hi": "6-अंकीय हिन्दी से संस्कृत अनुवाद (लकार एवं कारक आधारित)",
      "topic_en": "Hindi-to-Sanskrit 6M Translation",
      "years": [
        "2021",
        "2023",
        "2024"
      ],
      "expected_marks": 6
    },
    {
      "topic_hi": "प्रधानाध्यापक/पिता पत्र (8M) एवं 7-वाक्य अनुच्छेद (7M)",
      "topic_en": "Letter Writing & 7-Line Paragraph",
      "years": [
        "2020",
        "2022",
        "2024"
      ],
      "expected_marks": 15
    }
  ]
}$json$::jsonb,
  $json${"hindi_reviewed":true,"english_reviewed":true,"visuals_count":4,"analogy_count":4,"bseb_pyq_mapped":true,"syllabus_year":"2026-27"}$json$::jsonb,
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
  'bseb-10-san-ch16',
  3,
  'छात्र 9-खाना कर्ता-क्रिया चक्र से शुद्ध संस्कृत अनुवाद कर सकेंगे, तीन प्रारूपों में संस्कृत पत्र व 7-वाक्य अनुच्छेद लिख सकेंगे तथा 13-अंकीय गद्यांश हल कर सकेंगे।',
  'Students will apply the 9-cell conjugation matrix to translate accurately, write Sanskrit letters & 7-line paragraphs, and solve unseen passages.',
  $json$[
  {
    "period_no": 1,
    "duration_mins": 40,
    "phase_hi": "9-खाना कर्ता-क्रिया चक्र व 5 लकारों से 10 अनुवाद अभ्यास",
    "phase_en": "Period 1: 9-Cell Conjugation Grid & Live Translation Drill",
    "teacher_action_hi": "ब्लैकबोर्ड पर 3×3 की तालिका बनाकर 1–9 तक नंबर लिखें। दिखाएँ कि सः #1 है तो पठति #1, त्वम् #4 तो पठसि #4, अहम् #7 तो पठामि #7! फिर 8 बोर्ड PYQ अनुवाद हल कराएँ।",
    "teacher_action_en": "Draw the 3×3 grid numbered 1–9 to teach foolproof person-number agreement, then solve 8 board translations together.",
    "student_check_hi": "तीनों पुरुषों के 1-1 वाक्य बोलकर भरवाएँ: सः _____, त्वं _____, अहं _____।",
    "student_check_en": "Check agreement across Sah, Tvam, and Aham."
  },
  {
    "period_no": 2,
    "duration_mins": 40,
    "phase_hi": "संस्कृत पत्र-लेखन के 4 अंग व दोनों बोर्ड टेम्पलेट्स",
    "phase_en": "Period 2: 4-Part Sanskrit Letter Format & Guided Practice",
    "teacher_action_hi": "प्रधानाध्यापक को अवकाश पत्र और पिता को पुस्तक-क्रयार्थ पत्र का ढाँचा बोर्ड पर लिखकर प्रत्येक भाग के अंक (1 + 1 + 1.5 + 0.5) समझाएँ।",
    "teacher_action_en": "Present the Leave Application and Father Letter templates on board with marking breakup.",
    "student_check_hi": "छात्रों से अपनी कॉपी में केवल \"सेवायाम्\" और \"विषयः\" पंक्ति शुद्ध लिखवाकर जाँचें।",
    "student_check_en": "Inspect students’ Sevayam header and Vishayah lines for Visarga/Halant."
  },
  {
    "period_no": 3,
    "duration_mins": 40,
    "phase_hi": "7-वाक्य अनुच्छेद (विद्यालय/गङ्गा) एवं 13M अपठित गद्यांश कुञ्जी",
    "phase_en": "Period 3: 7-Sentence Paragraph Lab & Unseen Passage Drill",
    "teacher_action_hi": "एक छोटा 4-पंक्ति का संस्कृत गद्यांश बोर्ड पर लिखकर कः, कस्य, कुत्र प्रश्नों के एकपदेन व पूर्णवाक्येन उत्तर निकलवाएँ और \"अस्माकं विद्यालयः\" के 7 छोटे वाक्य लिखवाएँ।",
    "teacher_action_en": "Solve a sample 4-line unseen passage matching question Vibhaktis and draft the 7-line School essay.",
    "student_check_hi": "हर छात्र से गद्यांश का समुचित शीर्षक (Title) पूछें।",
    "student_check_en": "Ask students to propose a suitable 1–2 word Sanskrit title."
  }
]$json$::jsonb,
  $json$[
  {
    "heading_hi": "ब्लैकबोर्ड 34-अंक रचना महामन्त्र",
    "heading_en": "Blackboard 34-Mark Section-B Key",
    "points_hi": [
      "9-खाना नियम: सः(ति), तौ(तः), ते(न्ति) | त्वम्(सि), युवाम्(थः), यूयम्(थ) | अहम्(मि), आवाम्(वः), वयम्(मः)",
      "5 लकार (पठ्): लट् (पठति) | लृट् (पठिष्यति) | लङ् (अपठत्) | लोट् (पठतु/पठ) | विधिलिङ् (पठेत्)",
      "पत्र-लेखन (8M): सेवायाम्, श्रीमन्तः प्रधानाध्यापकमहोदयाः... विषयः... सविनयं निवेदनम् अस्ति यत्...",
      "अनुच्छेद (7M): 7 छोटे सरल वाक्य (अस्माकं विद्यालयः / गङ्गा / पाटलिपुत्रम् / हिमालयः / कालिदासः)"
    ],
    "points_en": [
      "3x3 Subject-Verb Grid across Lat, Lrit, Lang, Lot, Vidhiling",
      "4-part Principal & Father letter formats (4+4=8M)",
      "7 short clean lines for Essays (7M) + Vibhakti matching for Passages (13M)"
    ]
  }
]$json$::jsonb,
  $json$[
  {
    "title_hi": "मेरा स्कूल — 7 शुद्ध संस्कृत वाक्य निर्माण (समूह गतिविधि)",
    "title_en": "Build Your Own 7-Line School Essay Together",
    "materials_hi": "ब्लैकबोर्ड और अभ्यास कॉपी",
    "materials_en": "Chalkboard & notebooks",
    "steps_hi": "7 छात्र क्रम से अपने विद्यालय के बारे में 1-1 सरल संस्कृत वाक्य बोलें और पूरी कक्षा बोर्ड पर मिलाकर देखे कि किस वाक्य में क्या सुधार होगा।",
    "steps_en": "7 students each contribute 1 simple sentence on their school while peers verify verb endings."
  }
]$json$::jsonb,
  $json$[
  {
    "level": "FOUNDATION",
    "task_hi": "\"पठ्\" या \"गम्\" धातु के सभी पाँच लकारों में 9-खाना तालिका कॉपी में लिखें।",
    "task_en": "Write the 9-cell conjugation grid for \"Path\" or \"Gam\" in all 5 Lakaras."
  },
  {
    "level": "BOARD",
    "task_hi": "प्रधानाध्यापक को 2 दिन के अवकाश का संस्कृत आवेदन-पत्र और 6 हिन्दी वाक्यों का संस्कृत अनुवाद लिखें।",
    "task_en": "Write the 2-day leave application in Sanskrit and translate 6 sentences."
  },
  {
    "level": "CHALLENGE",
    "task_hi": "\"अस्माकं विद्यालयः\" अथवा \"गङ्गा नदी\" पर बिना देखे 7 शुद्ध संस्कृत वाक्यों का अनुच्छेद लिखें।",
    "task_en": "Write a clean 7-sentence Sanskrit paragraph on Asmakam Vidyalayah or Ganga Nadi."
  }
]$json$::jsonb,
  $json$[
  {
    "misconception_hi": "छात्र पत्र-लेखन में अपना वास्तविक नाम व रोल नंबर लिख देते हैं या हिंदी शब्दों के पीछे केवल विसर्ग लगाकर संस्कृत बना देते हैं।",
    "misconception_en": "Students write real personal names or tack Visarga onto Hindi words instead of real Sanskrit.",
    "correction_hi": "बोर्ड परीक्षा में **क, ख, ग** या निर्धारित काल्पनिक नाम लिखें, तथा सही संस्कृत क्रिया व शब्द (*अस्मि, वर्तते, क्रेतुम्, अनुगृह्णन्तु*) प्रयुक्त करें।",
    "correction_en": "Use placeholders like क, ख, ग in exams and authentic Sanskrit verbs/vocabulary."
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
    '10000009-0008-4000-8000-000000000001', 'bseb-10-sil-san', 'bseb-10-san-ch16', 'कर्ता-क्रिया पुरुष मिलान', 'PRACTICE', 'FLASHCARD', 'FOUNDATION', 'BSEB 2023',
    'लट् लकार में सः, ते, त्वम्, अहम् और वयम् के साथ क्रिया का अंतिम प्रत्यय क्या लगता है?',
    'State the Present Tense (Lat Lakara) verb endings for Sah, Te, Tvam, Aham, and Vayam.',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "FLASHCARD",
  "front_hi": "सः · ते · त्वम् · अहम् · वयम् — लट् लकार में प्रत्येक के साथ \"पठ्\" धातु का रूप बताएँ।",
  "front_en": "Conjugate \"Path\" (to read) for Sah, Te, Tvam, Aham, and Vayam in Present Tense.",
  "back_hi": "सः पठति · ते पठन्ति · त्वं पठसि · अहं पठामि · वयं पठामः।",
  "back_en": "Sah pathati · Te pathanti · Tvam pathasi · Aham pathami · Vayam pathamah.",
  "pronunciation_hi": "प-ठ-ति · प-ठ-न्ति · प-ठ-सि · प-ठा-मि · प-ठा-मः",
  "mnemonic_hi": "प्रथम: ति-तः-न्ति · मध्यम: सि-थः-थ · उत्तम: मि-वः-मः!",
  "mnemonic_en": "Formula: ti-tah-nti | si-thah-tha | mi-vah-mah!"
}$json$::jsonb,
    true
  ),
  (
    '10000009-0008-4000-8000-000000000002', 'bseb-10-sil-san', 'bseb-10-san-ch16', 'पाँचों लकार पहचान', 'PRACTICE', 'FLASHCARD', 'FOUNDATION', NULL,
    'पाँच प्रमुख लकार कौन-से हैं और किस काल/अर्थ में प्रयुक्त होते हैं?',
    'Name the 5 essential Lakaras and the tense/mood each expresses.',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "FLASHCARD",
  "front_hi": "लट् · लृट् · लङ् · लोट् · विधिलिङ् — प्रत्येक का काल/अर्थ और एक उदाहरण बताएँ।",
  "front_en": "Give tense/mood and one example each for Lat, Lrit, Lang, Lot, and Vidhiling.",
  "back_hi": "लट् (वर्तमान: पठति) · लृट् (भविष्यत्: पठिष्यति) · लङ् (भूत: अपठत्) · लोट् (आज्ञा: पठतु) · विधिलिङ् (चाहिए: पठेत्)।",
  "back_en": "Lat (Present: pathati) · Lrit (Future: pathishyati) · Lang (Past: apathat) · Lot (Order: pathatu) · Vidhiling (Should: pathet).",
  "pronunciation_hi": "ल-ट् · लृ-ट् · ल-ङ् · लो-ट् · वि-धि-लि-ङ्",
  "mnemonic_hi": "आज्ञा = लोट् (अंत में -तु/अ); चाहिए = विधिलिङ् (ऊपर ए की मात्रा -एत्)!",
  "mnemonic_en": "Look for \"a-\" prefix in Lang (past), \"-ishya-\" in Lrit (future), and \"-et\" in Vidhiling!"
}$json$::jsonb,
    true
  ),
  (
    '10000009-0008-4000-8000-000000000003', 'bseb-10-sil-san', 'bseb-10-san-ch16', 'बोर्ड अनुवाद मिलान', 'PRACTICE', 'MATCH_PAIRS', 'FOUNDATION', 'BSEB 2024',
    'हिन्दी वाक्यों को उनके 100% शुद्ध संस्कृत अनुवाद से सुमेलित करें:',
    'Match each Hindi board sentence with its exact Sanskrit translation:',
    NULL, NULL,
    'कारक, वचन और लकार ध्यान से मिलाएँ।', 'Check Vibhakti and Lakara endings carefully.',
    'चारों वाक्य BSEB मैट्रिक के सर्वाधिक दोहराए जाने वाले अनुवाद हैं।', 'All 4 match classic BSEB Section B translations.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "MATCH_PAIRS",
  "instruction_hi": "सही संस्कृत अनुवाद मिलाएँ",
  "instruction_en": "Match Hindi sentences to Sanskrit translations",
  "pairs": [
    {
      "id": "s16-m1",
      "left_hi": "गंगा हिमालय से निकलती है।",
      "left_en": "Ganga rises from Himalayas.",
      "right_hi": "गङ्गा हिमालयात् प्रभवति।",
      "right_en": "Ganga Himalayat prabhavati."
    },
    {
      "id": "s16-m2",
      "left_hi": "गाँव के चारों ओर वृक्ष हैं।",
      "left_en": "Trees surround the village.",
      "right_hi": "ग्रामं परितः वृक्षाः सन्ति।",
      "right_en": "Gramam paritah vrikshah santi."
    },
    {
      "id": "s16-m3",
      "left_hi": "मुझे संस्कृत अच्छी लगती है।",
      "left_en": "I like Sanskrit.",
      "right_hi": "मह्यं संस्कृतं रोचते।",
      "right_en": "Mahyam Sanskritam rochate."
    },
    {
      "id": "s16-m4",
      "left_hi": "मैं संस्कृत पढ़ता हूँ।",
      "left_en": "I read Sanskrit.",
      "right_hi": "अहं संस्कृतं पठामि।",
      "right_en": "Aham Sanskritam pathami."
    }
  ]
}$json$::jsonb,
    true
  ),
  (
    '10000009-0008-4000-8000-000000000004', 'bseb-10-sil-san', 'bseb-10-san-ch16', 'अनुवाद निर्माण 1', 'PRACTICE', 'SENTENCE_BUILDER', 'FOUNDATION', 'BSEB 2023',
    'संस्कृत अनुवाद बनाएँ: "मैं कल घर जाऊँगा।" (लृट् लकार — भविष्यत् काल)',
    'Build the Future Tense Sanskrit translation: "I shall go home tomorrow."',
    NULL, NULL,
    'आने वाला कल = "श्वः"; कर्ता "अहं" के साथ उत्तम पुरुष "गमिष्यामि" रखें!', 'Tomorrow = "श्वः"; pair "अहं" with 1st person future "गमिष्यामि".',
    'श्वः = आने वाला कल (ह्यः = बीता हुआ कल)। शुद्ध वाक्य: "अहं श्वः गृहं गमिष्यामि"।', 'Correct translation: "अहं श्वः गृहं गमिष्यामि".',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SENTENCE_BUILDER",
  "prompt_hi": "मैं कल (आने वाला कल) घर जाऊँगा।",
  "prompt_en": "Build this Future Tense (Lrit Lakara) board translation",
  "grammar_formula": "उत्तम पुरुष (अहम्) + अव्यय (श्वः) + कर्म (गृहम्) + लृट् (-इष्यामि)",
  "tokens": [
    "अहं",
    "श्वः",
    "गृहं",
    "गमिष्यामि"
  ],
  "distractors": [
    "ह्यः",
    "गमिष्यति"
  ],
  "correct_sentence": "अहं श्वः गृहं गमिष्यामि",
  "pronunciation_hi": "अ-हं श्वः गृ-हं ग-मि-ष्या-मि"
}$json$::jsonb,
    true
  ),
  (
    '10000009-0008-4000-8000-000000000005', 'bseb-10-sil-san', 'bseb-10-san-ch16', 'अनुच्छेद वाक्य 2', 'PRACTICE', 'SENTENCE_BUILDER', 'BOARD', NULL,
    'अनुच्छेद हेतु शुद्ध संस्कृत वाक्य बनाएँ: "हम सब को सदा सत्य बोलना चाहिए।" (विधिलिङ्)',
    'Assemble the Potential Mood (Vidhiling) sentence: "We all should always speak the truth."',
    NULL, NULL,
    'कर्ता "वयं" के साथ उत्तम पुरुष बहुवचन विधिलिङ् क्रिया "वदेम" जोड़ें।', 'Pair "वयं" with 1st person plural Vidhiling "वदेम".',
    'शुद्ध वाक्य: "वयं सदा सत्यं वदेम"।', 'Exact sentence: "वयं सदा सत्यं वदेम".',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SENTENCE_BUILDER",
  "prompt_hi": "हम सबको सदा सत्य बोलना चाहिए। (विधिलिङ् लकार)",
  "prompt_en": "Build this Vidhiling sentence for Sanskrit essays & translation",
  "grammar_formula": "उत्तम बहुवचन (वयम्) + अव्यय (सदा) + कर्म (सत्यम्) + विधिलिङ् (वदेम)",
  "tokens": [
    "वयं",
    "सदा",
    "सत्यं",
    "वदेम"
  ],
  "distractors": [
    "वदेत्",
    "वदामः"
  ],
  "correct_sentence": "वयं सदा सत्यं वदेम",
  "pronunciation_hi": "व-यं स-दा स-त्यं व-दे-म"
}$json$::jsonb,
    true
  ),
  (
    '10000009-0008-4000-8000-000000000006', 'bseb-10-sil-san', 'bseb-10-san-ch16', 'पत्र-लेखन व अनुवाद लैब', 'PRACTICE', 'SCENARIO_LAB', 'BOARD', 'BSEB 2024',
    'प्रधानाध्यापक को 2 दिन के अवकाश के संस्कृत आवेदन-पत्र की सबसे शुद्ध आरम्भिक पंक्ति व निवेदन चुनें:',
    'Pick the 100% error-free opening and request line for a Sanskrit leave application to your Principal:',
    NULL, NULL,
    'सेवायाम्, प्रधानाध्यापकमहोदयाः, अहम् + अस्मि, तथा दिनद्वयस्य अवकाशं जाँचें।', 'Verify "Sevayam", "aham... asmi", and "dinadvayasya avakasham".',
    'सही विभक्ति, संबोधन व कर्ता-क्रिया मिलान (*अहं... अस्मि*) केवल इसी प्रारूप में शुद्ध है।', 'Clean Sevayam header + proper 1st-person verb "asmi" earns full 4/4.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SCENARIO_LAB",
  "variant": "EMAIL_COMPOSER",
  "scene_title_hi": "बोर्ड पत्र-लेखन जाँच: प्रधानाध्यापक को अवकाश प्रार्थना-पत्र",
  "scene_title_en": "Letter Check: Sanskrit Leave Application to Principal",
  "prompt_hi": "निम्न में से कौन-सा संस्कृत पत्र-अंश पूरे 4/4 अंक दिलाने योग्य पूर्णतः शुद्ध है?",
  "prompt_en": "Select the error-free formal Sanskrit application excerpt:",
  "scene_diagram": null,
  "choices": [
    {
      "id": "c1",
      "icon": "FileText",
      "label_hi": "सेवायां, श्रीमान् प्रधानाध्यापक, मम नाम मोहन अस्ति अहं न गच्छति।",
      "label_en": "Sevayam... aham na gachchhati (wrong verb person)."
    },
    {
      "id": "c2",
      "icon": "PenTool",
      "label_hi": "पूज्य पितृवर प्रधानाध्यापक महोदय, अत्र कुशलं तत्रास्तु।",
      "label_en": "Uses father salutation for school Principal."
    },
    {
      "id": "c3",
      "icon": "Mail",
      "label_hi": "प्रिय मित्र प्रधानाध्यापक, दो दिन का छुट्टी देहि।",
      "label_en": "Treats Principal as friend with mixed Hindi."
    },
    {
      "id": "c4",
      "icon": "Sparkles",
      "label_hi": "सेवायाम्, श्रीमन्तः प्रधानाध्यापकमहोदयाः — सविनयं निवेदनम् अस्ति यत् अहं ज्वरेण पीड़ितः अस्मि। कृपया दिनद्वयस्य अवकाशं दत्त्वा अनुगृह्णन्तु।",
      "label_en": "Sevayam, Shrimantah Pradhanadhyapakah — humbly submit I have fever; kindly grant two days’ leave."
    }
  ],
  "correct_choice_id": "c4"
}$json$::jsonb,
    true
  ),
  (
    '10000009-0008-4000-8000-000000000007', 'bseb-10-sil-san', 'bseb-10-san-ch16', 'धातु व पुरुष MCQ', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB 2023',
    '"अहं संस्कृतं ____।" — इस वाक्य के रिक्त स्थान में सही क्रियापद कौन-सा होगा?',
    'Fill the blank: "Aham Sanskritam _____."',
    $json$[{"key":"A","text_hi":"पठामि","text_en":"Pathami"},{"key":"B","text_hi":"पठति","text_en":"Pathati"},{"key":"C","text_hi":"पठसि","text_en":"Pathasi"},{"key":"D","text_hi":"पठन्ति","text_en":"Pathanti"}]$json$::jsonb, 'A',
    'कर्ता "अहम्" उत्तम पुरुष एकवचन है।', 'Subject "Aham" (I) belongs to Uttama Purusha singular.',
    'उत्तम पुरुष एकवचन कर्ता "अहम्" के साथ सदैव **पठामि** लगता है।', '"Aham" always takes 1st person singular "-ami": Pathami.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000009-0008-4000-8000-000000000008', 'bseb-10-sil-san', 'bseb-10-san-ch16', 'लकार पहचान MCQ', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB 2022',
    '"अपठत्" और "गमिष्यति" किस-किस लकार के रूप हैं?',
    'Which Lakaras do "Apathat" and "Gamishyati" belong to respectively?',
    $json$[{"key":"A","text_hi":"लट् और लोट्","text_en":"Lat and Lot"},{"key":"B","text_hi":"लङ् (भूतकाल) और लृट् (भविष्यत्काल)","text_en":"Lang (Past) and Lrit (Future)"},{"key":"C","text_hi":"विधिलिङ् और लट्","text_en":"Vidhiling and Lat"},{"key":"D","text_hi":"लोट् और विधिलिङ्","text_en":"Lot and Vidhiling"}]$json$::jsonb, 'B',
    'शुरू में "अ-" भूतकाल का और बीच में "-इष्य-" भविष्यत् काल का चिह्न है!', 'Prefix "a-" = past; infix "-ishya-" = future.',
    'अपठत् = **लङ् लकार** (भूतकाल) और गमिष्यति = **लृट् लकार** (भविष्यत् काल)।', 'Apathat is Lang (Past); Gamishyati is Lrit (Future).',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000009-0008-4000-8000-000000000009', 'bseb-10-sil-san', 'bseb-10-san-ch16', 'धातु वचन MCQ', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2024',
    '"तुम पढ़ो" (आज्ञा अर्थ) का शुद्ध संस्कृत अनुवाद क्या होगा?',
    'Choose the correct Sanskrit translation of imperative "You read! (Tvam...)":',
    $json$[{"key":"A","text_hi":"त्वं पठति","text_en":"Tvam pathati"},{"key":"B","text_hi":"त्वं पठतु","text_en":"Tvam pathatu"},{"key":"C","text_hi":"त्वं पठेः","text_en":"Tvam patheh"},{"key":"D","text_hi":"त्वं पठ","text_en":"Tvam patha"}]$json$::jsonb, 'D',
    'लोट् लकार मध्यम पुरुष एकवचन में बिना विसर्ग-हलन्त के मूल धातु! ', 'Lot Lakara 2nd person singular has bare stem.',
    'लोट् लकार मध्यम पुरुष एकवचन में "पठ" बनता है: **त्वं पठ** (तुम पढ़ो)!', 'Imperative 2nd singular of Path is "Patha": Tvam patha.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000009-0008-4000-8000-000000000010', 'bseb-10-sil-san', 'bseb-10-san-ch16', 'विधिलिङ् MCQ', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2021',
    '"बच्चों को प्रतिदिन पढ़ना चाहिए" — यहाँ "पढ़ना चाहिए" के लिए किस लकार का प्रयोग होगा?',
    'Which Lakara translates "ought to / should" in Sanskrit sentences?',
    $json$[{"key":"A","text_hi":"लृट् लकार","text_en":"Lrit"},{"key":"B","text_hi":"लङ् लकार","text_en":"Lang"},{"key":"C","text_hi":"विधिलिङ् लकार","text_en":"Vidhiling Lakara"},{"key":"D","text_hi":"लट् लकार","text_en":"Lat"}]$json$::jsonb, 'C',
    '"पठेत् / पठेयुः / वदेम" — प्रेरणा व चाहिए अर्थ वाला लकार।', 'The mood expressing "should / ought to".',
    '"चाहिए" या नैतिक कर्तव्य के अर्थ में सदैव **विधिलिङ् लकार** प्रयुक्त होता है।', 'Vidhiling Lakara expresses obligation ("should").',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000009-0008-4000-8000-000000000011', 'bseb-10-sil-san', 'bseb-10-san-ch16', 'अनुवाद अशुद्धि शोधन MCQ', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2023',
    'हिन्दी से संस्कृत अनुवाद के चार विकल्पों में कौन-सा पूरी तरह शुद्ध है?',
    'Choose the completely accurate Sanskrit translation of "Trees are around the village":',
    $json$[{"key":"A","text_hi":"ग्रामस्य परितः वृक्षः अस्ति","text_en":"Gramasya paritah vrikshah asti"},{"key":"B","text_hi":"ग्रामे परितः वृक्षौ सन्ति","text_en":"Grame paritah vrikshau santi"},{"key":"C","text_hi":"ग्रामात् परितः वृक्षाः अस्ति","text_en":"Gramat paritah vrikshah asti"},{"key":"D","text_hi":"ग्रामं परितः वृक्षाः सन्ति","text_en":"Gramam paritah vrikshah santi"}]$json$::jsonb, 'D',
    '"परितः" के साथ द्वितीया (ग्रामम्) और बहुवचन "वृक्षाः सन्ति" जाँचें!', 'Paritah requires 2nd case (Gramam) and plural agreement (vrikshah santi).',
    'अभितः-परितः द्वितीया नियम से **ग्रामम्**, तथा बहुवचन "पेड़ हैं" के लिए **वृक्षाः सन्ति** शुद्ध है।', 'Gramam paritah vrikshah santi satisfies both Karaka and number agreement.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000009-0008-4000-8000-000000000012', 'bseb-10-sil-san', 'bseb-10-san-ch16', 'अपठित गद्यांश नियम MCQ', 'PRACTICE', 'MCQ', 'TOPPER', 'BSEB 2024',
    'बिहार बोर्ड के अपठित गद्यांश प्रश्न में यदि "कस्मात् गङ्गा प्रभवति? (एकपदेन उत्तरत)" पूछा जाए, तो पूरे अंक के लिए उत्तर कैसे लिखना चाहिए?',
    'If an Unseen Passage asks "Kasmat Ganga prabhavati? (Ekapadena uttarata)", how should you write the answer for full marks?',
    $json$[{"key":"A","text_hi":"केवल एक पद: \"हिमालयात्\"","text_en":"Strictly one word in matching case: \"Himalayat\""},{"key":"B","text_hi":"पूरे पांच वाक्यों का पैराग्राफ लिखकर","text_en":"Write a 5-line paragraph"},{"key":"C","text_hi":"केवल हिंदी में \"हिमालय से\" लिखकर","text_en":"Write in Hindi instead of Sanskrit"},{"key":"D","text_hi":"हिमालयः (प्रथमा विभक्ति में) लिखकर","text_en":"Write in wrong 1st case \"Himalayah\""}]$json$::jsonb, 'A',
    '"एकपदेन" का अर्थ = 1 शब्द, और विभक्ति वही जो प्रश्न ("कस्मात्" — पञ्चमी) में हो!', 'One word only, matching the Panchami ending "-at" of "Kasmat".',
    'एकपदेन निर्देश में केवल 1 संस्कृत शब्द और वह भी प्रश्न ("कस्मात्" = पञ्चमी) की विभक्ति के अनुसार **"हिमालयात्"** लिखना सर्वोत्तम है।', 'Ekapadena requires one word matching the question’s case ending: "Himalayat".',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000009-0008-4000-8000-000000000013', 'bseb-10-sil-san', 'bseb-10-san-ch16', 'Exam Pool: पत्र-लेखन नियम', 'EXAM_ONLY', 'MCQ', 'BOARD', 'BSEB 2022',
    'पिताजी को संस्कृत पत्र लिखते समय सबसे उपयुक्त सादर सम्बोधन कौन-सा है?',
    'Which salutation is most appropriate when writing a Sanskrit letter to your father?',
    $json$[{"key":"A","text_hi":"सेवायां श्रीमन्तः प्रधानाध्यापक","text_en":"To the Principal"},{"key":"B","text_hi":"प्रिय सखे / मित्र","text_en":"Dear friend"},{"key":"C","text_hi":"पूज्य पितृवर! सादरं प्रणामाः।","text_en":"Respected Father, respectful salutations"},{"key":"D","text_hi":"आज्ञाकारी छात्रः महोदय","text_en":"Obedient student sir"}]$json$::jsonb, 'C',
    'माता-पिता या गुरुजनों के लिए आदरसूचक संबोधन व सादर प्रणाम।', 'Reverent salutation to one’s father.',
    'पिताजी को लिखे पत्र में **"पूज्य पितृवर, सादरं प्रणामाः"** सर्वाधिक शुद्ध और प्रतिष्ठित प्रारूप है।', 'Pujya Pitrivara, sadaram pranamah is the classic formal salutation to one’s father.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000009-0008-4000-8000-000000000014', 'bseb-10-sil-san', 'bseb-10-san-ch16', 'Exam Pool: बोर्ड परीक्षा अंक', 'EXAM_ONLY', 'MCQ', 'TOPPER', 'BSEB 2024',
    'BSEB कक्षा 10 संस्कृत परीक्षा के खंड-ब में पत्र-लेखन एवं अनुच्छेद-लेखन क्रमशः कितने-कितने अंकों के आते हैं?',
    'How many marks are allotted to Sanskrit Letter Writing and 7-Line Paragraph Writing respectively in BSEB Class 10?',
    $json$[{"key":"A","text_hi":"5 और 5 अंक","text_en":"5 and 5"},{"key":"B","text_hi":"8 अंक (2 पत्र × 4) और 7 अंक (7 वाक्य)","text_en":"8 marks (2 letters x 4) and 7 marks (7 sentences)"},{"key":"C","text_hi":"10 और 10 अंक","text_en":"10 and 10"},{"key":"D","text_hi":"4 और 3 अंक","text_en":"4 and 3"}]$json$::jsonb, 'B',
    'पत्र 2 लिखने होते हैं (4+4=8) और अनुच्छेद में 7 वाक्य = 7 अंक!', 'Two 4-mark letters plus one 7-sentence paragraph.',
    'बिहार बोर्ड के आधिकारिक ब्लूप्रिंट के अनुसार **पत्र-लेखन 8 अंक (2×4)** तथा **अनुच्छेद-लेखन 7 अंक (7 वाक्य)** का होता है।', 'BSEB Section B allocates 8 marks for 2 letters and 7 marks for a 7-line paragraph.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000009-0008-4000-8000-000000000015', 'bseb-10-sil-san', 'bseb-10-san-ch16', '6-वाक्य अनुवाद अभ्यास (2 अंक/रचना)', 'PRACTICE', 'SHORT_2M', 'BOARD', 'BSEB 2024',
    'निम्नलिखित चार हिन्दी वाक्यों का शुद्ध संस्कृत में अनुवाद करें: (1) सज्जन धर्म बोलते हैं। (2) मैं कल गाँव जाऊँगा। (3) मोहन के साथ सोहन जाता है। (4) मुझे पुस्तक अच्छी लगती है।',
    'Translate all 4 sentences accurately into Sanskrit: (1) Virtuous people speak Dharma. (2) I will go to the village tomorrow. (3) Sohan goes with Mohan. (4) I like the book.',
    NULL, NULL,
    'बहुवचन "-न्ति", लृट् "गमिष्यामि", सहार्थे तृतीया "मोहनेन", तथा रुच्यर्थ चतुर्थी "मह्यम्" लगाएँ।', 'Apply plural verb, future tense, 3rd case with Saha, and 4th case with Rochate.',
    NULL, NULL,
    '1. सज्जन धर्म बोलते हैं → **सज्जनाः धर्मं वदन्ति।**
2. मैं कल गाँव जाऊँगा → **अहं श्वः ग्रामं गमिष्यामि।**
3. मोहन के साथ सोहन जाता है → **मोहनेन सह सोहनः गच्छति।**
4. मुझे पुस्तक अच्छी लगती है → **मह्यं पुस्तकं रोचते।**', '1. **Sajjanah dharmam vadanti.**
2. **Aham shvah gramam gamishyami.**
3. **Mohanena saha Sohanah gachchhati.**
4. **Mahyam pustakam rochate.**',
    $json$[{"cue_hi":"सज्जनाः वदन्ति · अहं गमिष्यामि","cue_en":"Plural & future tense agreement"},{"cue_hi":"मोहनेन सह · मह्यं रोचते","cue_en":"3rd case (Saha) & 4th case (Rochate)"}]$json$::jsonb,
    $json$[{"step_no":1,"marks":1,"criterion_hi":"वाक्य 1 व 2 का शुद्ध पुरुष-वचन अनुवाद (0.5 + 0.5)","criterion_en":"Correct translation of sentences 1 & 2"},{"step_no":2,"marks":1,"criterion_hi":"वाक्य 3 (सह तृतीया) व 4 (रुच् चतुर्थी) का शुद्ध अनुवाद (0.5 + 0.5)","criterion_en":"Correct Karaka translation of sentences 3 & 4"}]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000009-0008-4000-8000-000000000016', 'bseb-10-sil-san', 'bseb-10-san-ch16', 'पूर्ण संस्कृत पत्र + अनुच्छेद (5/8/7 अंक अभ्यास)', 'PRACTICE', 'LONG_5M', 'TOPPER', 'BSEB 2023',
    'अपने विद्यालय के प्रधानाध्यापक को 2 दिन के अवकाश के लिए एक पूर्ण संस्कृत आवेदन-पत्र लिखें (अथवा "अस्माकं विद्यालयः" पर 7 वाक्य लिखें)।',
    'Write a complete, board-ready Sanskrit leave application to your Principal for 2 days (or a 7-line Sanskrit paragraph on Asmakam Vidyalayah).',
    NULL, NULL,
    'सेवायाम्, प्रधानाध्यापकमहोदयाः, विषयः, महाशय-सविनयं निवेदनम्, कारण, छुट्टी निवेदन व भवतः आज्ञाकारी शिष्यः सब लिखें।', 'Include all 4 formal sections cleanly with correct Visarga and Halant.',
    NULL, NULL,
    '**सेवायाम्,**
श्रीमन्तः प्रधानाध्यापकमहोदयाः,
उच्च माध्यमिक विद्यालयः, कापरपुरा।

**विषयः — दिनद्वयस्य अवकाशार्थम् आवेदनपत्रम्।**

**महाशय,**
सविनयं निवेदनम् अस्ति यत् अहम् अद्य ज्वरेण पीड़ितः अस्मि। अतः विद्यालयम् आगन्तुम् असमर्थः अस्मि। कृपया दिनद्वयस्य (द्वयोः दिनयोः) अवकाशं दत्त्वा माम् अनुगृह्णन्तु।

सधन्यवादः।
**भवतः आज्ञाकारी शिष्यः**
क, ख, ग
कक्षा — दशमी', 'Complete Sanskrit model letter:

*Sevayam,*
*Shrimantah Pradhanadhyapakah,*
*Uchcha Madhyamika Vidyalayah, Kaparpura.*

*Vishayah — Dinadvayasya avakashartham avedanapatram.*

*Mahashaya,*
*Savinayam nivedanam asti yat aham adya jvarena piditah asmi. Atah vidyalayam agantum asamarthah asmi. Kripaya dinadvayasya avakasham dattva mam anugrihnantu.*

*Bhavatah ajnakari shishyah (Ka, Kha, Ga), Class X.*',
    $json$[{"cue_hi":"सेवायाम् + प्रधानाध्यापक + विद्यालय","cue_en":"Top addressee header"},{"cue_hi":"विषयः (अवकाशार्थम्) + महाशय","cue_en":"Subject & salutation"},{"cue_hi":"ज्वरेण पीड़ितः + अवकाशं दत्त्वा अनुगृह्णन्तु","cue_en":"Reason & polite request"},{"cue_hi":"भवतः आज्ञाकारी शिष्यः + कक्षा दशमी","cue_en":"Respectful closing"}]$json$::jsonb,
    $json$[{"step_no":1,"marks":1.5,"criterion_hi":"सेवायाम् व विद्यालय सम्बोधन की शुद्धता","criterion_en":"Clean addressee header"},{"step_no":2,"marks":1,"criterion_hi":"स्पष्ट विषय व महाशय सम्बोधन","criterion_en":"Subject line & greeting"},{"step_no":3,"marks":1.5,"criterion_hi":"शुद्ध संस्कृत में कारण व अवकाश निवेदन","criterion_en":"Grammatically pure body lines"},{"step_no":4,"marks":1,"criterion_hi":"भवतः आज्ञाकारी शिष्यः व पूर्ण समापन प्रारूप","criterion_en":"Formal sign-off"}]$json$::jsonb,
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
