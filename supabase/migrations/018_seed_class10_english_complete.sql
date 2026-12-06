-- =============================================================================
-- Students of Bihar (9-12) — BSEB Class 10 English (Compulsory, Code 113) Complete Seed
-- Covers:
--   Part 1: Upgrades to Existing Chapters 1-5 (bseb-10-eng-ch1..ch5)
--           * Idempotent append of Section 5 (Line-by-Line Translation) & Section 6 (Textbook Q&A + PYQs)
--           * 6 Extra High-Rigor Questions per Chapter (bringing Ch 1-5 to 20 Qs each)
--   Part 2: 7 Brand-New 10/10 Chapters (bseb-10-eng-ch6..ch12)
--           * Panorama Prose II & III, Panorama Poetry II & III
--           * Panorama English Reader (Complete Supplementary Book — all 7 stories)
--           * Class 10 Board English Grammar Mastery
--           * Class 10 English Reading, Writing & BSEB 100-Mark Blueprint
--           * Each with 30s 4-Branch Mindmap, 6 Visual Sections, 40-Min Lesson Plan & 20 Questions
-- 100% Idempotent (ON CONFLICT DO UPDATE + Deduplicated Section Append)
-- =============================================================================

-- #############################################################################
-- PART 1: UPGRADES TO EXISTING CHAPTERS 1-5 (bseb-10-eng-ch1..ch5)
-- #############################################################################

-- =============================================================================
-- UPGRADE CHAPTER 1: bseb-10-eng-ch1 — The Pace for Living — R.C. Hutchinson
-- =============================================================================

UPDATE public.chapter_notes
SET
  sections_json = (
    SELECT COALESCE(jsonb_agg(elem ORDER BY ord), '[]'::jsonb)
    FROM jsonb_array_elements(sections_json) WITH ORDINALITY AS t(elem, ord)
    WHERE COALESCE(elem->>'id', '') NOT IN ('eng1-sec5-translation', 'eng1-sec6-exercises')
  ) || $json$[
  {
    "id": "eng1-sec5-translation",
    "order": 5,
    "heading_hi": "5. पंक्ति-दर-पंक्ति अंग्रेज़ी से सरल हिंदी अनुवाद एवं प्रमुख उद्धरण (The Pace for Living)",
    "heading_en": "5. Line-by-Line Hindi Translation & Key Quote Decoding (The Pace for Living)",
    "analogy_hi": "जब हम अंग्रेज़ी के हर मुख्य वाक्य का हिंदी अर्थ उसके सही प्रसंग के साथ पढ़ लेते हैं, तो परीक्षा में किसी भी पंक्ति से आने वाला प्रश्न तुरंत हल हो जाता है।",
    "analogy_en": "Decoding each signature sentence alongside its exact Hindi meaning turns unseen textbook extracts into guaranteed exam marks.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "The Pace for Living — क्रमबद्ध प्रमुख पंक्तियाँ व सरल हिंदी अनुवाद",
      "title_en": "The Pace for Living — Sequential Key Lines & Hindi Translation",
      "caption_hi": "आर.सी. हचिंसन के निबंध के सभी प्रमुख अंश और उनका सटीक भावार्थ",
      "caption_en": "Core extracts from R.C. Hutchinson essay with clear bilingual meaning",
      "headers_hi": [
        "अंश / क्रम",
        "मूल अंग्रेज़ी पंक्ति (Panorama Part-2)",
        "सरल हिंदी अनुवाद व भावार्थ"
      ],
      "headers_en": [
        "Extract",
        "Original English Line",
        "Clear Meaning & Context"
      ],
      "rows": [
        {
          "cells_hi": [
            "अंश 1 (प्रारंभ)",
            "I saw a play in Dublin not long ago in which the chief character was an elderly corn-merchant in a small Irish country town.",
            "कुछ समय पहले मैंने डबलिन में एक नाटक देखा जिसका मुख्य पात्र एक छोटे आयरिश देहाती कस्बे का वृद्ध अनाज-व्यापारी था।"
          ],
          "cells_en": [
            "Extract 1 (Opening)",
            "I saw a play in Dublin not long ago in which the chief character was an elderly corn-merchant in a small Irish country town.",
            "Introduces the Dublin play and its anxious Irish corn-merchant protagonist."
          ]
        },
        {
          "cells_hi": [
            "अंश 2 (चिंताएँ)",
            "He was a man of many anxieties — his heart was dicky, his nephew was cheating him, his wife had the fantastic notion of spending £10 on a holiday.",
            "वह अनेक चिंताओं से घिरा व्यक्ति था — उसका दिल कमज़ोर था, उसका भतीजा उसे धोखा दे रहा था, और उसकी पत्नी को छुट्टी पर 10 पाउंड खर्च करने की अजीब धुन थी।"
          ],
          "cells_en": [
            "Extract 2 (Anxieties)",
            "He was a man of many anxieties — his heart was dicky, his nephew was cheating him, his wife had the fantastic notion of spending £10 on a holiday.",
            "Lists the three domestic worries crushing the elderly corn-merchant."
          ]
        },
        {
          "cells_hi": [
            "अंश 3 (1,000 mph)",
            "They tell me there is an aeroplane now that goes at 1,000 miles an hour. Now that is too fast!",
            "वे मुझे बताते हैं कि अब एक ऐसा हवाई जहाज़ है जो 1,000 मील प्रति घंटे की रफ़्तार से उड़ता है। अब यह बहुत ज़्यादा तेज़ है!"
          ],
          "cells_en": [
            "Extract 3 (1,000 mph)",
            "They tell me there is an aeroplane now that goes at 1,000 miles an hour. Now that is too fast!",
            "The corn-merchant despairs at the dizzying speed of modern aviation."
          ]
        },
        {
          "cells_hi": [
            "अंश 4 (तेज़ सफ़र)",
            "Not that I have any dislike of rapid movement myself. I enjoy going in a car at ninety miles an hour — so long as I am driving and so long as it is not my car.",
            "ऐसा नहीं कि मुझे तेज़ गति से कोई नफ़रत है। मुझे 90 मील प्रति घंटे से कार चलाना अच्छा लगता है — बशर्ते कार मैं चला रहा होऊँ और वह मेरी अपनी न हो।"
          ],
          "cells_en": [
            "Extract 4 (Fast Travel)",
            "Not that I have any dislike of rapid movement myself. I enjoy going in a car at ninety miles an hour — so long as I am driving and so long as it is not my car.",
            "Author clarifies with humour that he likes physical speed, not mental rush."
          ]
        },
        {
          "cells_hi": [
            "अंश 5 (यात्रा का आनंद)",
            "To dine in London and lunch in New York next day seems to me a most satisfactory experience; yet it excludes all the real pleasures of travel.",
            "लंदन में रात का भोजन और अगले दिन न्यूयॉर्क में दोपहर का भोजन सुनने में संतोषजनक लगता है, पर यह यात्रा के सारे वास्तविक आनंद को खत्म कर देता है।"
          ],
          "cells_en": [
            "Extract 5 (Travel Joy)",
            "To dine in London and lunch in New York next day seems to me a most satisfactory experience; yet it excludes all the real pleasures of travel.",
            "Shows how extreme air speed steals the genuine joy of journeying."
          ]
        },
        {
          "cells_hi": [
            "अंश 6 (सिनेमा उलझन)",
            "When I go to the cinema I find myself in a hopeless fog, and after two or three minutes I have to turn to my wife for enlightenment.",
            "जब मैं सिनेमा जाता हूँ तो खुद को निराशाजनक धुंध (उलझन) में पाता हूँ, और दो-तीन मिनट बाद मुझे समझने के लिए पत्नी की ओर मुड़ना पड़ता है।"
          ],
          "cells_en": [
            "Extract 6 (Cinema Fog)",
            "When I go to the cinema I find myself in a hopeless fog, and after two or three minutes I have to turn to my wife for enlightenment.",
            "Humorous proof that Hutchinson belongs to the tribe of slow thinkers."
          ]
        },
        {
          "cells_hi": [
            "अंश 7 (बुद्धि परीक्षाएँ)",
            "Those mental tests are designed to test the speed of your mind more than anything else; slow thinkers are terribly handicapped in the business of getting a living.",
            "वे मानसिक परीक्षाएँ किसी भी अन्य चीज़ से अधिक दिमाग़ की गति परखने के लिए बनाई गई हैं; धीमे सोचने वाले जीविका कमाने में बुरी तरह पिछड़ जाते हैं।"
          ],
          "cells_en": [
            "Extract 7 (Tests)",
            "Those mental tests are designed to test the speed of your mind more than anything else; slow thinkers are terribly handicapped in the business of getting a living.",
            "Central critique: speed-obsessed modern tests unfairly penalize deep thinkers."
          ]
        }
      ]
    },
    "concept_md_hi": "### पंक्ति-दर-पंक्ति व्याख्या एवं महत्वपूर्ण शब्दार्थ\n\n#### 1. डबलिन के नाटक का भावार्थ\n- **Dicky heart (डिकी हार्ट):** कमज़ोर दिल। व्यापारी की उम्र और कमजोर स्वास्थ्य उसकी बेचैनी को और बढ़ाते हैं।\n- **Despair (डिस्पेयर):** निराशा। 1,000 मील प्रति घंटे के हवाई जहाज़ की खबर सुनकर उसकी निराशा फूट पड़ती है।\n- **Illustrating the Irish spirit:** लेखक को व्यापारी की बात बहुत मनोरंजक लगती है क्योंकि वह **आयरिश लोगों की सच्ची संवेदनशीलता** और आधुनिक मनुष्य की छिपी पीड़ा (agony) को एक साथ दिखाती है।\n\n#### 2. लंदन-न्यूयॉर्क और बस यात्रा का अंतर\n- लेखक कहते हैं कि लंदन में डिनर और अगले दिन न्यूयॉर्क में लंच करने से समय तो बचता है, लेकिन **सोमरसेट (Somerset)** या **स्पेन (Spain)** की बस यात्रा का जो असली सुख है, वह नष्ट हो जाता है।\n- **Rapid movement** (तेज़ शारीरिक गति) हमें रोमांच देती है, पर **mental activities** (मानसिक सोच) को मशीनों की गति से नहीं चलाया जा सकता।\n\n#### 3. धीमे सोचने वालों का कबीला (Tribe of Slow Thinkers)\n- लेखक व्यंग्य से कहते हैं कि धीमे सोचने वाले वे लोग हैं जिन्हें **पार्टी खत्म होने के चार घंटे बाद** सबसे बढ़िया जवाब (l'esprit de l'escalier) सूझता है।\n- सिनेमा में **तीन लड़कियाँ** (tall blonde, short blonde, medium-sized brunette — जिन्हें पत्नी A, B, C कहती हैं) लेखक को उलझा देती हैं।",
    "concept_md_en": "### Line-by-Line Commentary & Word Decoding\n\n#### 1. Meaning of the Dublin Play\n- **Dicky heart:** Weak or unreliable heart. The merchant's fragile health magnifies every domestic and modern pressure.\n- **Enchanting remark:** Hutchinson calls the merchant's cry about the 1,000 mph plane enchanting because it reflects the **truth of modern man's hidden agony**.\n\n#### 2. London-New York Flight vs Country Bus\n- Dining in London and lunching in New York next day sounds impressive, yet it strips away the **real pleasures of travel** such as riding a country bus in **Somerset** or **Spain**.\n- Machines can rush at 1,000 mph, but human thought loses depth when forced to race.\n\n#### 3. The Tribe of Slow Thinkers\n- Hutchinson jokes that slow thinkers are guaranteed to think of the cleverest remark **four hours after the party is over**.\n- At the cinema, his wife neatly sorts out the **three girls** (tall blonde = A, short blonde = B, medium-sized brunette = C) so he can follow the hero's romance.",
    "exam_tip_hi": "यदि 2-अंक प्रश्न में 'Somerset or Spain' या 'dicky heart' आए, तो याद रखें: **Somerset/Spain** = बस यात्रा के वास्तविक आनंद के उदाहरण, **dicky heart** = अनाज-व्यापारी का कमज़ोर दिल।",
    "exam_tip_en": "Watch for detail MCQs: **Somerset or Spain** = places for enjoyable country bus rides; **dicky heart** = weak heart of the corn-merchant.",
    "glossary_terms": [
      {
        "term_hi": "Dicky (डिकी)",
        "term_en": "Dicky",
        "pronunciation_hi": "डिकी",
        "definition_hi": "कमज़ोर या अस्वस्थ (विशेषकर दिल के लिए प्रयुक्त ब्रिटिश बोलचाल का शब्द)।",
        "definition_en": "Weak or not working reliably (British informal, here referring to a weak heart)."
      },
      {
        "term_hi": "Enlightenment (एनलाइटनमेंट)",
        "term_en": "Enlightenment",
        "pronunciation_hi": "एनलाइटनमेंट",
        "definition_hi": "स्पष्टीकरण या उलझन दूर करने वाली समझ।",
        "definition_en": "Clear understanding or explanation that removes confusion."
      },
      {
        "term_hi": "Brunette (ब्रूनेट)",
        "term_en": "Brunette",
        "pronunciation_hi": "ब्रूनेट",
        "definition_hi": "गहरे भूरे या काले बालों वाली स्त्री।",
        "definition_en": "A woman with dark brown hair."
      }
    ],
    "quick_check": {
      "q_hi": "लंदन में डिनर और अगले दिन न्यूयॉर्क में लंच करने से क्या नुकसान होता है?",
      "q_en": "What is lost when one dines in London and lunches in New York the next day?",
      "answer_hi": "इससे **यात्रा के सारे वास्तविक आनंद (all the real pleasures of travel)** समाप्त हो जाते हैं।",
      "answer_en": "It excludes **all the real pleasures of travel**."
    }
  },
  {
    "id": "eng1-sec6-exercises",
    "order": 6,
    "heading_hi": "6. संपूर्ण पाठ्यपुस्तक अभ्यास प्रश्नोत्तर एवं BSEB PYQs (The Pace for Living)",
    "heading_en": "6. Complete Panorama Part-2 Textbook Q&A & BSEB PYQs (The Pace for Living)",
    "analogy_hi": "Panorama Part-2 के अंत में दिए गए B.1, B.2 और B.3 अभ्यास प्रश्नों को हल कर लेने से मैट्रिक परीक्षा के 100% लघु व दीर्घ उत्तरीय प्रश्न कवर हो जाते हैं।",
    "analogy_en": "Mastering the textbook B.1, B.2, and B.3 comprehension and vocabulary exercises covers virtually every Matric exam question from Chapter 1.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "Panorama Part-2 — अध्याय 1 संपूर्ण अभ्यास व PYQ उत्तर बैंक",
      "title_en": "Panorama Part-2 — Chapter 1 Textbook Exercises & PYQ Bank",
      "caption_hi": "B.1, B.2, B.3 पाठ्यपुस्तक प्रश्न तथा विगत बिहार बोर्ड प्रश्नों के सटीक उत्तर",
      "caption_en": "Concise model solutions to official textbook questions and past BSEB papers",
      "headers_hi": [
        "अभ्यास वर्ग",
        "पाठ्यपुस्तक / बोर्ड प्रश्न",
        "सटीक परीक्षा-योग्य उत्तर"
      ],
      "headers_en": [
        "Section",
        "Textbook / Board Question",
        "Exam-Ready Solution"
      ],
      "rows": [
        {
          "cells_hi": [
            "B.1.1 (True/False)",
            "The writer saw a play in Dublin with a corn-merchant.",
            "सत्य (True) — लेखक ने डबलिन में वृद्ध अनाज-व्यापारी का नाटक देखा।"
          ],
          "cells_en": [
            "B.1.1 (True/False)",
            "The writer saw a play in Dublin with a corn-merchant.",
            "True — Hutchinson saw the play about an elderly Irish corn-merchant in Dublin."
          ]
        },
        {
          "cells_hi": [
            "B.1.2 (Q1)",
            "Where did the writer watch the play?",
            "The writer watched the play in Dublin."
          ],
          "cells_en": [
            "B.1.2 (Q1)",
            "Where did the writer watch the play?",
            "The writer watched the play in Dublin."
          ]
        },
        {
          "cells_hi": [
            "B.1.2 (Q2)",
            "Who was the chief character in the play?",
            "An elderly corn-merchant of a small Irish country town."
          ],
          "cells_en": [
            "B.1.2 (Q2)",
            "Who was the chief character in the play?",
            "An elderly corn-merchant in a small Irish country town."
          ]
        },
        {
          "cells_hi": [
            "B.1.2 (Q3)",
            "Does the writer dislike rapid movement in every field?",
            "No, he enjoys fast travel like driving at 90 mph, but dislikes forced rapid thinking."
          ],
          "cells_en": [
            "B.1.2 (Q3)",
            "Does the writer dislike rapid movement in every field?",
            "No, he enjoys fast travel (90 mph car) but dislikes mental haste."
          ]
        },
        {
          "cells_hi": [
            "B.2.1 (Q1)",
            "In which situation does the writer find himself in the cinema?",
            "He finds himself in a hopeless fog within two or three minutes and asks his wife for help."
          ],
          "cells_en": [
            "B.2.1 (Q1)",
            "In which situation does the writer find himself in the cinema?",
            "He falls into a hopeless fog within 2–3 minutes and seeks his wife help."
          ]
        },
        {
          "cells_hi": [
            "B.2.1 (Q2)",
            "How does the writer classify himself as a thinker?",
            "He classifies himself as belonging to the tribe of slow thinkers."
          ],
          "cells_en": [
            "B.2.1 (Q2)",
            "How does the writer classify himself as a thinker?",
            "He places himself in the tribe of slow thinkers."
          ]
        },
        {
          "cells_hi": [
            "B.2.1 (Q3)",
            "What enlightenment does his wife offer him at the cinema?",
            "She explains that there are three girls in the film (A, B, and C) and tells which one the hero marries."
          ],
          "cells_en": [
            "B.2.1 (Q3)",
            "What enlightenment does his wife offer him at the cinema?",
            "She labels the three girls A, B, and C (two blondes and a brunette) so he follows the plot."
          ]
        },
        {
          "cells_hi": [
            "C.1 (Long PYQ)",
            "Why is life getting too fast for the corn-merchant and slow thinkers?",
            "Machines and intelligence tests prioritize speed over reflection, causing stress and job handicaps."
          ],
          "cells_en": [
            "C.1 (Long PYQ)",
            "Why is life getting too fast for the corn-merchant and slow thinkers?",
            "Modern pace and speed-focused intelligence tests overwhelm thoughtful slow thinkers."
          ]
        }
      ]
    },
    "concept_md_hi": "### Panorama Part-2 संपूर्ण अभ्यास प्रश्नोत्तर (B.1, B.2, C.1 एवं Grammar)\n\n#### 1. लघु उत्तरीय पाठ्यपुस्तक प्रश्न (2 Marks — BSEB Pattern)\n1. **Q: How does the writer define a 'slow thinker'?**\n   - **Ans:** According to R.C. Hutchinson, a slow thinker is a person who cannot react instantly to rapid changes and is guaranteed to think of the cleverest reply four hours after a party is over.\n2. **Q: Why did the corn-merchant cry 'Now that's too fast'?**\n   - **Ans:** The elderly corn-merchant was already crushed by anxieties (weak heart, cheating nephew, spendthrift wife). Hearing about a 1,000 mph aeroplane overwhelmed him with the unbearable speed of modern life.\n3. **Q: What sort of excitement do we have today which our ancestors lacked?**\n   - **Ans:** Today we have the thrill of ultra-fast travel—driving cars at 90 mph or dining in London and lunching in New York the next day—which our ancestors never had, though it sacrifices the true pleasure of travel.\n\n#### 2. Textbook Vocabulary & Spelling (Word Study)\n- **Correct Spellings (BSEB PYQ):** `anxiety`, `character`, `guarantee`, `intelligence`, `prejudice`, `enlightenment`, `handicapped`, `brunette`.\n- **Antonyms:** `rapid × slow`, `elderly × young`, `pleasure × pain`, `satisfactory × unsatisfactory`, `hopeless × hopeful`.\n- **Word Formation:** `anxious -> anxiety`, `enlighten -> enlightenment`, `intelligent -> intelligence`, `satisfy -> satisfactory`.",
    "concept_md_en": "### Complete Panorama Part-2 Back Exercises (B.1, B.2, C.1 & Word Study)\n\n#### 1. Textbook Short Questions (2 Marks — BSEB Standard)\n1. **Q: How does the writer define a 'slow thinker'?**\n   - **Ans:** Hutchinson humorously defines a slow thinker as someone guaranteed to think of the lowest/cleverest remark four hours after the party is over, struggling with rapid modern pace.\n2. **Q: Why did the corn-merchant cry 'Now that's too fast'?**\n   - **Ans:** Already overwhelmed by a weak heart, a cheating nephew, and an extravagant wife, the corn-merchant found the idea of a 1,000 mph aeroplane unbearably fast.\n3. **Q: What sort of excitement do we have today which our ancestors lacked?**\n   - **Ans:** We enjoy the superficial excitement of supersonic travel—dining in London and lunching in New York next day—which our ancestors lacked, though we lose the calm pleasure of a country bus journey.\n\n#### 2. Textbook Spelling & Vocabulary Drill\n- **High-Frequency BSEB Spellings:** `anxiety`, `character`, `guarantee`, `intelligence`, `prejudice`, `enlightenment`, `handicapped`, `brunette`.\n- **Antonyms:** `rapid × slow`, `elderly × young`, `pleasure × pain`, `satisfactory × unsatisfactory`, `hopeless × hopeful`.",
    "exam_tip_hi": "बिहार बोर्ड की Spelling MCQ में `intelligence`, `guarantee` और `anxiety` बार-बार पूछे जाते हैं — इन्हें लिखकर अभ्यास करें!",
    "exam_tip_en": "BSEB OMR spelling traps often test `intelligence`, `guarantee`, and `anxiety` from this chapter—drill their exact spellings!",
    "glossary_terms": [
      {
        "term_hi": "Superficial (सुपरफ़िशल)",
        "term_en": "Superficial",
        "pronunciation_hi": "सुपरफ़िशल",
        "definition_hi": "सतही या ऊपरी, जिसमें गहराई न हो।",
        "definition_en": "Existing only on the surface; lacking genuine depth."
      },
      {
        "term_hi": "Ancestors (ऐंसेस्टर्स)",
        "term_en": "Ancestors",
        "pronunciation_hi": "ऐंसेस्टर्स",
        "definition_hi": "पूर्वज या पुरानी पीढ़ियों के लोग।",
        "definition_en": "Forefathers; people of earlier generations."
      }
    ],
    "quick_check": {
      "q_hi": "'Anxious' शब्द का सही Noun रूप क्या है?",
      "q_en": "What is the correct noun form of the adjective 'anxious'?",
      "answer_hi": "**Anxiety** (चिंता)।",
      "answer_en": "**Anxiety**."
    }
  }
]$json$::jsonb,
  quality_checks_json = jsonb_set(
    jsonb_set(
      COALESCE(quality_checks_json, '{}'::jsonb),
      '{visuals_count}',
      '6'::jsonb,
      true
    ),
    '{analogy_count}',
    '6'::jsonb,
    true
  ),
  version = GREATEST(COALESCE(version, 1), 2),
  updated_at = NOW()
WHERE chapter_id = 'bseb-10-eng-ch1';

INSERT INTO public.questions (
  id, subject_id, chapter_id, topic_tag, bank_pool, question_type, difficulty_tier, exam_year_tag,
  q_hi, q_en, options_json, correct_option, clue_hi, clue_en, explanation_hi, explanation_en,
  model_answer_hi, model_answer_en, memory_cues_json, marking_scheme_json, visual_asset_json, is_published
) VALUES
  (
    '10000018-0001-4000-8000-000000000015', 'bseb-10-eng', 'bseb-10-eng-ch1', 'BSEB Answer Lab', 'PRACTICE', 'SCENARIO_LAB', 'BOARD', 'BSEB 2024',
    'बोर्ड उत्तर-पुस्तिका जाँच में "Does the writer dislike rapid movement in every field?" के लिए सर्वोत्तम 2-अंकीय उत्तर चुनें:',
    'Choose the highest-scoring BSEB 2-mark answer to "Does R.C. Hutchinson dislike rapid movement in every field?":',
    NULL, NULL,
    'याद रखें: लेखक को 90 mph कार चलाना पसंद है, पर सिनेमा व परीक्षा में तेज़ मानसिक दबाव नापसंद है।', 'Recall: he enjoys driving at 90 mph, but dislikes forced rapid thinking.',
    'लेखक स्पष्ट कहते हैं कि उन्हें शारीरिक या यात्रा की गति (90 mph कार) से कोई नफ़रत नहीं है; वे केवल तेज़ मानसिक गति के दबाव का विरोध करते हैं।', 'Hutchinson explicitly clarifies that he loves fast physical travel (90 mph car) and objects only to forced mental haste.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SCENARIO_LAB",
  "variant": "WRITING_TEMPLATE",
  "scene_title_hi": "बोर्ड उत्तर मूल्यांकन: तेज गति पर लेखक का दृष्टिकोण",
  "scene_title_en": "Board Answer Check: Author View on Rapid Movement",
  "prompt_hi": "कौन-सा उत्तर पूरे 2/2 अंक दिलाएगा?",
  "prompt_en": "Select the answer that earns full 2/2 marks in the Matric exam:",
  "scene_diagram": null,
  "choices": [
    {
      "id": "c1",
      "icon": "FileText",
      "label_hi": "नहीं, लेखक को 90 मील/घंटे से कार चलाना पसंद है; उन्हें केवल सिनेमा व बुद्धि परीक्षाओं में थोपी गई तेज़ मानसिक गति से परेशानी है।",
      "label_en": "No, he enjoys driving a car at 90 mph; he dislikes only the forced rapid thinking demanded in cinemas and intelligence tests."
    },
    {
      "id": "c2",
      "icon": "PenTool",
      "label_hi": "हाँ, लेखक कार, बस और हवाई जहाज़ सभी आधुनिक वाहनों से पूरी तरह नफ़रत करते हैं।",
      "label_en": "Yes, the author hates cars, buses, and every modern machine completely."
    },
    {
      "id": "c3",
      "icon": "MessageSquare",
      "label_hi": "लेखक को केवल 1,000 मील प्रति घंटे से कार चलाना पसंद है और वे तेज़ सोचने वाले हैं।",
      "label_en": "He loves driving cars at 1,000 mph and calls himself the fastest thinker."
    },
    {
      "id": "c4",
      "icon": "List",
      "label_hi": "डबलिन के अनाज-व्यापारी ने लेखक को कभी यात्रा न करने की सलाह दी थी।",
      "label_en": "The Dublin corn-merchant ordered the writer never to travel anywhere."
    }
  ],
  "correct_choice_id": "c1"
}$json$::jsonb,
    true
  ),
  (
    '10000018-0001-4000-8000-000000000016', 'bseb-10-eng', 'bseb-10-eng-ch1', 'Aeroplane Speed MCQ', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2023',
    'डबलिन के नाटक में अनाज-व्यापारी के अनुसार नया हवाई जहाज़ कितनी रफ़्तार से उड़ता है?',
    'According to the corn-merchant in the Dublin play, at what speed does the new aeroplane fly?',
    $json$[{"key":"A","text_hi":"90 मील प्रति घंटा","text_en":"90 miles an hour"},{"key":"B","text_hi":"250 मील प्रति घंटा","text_en":"250 miles an hour"},{"key":"C","text_hi":"500 मील प्रति घंटा","text_en":"500 miles an hour"},{"key":"D","text_hi":"1,000 मील प्रति घंटा","text_en":"1,000 miles an hour"}]$json$::jsonb, 'D',
    'यह सुनकर व्यापारी बोल उठा — "Now that is too fast!"', 'Hearing this speed, the corn-merchant cried "Now that is too fast!"',
    'व्यापारी ने कहा कि अब एक हवाई जहाज़ 1,000 मील प्रति घंटे की रफ़्तार से उड़ता है, जो बहुत ज़्यादा तेज़ है।', 'The elderly corn-merchant exclaimed that an aeroplane flying at 1,000 miles an hour was far too fast.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000018-0001-4000-8000-000000000017', 'bseb-10-eng', 'bseb-10-eng-ch1', 'Cinema Girls Count', 'PRACTICE', 'MCQ', 'TOPPER', 'BSEB 2024',
    'लेखक की पत्नी के अनुसार उस फ़िल्म में कितनी लड़कियाँ थीं जिन्हें उन्होंने A, B और C नाम दिया?',
    'According to the author wife, how many girls were in the film whom she labelled A, B, and C?',
    $json$[{"key":"A","text_hi":"तीन लड़कियाँ (दो सुनहरे बालों वाली, एक भूरे बालों वाली)","text_en":"Three girls (two blondes and one brunette)"},{"key":"B","text_hi":"दो लड़कियाँ","text_en":"Two girls"},{"key":"C","text_hi":"चार लड़कियाँ","text_en":"Four girls"},{"key":"D","text_hi":"पाँच लड़कियाँ","text_en":"Five girls"}]$json$::jsonb, 'A',
    'पत्नी ने उन्हें A, B और C तीन अक्षरों से पहचाना था।', 'His wife used three letters—A, B, and C—to identify them.',
    'फ़िल्म में तीन लड़कियाँ थीं — एक लंबी blonde (A), एक छोटी blonde (B), और एक मझोले कद की brunette (C)।', 'There were three girls: a tall blonde (A), a short blonde (B), and a medium-sized brunette (C).',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000018-0001-4000-8000-000000000018', 'bseb-10-eng', 'bseb-10-eng-ch1', 'Exam Pool: Travel Cities', 'EXAM_ONLY', 'MCQ', 'BOARD', 'BSEB 2022',
    'तेज़ हवाई यात्रा के उदाहरण में लेखक किस शहर में डिनर और अगले दिन कहाँ लंच करने की बात करते हैं?',
    'In his air-travel example, the author mentions dining in London and lunching the next day in:',
    $json$[{"key":"A","text_hi":"डबलिन (Dublin)","text_en":"Dublin"},{"key":"B","text_hi":"न्यूयॉर्क (New York)","text_en":"New York"},{"key":"C","text_hi":"पेरिस (Paris)","text_en":"Paris"},{"key":"D","text_hi":"टोक्यो (Tokyo)","text_en":"Tokyo"}]$json$::jsonb, 'B',
    'अटलांटिक पार अमेरिका का सबसे प्रसिद्ध महानगर याद करें।', 'Recall the major American city paired with London in the essay.',
    'लेखक ने "To dine in London and lunch in New York next day" का उदाहरण दिया है।', 'Hutchinson cites dining in London and lunching in New York the very next day.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000018-0001-4000-8000-000000000019', 'bseb-10-eng', 'bseb-10-eng-ch1', 'Exam Pool: Country Bus', 'EXAM_ONLY', 'MCQ', 'TOPPER', 'BSEB 2024',
    'लेखक के अनुसार बहुत तेज़ हवाई उड़ान किन दो स्थानों की देहाती बस यात्रा जैसा असली आनंद छीन लेती है?',
    'According to Hutchinson, ultra-fast flights exclude the real pleasure of taking a country bus in:',
    $json$[{"key":"A","text_hi":"पेरिस या रोम","text_en":"Paris or Rome"},{"key":"B","text_hi":"लंदन या डबलिन","text_en":"London or Dublin"},{"key":"C","text_hi":"बर्लिन या वियना","text_en":"Berlin or Vienna"},{"key":"D","text_hi":"सोमरसेट या स्पेन (Somerset or Spain)","text_en":"Somerset or Spain"}]$json$::jsonb, 'D',
    'दोनों नाम S अक्षर से शुरू होते हैं!', 'Both place names begin with the letter S.',
    'लेखक लिखते हैं कि तेज़ उड़ान सोमरसेट या स्पेन (Somerset or Spain) में देहाती बस से यात्रा करने के वास्तविक सुख को खत्म कर देती है।', 'Hutchinson specifically names a country bus in Somerset or Spain as the real pleasure of travel.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000018-0001-4000-8000-000000000020', 'bseb-10-eng', 'bseb-10-eng-ch1', 'Cinema Fog 2M PYQ', 'PRACTICE', 'SHORT_2M', 'BOARD', 'BSEB 2024',
    'सिनेमा हॉल में लेखक को क्या कठिनाई होती है और उनकी पत्नी उनकी मदद कैसे करती हैं?',
    'What difficulty does the writer face while watching a cinema, and how does his wife help him?',
    NULL, NULL,
    '2-3 मिनट में धुंध (hopeless fog) और 3 लड़कियों (A, B, C) का उल्लेख करें।', 'Mention the hopeless fog after 2-3 minutes and his wife labelling the 3 girls A, B, and C.',
    NULL, NULL,
    'धीमे सोचने वाले होने के कारण लेखक सिनेमा देखने के 2–3 मिनट बाद ही **घोर उलझन (hopeless fog)** में पड़ जाते हैं। तब वे अपनी पत्नी से फुसफुसाकर मदद माँगते हैं, जो फ़िल्म की **तीन लड़कियों (दो blonde व एक brunette)** को **A, B और C** नाम देकर कहानी समझाती हैं।', 'Being a slow thinker, R.C. Hutchinson falls into a **hopeless fog** within two or three minutes at the cinema. He whispers to his **wife** for enlightenment, and she patiently identifies the **three girls** in the film as **A, B, and C** so he can follow the story.',
    $json$[{"cue_hi":"2–3 मिनट में hopeless fog","cue_en":"Hopeless fog within 2–3 minutes"},{"cue_hi":"पत्नी द्वारा 3 लड़कियों को A, B, C समझाना","cue_en":"Wife explains the 3 girls as A, B, and C"}]$json$::jsonb,
    $json$[{"step_no":1,"marks":1,"criterion_hi":"सिनेमा में तेज़ दृश्यों से 2-3 मिनट में उलझन (hopeless fog) का उल्लेख","criterion_en":"States he gets into a hopeless fog within 2-3 minutes"},{"step_no":2,"marks":1,"criterion_hi":"पत्नी द्वारा तीन लड़कियों को A, B, C कहकर समझाने का वर्णन","criterion_en":"Explains how his wife clarifies the three girls as A, B, and C"}]$json$::jsonb,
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

-- =============================================================================
-- UPGRADE CHAPTER 2: bseb-10-eng-ch2 — Me and the Ecology Bit — Joan Lexau
-- =============================================================================

UPDATE public.chapter_notes
SET
  sections_json = (
    SELECT COALESCE(jsonb_agg(elem ORDER BY ord), '[]'::jsonb)
    FROM jsonb_array_elements(sections_json) WITH ORDINALITY AS t(elem, ord)
    WHERE COALESCE(elem->>'id', '') NOT IN ('eng2-sec5-translation', 'eng2-sec6-exercises')
  ) || $json$[
  {
    "id": "eng2-sec5-translation",
    "order": 5,
    "heading_hi": "5. पंक्ति-दर-पंक्ति अंग्रेज़ी से सरल हिंदी अनुवाद एवं प्रमुख संवाद (Me and the Ecology Bit)",
    "heading_en": "5. Line-by-Line Hindi Translation & Key Dialogues (Me and the Ecology Bit)",
    "analogy_hi": "इस कहानी का असली मज़ा जिम और उसके पड़ोसियों (मिस्टर विलियम्स, मिस ग्रीन, मिस्टर जॉनसन व उसकी माँ) के तीखे, मज़ेदार संवादों में छिपा है।",
    "analogy_en": "The humour and irony of Joan Lexau story come alive through Jim witty exchanges with his neighbours and his own mother.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "Me and the Ecology Bit — प्रमुख पंक्तियाँ व सरल हिंदी अनुवाद",
      "title_en": "Me and the Ecology Bit — Core Lines & Hindi Translation",
      "caption_hi": "जोन लेक्साऊ की कहानी के मुख्य संवाद और उनका व्यंग्यात्मक अर्थ",
      "caption_en": "Key dialogues from Joan Lexau story showing preaching vs practice",
      "headers_hi": [
        "प्रसंग / पात्र",
        "मूल अंग्रेज़ी पंक्ति (Panorama Part-2)",
        "सरल हिंदी अनुवाद व भावार्थ"
      ],
      "headers_en": [
        "Scene / Speaker",
        "Original English Line",
        "Clear Meaning & Irony"
      ],
      "rows": [
        {
          "cells_hi": [
            "प्रारंभ (जिम)",
            "Sure it is hard to get people to work for ecology. Everybody is in favour of it but nobody wants to do anything about it.",
            "निश्चित ही लोगों से पर्यावरण के लिए काम करवाना कठिन है। हर कोई इसके पक्ष में है, लेकिन कोई इसके लिए कुछ करना नहीं चाहता।"
          ],
          "cells_en": [
            "Opening (Jim)",
            "Sure it is hard to get people to work for ecology. Everybody is in favour of it but nobody wants to do anything about it.",
            "States the core theme: everyone supports ecology in words, few in deeds."
          ]
        },
        {
          "cells_hi": [
            "शनिवार-रविवार",
            "I have this paper route. My father had one when he was a kid, so he made me get one last year. Saturday and Sunday are my collecting days.",
            "मेरे पास अख़बार बाँटने का यह काम है। मेरे पिता ने भी बचपन में किया था। शनिवार और रविवार मेरे पैसे वसूलने के दिन होते हैं।"
          ],
          "cells_en": [
            "Paper Route",
            "I have this paper route. My father had one when he was a kid, so he made me get one last year. Saturday and Sunday are my collecting days.",
            "Introduces Jim weekend paper route where he preaches ecology."
          ]
        },
        {
          "cells_hi": [
            "मिस्टर विलियम्स",
            "Mr. Williams was at his house. He was trying to pretend he was not home, burning leaves in the backyard.",
            "मिस्टर विलियम्स घर पर ही थे। वे दिखावा कर रहे थे कि घर पर नहीं हैं और पिछवाड़े में पत्तियाँ जला रहे थे।"
          ],
          "cells_en": [
            "Mr. Williams",
            "Mr. Williams was at his house. He was trying to pretend he was not home, burning leaves in the backyard.",
            "Jim catches Mr. Williams polluting the air by burning dry leaves."
          ]
        },
        {
          "cells_hi": [
            "खाद (Compost)",
            "You should make a compost pile like we do. — That stuff smells up the whole street!",
            "आपको हमारी तरह खाद का ढेर बनाना चाहिए। — वह कचरा तो पूरी गली में बदबू फैलाता है!"
          ],
          "cells_en": [
            "Compost Debate",
            "You should make a compost pile like we do. — That stuff smells up the whole street!",
            "Mr. Williams mocks Jim family compost pile as smelly nose pollution."
          ]
        },
        {
          "cells_hi": [
            "मिस ग्रीन (Ms. Greene)",
            "Go pick up that gum wrapper you threw on my lawn, and keep your dog out of my garden!",
            "जाकर मेरे लॉन में फेंका अपना च्युइंगम का रैपर उठाओ, और अपने कुत्ते को मेरे बगीचे से दूर रखो!"
          ],
          "cells_en": [
            "Ms. Greene",
            "Go pick up that gum wrapper you threw on my lawn, and keep your dog out of my garden!",
            "Exposes Jim own carelessness with littering and his dog."
          ]
        },
        {
          "cells_hi": [
            "मिस्टर जॉनसन",
            "The post office is only two blocks away! — And who made a path through my yard and killed my little tree? You drive a motorbike and a snowmobile!",
            "डाकघर तो केवल दो ब्लॉक दूर है! — और मेरे आँगन में रास्ता बनाकर छोटा पेड़ किसने मारा? तुम खुद मोटरबाइक और स्नोमोबाइल चलाते हो!"
          ],
          "cells_en": [
            "Mr. Johnson",
            "The post office is only two blocks away! — And who made a path through my yard and killed my little tree? You drive a motorbike and a snowmobile!",
            "Turns the tables on Jim hypocrisy with fuel-burning vehicles."
          ]
        },
        {
          "cells_hi": [
            "अंत (जिम की माँ)",
            "Why are you using the electric mixer? Save on electricity! — Who watches TV twenty-seven hours a day around here?",
            "आप बिजली वाला मिक्सर क्यों चला रही हैं? बिजली बचाइए! — यहाँ दिन में सत्ताईस घंटे टीवी कौन देखता है?"
          ],
          "cells_en": [
            "Ending (Mother)",
            "Why are you using the electric mixer? Save on electricity! — Who watches TV twenty-seven hours a day around here?",
            "Humorous climax: Jim own mother exposes his massive electricity waste."
          ]
        }
      ]
    },
    "concept_md_hi": "### प्रमुख संवादों का गहरा अर्थ (कहानी का व्यंग्य)\n\n1. **कथनी और करनी का अंतर (Irony):** जिम पूरे मोहल्ले में **'ecology' (पर्यावरण रक्षा)** का उपदेश बाँटता फिरता है, पर हर घर में उसकी अपनी ही लापरवाही पकड़ी जाती है!\n2. **मिस ग्रीन का नाम:** जिम जानबूझकर उन्हें **'Mrs. Greene'** कहता है (क्योंकि वे शादीशुदा नहीं थीं या 'Ms.' कहलाना चाहती थीं), पर जब पैसे माँगने होते हैं तो **'Ms. Greene'** कहकर खुश करने की कोशिश करता है। वे अख़बार अलग बाँधने से मना करती हैं क्योंकि स्कूल वाले उन्हें उठाने नहीं आते।\n3. **मिस्टर जॉनसन का करारा जवाब:** जिम कहता है कि 2 ब्लॉक दूर डाकघर पैदल जाना चाहिए। जॉनसन पलटवार करते हैं कि जिम गर्मी में **motorbike** और सर्दी में **snowmobile** चलाकर प्रदूषण व शोर फैलाता है, और उनके आँगन से शॉर्टकट लेकर एक **नन्हा पेड़ (little tree)** नष्ट कर चुका है!\n4. **अंतिम पंचलाइन:** माँ के इलेक्ट्रिक मिक्सर पर टोकने पर माँ तंज कसती हैं — *\"यहाँ दिन में 27 घंटे टीवी कौन देखता है?\"* — यानी उपदेश देने से पहले **खुद बदलना** ज़रूरी है।",
    "concept_md_en": "### Deeper Meaning Behind the Dialogues\n\n1. **Gentle Irony:** Jim enthusiastically lectures every neighbour on ecology, yet each neighbour catches Jim violating the very principles he preaches!\n2. **Ms. Greene Encounter:** Ms. Greene refuses to bundle old newspapers for the school pickup (which never comes) and scolds Jim for dropping a **gum wrapper** on her lawn and letting his dog dig up her garden.\n3. **Mr. Johnson Counter-Attack:** When Jim tells him to walk two blocks to the post office, Mr. Johnson points out that Jim rides a noisy **motorbike** in summer and a **snowmobile** in winter, and trampled a **little tree** taking shortcuts across his yard.\n4. **Mother Climax:** When Jim tells his mother to save electricity instead of using the electric mixer, she jokes that Jim watches TV **\"twenty-seven hours a day\"**—a hilarious exaggeration exposing his hypocrisy.",
    "exam_tip_hi": "बोर्ड के 2 पक्के ट्रैप: डाकघर की दूरी = **two blocks** · माँ का व्यंग्य = **TV twenty-seven hours a day** · जॉनसन के आँगन में नष्ट हुआ = **a little tree**!",
    "exam_tip_en": "High-yield details: Post office distance = **two blocks** · Mother joke = **TV 27 hours a day** · Destroyed in Johnson yard = **a little tree**!",
    "glossary_terms": [
      {
        "term_hi": "Preach (प्रीच)",
        "term_en": "Preach",
        "pronunciation_hi": "प्रीच",
        "definition_hi": "उपदेश देना या दूसरों को नैतिक सलाह देना।",
        "definition_en": "To give moral advice or lecture others earnestly."
      },
      {
        "term_hi": "Snowmobile (स्नोमोबाइल)",
        "term_en": "Snowmobile",
        "pronunciation_hi": "स्नोमोबाइल",
        "definition_hi": "बर्फ़ पर चलने वाला ईंधन-चालित वाहन।",
        "definition_en": "A motor vehicle designed for travelling over snow."
      },
      {
        "term_hi": "Compost (कम्पोस्ट)",
        "term_en": "Compost",
        "pronunciation_hi": "कम्पोस्ट",
        "definition_hi": "सूखी पत्तियों और जैविक कचरे से सड़ाकर बनाई गई प्राकृतिक खाद।",
        "definition_en": "Decayed organic matter such as leaves used as natural fertilizer."
      }
    ],
    "quick_check": {
      "q_hi": "जिम की माँ ने बिजली बचाने के उपदेश पर जिम को क्या मज़ेदार जवाब दिया?",
      "q_en": "What witty reply did Jim mother give when he told her to save electricity?",
      "answer_hi": "माँ ने पूछा — **\"यहाँ दिन में 27 घंटे टीवी कौन देखता है?\"** (Who watches TV twenty-seven hours a day around here?)",
      "answer_en": "She asked: **\"Who watches TV twenty-seven hours a day around here?\"**"
    }
  },
  {
    "id": "eng2-sec6-exercises",
    "order": 6,
    "heading_hi": "6. संपूर्ण पाठ्यपुस्तक अभ्यास प्रश्नोत्तर एवं BSEB PYQs (Me and the Ecology Bit)",
    "heading_en": "6. Complete Panorama Part-2 Textbook Q&A & BSEB PYQs (Me and the Ecology Bit)",
    "analogy_hi": "जिम के चार पड़ाव (Williams -> Greene -> Johnson -> Mother) क्रम से याद रखें, तो पाठ्यपुस्तक का हर प्रश्न बिना रटे स्वतः हल हो जाएगा।",
    "analogy_en": "Remembering Jim four stops in sequence (Williams -> Greene -> Johnson -> Mother) makes every textbook Q&A effortless.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "Panorama Part-2 — अध्याय 2 संपूर्ण अभ्यास व PYQ उत्तर बैंक",
      "title_en": "Panorama Part-2 — Chapter 2 Textbook Exercises & PYQ Bank",
      "caption_hi": "B.1, B.2, B.3 पाठ्यपुस्तक प्रश्न और बोर्ड परीक्षा के मॉडल उत्तर",
      "caption_en": "Model answers for all Panorama Part-2 Chapter 2 exercises",
      "headers_hi": [
        "अभ्यास वर्ग",
        "पाठ्यपुस्तक / बोर्ड प्रश्न",
        "सटीक परीक्षा-योग्य उत्तर"
      ],
      "headers_en": [
        "Section",
        "Textbook / Board Question",
        "Exam-Ready Solution"
      ],
      "rows": [
        {
          "cells_hi": [
            "B.1.1 (Q1)",
            "What happens when the narrator calls Mrs. Greene \"Ms. Greene\"?",
            "जब वह पैसे माँगता है तो Ms. Greene कहता है, फिर भी वे उस पर च्युइंगम का रैपर फेंकने का आरोप लगाती हैं।"
          ],
          "cells_en": [
            "B.1.1 (Q1)",
            "What happens when the narrator calls Mrs. Greene \"Ms. Greene\"?",
            "He uses Ms. Greene politely to get paid, yet she scolds him about his gum wrapper and dog."
          ]
        },
        {
          "cells_hi": [
            "B.1.1 (Q2)",
            "What does the narrator do on Saturdays and Sundays?",
            "वह अपने अख़बार बाँटने के काम (paper route) के पैसे वसूलता है और लोगों को पर्यावरण की सलाह देता है।"
          ],
          "cells_en": [
            "B.1.1 (Q2)",
            "What does the narrator do on Saturdays and Sundays?",
            "He collects money on his paper route and preaches ecology to his neighbours."
          ]
        },
        {
          "cells_hi": [
            "B.1.1 (Q3)",
            "Which animal messes up Ms. Greene yard?",
            "जिम का कुत्ता (Jim dog) मिस ग्रीन के बगीचे की मिट्टी खोदकर खराब कर देता है।"
          ],
          "cells_en": [
            "B.1.1 (Q3)",
            "Which animal messes up Ms. Greene yard?",
            "Jim dog digs up Ms. Greene garden and messes up her yard."
          ]
        },
        {
          "cells_hi": [
            "B.2.1 (Q1)",
            "Why does Mr. Williams say compost is nose pollution?",
            "क्योंकि जिम के घर के खाद के ढेर से पूरी गली में बदबू फैलती है।"
          ],
          "cells_en": [
            "B.2.1 (Q1)",
            "Why does Mr. Williams say compost is nose pollution?",
            "Because he claims the compost pile at Jim house smells up the whole street."
          ]
        },
        {
          "cells_hi": [
            "B.2.1 (Q2)",
            "Why did Mr. Johnson get angry with Jim?",
            "क्योंकि जिम खुद मोटरबाइक/स्नोमोबाइल चलाता था और उसके आँगन से शॉर्टकट बनाकर छोटा पेड़ नष्ट कर चुका था।"
          ],
          "cells_en": [
            "B.2.1 (Q2)",
            "Why did Mr. Johnson get angry with Jim?",
            "Because Jim rode fuel-burning vehicles himself and killed Johnson little tree by making a shortcut path."
          ]
        },
        {
          "cells_hi": [
            "B.2.1 (Q3)",
            "Did the narrator succeed in getting Ms. Greene to save old newspapers?",
            "नहीं, क्योंकि उसने शिकायत की कि स्कूल के बच्चे पुराने अख़बार लेने नहीं आते।"
          ],
          "cells_en": [
            "B.2.1 (Q3)",
            "Did the narrator succeed in getting Ms. Greene to save old newspapers?",
            "No, she argued that the school pickup never came to collect her bundled papers."
          ]
        },
        {
          "cells_hi": [
            "C.1 (Long PYQ)",
            "Why does nobody want to do anything about ecology in the story?",
            "क्योंकि पर्यावरण रक्षा में व्यक्तिगत आराम छोड़ना पड़ता है; उपदेश देना आसान पर पालन करना कठिन है।"
          ],
          "cells_en": [
            "C.1 (Long PYQ)",
            "Why does nobody want to do anything about ecology in the story?",
            "Protecting ecology demands personal effort and giving up comfort, which everyone avoids."
          ]
        }
      ]
    },
    "concept_md_hi": "### Panorama Part-2 अभ्यास प्रश्नोत्तर व व्याकरण (अध्याय 2)\n\n#### 1. महत्वपूर्ण 2-अंकीय बोर्ड प्रश्न\n1. **Q: Why did Jim advise Mr. Johnson to walk to the post office?**\n   - **Ans:** The post office was only two blocks away from Mr. Johnson's house. Jim advised him to walk instead of driving his car so he could save petrol and avoid polluting the air.\n2. **Q: How did Jim prove that preaching ecology is easier than practising it?**\n   - **Ans:** Jim lectured neighbours about burning leaves, saving newspapers, and driving cars, yet he himself threw a gum wrapper on Ms. Greene's lawn, rode a motorbike and snowmobile, and watched television endlessly.\n3. **Q: Why did Ms. Greene refuse to save newspapers for the school pickup?**\n   - **Ans:** Ms. Greene said she had piled up newspapers before, but the school children never came to collect them, so she had to throw them into the garbage.\n\n#### 2. Textbook Grammar & Vocabulary\n- **Phrasal Verbs from Chapter:** `mess up` (गंदा करना), `pick up` (उठाना), `cut down` (काटना/कम करना), `put out` (बाहर रखना), `use up` (खर्च कर डालना).\n- **Correct Spellings (BSEB PYQ):** `ecology`, `pollution`, `environment`, `electricity`, `garbage`, `compost`, `wrapper`.",
    "concept_md_en": "### Complete Panorama Part-2 Exercises & Word Study (Chapter 2)\n\n#### 1. High-Yield 2-Mark Board Questions\n1. **Q: Why did Jim advise Mr. Johnson to walk to the post office?**\n   - **Ans:** The post office was only two blocks away, so Jim urged Mr. Johnson to walk instead of driving his car to save fuel and prevent air pollution.\n2. **Q: How did Jim show that preaching ecology is easier than practising it?**\n   - **Ans:** Although Jim lectured his neighbours on ecology, he himself littered a gum wrapper, rode a motorbike and snowmobile, killed a sapling by taking shortcuts, and watched TV for hours.\n3. **Q: Why did Ms. Greene refuse to bundle old newspapers?**\n   - **Ans:** She complained that whenever she stacked newspapers for recycling, the school pickup never arrived to collect them.\n\n#### 2. Phrasal Verbs & Spelling Bank\n- **Phrasal Verbs:** `mess up`, `pick up`, `cut down`, `put out`, `use up`.\n- **BSEB Spellings:** `ecology`, `pollution`, `environment`, `electricity`, `garbage`, `compost`, `wrapper`.",
    "exam_tip_hi": "परीक्षा में अक्सर `ecology` और `environment` की स्पेलिंग तथा `mess up / pick up` के अर्थ पूछे जाते हैं।",
    "exam_tip_en": "Board exams frequently test the spelling of `environment` and `ecology` plus phrasal verbs like `mess up` and `pick up`.",
    "glossary_terms": [
      {
        "term_hi": "Hypocrisy (हिपॉक्रसी)",
        "term_en": "Hypocrisy",
        "pronunciation_hi": "हिपॉक्रसी",
        "definition_hi": "कथनी और करनी में अंतर; पाखंड।",
        "definition_en": "Pretending to hold moral standards that one does not actually follow."
      },
      {
        "term_hi": "Backyard (बैकयार्ड)",
        "term_en": "Backyard",
        "pronunciation_hi": "बैकयार्ड",
        "definition_hi": "घर के पीछे का आँगन या खुली जगह।",
        "definition_en": "An open yard or garden space behind a house."
      }
    ],
    "quick_check": {
      "q_hi": "मिस्टर जॉनसन ने जिम पर अपने आँगन में क्या नुकसान पहुँचाने का आरोप लगाया?",
      "q_en": "What damage did Mr. Johnson accuse Jim of causing in his yard?",
      "answer_hi": "आँगन से रास्ता (shortcut path) बनाकर उनका **एक छोटा पेड़ (little tree)** नष्ट करने का।",
      "answer_en": "Making a path across his yard and killing his **little tree**."
    }
  }
]$json$::jsonb,
  quality_checks_json = jsonb_set(
    jsonb_set(
      COALESCE(quality_checks_json, '{}'::jsonb),
      '{visuals_count}',
      '6'::jsonb,
      true
    ),
    '{analogy_count}',
    '6'::jsonb,
    true
  ),
  version = GREATEST(COALESCE(version, 1), 2),
  updated_at = NOW()
WHERE chapter_id = 'bseb-10-eng-ch2';

INSERT INTO public.questions (
  id, subject_id, chapter_id, topic_tag, bank_pool, question_type, difficulty_tier, exam_year_tag,
  q_hi, q_en, options_json, correct_option, clue_hi, clue_en, explanation_hi, explanation_en,
  model_answer_hi, model_answer_en, memory_cues_json, marking_scheme_json, visual_asset_json, is_published
) VALUES
  (
    '10000018-0002-4000-8000-000000000015', 'bseb-10-eng', 'bseb-10-eng-ch2', 'BSEB Irony Lab', 'PRACTICE', 'SCENARIO_LAB', 'BOARD', 'BSEB 2024',
    'जिम की अपनी लापरवाही दिखाने वाला सबसे सटीक बोर्ड उत्तर चुनें:',
    'Choose the most accurate BSEB answer illustrating Jim own failure to practise ecology:',
    NULL, NULL,
    'जिम के रैपर, मोटरबाइक/स्नोमोबाइल और टीवी देखने की आदत को ध्यान में रखें।', 'Include Jim gum wrapper, fuel-burning vehicles, and excessive TV watching.',
    'जिम दूसरों को उपदेश देता है, पर खुद लॉन में रैपर फेंकता है, मोटरबाइक/स्नोमोबाइल चलाता है और लगातार टीवी देखकर बिजली खर्च करता है।', 'Jim preaches conservation yet litters a gum wrapper, rides a motorbike and snowmobile, and watches TV endlessly.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SCENARIO_LAB",
  "variant": "WRITING_TEMPLATE",
  "scene_title_hi": "बोर्ड उत्तर-लेखन जाँच: जिम की कथनी बनाम करनी",
  "scene_title_en": "Board Answer Check: Jim Preaching vs Practice",
  "prompt_hi": "इनमें से कौन-सा उत्तर पूरे अंक दिलाएगा?",
  "prompt_en": "Pick the answer that earns full marks in the BSEB paper:",
  "scene_diagram": null,
  "choices": [
    {
      "id": "c1",
      "icon": "FileText",
      "label_hi": "जिम एक आदर्श पर्यावरणविद् था जिसने कभी बिजली या किसी वाहन का उपयोग नहीं किया।",
      "label_en": "Jim was a flawless environmentalist who never used electricity or motor vehicles."
    },
    {
      "id": "c2",
      "icon": "PenTool",
      "label_hi": "जिम दूसरों को पर्यावरण का उपदेश देता है, पर स्वयं मिस ग्रीन के लॉन में रैपर फेंकता है, मोटरबाइक/स्नोमोबाइल चलाता है और दिनभर टीवी देखता है।",
      "label_en": "Jim lectures neighbours on ecology, yet he drops a gum wrapper on Ms. Greene lawn, rides a motorbike and snowmobile, and watches TV endlessly."
    },
    {
      "id": "c3",
      "icon": "MessageSquare",
      "label_hi": "जिम ने मिस्टर विलियम्स के साथ मिलकर पूरे शहर की सूखी पत्तियाँ जला दीं।",
      "label_en": "Jim joined Mr. Williams to burn all the dry leaves across town."
    },
    {
      "id": "c4",
      "icon": "List",
      "label_hi": "जिम केवल शनिवार को स्कूल में विज्ञान का पाठ पढ़ाता था।",
      "label_en": "Jim taught science lessons at school every Saturday morning."
    }
  ],
  "correct_choice_id": "c2"
}$json$::jsonb,
    true
  ),
  (
    '10000018-0002-4000-8000-000000000016', 'bseb-10-eng', 'bseb-10-eng-ch2', 'Mother Electric Mixer', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2023',
    'घर लौटने पर जिम अपनी माँ को किस बिजली के उपकरण का उपयोग करते देखता है?',
    'When Jim returns home, which electric appliance does he see his mother using?',
    $json$[{"key":"A","text_hi":"इलेक्ट्रिक मिक्सर (Electric mixer)","text_en":"Electric mixer"},{"key":"B","text_hi":"वॉशिंग मशीन","text_en":"Washing machine"},{"key":"C","text_hi":"एयर कंडीशनर","text_en":"Air conditioner"},{"key":"D","text_hi":"हीटर","text_en":"Room heater"}]$json$::jsonb, 'A',
    'जिम ने माँ से कहा कि वे हाथ से फेंटने वाला (old egg beater) इस्तेमाल करें।', 'Jim told her to save electricity by using her old hand egg beater instead.',
    'जिम अपनी माँ को इलेक्ट्रिक मिक्सर चलाते देख बिजली बचाने की सलाह देता है।', 'Jim spots his mother using the electric mixer and lectures her on saving electricity.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000018-0002-4000-8000-000000000017', 'bseb-10-eng', 'bseb-10-eng-ch2', 'Nose Pollution MCQ', 'PRACTICE', 'MCQ', 'TOPPER', 'BSEB 2024',
    'मिस्टर विलियम्स के अनुसार जिम के घर का खाद का ढेर (compost pile) किस प्रकार का प्रदूषण फैलाता है?',
    'According to Mr. Williams, what kind of pollution does Jim family compost pile cause?',
    $json$[{"key":"A","text_hi":"ध्वनि प्रदूषण (Noise pollution)","text_en":"Noise pollution"},{"key":"B","text_hi":"जल प्रदूषण (Water pollution)","text_en":"Water pollution"},{"key":"C","text_hi":"नाक/गंध प्रदूषण (Nose pollution)","text_en":"Nose pollution"},{"key":"D","text_hi":"मृदा प्रदूषण (Soil pollution)","text_en":"Soil pollution"}]$json$::jsonb, 'C',
    'विलियम्स कहते हैं — "That stuff smells up the whole street!"', 'Williams complains that it smells up the entire street!',
    'मिस्टर विलियम्स मज़ाक में कहते हैं कि खाद के ढेर की बदबू "nose pollution" (नाक प्रदूषण) है।', 'Mr. Williams sarcastically calls the smelly compost pile "nose pollution".',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000018-0002-4000-8000-000000000018', 'bseb-10-eng', 'bseb-10-eng-ch2', 'Exam Pool: Little Tree', 'EXAM_ONLY', 'MCQ', 'BOARD', 'BSEB 2022',
    'मिस्टर जॉनसन के अनुसार जिम ने उनके आँगन से रास्ता बनाकर क्या नष्ट कर दिया था?',
    'According to Mr. Johnson, what did Jim destroy by making a path through his yard?',
    $json$[{"key":"A","text_hi":"एक छोटा पेड़ (A little tree)","text_en":"A little tree"},{"key":"B","text_hi":"उनकी साइकिल","text_en":"His bicycle"},{"key":"C","text_hi":"उनका लेटरबॉक्स","text_en":"His mailbox"},{"key":"D","text_hi":"उनका दरवाज़ा","text_en":"His wooden gate"}]$json$::jsonb, 'A',
    'पेड़ बचाने की बात करने वाले जिम ने खुद एक पौधा कुचल दिया था!', 'Ironically, the boy preaching about trees killed one himself!',
    'मिस्टर जॉनसन ने जिम को याद दिलाया कि उसने उनके आँगन से रास्ता बनाकर एक छोटा पेड़ (little tree) मार डाला था।', 'Mr. Johnson reminded Jim that his shortcut path across the yard killed a little tree.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000018-0002-4000-8000-000000000019', 'bseb-10-eng', 'bseb-10-eng-ch2', 'Exam Pool: TV Hours', 'EXAM_ONLY', 'MCQ', 'TOPPER', 'BSEB 2024',
    'जिम की माँ व्यंग्य से कहती हैं कि जिम एक दिन में कितने घंटे टीवी देखता है?',
    'Jim mother sarcastically says that Jim watches television for how many hours a day?',
    $json$[{"key":"A","text_hi":"2 घंटे","text_en":"Two hours"},{"key":"B","text_hi":"10 घंटे","text_en":"Ten hours"},{"key":"C","text_hi":"18 घंटे","text_en":"Eighteen hours"},{"key":"D","text_hi":"27 घंटे (Twenty-seven hours)","text_en":"Twenty-seven hours"}]$json$::jsonb, 'D',
    'यह एक हास्यपूर्ण अतिशयोक्ति है — 24 घंटे के दिन से भी अधिक!', 'It is a humorous exaggeration—even more than 24 hours in a day!',
    'माँ व्यंग्य से कहती हैं कि जिम दिन में सत्ताईस घंटे (twenty-seven hours a day) टीवी देखता है।', 'His mother humorously exaggerates that Jim watches TV twenty-seven hours a day.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000018-0002-4000-8000-000000000020', 'bseb-10-eng', 'bseb-10-eng-ch2', 'Neighbours Encounter 5M PYQ', 'PRACTICE', 'LONG_5M', 'TOPPER', 'BSEB 2023',
    '"Me and the Ecology Bit" में जिम के तीन पड़ोसियों (विलियम्स, ग्रीन, जॉनसन) से हुई भेंट का वर्णन करें और बताएँ कि इस कहानी से हमें क्या शिक्षा मिलती है।',
    'Describe Jim encounters with his three neighbours (Mr. Williams, Ms. Greene, and Mr. Johnson) in "Me and the Ecology Bit" and state the lesson of the story.',
    NULL, NULL,
    'तीनों पड़ोसियों के प्रसंग, माँ का उत्तर और "उपदेश से पहले स्वयं अमल करें" की सीख लिखें।', 'Cover all three neighbours, the mother remark, and the moral of practising before preaching.',
    NULL, NULL,
    'जोन लेक्साऊ की कहानी **"Me and the Ecology Bit"** में अख़बार बाँटने वाला लड़का **जिम** सप्ताहांत में अपने पड़ोसियों को पर्यावरण रक्षा का उपदेश देता है।

1. **मिस्टर विलियम्स:** वे पिछवाड़े में पत्तियाँ जला रहे थे। जिम ने खाद (compost) बनाने को कहा, तो विलियम्स ने उल्टा जिम के खाद के ढेर को *"nose pollution"* बता दिया।
2. **मिस ग्रीन:** जिम ने उनसे पुराने अख़बार अलग रखने को कहा, पर उन्होंने स्कूल की गाड़ी न आने की शिकायत की और जिम से अपने लॉन का **च्युइंगम रैपर** उठवाया।
3. **मिस्टर जॉनसन:** जिम ने उन्हें 2 ब्लॉक दूर डाकघर पैदल जाने की सलाह दी, तो जॉनसन ने जिम को उसकी **मोटरबाइक, स्नोमोबाइल** और आँगन में नष्ट हुए **छोटे पेड़** की याद दिला दी।

अंत में घर पर उसकी माँ ने भी 27 घंटे टीवी देखने पर उसे आईना दिखाया। **शिक्षा:** पर्यावरण की रक्षा भाषण देने से नहीं, बल्कि **स्वयं अपनी आदतें सुधारने** से होती है।', 'In Joan Lexau humorous story **"Me and the Ecology Bit"**, young paperboy **Jim** tries to preach ecology to his neighbours during his weekend collecting route.

1. **Mr. Williams:** Caught burning dry leaves, he dismisses Jim advice on making compost by calling Jim own compost pile *"nose pollution"*.
2. **Ms. Greene:** She refuses to stack newspapers because the school pickup never comes, and exposes Jim carelessness by making him pick up his **gum wrapper** and control his dog.
3. **Mr. Johnson:** Advised to walk two blocks to the post office, he turns the tables by pointing out Jim noisy **motorbike and snowmobile** and the **little tree** Jim killed by taking shortcuts.

Finally, Jim mother exposes his endless TV watching. **Moral:** Protecting the environment begins with **practising eco-friendly habits ourselves** rather than merely preaching to others.',
    $json$[{"cue_hi":"Williams: पत्तियाँ जलाना बनाम compost smell","cue_en":"Williams: burning leaves vs smelly compost"},{"cue_hi":"Ms. Greene: अख़बार बनाम gum wrapper और कुत्ता","cue_en":"Ms. Greene: newspapers vs gum wrapper & dog"},{"cue_hi":"Johnson: 2 blocks car बनाम motorbike/snowmobile/little tree","cue_en":"Johnson: 2-block drive vs motorbike/snowmobile/little tree"},{"cue_hi":"सीख: उपदेश से पहले स्वयं अमल करें","cue_en":"Lesson: practise ecology before preaching"}]$json$::jsonb,
    $json$[{"step_no":1,"marks":1,"criterion_hi":"लेखक (Joan Lexau) और जिम के paper route का परिचय","criterion_en":"Introduces Joan Lexau and Jim paper route"},{"step_no":2,"marks":1.5,"criterion_hi":"Mr. Williams व Ms. Greene के प्रसंगों का सटीक विवरण","criterion_en":"Accurate account of Mr. Williams and Ms. Greene"},{"step_no":3,"marks":1.5,"criterion_hi":"Mr. Johnson के पलटवार व माँ के व्यंग्य का उल्लेख","criterion_en":"Covers Mr. Johnson retort and mother irony"},{"step_no":4,"marks":1,"criterion_hi":"स्पष्ट निष्कर्ष / नैतिक शिक्षा","criterion_en":"Clear moral takeaway on practising before preaching"}]$json$::jsonb,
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

-- =============================================================================
-- UPGRADE CHAPTER 3: bseb-10-eng-ch3 — Gillu — Mahadevi Varma
-- =============================================================================

UPDATE public.chapter_notes
SET
  sections_json = (
    SELECT COALESCE(jsonb_agg(elem ORDER BY ord), '[]'::jsonb)
    FROM jsonb_array_elements(sections_json) WITH ORDINALITY AS t(elem, ord)
    WHERE COALESCE(elem->>'id', '') NOT IN ('eng3-sec5-translation', 'eng3-sec6-exercises')
  ) || $json$[
  {
    "id": "eng3-sec5-translation",
    "order": 5,
    "heading_hi": "5. पंक्ति-दर-पंक्ति अंग्रेज़ी से सरल हिंदी अनुवाद एवं मार्मिक अंश (Gillu)",
    "heading_en": "5. Line-by-Line Hindi Translation & Moving Extracts (Gillu)",
    "analogy_hi": "महादेवी वर्मा का \"गिल्लू\" हिंदी साहित्य के प्रसिद्ध संस्मरण \"मेरा परिवार\" से लिया गया है — इसकी हर पंक्ति में पशु-प्रेम और करुणा झलकती है।",
    "analogy_en": "Translated from Mahadevi Varma beloved Hindi memoir, every extract in \"Gillu\" radiates tenderness and deep empathy for tiny creatures.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "Gillu — क्रमबद्ध मार्मिक पंक्तियाँ व सरल हिंदी अनुवाद",
      "title_en": "Gillu — Sequential Moving Extracts & Hindi Translation",
      "caption_hi": "महादेवी वर्मा के संस्मरण \"गिल्लू\" के 7 प्रमुख अंश व उनका भावार्थ",
      "caption_en": "Seven core passages from Gillu with clear bilingual explanation",
      "headers_hi": [
        "प्रसंग",
        "मूल अंग्रेज़ी पंक्ति (Panorama Part-2)",
        "सरल हिंदी अनुवाद व भावार्थ"
      ],
      "headers_en": [
        "Episode",
        "Original English Line",
        "Clear Meaning & Context"
      ],
      "rows": [
        {
          "cells_hi": [
            "प्रारंभ (सोनजुही)",
            "Unexpectedly, one morning, when I entered the verandah from the room, I saw two crows playfully poking their beaks at the flowerpots, as if engaged in the game of hide and seek.",
            "एक सुबह अचानक कमरे से बरामदे में आने पर मैंने दो कौओं को गमलों के पास चोंच मारते देखा, मानो वे आँख-मिचौनी का खेल खेल रहे हों।"
          ],
          "cells_en": [
            "Opening (Verandah)",
            "Unexpectedly, one morning, when I entered the verandah from the room, I saw two crows playfully poking their beaks at the flowerpots, as if engaged in the game of hide and seek.",
            "Narrator discovers injured baby Gillu attacked by two crows near flowerpots."
          ]
        },
        {
          "cells_hi": [
            "प्राथमिक उपचार",
            "I gently lifted him up and brought him to my room, wiped the blood from his wounds with cotton wool and applied penicillin ointment.",
            "मैंने उसे धीरे से उठाकर कमरे में लाया, रुई से उसके घावों का खून पोंछा और पेनिसिलिन मरहम लगाया।"
          ],
          "cells_en": [
            "First Aid",
            "I gently lifted him up and brought him to my room, wiped the blood from his wounds with cotton wool and applied penicillin ointment.",
            "Shows Mahadevi Varma gentle nursing that saved the tiny squirrel."
          ]
        },
        {
          "cells_hi": [
            "नया रूप व नाम",
            "Within three or four months, he astonished everyone with his smooth fur, bushy tail and naughty, refurgent eyes. We transformed his common proper noun into a name — Gillu.",
            "तीन-चार महीनों में उसने अपने चिकने रोएँ, झब्बेदार पूँछ और चंचल चमकीली आँखों से सबको चकित कर दिया। हमने उसे गिल्लू नाम दिया।"
          ],
          "cells_en": [
            "Naming Gillu",
            "Within three or four months, he astonished everyone with his smooth fur, bushy tail and naughty, refurgent eyes. We transformed his common proper noun into a name — Gillu.",
            "Describes Gillu recovery, glossy blue-bead eyes, and affectionate naming."
          ]
        },
        {
          "cells_hi": [
            "भोजन व काजू",
            "He was an exception among all my pets: he would sit inside my plate and eat each grain of rice with great dexterity. Kaju was his favourite food.",
            "मेरे सभी पालतू जीवों में वह अपवाद था — वह मेरी थाली में बैठकर बड़ी सफ़ाई से चावल का एक-एक दाना खाता। काजू उसका सबसे प्रिय भोजन था।"
          ],
          "cells_en": [
            "Dining & Kaju",
            "He was an exception among all my pets: he would sit inside my plate and eat each grain of rice with great dexterity. Kaju was his favourite food.",
            "Highlights Gillu unique table manners and deep love for cashew nuts."
          ]
        },
        {
          "cells_hi": [
            "अस्पताल व सेवा",
            "When I was indisposed after a motor car accident, he would sit near my head and gently stroke my forehead and hair with his tiny paws like a caring nurse.",
            "मोटर दुर्घटना के बाद जब मैं अस्वस्थ थी, वह मेरे सिरहाने बैठकर नन्हे पंजों से मेरा माथा और बाल सहलाता, मानो कोई परिचारिका हो।"
          ],
          "cells_en": [
            "Nurse-like Care",
            "When I was indisposed after a motor car accident, he would sit near my head and gently stroke my forehead and hair with his tiny paws like a caring nurse.",
            "Demonstrates Gillu extraordinary empathy during the author illness."
          ]
        },
        {
          "cells_hi": [
            "अंतिम रात",
            "Squirrels have a life span of barely two years. All night he clung to the same finger with his icy claws which he had caught in his near-death state.",
            "गिलहरियों की जीवन-अवधि मुश्किल से दो वर्ष होती है। अंतिम रात वह अपने बर्फीले पंजों से मेरी वही उँगली पकड़े रहा जिसे उसने घायल अवस्था में थामा था।"
          ],
          "cells_en": [
            "Final Night",
            "Squirrels have a life span of barely two years. All night he clung to the same finger with his icy claws which he had caught in his near-death state.",
            "Poignant climax as Gillu dies peacefully holding his rescuer finger."
          ]
        },
        {
          "cells_hi": [
            "सोनजुही समाधि",
            "He was put to eternal rest under the Sonjuhi creeper — both because he loved this creeper most and because I hoped he would bloom again as a tiny yellow Juhi flower.",
            "उसे सोनजुही की लता के नीचे समाधि दी गई — क्योंकि वह इस लता से सबसे अधिक प्रेम करता था और मुझे विश्वास है कि किसी वसंत में वह पीली जुही की कली बनकर खिलेगा।"
          ],
          "cells_en": [
            "Sonjuhi Burial",
            "He was put to eternal rest under the Sonjuhi creeper — both because he loved this creeper most and because I hoped he would bloom again as a tiny yellow Juhi flower.",
            "Symbolic ending uniting love, nature, and rebirth in spring."
          ]
        }
      ]
    },
    "concept_md_hi": "### संस्मरण के मुख्य सूक्ष्म तथ्य (BSEB Topper Notes)\n\n1. **कौए की विरोधाभासी भूमिका (Kakabhushundi):** महादेवी वर्मा व्यंग्य से बताती हैं कि कौआ एक साथ **सम्मानित (venerated)** भी है (पितृपक्ष में पुरखों के रूप में बुलाया जाता है) और **तिरस्कृत (disrespected)** भी (उसकी कर्कश काँव-काँव को अपमान माना जाता है)।\n2. **गिल्लू का झूला और आज़ादी:** लेखिका ने खिड़की पर फूल रखने की छोटी डलिया (lightweight flower basket) में रुई बिछाकर गिल्लू का घर बनाया। जब वसंत में बाहर गिलहरियाँ आईं, तो उन्होंने खिड़की की **जाली का एक कोना खोल दिया (opened a corner of the wire-mesh)** ताकि गिल्लू बाहर घूमकर शाम को 4 बजे लौट सके!\n3. **गर्मी का अनोखा उपाय:** गर्मियों में लेखिका के पास रहने और ठंडक पाने के लिए गिल्लू **मिट्टी की सुराही (surahi)** पर लेट जाता था।\n4. **अस्पताल से लौटने पर दृश्य:** जब लेखिका दुर्घटना के बाद घर लौटीं और गिल्लू का झूला साफ़ किया, तो अंदर ढेर सारे **काजू** रखे मिले — उन दिनों गिल्लू ने दुख में अपना प्रिय भोजन भी नहीं खाया था!",
    "concept_md_en": "### High-Scoring Micro-Details from Gillu\n\n1. **Paradox of the Crow:** Mahadevi Varma wryly notes that the crow is strangely both **venerated** (honoured as ancestors during Pitripaksha) and **disrespected** (its cawing taken as contempt).\n2. **Basket Swing & Freedom:** Gillu lived in a cotton-lined lightweight flower basket hung by the window. Seeing Gillu watch outside squirrels, the narrator opened a corner of the **wire-mesh** so he could go out and return faithfully at 4 p.m.\n3. **Beating Summer Heat:** To stay both cool and close to Mahadevi Varma in summer, Gillu stretched flat on the earthen water pitcher (**surahi**).\n4. **Untouched Kaju:** While the author lay in hospital after a motor-car accident, Gillu barely ate—so many untouched **cashew nuts (kaju)** were later found inside his swing!",
    "exam_tip_hi": "मैट्रिक के 3 टॉप MCQ तथ्य: गिलहरी का झूला = **flower basket** · बाहर जाने का समय = **4 p.m. वापसी** · सुराही पर लेटना = **summer heat से बचने के लिए**!",
    "exam_tip_en": "Top 3 detail MCQs: Gillu home = **flower basket** · Daily return time = **4 p.m.** · Lying on **surahi** = staying cool in summer!",
    "glossary_terms": [
      {
        "term_hi": "Dexterity (डेक्सटेरिटी)",
        "term_en": "Dexterity",
        "pronunciation_hi": "डेक्सटेरिटी",
        "definition_hi": "अत्यंत निपुणता, सफ़ाई और कौशल।",
        "definition_en": "Great neatness and skill in using one hands or paws."
      },
      {
        "term_hi": "Indisposed (इंडिस्पोज़्ड)",
        "term_en": "Indisposed",
        "pronunciation_hi": "इंडिस्पोज़्ड",
        "definition_hi": "अस्वस्थ या बीमार होना।",
        "definition_en": "Slightly unwell or unable to work due to illness or injury."
      },
      {
        "term_hi": "Venerated (वेनेरेटेड)",
        "term_en": "Venerated",
        "pronunciation_hi": "वेनेरेटेड",
        "definition_hi": "अत्यंत सम्मानित या पूजनीय।",
        "definition_en": "Regarded with deep traditional respect or reverence."
      }
    ],
    "quick_check": {
      "q_hi": "लेखिका ने गिल्लू को बाहर घूमने की आज़ादी देने के लिए क्या किया?",
      "q_en": "What did Mahadevi Varma do to give Gillu freedom to go outside?",
      "answer_hi": "उन्होंने खिड़की की **जाली का एक कोना खोल दिया (opened a corner of the wire-mesh)** ताकि वह बाहर जा सके और शाम को वापस आ सके।",
      "answer_en": "She removed some nails to **open a corner of the window wire-mesh** so he could go out and return safely."
    }
  },
  {
    "id": "eng3-sec6-exercises",
    "order": 6,
    "heading_hi": "6. संपूर्ण पाठ्यपुस्तक अभ्यास प्रश्नोत्तर एवं BSEB PYQs (Gillu)",
    "heading_en": "6. Complete Panorama Part-2 Textbook Q&A & BSEB PYQs (Gillu)",
    "analogy_hi": "महादेवी वर्मा के \"गिल्लू\" से हर साल मैट्रिक परीक्षा में कम से कम 2–3 MCQ और एक 2-अंक या 5-अंक प्रश्न अवश्य आता है।",
    "analogy_en": "Mahadevi Varma \"Gillu\" is one of the highest-weightage chapters in BSEB Matric English, appearing every single year.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "Panorama Part-2 — अध्याय 3 संपूर्ण अभ्यास व PYQ उत्तर बैंक",
      "title_en": "Panorama Part-2 — Chapter 3 Textbook Exercises & PYQ Bank",
      "caption_hi": "गिल्लू पाठ के सभी B.1, B.2 और बोर्ड प्रश्नों के प्रामाणिक उत्तर",
      "caption_en": "Authentic solutions for all Panorama Part-2 Chapter 3 exercises",
      "headers_hi": [
        "अभ्यास वर्ग",
        "पाठ्यपुस्तक / बोर्ड प्रश्न",
        "सटीक परीक्षा-योग्य उत्तर"
      ],
      "headers_en": [
        "Section",
        "Textbook / Board Question",
        "Exam-Ready Solution"
      ],
      "rows": [
        {
          "cells_hi": [
            "B.1.1 (Q1)",
            "How did Gillu sustain wounds?",
            "दो कौओं की चोंच के प्रहार (two beak wounds) से नन्हा गिल्लू गमलों के पास घायल हो गया था।"
          ],
          "cells_en": [
            "B.1.1 (Q1)",
            "How did Gillu sustain wounds?",
            "Two crows attacked tiny Gillu near the flowerpots, inflicting two beak wounds."
          ]
        },
        {
          "cells_hi": [
            "B.1.1 (Q2)",
            "Who started calling the tiny baby squirrel Gillu?",
            "लेखिका महादेवी वर्मा और उनके परिवार ने उसे प्यार से गिल्लू नाम दिया।"
          ],
          "cells_en": [
            "B.1.1 (Q2)",
            "Who started calling the tiny baby squirrel Gillu?",
            "The narrator Mahadevi Varma affectionately named the baby squirrel Gillu."
          ]
        },
        {
          "cells_hi": [
            "B.1.1 (Q3)",
            "Which ointment was applied on Gillu wounds?",
            "रुई से खून पोंछकर पेनिसिलिन मरहम (Penicillin ointment) लगाया गया।"
          ],
          "cells_en": [
            "B.1.1 (Q3)",
            "Which ointment was applied on Gillu wounds?",
            "After wiping blood with cotton wool, Penicillin ointment was applied."
          ]
        },
        {
          "cells_hi": [
            "B.2.1 (Q1)",
            "How did Gillu inform the narrator that he was hungry?",
            "भूख लगने पर वह \"चिक-चिक\" (chik-chik) की आवाज़ करके लेखिका को सूचित करता था।"
          ],
          "cells_en": [
            "B.2.1 (Q1)",
            "How did Gillu inform the narrator that he was hungry?",
            "He twittered \"chik-chik\" to tell the narrator he was hungry."
          ]
        },
        {
          "cells_hi": [
            "B.2.1 (Q2)",
            "What prompted the narrator to set Gillu free?",
            "गिल्लू को खिड़की की जाली के पास बैठकर बाहर की गिलहरियों को निहारते देख लेखिका ने जाली का कोना खोल दिया।"
          ],
          "cells_en": [
            "B.2.1 (Q2)",
            "What prompted the narrator to set Gillu free?",
            "Seeing him sit near the wire-mesh gazing longingly at outside squirrels, she opened a corner for him."
          ]
        },
        {
          "cells_hi": [
            "B.2.1 (Q3)",
            "What was Gillu condition on the last day of his life?",
            "उसने दिनभर कुछ नहीं खाया, बाहर नहीं गया और रातभर ठंडे पंजों से लेखिका की उँगली थामे रहा।"
          ],
          "cells_en": [
            "B.2.1 (Q3)",
            "What was Gillu condition on the last day of his life?",
            "He neither ate nor went out; all night he clung to the author finger with icy claws."
          ]
        },
        {
          "cells_hi": [
            "C.1 (Long PYQ)",
            "Why was Gillu buried under the Sonjuhi creeper?",
            "उसे सोनजुही की लता सबसे प्रिय थी और लेखिका को आशा थी कि वह पीली जुही की कली बनकर फिर खिलेगा।"
          ],
          "cells_en": [
            "C.1 (Long PYQ)",
            "Why was Gillu buried under the Sonjuhi creeper?",
            "He loved the Sonjuhi creeper most, and she hoped he would blossom again as a tiny yellow Juhi flower."
          ]
        }
      ]
    },
    "concept_md_hi": "### Panorama Part-2 अभ्यास प्रश्नोत्तर व शब्द-भंडार (अध्याय 3)\n\n#### 1. महत्वपूर्ण 2-अंकीय बोर्ड प्रश्न\n1. **Q: How did Mahadevi Varma feed the wounded baby squirrel at first?**\n   - **Ans:** At first, Gillu could not open his mouth to drink milk. After several hours of tender nursing, the narrator managed to pour a drop of water into his mouth using a **thin cotton wool wick** dipped in milk/water.\n2. **Q: How did Gillu attract Mahadevi Varma's attention when she sat down to write?**\n   - **Ans:** He would venture close to her feet, dart swiftly up the **curtain**, and descend with the same lightning speed until she caught him and tucked him inside a long **envelope**.\n3. **Q: What made Mahadevi Varma switch on the heater on Gillu's last night?**\n   - **Ans:** Gillu's tiny claws had grown icy cold as he clung to her finger. Trying to give him warmth and save his fading life, she switched on the room heater.\n\n#### 2. Textbook Grammar & Spelling\n- **BSEB Spellings:** `squirrel`, `penicillin`, `ointment`, `verandah`, `dexterity`, `envelope`, `exception`, `creeper`.\n- **Antonyms:** `unexpectedly × expectedly`, `tiny × huge`, `warmth × coldness`, `freedom × captivity`, `eternal × temporary`.",
    "concept_md_en": "### Complete Panorama Part-2 Exercises & Vocabulary (Chapter 3)\n\n#### 1. High-Yield 2-Mark Board Questions\n1. **Q: How did Mahadevi Varma nurse wounded Gillu at first?**\n   - **Ans:** She wiped the blood with cotton wool, applied Penicillin ointment, and after hours of patient effort fed him drops of milk using a **thin cotton wool wick**.\n2. **Q: How did Gillu grab the narrator's attention while she wrote?**\n   - **Ans:** He ran swiftly up and down the window **curtains** near her desk until she picked him up and playfully placed his body inside a long **envelope**.\n3. **Q: Why did the narrator switch on the heater on Gillu's final night?**\n   - **Ans:** Feeling Gillu's claws turning icy cold as he clung to her finger, she switched on the heater in a tender effort to warm him.\n\n#### 2. Spelling & Antonym Bank\n- **BSEB Spellings:** `squirrel`, `penicillin`, `ointment`, `verandah`, `dexterity`, `envelope`, `exception`.\n- **Antonyms:** `tiny × huge`, `warmth × coldness`, `freedom × captivity`, `eternal × temporary`.",
    "exam_tip_hi": "लिफ़ाफ़े (`envelope`) और जाली (`wire-mesh`) वाले प्रसंग से बोर्ड में बार-बार 2-अंक व Objective प्रश्न बनते हैं!",
    "exam_tip_en": "Watch for the playful **envelope** trick and the **wire-mesh** freedom scene in both MCQs and 2-mark questions!",
    "glossary_terms": [
      {
        "term_hi": "Refulgent (रिफ़ल्जेंट)",
        "term_en": "Refulgent",
        "pronunciation_hi": "रिफ़ल्जेंट",
        "definition_hi": "चमकदार, देदीप्यमान या उज्ज्वल (गिल्लू की नीली काँच जैसी आँखों के लिए)।",
        "definition_en": "Shining very brightly; radiant (used for Gillu bright eyes)."
      },
      {
        "term_hi": "Surahi (सुराही)",
        "term_en": "Surahi",
        "pronunciation_hi": "सुराही",
        "definition_hi": "पानी ठंडा रखने वाला लंबी गर्दन का मिट्टी का घड़ा।",
        "definition_en": "A traditional long-necked earthen pitcher that keeps drinking water cool."
      }
    ],
    "quick_check": {
      "q_hi": "गिल्लू लेखिका का ध्यान खींचने के लिए किस चीज़ पर तेज़ी से चढ़ता-उतरता था?",
      "q_en": "What did Gillu swiftly climb up and down to attract Mahadevi Varma attention?",
      "answer_hi": "कमरे के **पर्दे (curtains)** पर।",
      "answer_en": "The room **curtains**."
    }
  }
]$json$::jsonb,
  quality_checks_json = jsonb_set(
    jsonb_set(
      COALESCE(quality_checks_json, '{}'::jsonb),
      '{visuals_count}',
      '6'::jsonb,
      true
    ),
    '{analogy_count}',
    '6'::jsonb,
    true
  ),
  version = GREATEST(COALESCE(version, 1), 2),
  updated_at = NOW()
WHERE chapter_id = 'bseb-10-eng-ch3';

INSERT INTO public.questions (
  id, subject_id, chapter_id, topic_tag, bank_pool, question_type, difficulty_tier, exam_year_tag,
  q_hi, q_en, options_json, correct_option, clue_hi, clue_en, explanation_hi, explanation_en,
  model_answer_hi, model_answer_en, memory_cues_json, marking_scheme_json, visual_asset_json, is_published
) VALUES
  (
    '10000018-0003-4000-8000-000000000015', 'bseb-10-eng', 'bseb-10-eng-ch3', 'BSEB Empathy Lab', 'PRACTICE', 'SCENARIO_LAB', 'BOARD', 'BSEB 2024',
    '"Why was Gillu buried under the Sonjuhi creeper?" के लिए सबसे सटीक 2-अंकीय बोर्ड उत्तर चुनें:',
    'Choose the best 2-mark BSEB answer to "Why was Gillu buried under the Sonjuhi creeper?":',
    NULL, NULL,
    'दोनों कारण होने चाहिए: सोनजुही लता से गिल्लू का प्रेम + पीले जुही फूल के रूप में खिलने की आशा।', 'Include both reasons: his love for the creeper and her hope he will bloom as a tiny yellow Juhi flower.',
    'सोनजुही लता गिल्लू को सबसे प्रिय थी और महादेवी वर्मा को विश्वास था कि वह किसी वसंत में पीले जुही के फूल के रूप में फिर खिलेगा।', 'Gillu loved the Sonjuhi creeper most, and Mahadevi Varma hoped he would blossom again as a tiny yellow Juhi flower in spring.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SCENARIO_LAB",
  "variant": "WRITING_TEMPLATE",
  "scene_title_hi": "बोर्ड उत्तर जाँच: सोनजुही की लता के नीचे समाधि",
  "scene_title_en": "Board Answer Check: Burial Under the Sonjuhi Creeper",
  "prompt_hi": "कौन-सा उत्तर पूरे 2/2 अंक दिलाएगा?",
  "prompt_en": "Select the answer that strictly meets the BSEB 2-mark rubric:",
  "scene_diagram": null,
  "choices": [
    {
      "id": "c1",
      "icon": "FileText",
      "label_hi": "क्योंकि घर के बगीचे में सोनजुही के अलावा कोई और पौधा नहीं था।",
      "label_en": "Because there were no other plants anywhere in the garden."
    },
    {
      "id": "c2",
      "icon": "PenTool",
      "label_hi": "क्योंकि दो कौओं ने गिल्लू को सोनजुही के नीचे छोड़ा था।",
      "label_en": "Because the two crows had dropped Gillu under that tree."
    },
    {
      "id": "c3",
      "icon": "MessageSquare",
      "label_hi": "क्योंकि गिल्लू को सोनजुही की लता सबसे प्रिय थी और लेखिका को आशा थी कि किसी वसंत में वह पीले जुही के नन्हे फूल के रूप में फिर खिलेगा।",
      "label_en": "Because Gillu loved the Sonjuhi creeper most, and the narrator hoped he would bloom again one spring as a tiny yellow Juhi flower."
    },
    {
      "id": "c4",
      "icon": "List",
      "label_hi": "क्योंकि सोनजुही के पेड़ पर काजू के फल उगते हैं।",
      "label_en": "Because cashew nuts grow on the Sonjuhi creeper."
    }
  ],
  "correct_choice_id": "c3"
}$json$::jsonb,
    true
  ),
  (
    '10000018-0003-4000-8000-000000000016', 'bseb-10-eng', 'bseb-10-eng-ch3', 'Crow Attack MCQ', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2023',
    'नन्हे गिल्लू को बरामदे में गमलों के पास किन पक्षियों ने घायल किया था?',
    'Which birds had wounded baby Gillu near the flowerpots on the verandah?',
    $json$[{"key":"A","text_hi":"दो कबूतरों ने","text_en":"Two pigeons"},{"key":"B","text_hi":"दो कौओं ने (Two crows)","text_en":"Two crows"},{"key":"C","text_hi":"दो तोतों ने","text_en":"Two parrots"},{"key":"D","text_hi":"दो चील ने","text_en":"Two eagles"}]$json$::jsonb, 'B',
    'वे गमलों के पास आँख-मिचौनी (hide and seek) जैसा खेल खेल रहे थे।', 'They were poking their beaks near the flowerpots like a game of hide and seek.',
    'दो कौओं (two crows) की चोंच से नन्हा गिल्लू घायल हो गया था।', 'Two crows had wounded tiny Gillu with their beaks near the flowerpots.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000018-0003-4000-8000-000000000017', 'bseb-10-eng', 'bseb-10-eng-ch3', 'Gillu Return Time', 'PRACTICE', 'MCQ', 'TOPPER', 'BSEB 2024',
    'जाली का कोना खुलने के बाद बाहर घूमने गया गिल्लू प्रतिदिन कितने बजे लेखिका के कमरे में लौट आता था?',
    'After the wire-mesh opening was made, at what exact time did Gillu return to the narrator room daily?',
    $json$[{"key":"A","text_hi":"सुबह 8 बजे","text_en":"8 a.m."},{"key":"B","text_hi":"दोपहर 12 बजे","text_en":"12 noon"},{"key":"C","text_hi":"शाम 4 बजे (4 p.m.)","text_en":"4 p.m."},{"key":"D","text_hi":"रात 9 बजे","text_en":"9 p.m."}]$json$::jsonb, 'C',
    'जब लेखिका कॉलेज से घर लौटती थीं, ठीक उसी समय गिल्लू खिड़की से अंदर आ जाता था।', 'He returned punctually at the exact hour the narrator came home.',
    'लेखिका के लौटते ही ठीक शाम 4 बजे (4 p.m.) गिल्लू खिड़की से कमरे में आकर अपने झूले में झूलने लगता था।', 'Promptly at 4 p.m., when Mahadevi Varma returned, Gillu entered through the window.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000018-0003-4000-8000-000000000018', 'bseb-10-eng', 'bseb-10-eng-ch3', 'Exam Pool: Gillu Eyes', 'EXAM_ONLY', 'MCQ', 'BOARD', 'BSEB 2022',
    'संस्मरण के अनुसार गिल्लू की आँखों का रंग कैसा था?',
    'According to Mahadevi Varma, what colour were Gillu bright glass-bead eyes?',
    $json$[{"key":"A","text_hi":"लाल (Red)","text_en":"Red"},{"key":"B","text_hi":"नीली (Blue)","text_en":"Blue"},{"key":"C","text_hi":"हरी (Green)","text_en":"Green"},{"key":"D","text_hi":"पीली (Yellow)","text_en":"Yellow"}]$json$::jsonb, 'B',
    'पाठ में उसकी "blue glass-bead eyes" का उल्लेख है।', 'The memoir describes them as shining glass-bead eyes of the colour of the sky.',
    'गिल्लू की चमकदार काँच की मोती जैसी आँखें नीले रंग (blue) की थीं।', 'Gillu had bright, glossy blue glass-bead eyes.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000018-0003-4000-8000-000000000019', 'bseb-10-eng', 'bseb-10-eng-ch3', 'Exam Pool: Envelope Trick', 'EXAM_ONLY', 'MCQ', 'TOPPER', 'BSEB 2024',
    'जब लेखिका लिखती थीं, तो गिल्लू को शांत बैठाने के लिए वे उसे किस चीज़ में बंद कर देती थीं (केवल सिर बाहर रखते हुए)?',
    'To keep playful Gillu still while she wrote, Mahadevi Varma tucked his body inside a long:',
    $json$[{"key":"A","text_hi":"चाय का कप","text_en":"Tea cup"},{"key":"B","text_hi":"किताब का डिब्बा","text_en":"Book box"},{"key":"C","text_hi":"जूते का डिब्बा","text_en":"Shoe box"},{"key":"D","text_hi":"लिफ़ाफ़ा (Envelope)","text_en":"Envelope"}]$json$::jsonb, 'D',
    'पत्र रखने वाली कागज़ की लंबी चीज़ याद करें!', 'Think of a long paper cover used for letters on a writer desk!',
    'महादेवी वर्मा गिल्लू को एक लंबे लिफ़ाफ़े (envelope) में इस प्रकार रख देती थीं कि केवल उसका सिर और अगले पंजे बाहर रहें।', 'She placed him inside a long envelope with only his head and forepaws poking out.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000018-0003-4000-8000-000000000020', 'bseb-10-eng', 'bseb-10-eng-ch3', 'Gillu Rescue 2M PYQ', 'PRACTICE', 'SHORT_2M', 'BOARD', 'BSEB 2023',
    'महादेवी वर्मा ने घायल गिल्लू को कैसे बचाया और उसका प्राथमिक उपचार किस प्रकार किया?',
    'How did Mahadevi Varma rescue injured Gillu and nurse him back to health?',
    NULL, NULL,
    'दो कौओं से बचाना, रुई से खून पोंछना, पेनिसिलिन मरहम और रुई की बत्ती से दूध पिलाना।', 'Mention rescuing from two crows, cotton wool, Penicillin ointment, and thin cotton wick.',
    NULL, NULL,
    'महादेवी वर्मा ने बरामदे में गमलों के पास **दो कौओं की चोंच से घायल** नन्हे गिलहरी के बच्चे को उठाया। उन्होंने रुई से उसके घावों का खून पोंछकर **पेनिसिलिन मरहम (Penicillin ointment)** लगाया और कई घंटों के धैर्यपूर्ण प्रयास से **रुई की पतली बत्ती (cotton wool wick)** द्वारा उसके मुँह में दूध की बूँदें टपकाकर उसकी जान बचाई।', 'Mahadevi Varma gently rescued the tiny baby squirrel wounded by **two crows** near the flowerpots. She wiped his blood with cotton wool, applied **Penicillin ointment**, and after hours of patient nursing fed him drops of milk through a **thin cotton wool wick** until he recovered.',
    $json$[{"cue_hi":"दो कौओं से बचाव + Penicillin ointment","cue_en":"Rescued from two crows + Penicillin ointment"},{"cue_hi":"रुई की पतली बत्ती से दूध पिलाना","cue_en":"Fed milk using a thin cotton wool wick"}]$json$::jsonb,
    $json$[{"step_no":1,"marks":1,"criterion_hi":"दो कौओं से बचाव व पेनिसिलिन मरहम लगाने का उल्लेख","criterion_en":"States rescue from two crows and Penicillin ointment"},{"step_no":2,"marks":1,"criterion_hi":"रुई की पतली बत्ती से दूध/पानी पिलाकर जीवन रक्षा का वर्णन","criterion_en":"Explains patient feeding with cotton wool wick"}]$json$::jsonb,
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

-- =============================================================================
-- UPGRADE CHAPTER 4: bseb-10-eng-ch4 — God Made the Country (Poem) — William Cowper
-- =============================================================================

UPDATE public.chapter_notes
SET
  sections_json = (
    SELECT COALESCE(jsonb_agg(elem ORDER BY ord), '[]'::jsonb)
    FROM jsonb_array_elements(sections_json) WITH ORDINALITY AS t(elem, ord)
    WHERE COALESCE(elem->>'id', '') NOT IN ('eng4-sec5-translation', 'eng4-sec6-exercises')
  ) || $json$[
  {
    "id": "eng4-sec5-translation",
    "order": 5,
    "heading_hi": "5. संपूर्ण कविता का पंक्ति-दर-पंक्ति सरल हिंदी अनुवाद (God Made the Country)",
    "heading_en": "5. Complete Stanza-by-Stanza Hindi Translation (God Made the Country)",
    "analogy_hi": "विलियम कूपर की यह 20-पंक्ति कविता बिहार के शांत गाँवों की चाँदनी रात और चिड़ियों की चहचहाहट की तुलना शहर के शोर और कृत्रिम चकाचौंध से करती है।",
    "analogy_en": "William Cowper 20-line lyric contrasts peaceful moonlight and birdsong in villages with the noisy artificial glare of towns.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "God Made the Country — संपूर्ण कविता का पंक्ति-दर-पंक्ति अनुवाद",
      "title_en": "God Made the Country — Full Poem Line-by-Line Translation",
      "caption_hi": "विलियम कूपर की पूरी कविता के पाँचों भागों का सटीक हिंदी एवं अंग्रेज़ी भावार्थ",
      "caption_en": "Complete sequential breakdown of all five segments of Cowper poem",
      "headers_hi": [
        "भाग",
        "मूल अंग्रेज़ी पंक्तियाँ (Panorama Part-2)",
        "सरल हिंदी अनुवाद व भावार्थ"
      ],
      "headers_en": [
        "Part",
        "Original English Lines",
        "Simple Meaning & Imagery"
      ],
      "rows": [
        {
          "cells_hi": [
            "पंक्ति 1–4",
            "God made the country, and man made the town. What wonder then that health and virtue, gifts that can alone make sweet the bitter draught that life holds out to all, should most abound",
            "ईश्वर ने गाँव बनाया और मनुष्य ने शहर। तो इसमें क्या आश्चर्य कि स्वास्थ्य और सद्गुण — वे दो उपहार जो जीवन के कड़वे घूँट को मीठा बनाते हैं — सबसे अधिक गाँवों में पाए जाते हैं।"
          ],
          "cells_en": [
            "Lines 1–4",
            "God made the country, and man made the town. What wonder then that health and virtue, gifts that can alone make sweet the bitter draught that life holds out to all, should most abound",
            "Opens with the famous contrast: health and virtue flourish most in God-made villages."
          ]
        },
        {
          "cells_hi": [
            "पंक्ति 5–8",
            "And least be threatened in the fields and groves? Possess ye, therefore, ye who, borne about in chariots and sedans, know no fatigue but that of idleness, and taste no scenes",
            "और खेतों व उपवनों में सबसे कम ख़तरे में रहते हैं? अतः तुम जो रथों व पालकियों में ढोए जाते हो और केवल आलस्य की थकान जानते हो..."
          ],
          "cells_en": [
            "Lines 5–8",
            "And least be threatened in the fields and groves? Possess ye, therefore, ye who, borne about in chariots and sedans, know no fatigue but that of idleness, and taste no scenes",
            "Criticizes idle city folk carried in chariots and sedans who never truly walk in nature."
          ]
        },
        {
          "cells_hi": [
            "पंक्ति 9–12",
            "But such as art contrives, possess ye still your element; there only can ye shine; there only minds like yours can do no harm. Our groves were planted to console at noon",
            "तुम केवल बनावटी दृश्य पसंद करते हो, तो शहर में ही रहो — वहीं तुम्हारे जैसे मन नुकसान नहीं पहुँचाएँगे। हमारे उपवन दोपहर में विचारशील पथिक को सांत्वना देने के लिए लगाए गए हैं।"
          ],
          "cells_en": [
            "Lines 9–12",
            "But such as art contrives, possess ye still your element; there only can ye shine; there only minds like yours can do no harm. Our groves were planted to console at noon",
            "Contrasts artificial town tastes with rural groves planted to soothe pensive wanderers at noon."
          ]
        },
        {
          "cells_hi": [
            "पंक्ति 13–16",
            "The pensive wanderer in their shades. At eve the moonbeam, sliding softly in between the sleeping leaves, is all the light they wish, birds warbling all the music.",
            "उनकी छाँव में। शाम को सोती हुई पत्तियों के बीच धीरे से फिसलती चाँदनी ही वह सारा प्रकाश है जिसकी वे इच्छा करते हैं, और चिड़ियों की चहचहाहट ही उनका सारा संगीत है।"
          ],
          "cells_en": [
            "Lines 13–16",
            "The pensive wanderer in their shades. At eve the moonbeam, sliding softly in between the sleeping leaves, is all the light they wish, birds warbling all the music.",
            "Celebrates moonbeams through sleeping leaves and warbling birds as nature true light and music."
          ]
        },
        {
          "cells_hi": [
            "पंक्ति 17–20",
            "We can spare the splendour of your lamps; they but eclipse our softer satellite. Your songs confound our more harmonious notes: the thrush departs scared, and the offended nightingale is mute.",
            "हमें तुम्हारे चमकदार लैंप नहीं चाहिए; वे हमारे कोमल उपग्रह (चंद्रमा) को ढक लेते हैं। तुम्हारे शोर भरे गीत हमारे मधुर सुरों को भंग करते हैं: थ्रश पक्षी डरकर भाग जाता है और आहत बुलबुल मौन हो जाती है।"
          ],
          "cells_en": [
            "Lines 17–20",
            "We can spare the splendour of your lamps; they but eclipse our softer satellite. Your songs confound our more harmonious notes: the thrush departs scared, and the offended nightingale is mute.",
            "Concludes that town glare eclipses the moon and urban noise scares the thrush and silences the nightingale."
          ]
        }
      ]
    },
    "concept_md_hi": "### कविता के प्रमुख अलंकार एवं प्रतीक (Poetic Devices)\n\n1. **Softer Satellite (कोमल उपग्रह):** कवि ने **चंद्रमा (the moon)** को प्यार से *'our softer satellite'* कहा है, जिसकी शांत चाँदनी शहर के चमकदार लैंपों (splendid lamps) के आगे फीकी पड़ जाती है।\n2. **Bitter Draught (कड़वा घूँट):** जीवन की कठिनाइयों व दुखों के लिए रूपक (Metaphor)। केवल **Health (स्वास्थ्य)** और **Virtue (सद्गुण)** ही इस कड़वे घूँट को मीठा बना सकते हैं।\n3. **Fatigue of Idleness (आलस्य की थकान):** विरोधाभास (Paradox/Irony) — शहर के अमीर लोग मेहनत से नहीं, बल्कि पालकियों/रथों (chariots and sedans) में बैठे रहने के आलस्य से थक जाते हैं!\n4. **दो पक्षियों का वियोग:** शहरी गीतों के शोर से **Thrush (थ्रश पक्षी)** डरकर उड़ जाता है (`departs scared`), और **Nightingale (बुलबुल)** नाराज़ होकर चुप हो जाती है (`offended nightingale is mute`)।",
    "concept_md_en": "### Poetic Imagery & Key Symbols\n\n1. **Softer Satellite:** Cowper affectionate metaphor for **the moon**, whose gentle silver light is eclipsed by harsh town lamps.\n2. **Bitter Draught:** A metaphor for the hardships and sorrows of human life, sweetened only by **health** and **virtue**.\n3. **Fatigue of Idleness:** Sharp irony—wealthy town dwellers carried around in **chariots and sedans** grow tired not from honest labour, but from sheer idleness!\n4. **Silenced Birds:** Harsh urban songs disrupt rural harmony: the **thrush** flies away frightened, and the offended **nightingale** falls mute.",
    "exam_tip_hi": "मैट्रिक परीक्षा में 100% पूछे जाने वाले 2 जोड़े: `chariots and sedans` = शहरी आलस्य के वाहन · `thrush` = departs scared · `nightingale` = mute!",
    "exam_tip_en": "Memorize the exact bird outcomes: **Thrush** = departs scared · **Nightingale** = offended and mute!",
    "glossary_terms": [
      {
        "term_hi": "Sedans (सेडांस)",
        "term_en": "Sedans",
        "pronunciation_hi": "सेडांस",
        "definition_hi": "पालकी जैसी ढकी हुई सवारी जिसे कहार उठाकर चलते थे।",
        "definition_en": "Enclosed chairs carried on poles by bearers for wealthy city people."
      },
      {
        "term_hi": "Pensive (पेंसिव)",
        "term_en": "Pensive",
        "pronunciation_hi": "पेंसिव",
        "definition_hi": "गंभीर विचारों में डूबा हुआ या चिंतनशील।",
        "definition_en": "Deeply or quietly thoughtful."
      },
      {
        "term_hi": "Warbling (वॉर्बलिंग)",
        "term_en": "Warbling",
        "pronunciation_hi": "वॉर्बलिंग",
        "definition_hi": "पक्षियों का मधुर स्वर में चहचहाना।",
        "definition_en": "Singing softly with sweet, trilling bird notes."
      }
    ],
    "quick_check": {
      "q_hi": "शहर के अमीर लोग किन सवारियों में घूमते हैं और उन्हें कैसी थकान होती है?",
      "q_en": "How do idle town dwellers travel, and what is the only fatigue they know?",
      "answer_hi": "वे **रथों और पालकियों (chariots and sedans)** में घूमते हैं और उन्हें केवल **आलस्य की थकान (fatigue of idleness)** होती है।",
      "answer_en": "They are borne about in **chariots and sedans** and know only the **fatigue of idleness**."
    }
  },
  {
    "id": "eng4-sec6-exercises",
    "order": 6,
    "heading_hi": "6. संपूर्ण पाठ्यपुस्तक अभ्यास प्रश्नोत्तर एवं BSEB PYQs (God Made the Country)",
    "heading_en": "6. Complete Panorama Part-2 Textbook Q&A & BSEB PYQs (God Made the Country)",
    "analogy_hi": "इस कविता के सभी प्रश्न एक ही सूत्र पर टिके हैं: प्रकृति (ईश्वर-निर्मित गाँव) बनाम कृत्रिमता (मानव-निर्मित शहर)।",
    "analogy_en": "Every single question in this chapter flows from one master contrast: God-made natural country vs man-made artificial town.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "Panorama Part-2 — कविता 1 (God Made the Country) अभ्यास व PYQ बैंक",
      "title_en": "Panorama Part-2 — Poem 1 (God Made the Country) Q&A Bank",
      "caption_hi": "कविता के सभी पाठ्यपुस्तक प्रश्नों और बिहार बोर्ड PYQs के सटीक उत्तर",
      "caption_en": "Exam-ready answers for all textbook and BSEB board questions",
      "headers_hi": [
        "अभ्यास वर्ग",
        "पाठ्यपुस्तक / बोर्ड प्रश्न",
        "सटीक परीक्षा-योग्य उत्तर"
      ],
      "headers_en": [
        "Section",
        "Textbook / Board Question",
        "Exam-Ready Solution"
      ],
      "rows": [
        {
          "cells_hi": [
            "B.1 (Q1)",
            "Where do you find health and virtue?",
            "स्वास्थ्य और सद्गुण सबसे अधिक गाँवों (खेतों व उपवनों) में पाए जाते हैं।"
          ],
          "cells_en": [
            "B.1 (Q1)",
            "Where do you find health and virtue?",
            "Health and virtue abound most in the country (fields and groves)."
          ]
        },
        {
          "cells_hi": [
            "B.1 (Q2)",
            "Where do you find fields and groves?",
            "खेत और उपवन (fields and groves) गाँवों में पाए जाते हैं।"
          ],
          "cells_en": [
            "B.1 (Q2)",
            "Where do you find fields and groves?",
            "Fields and groves are found in the countryside (villages)."
          ]
        },
        {
          "cells_hi": [
            "B.1 (Q3)",
            "What is the source of light in villages in the evening?",
            "शाम के समय पत्तियों से छनकर आती चाँदनी (moonbeam) ही गाँव का प्रकाश है।"
          ],
          "cells_en": [
            "B.1 (Q3)",
            "What is the source of light in villages in the evening?",
            "Soft moonbeams sliding through the sleeping leaves provide evening light."
          ]
        },
        {
          "cells_hi": [
            "B.1 (Q4)",
            "Why is the nightingale mute in a town?",
            "शहर के कर्कश व बनावटी गीतों से आहत (offended) होकर बुलबुल मौन हो जाती है।"
          ],
          "cells_en": [
            "B.1 (Q4)",
            "Why is the nightingale mute in a town?",
            "Harsh, artificial town songs offend the nightingale and silence her music."
          ]
        },
        {
          "cells_hi": [
            "B.2 (Q1)",
            "What can make our life sweet?",
            "केवल स्वास्थ्य (health) और सद्गुण (virtue) जीवन के कड़वे घूँट को मीठा बना सकते हैं।"
          ],
          "cells_en": [
            "B.2 (Q1)",
            "What can make our life sweet?",
            "Only health and virtue can sweeten the bitter draught of life."
          ]
        },
        {
          "cells_hi": [
            "B.2 (Q2)",
            "What function do groves perform in a village?",
            "उपवन दोपहर की धूप में विचारशील पथिक (pensive wanderer) को छाँव और सांत्वना देते हैं।"
          ],
          "cells_en": [
            "B.2 (Q2)",
            "What function do groves perform in a village?",
            "Groves offer cooling shade and comfort to the pensive wanderer at noon."
          ]
        },
        {
          "cells_hi": [
            "C.1 (Long PYQ)",
            "Why is village life better than city life according to William Cowper?",
            "गाँव में स्वास्थ्य, सद्गुण, शांत चाँदनी व पक्षियों का संगीत है, जबकि शहर में आलस्य, बनावट व शोर है।"
          ],
          "cells_en": [
            "C.1 (Long PYQ)",
            "Why is village life better than city life according to William Cowper?",
            "Villages offer health, virtue, moonlight, and birdsong, whereas towns foster idleness, glare, and noise."
          ]
        }
      ]
    },
    "concept_md_hi": "### Panorama Part-2 अभ्यास प्रश्नोत्तर व शब्द-भंडार (कविता 1)\n\n#### 1. महत्वपूर्ण 2-अंकीय बोर्ड प्रश्न\n1. **Q: Why does William Cowper prefer the country to the town?**\n   - **Ans:** Cowper prefers the country because it is God's creation where health, virtue, shady groves, gentle moonlight, and sweet birdsong flourish naturally, free from urban noise and artificiality.\n2. **Q: What does the poet mean by 'our softer satellite'?**\n   - **Ans:** By 'our softer satellite', Cowper refers to the **moon**. He says rural folk do not need bright town lamps because artificial lamps eclipse the gentle beauty of moonlight.\n3. **Q: Why do town dwellers know only 'the fatigue of idleness'?**\n   - **Ans:** Wealthy town dwellers avoid physical work and move around in chariots and sedans; thus their only tiredness comes from inactivity and artificial amusements.\n\n#### 2. Vocabulary & Antonyms (BSEB Pattern)\n- **Antonyms:** `virtue × vice`, `sweet × bitter`, `natural × artificial`, `idleness × industry/activity`, `harmonious × harsh`, `mute × vocal`.\n- **Correct Spellings:** `virtue`, `chariot`, `satellite`, `splendour`, `harmonious`, `nightingale`, `pensive`.",
    "concept_md_en": "### Complete Panorama Part-2 Exercises & Word Study (Poem 1)\n\n#### 1. High-Yield 2-Mark Board Questions\n1. **Q: Why does William Cowper prefer the country to the town?**\n   - **Ans:** Because the countryside is God's own handiwork filled with health, virtue, restful groves, soft moonlight, and birdsong, unlike noisy, artificial towns.\n2. **Q: What does the phrase 'our softer satellite' refer to?**\n   - **Ans:** It refers to **the moon**, whose soft natural light is overshadowed by dazzling artificial city lamps.\n3. **Q: Why do town people experience only the 'fatigue of idleness'?**\n   - **Ans:** Carried around in chariots and sedans without honest labour, they grow weary simply from doing nothing.\n\n#### 2. Antonyms & Spellings\n- **Antonyms:** `virtue × vice`, `sweet × bitter`, `idleness × activity`, `harmonious × harsh`.\n- **BSEB Spellings:** `virtue`, `chariot`, `satellite`, `splendour`, `harmonious`, `nightingale`.",
    "exam_tip_hi": "बोर्ड की Spelling MCQ में `satellite` (एक 't', दो 'l') और `splendour` बहुत बार पूछे जाते हैं!",
    "exam_tip_en": "Master the spelling of `satellite` (single t, double l) and `splendour` for Matric OMR questions!",
    "glossary_terms": [
      {
        "term_hi": "Eclipse (इक्लिप्स)",
        "term_en": "Eclipse",
        "pronunciation_hi": "इक्लिप्स",
        "definition_hi": "ढक लेना या किसी की चमक को फीका कर देना।",
        "definition_en": "To obscure, overshadow, or dim the light of something."
      },
      {
        "term_hi": "Confound (कन्फ़ाउंड)",
        "term_en": "Confound",
        "pronunciation_hi": "कन्फ़ाउंड",
        "definition_hi": "अस्त-व्यस्त कर देना या भ्रमित/भंग करना।",
        "definition_en": "To confuse, disrupt, or overwhelm."
      }
    ],
    "quick_check": {
      "q_hi": "'Virtue' (सद्गुण) शब्द का सही विलोम (Antonym) क्या है?",
      "q_en": "What is the exact antonym of 'virtue'?",
      "answer_hi": "**Vice** (दुर्गुण / बुराई)।",
      "answer_en": "**Vice**."
    }
  }
]$json$::jsonb,
  quality_checks_json = jsonb_set(
    jsonb_set(
      COALESCE(quality_checks_json, '{}'::jsonb),
      '{visuals_count}',
      '6'::jsonb,
      true
    ),
    '{analogy_count}',
    '6'::jsonb,
    true
  ),
  version = GREATEST(COALESCE(version, 1), 2),
  updated_at = NOW()
WHERE chapter_id = 'bseb-10-eng-ch4';

INSERT INTO public.questions (
  id, subject_id, chapter_id, topic_tag, bank_pool, question_type, difficulty_tier, exam_year_tag,
  q_hi, q_en, options_json, correct_option, clue_hi, clue_en, explanation_hi, explanation_en,
  model_answer_hi, model_answer_en, memory_cues_json, marking_scheme_json, visual_asset_json, is_published
) VALUES
  (
    '10000018-0004-4000-8000-000000000015', 'bseb-10-eng', 'bseb-10-eng-ch4', 'BSEB Imagery Lab', 'PRACTICE', 'SCENARIO_LAB', 'BOARD', 'BSEB 2024',
    '"What do the artificial lamps of towns do to the rural evening?" का सर्वश्रेष्ठ 2-अंकीय बोर्ड उत्तर चुनें:',
    'Choose the best 2-mark BSEB answer to "Why do villagers spare the splendour of town lamps?":',
    NULL, NULL,
    'कोमल उपग्रह (चंद्रमा) की चाँदनी को ढक लेने (eclipse) की बात याद रखें।', 'Focus on the moonbeam through sleeping leaves and how town lamps eclipse the softer satellite.',
    'गाँव के लोगों के लिए पत्तियों से छनती चाँदनी पर्याप्त है; शहर के चमकदार लैंप उनके कोमल उपग्रह (चंद्रमा) की सुंदरता को ढक (eclipse) लेते हैं।', 'Villagers cherish soft moonbeams through leaves; artificial town lamps merely eclipse the gentle beauty of the moon.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SCENARIO_LAB",
  "variant": "WRITING_TEMPLATE",
  "scene_title_hi": "बोर्ड उत्तर मूल्यांकन: चाँदनी बनाम शहरी लैंप",
  "scene_title_en": "Board Answer Check: Moonlight vs Town Lamps",
  "prompt_hi": "पूरे 2/2 अंक दिलाने वाला सटीक उत्तर चुनें:",
  "prompt_en": "Select the response that wins full 2/2 marks:",
  "scene_diagram": null,
  "choices": [
    {
      "id": "c1",
      "icon": "FileText",
      "label_hi": "क्योंकि गाँव के लोगों के पास लैंप खरीदने के पैसे नहीं होते।",
      "label_en": "Because villagers cannot afford to buy electric bulbs."
    },
    {
      "id": "c2",
      "icon": "PenTool",
      "label_hi": "क्योंकि शहरी लैंप केवल दोपहर के समय उपवनों में जलते हैं।",
      "label_en": "Because city lamps shine only in village groves at noon."
    },
    {
      "id": "c3",
      "icon": "MessageSquare",
      "label_hi": "क्योंकि बुलबुल को शहर के चमकदार लैंप बहुत पसंद आते हैं।",
      "label_en": "Because the nightingale loves bright city streetlights."
    },
    {
      "id": "c4",
      "icon": "List",
      "label_hi": "गाँववासियों को पत्तियों के बीच फिसलती कोमल चाँदनी ही पर्याप्त लगती है; शहर के चमकदार लैंप उनके कोमल उपग्रह (चंद्रमा) की सुंदरता को ढक (eclipse) लेते हैं।",
      "label_en": "Villagers delight in soft moonbeams gliding through sleeping leaves; bright town lamps only eclipse the gentle glow of their softer satellite (the moon)."
    }
  ],
  "correct_choice_id": "c4"
}$json$::jsonb,
    true
  ),
  (
    '10000018-0004-4000-8000-000000000016', 'bseb-10-eng', 'bseb-10-eng-ch4', 'Town Vehicles MCQ', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2023',
    'कविता में शहर के आलसी लोग किन सवारियों में ढोए जाते हैं?',
    'In "God Made the Country", idle town dwellers are borne about in:',
    $json$[{"key":"A","text_hi":"नाव और जहाज़","text_en":"Boats and ships"},{"key":"B","text_hi":"ट्रेन और बस","text_en":"Trains and buses"},{"key":"C","text_hi":"रथ और पालकियाँ (Chariots and sedans)","text_en":"Chariots and sedans"},{"key":"D","text_hi":"साइकिल और कार","text_en":"Bicycles and cars"}]$json$::jsonb, 'C',
    '18वीं सदी की दो राजसी सवारियाँ याद करें!', 'Recall the two 18th-century conveyances named in line 7.',
    'कविता की पंक्ति कहती है: "borne about in chariots and sedans"।', 'Cowper describes town dwellers as "borne about in chariots and sedans".',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000018-0004-4000-8000-000000000017', 'bseb-10-eng', 'bseb-10-eng-ch4', 'Fatigue of Idleness', 'PRACTICE', 'MCQ', 'TOPPER', 'BSEB 2024',
    'विलियम कूपर के अनुसार शहर के अमीर लोग केवल किस प्रकार की थकान जानते हैं?',
    'According to William Cowper, the only fatigue that idle town dwellers know is the fatigue of:',
    $json$[{"key":"A","text_hi":"आलस्य (Idleness)","text_en":"Idleness"},{"key":"B","text_hi":"खेती-किसानी","text_en":"Farming"},{"key":"C","text_hi":"पैदल चलने","text_en":"Walking"},{"key":"D","text_hi":"संगीत गाने","text_en":"Singing"}]$json$::jsonb, 'A',
    'कविता की सटीक पंक्ति: "know no fatigue but that of ..."', 'Complete the line: "know no fatigue but that of ..."',
    'कवि व्यंग्य से कहते हैं कि शहर के लोग परिश्रम से नहीं, बल्कि केवल आलस्य की थकान (fatigue of idleness) जानते हैं।', 'Cowper ironically observes that they "know no fatigue but that of idleness".',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000018-0004-4000-8000-000000000018', 'bseb-10-eng', 'bseb-10-eng-ch4', 'Exam Pool: Evening Light', 'EXAM_ONLY', 'MCQ', 'BOARD', 'BSEB 2022',
    'शाम के समय गाँव में सोती हुई पत्तियों के बीच धीरे से क्या फिसलती है?',
    'At evening in the village, what slides softly in between the sleeping leaves?',
    $json$[{"key":"A","text_hi":"बिजली की रोशनी","text_en":"Electric light"},{"key":"B","text_hi":"धूल का गुबार","text_en":"Clouds of dust"},{"key":"C","text_hi":"चाँद की किरण (The moonbeam)","text_en":"The moonbeam"},{"key":"D","text_hi":"लैंप का धुआँ","text_en":"Smoke from lamps"}]$json$::jsonb, 'C',
    '"At eve the ______, sliding softly in between the sleeping leaves..."', 'Recall the soft natural light of the night sky.',
    'कविता के अनुसार शाम को सोती हुई पत्तियों के बीच चाँद की किरण (moonbeam) धीरे से फिसलती है।', 'The poem states: "At eve the moonbeam, sliding softly in between the sleeping leaves".',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000018-0004-4000-8000-000000000019', 'bseb-10-eng', 'bseb-10-eng-ch4', 'Exam Pool: Bitter Draught', 'EXAM_ONLY', 'MCQ', 'TOPPER', 'BSEB 2024',
    'कविता में "the bitter draught that life holds out to all" से कवि का क्या तात्पर्य है?',
    'In the poem, what does the metaphor "the bitter draught that life holds out to all" stand for?',
    $json$[{"key":"A","text_hi":"गाँव का ठंडा पानी","text_en":"Cool village water"},{"key":"B","text_hi":"जीवन के दुख और कठिनाइयाँ","text_en":"The sorrows and hardships of life"},{"key":"C","text_hi":"शहर का मीठा शरबत","text_en":"Sweet drinks in towns"},{"key":"D","text_hi":"जंगल के कड़वे फल","text_en":"Wild forest fruits"}]$json$::jsonb, 'B',
    'स्वास्थ्य और सद्गुण इस कड़वे घूँट को मीठा बनाते हैं।', 'Health and virtue are the two gifts that make this bitter cup sweet.',
    '"bitter draught" जीवन की पीड़ाओं और संघर्षों का रूपक है, जिन्हें केवल स्वास्थ्य व सद्गुण मधुर बनाते हैं।', 'The bitter draught symbolizes life inevitable hardships and sorrows, sweetened only by health and virtue.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000018-0004-4000-8000-000000000020', 'bseb-10-eng', 'bseb-10-eng-ch4', 'Country vs Town 5M PYQ', 'PRACTICE', 'LONG_5M', 'TOPPER', 'BSEB 2023',
    'विलियम कूपर की कविता "God Made the Country" के आधार पर ग्राम्य जीवन और शहरी जीवन के बीच चार प्रमुख अंतर स्पष्ट करें।',
    'Based on William Cowper poem "God Made the Country", contrast village life with town life on four major points.',
    NULL, NULL,
    'सृजनकर्ता, स्वास्थ्य/सद्गुण, प्रकाश (चाँदनी बनाम लैंप) और संगीत (पक्षी बनाम शोर) के चार बिंदु लिखें।', 'Organize around four pillars: Creator, Health & Virtue, Evening Light, and Music/Birds.',
    NULL, NULL,
    '18वीं सदी के कवि **विलियम कूपर** अपनी कविता **"God Made the Country"** में प्रकृति-रचित गाँव और मानव-निर्मित शहर के बीच गहरा अंतर दर्शाते हैं:

1. **सृजनकर्ता व शुद्धता:** गाँव ईश्वर की रचना है जो शुद्ध व स्वाभाविक है, जबकि शहर मनुष्य की बनावटी (artificial) रचना है।
2. **स्वास्थ्य, सद्गुण व परिश्रम:** गाँव के खेतों और उपवनों में **स्वास्थ्य (health)** व **सद्गुण (virtue)** सुरक्षित रहते हैं। इसके विपरीत शहर के अमीर लोग रथों व पालकियों में घूमते हैं और केवल **आलस्य की थकान** जानते हैं।
3. **संध्या का प्रकाश:** गाँव में पत्तियों से छनकर आती शांत **चाँदनी (moonbeam)** पर्याप्त है, जबकि शहर के चमकदार लैंप चंद्रमा (softer satellite) की शोभा को ढक (eclipse) लेते हैं।
4. **संगीत व पक्षी:** गाँव में पक्षियों की मधुर चहचहाहट गूँजती है, जबकि शहरी शोर से **थ्रश पक्षी** डरकर भाग जाता है और **बुलबुल** आहत होकर मौन हो जाती है।', 'In **"God Made the Country"**, 18th-century poet **William Cowper** draws four sharp contrasts between rural and urban life:

1. **Origin & Purity:** The countryside is **God creation**, pure and natural, whereas towns are artificial works contrived by man.
2. **Health, Virtue & Activity:** **Health and virtue** flourish safely in village fields and groves. In towns, wealthy residents carried in **chariots and sedans** know only the **fatigue of idleness**.
3. **Evening Light:** Country folk cherish soft **moonbeams** sliding through sleeping leaves, whereas dazzling city lamps **eclipse** the gentle moon (*softer satellite*).
4. **Music & Birds:** Villages enjoy harmonious **birdsong**, while loud town songs frighten away the **thrush** and leave the offended **nightingale** mute.',
    $json$[{"cue_hi":"God made country vs man made town","cue_en":"God-made country vs man-made town"},{"cue_hi":"Health & virtue vs fatigue of idleness","cue_en":"Health & virtue vs fatigue of idleness"},{"cue_hi":"Moonbeam vs splendid town lamps","cue_en":"Moonbeam vs eclipsing town lamps"},{"cue_hi":"Warbling birds vs scared thrush & mute nightingale","cue_en":"Birdsong vs scared thrush & mute nightingale"}]$json$::jsonb,
    $json$[{"step_no":1,"marks":1,"criterion_hi":"कवि (William Cowper) व ईश्वर-निर्मित गाँव बनाम मानव-निर्मित शहर का परिचय","criterion_en":"Names William Cowper and the core God vs man contrast"},{"step_no":2,"marks":1.5,"criterion_hi":"स्वास्थ्य, सद्गुण, उपवन बनाम रथ-पालकी व आलस्य की थकान","criterion_en":"Contrasts health/virtue/groves with chariots/idleness"},{"step_no":3,"marks":1.5,"criterion_hi":"चाँदनी (softer satellite) बनाम शहरी लैंप का अंतर","criterion_en":"Explains moonbeam vs eclipsing town lamps"},{"step_no":4,"marks":1,"criterion_hi":"पक्षियों का संगीत बनाम थ्रश और बुलबुल पर शहरी प्रभाव","criterion_en":"Concludes with birdsong vs scared thrush and mute nightingale"}]$json$::jsonb,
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

-- =============================================================================
-- UPGRADE CHAPTER 5: bseb-10-eng-ch5 — The Sleeping Porter (Poem) — Laxmi Prasad Devkota
-- =============================================================================

UPDATE public.chapter_notes
SET
  sections_json = (
    SELECT COALESCE(jsonb_agg(elem ORDER BY ord), '[]'::jsonb)
    FROM jsonb_array_elements(sections_json) WITH ORDINALITY AS t(elem, ord)
    WHERE COALESCE(elem->>'id', '') NOT IN ('eng5-sec5-translation', 'eng5-sec6-exercises')
  ) || $json$[
  {
    "id": "eng5-sec5-translation",
    "order": 5,
    "heading_hi": "5. संपूर्ण कविता का पंक्ति-दर-पंक्ति सरल हिंदी अनुवाद (The Sleeping Porter)",
    "heading_en": "5. Complete Stanza-by-Stanza Hindi Translation (The Sleeping Porter)",
    "analogy_hi": "नेपाल के महाकवि लक्ष्मी प्रसाद देवकोटा की यह कविता हिमालय के एक निर्धन कुली के श्रम को राजसी गरिमा प्रदान करती है — दिन में वह पर्वत से जूझता है और रात में नींद के साम्राज्य का राजा बन जाता है।",
    "analogy_en": "Nepali Mahakavi Laxmi Prasad Devkota elevates a humble Himalayan porter into a quiet hero who conquers mountain slopes by day and reigns as king of sleep by night.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "The Sleeping Porter — संपूर्ण कविता का पद-दर-पद अनुवाद",
      "title_en": "The Sleeping Porter — Complete Stanza-by-Stanza Translation",
      "caption_hi": "महाकवि लक्ष्मी प्रसाद देवकोटा की कविता के सभी पदों का सटीक हिंदी अर्थ",
      "caption_en": "Complete breakdown of every stanza in The Sleeping Porter",
      "headers_hi": [
        "पद / अंश",
        "मूल अंग्रेज़ी पंक्तियाँ (Panorama Part-2)",
        "सरल हिंदी अनुवाद व भावार्थ"
      ],
      "headers_en": [
        "Stanza",
        "Original English Lines",
        "Clear Meaning & Emotion"
      ],
      "rows": [
        {
          "cells_hi": [
            "पद 1 (बोझ व चढ़ाई)",
            "A twenty-five kilo load on his back, spine double bent, a six-mile climb up in the snows of winter, naked bones, skeleton-like frail frame.",
            "पीठ पर 25 किलो का बोझ, रीढ़ की हड्डी दोहरी मुड़ी हुई, सर्दी की बर्फ़ में 6 मील की खड़ी चढ़ाई, नंगी हड्डियाँ और कंकाल जैसा दुर्बल शरीर।"
          ],
          "cells_en": [
            "Stanza 1 (The Load)",
            "A twenty-five kilo load on his back, spine double bent, a six-mile climb up in the snows of winter, naked bones, skeleton-like frail frame.",
            "Depicts the crushing physical burden: 25 kg load, 6-mile snowy uphill climb, fragile frame."
          ]
        },
        {
          "cells_hi": [
            "पद 2 (रूप व साहस)",
            "Yet facing an uphill task, he is challenging the mountain. He is wearing a black cap, dirty, sweat-stained. His body is an abode of fleas and lice.",
            "फिर भी कठिन चढ़ाई का सामना करते हुए वह पर्वत को चुनौती दे रहा है। वह मैली, पसीने से सनी काली टोपी पहने है; उसका शरीर पिस्सुओं और जुओं का घर है।"
          ],
          "cells_en": [
            "Stanza 2 (Appearance)",
            "Yet facing an uphill task, he is challenging the mountain. He is wearing a black cap, dirty, sweat-stained. His body is an abode of fleas and lice.",
            "Contrasts his poverty (dirty black cap, fleas and lice) with his indomitable courage."
          ]
        },
        {
          "cells_hi": [
            "पद 3 (श्रम व हृदय)",
            "His mind very dull, although it emits a sulphur-like sour smell — but what a stout human figure! Like a bird his heart is twittering, panting, he is sweating and out of breath.",
            "उसका मन थकान से सुस्त है और शरीर से गंधक जैसी खट्टी गंध आती है — पर कितना मज़बूत मानवीय साहस! चिड़िया की तरह उसका दिल धड़क रहा है, वह हाँफता और पसीने से तर है।"
          ],
          "cells_en": [
            "Stanza 3 (Endurance)",
            "His mind very dull, although it emits a sulphur-like sour smell — but what a stout human figure! Like a bird his heart is twittering, panting, he is sweating and out of breath.",
            "Portrays sheer physical exhaustion alongside a stout, resilient human spirit."
          ]
        },
        {
          "cells_hi": [
            "पद 4 (पहाड़ी झोपड़ी)",
            "A hut on the cliff. His son shivering with cold — woes of hunger. The mother searching for nettles and vines. Beneath this hero of the mountain, the proud conqueror of nature.",
            "चट्टान पर बनी एक झोपड़ी। उसका बेटा ठंड और भूख की पीड़ा से काँप रहा है। माँ खाने के लिए बिच्छू-बूटी (nettles) व लताएँ खोज रही है — पर्वत के इस नायक के नीचे।"
          ],
          "cells_en": [
            "Stanza 4 (The Family)",
            "A hut on the cliff. His son shivering with cold — woes of hunger. The mother searching for nettles and vines. Beneath this hero of the mountain, the proud conqueror of nature.",
            "Reveals the painful poverty at home while calling the porter the hero of the mountain."
          ]
        },
        {
          "cells_hi": [
            "पद 5 (नींद का साम्राज्य)",
            "Are the snow-clad peaks above, only the star-studded lid of night. In this night the porter is in deep slumber, reigning over the rich kingdom of sleep.",
            "ऊपर बर्फ़ से ढकी चोटियाँ हैं और रात का तारों जड़ा आकाश है। इस रात कुली गहरी नींद में सोकर \"नींद के समृद्ध साम्राज्य\" पर सम्राट की तरह शासन कर रहा है।"
          ],
          "cells_en": [
            "Stanza 5 (Kingdom of Sleep)",
            "Are the snow-clad peaks above, only the star-studded lid of night. In this night the porter is in deep slumber, reigning over the rich kingdom of sleep.",
            "Sublime conclusion: sleep frees him from suffering and crowns him king of peace."
          ]
        }
      ]
    },
    "concept_md_hi": "### कविता के मार्मिक बिंब एवं अलंकार\n\n1. **Hero of the Mountain (पर्वत का नायक):** यद्यपि कुली का शरीर कंकाल जैसा कमज़ोर (`skeleton-like frail frame`) है और कपड़े मैले हैं, पर कवि उसे **'hero of the mountain'** और **'proud conqueror of nature'** कहकर श्रम की महानता को नमन करते हैं।\n2. **Simile (उपमा अलंकार):** `Like a bird, his heart is twittering` — भारी बोझ के कारण तेजी से धड़कते दिल की तुलना चहचहाती नन्ही चिड़िया से की गई है।\n3. **गंध और गरीबी का यथार्थ:** शरीर से **गंधक जैसी खट्टी गंध (sulphur-like sour smell)** आना, मैली **काली टोपी (black cap)** और **पिस्सू-जूँ (fleas and lice)** उसकी भयावह गरीबी को बिना छिपाए दिखाते हैं।\n4. **अंतिम विरोधाभास (Poetic Irony):** जागते समय उसके पास भोजन तक नहीं (माँ nettles और vines खोज रही है), पर रात में गहरी नींद (`deep slumber`) में वह **'rich kingdom of sleep'** का सम्राट बन जाता है — क्योंकि नींद अमीर-गरीब में भेद नहीं करती!",
    "concept_md_en": "### Poetic Imagery & Humane Message\n\n1. **Hero of the Mountain:** Despite his skeleton-like frail frame, Devkota honours the porter as the **hero of the mountain** and **proud conqueror of nature**, celebrating the dignity of labour.\n2. **Vivid Simile:** `Like a bird, his heart is twittering` compares his racing, breathless heart under the 25-kilo load to a trembling bird.\n3. **Stark Realism:** His sweat-stained **black cap**, **sulphur-like sour smell**, and **fleas and lice** vividly convey extreme poverty without false glamour.\n4. **Sublime Climax:** Awake, he faces hunger and cold (his mother hunts for **nettles and vines**); asleep under the **star-studded lid of night**, he reigns like a monarch over the **rich kingdom of sleep**.",
    "exam_tip_hi": "मैट्रिक के 4 पक्के MCQ शब्द: `sulphur-like sour smell` · `fleas and lice` · `star-studded lid of night` · `like a bird his heart is twittering`!",
    "exam_tip_en": "4 must-know phrases for MCQs: **sulphur-like sour smell**, **fleas and lice**, **star-studded lid of night**, and **heart twittering like a bird**!",
    "glossary_terms": [
      {
        "term_hi": "Slumber (स्लम्बर)",
        "term_en": "Slumber",
        "pronunciation_hi": "स्लम्बर",
        "definition_hi": "गहरी, शांत और सुखद नींद।",
        "definition_en": "Deep, peaceful sleep."
      },
      {
        "term_hi": "Nettles (नेटल्स)",
        "term_en": "Nettles",
        "pronunciation_hi": "नेटल्स",
        "definition_hi": "जंगली कँटीला पौधा (बिच्छू-बूटी) जिसे पहाड़ी गरीब उबालकर साग के रूप में खाते हैं।",
        "definition_en": "Wild stinging plants boiled and eaten as greens by poor mountain families."
      },
      {
        "term_hi": "Stout (स्टाउट)",
        "term_en": "Stout",
        "pronunciation_hi": "स्टाउट",
        "definition_hi": "मज़बूत, दृढ़ और साहसी।",
        "definition_en": "Strong, brave, and determined in spirit."
      }
    ],
    "quick_check": {
      "q_hi": "कवि ने कुली के तेज़ी से धड़कते हृदय की तुलना किससे की है?",
      "q_en": "What does the poet compare the porter panting, beating heart to?",
      "answer_hi": "एक **चिड़िया (a bird)** से — *\"Like a bird, his heart is twittering.\"*",
      "answer_en": "To **a bird** — *\"Like a bird, his heart is twittering.\"*"
    }
  },
  {
    "id": "eng5-sec6-exercises",
    "order": 6,
    "heading_hi": "6. संपूर्ण पाठ्यपुस्तक अभ्यास प्रश्नोत्तर एवं BSEB PYQs (The Sleeping Porter)",
    "heading_en": "6. Complete Panorama Part-2 Textbook Q&A & BSEB PYQs (The Sleeping Porter)",
    "analogy_hi": "कुली के बोझ (25 kg), चढ़ाई (6 miles), परिवार की झोपड़ी और नींद के साम्राज्य को क्रम से याद रखें — इस कविता का हर बोर्ड प्रश्न सरल हो जाएगा।",
    "analogy_en": "Organizing the poem into four scenes—load (25 kg), climb (6 miles), cliff hut, and kingdom of sleep—solves every exam question cleanly.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "Panorama Part-2 — कविता (The Sleeping Porter) अभ्यास व PYQ बैंक",
      "title_en": "Panorama Part-2 — The Sleeping Porter Q&A Bank",
      "caption_hi": "कविता के सभी पाठ्यपुस्तक अभ्यास और बिहार बोर्ड PYQs के मॉडल उत्तर",
      "caption_en": "Complete textbook and board PYQ model answers for Chapter 5",
      "headers_hi": [
        "अभ्यास वर्ग",
        "पाठ्यपुस्तक / बोर्ड प्रश्न",
        "सटीक परीक्षा-योग्य उत्तर"
      ],
      "headers_en": [
        "Section",
        "Textbook / Board Question",
        "Exam-Ready Solution"
      ],
      "rows": [
        {
          "cells_hi": [
            "B.1 (Q1)",
            "How much load does the porter have on his back?",
            "कुली की पीठ पर 25 किलो (twenty-five kilo) का भारी बोझ है।"
          ],
          "cells_en": [
            "B.1 (Q1)",
            "How much load does the porter have on his back?",
            "He carries a twenty-five kilo load on his back."
          ]
        },
        {
          "cells_hi": [
            "B.1 (Q2)",
            "What distance does the porter cover in the snows of winter?",
            "वह सर्दी की बर्फ़ में 6 मील (six-mile climb) की कठिन चढ़ाई चढ़ता है।"
          ],
          "cells_en": [
            "B.1 (Q2)",
            "What distance does the porter cover in the snows of winter?",
            "He covers a six-mile uphill climb in the snows of winter."
          ]
        },
        {
          "cells_hi": [
            "B.1 (Q3)",
            "Who is challenging the mountain?",
            "25 किलो बोझ उठाकर चढ़ता हुआ निर्धन कुली पर्वत को चुनौती दे रहा है।"
          ],
          "cells_en": [
            "B.1 (Q3)",
            "Who is challenging the mountain?",
            "The frail yet courageous mountain porter is challenging the mountain."
          ]
        },
        {
          "cells_hi": [
            "B.1 (Q4)",
            "What type of cap is he wearing?",
            "वह मैली और पसीने से सनी काली टोपी (dirty, sweat-stained black cap) पहने है।"
          ],
          "cells_en": [
            "B.1 (Q4)",
            "What type of cap is he wearing?",
            "He wears a dirty, sweat-stained black cap."
          ]
        },
        {
          "cells_hi": [
            "B.2 (Q1)",
            "What type of smell does the porter emit?",
            "उसके पसीने से तर शरीर से गंधक जैसी खट्टी गंध (sulphur-like sour smell) आती है।"
          ],
          "cells_en": [
            "B.2 (Q1)",
            "What type of smell does the porter emit?",
            "His body emits a sulphur-like sour smell."
          ]
        },
        {
          "cells_hi": [
            "B.2 (Q2)",
            "What is the mother searching for?",
            "माँ चट्टान की झोपड़ी में भूखे परिवार के लिए जंगली साग और लताएँ (nettles and vines) खोज रही है।"
          ],
          "cells_en": [
            "B.2 (Q2)",
            "What is the mother searching for?",
            "The mother is searching for wild nettles and vines to feed her hungry family."
          ]
        },
        {
          "cells_hi": [
            "B.2 (Q3)",
            "Who is the hero of the mountain?",
            "कठिन परिश्रम और प्रकृति पर विजय पाने के कारण कुली ही पर्वत का नायक (hero of the mountain) है।"
          ],
          "cells_en": [
            "B.2 (Q3)",
            "Who is the hero of the mountain?",
            "The sleeping porter is hailed as the hero of the mountain and proud conqueror of nature."
          ]
        },
        {
          "cells_hi": [
            "C.1 (Long PYQ)",
            "What does the poet mean by \"reigning over the rich kingdom of sleep\"?",
            "गहरी नींद कुली के सारे दुख-दर्द मिटाकर उसे एक राजा जैसी शांति और समृद्धि प्रदान करती है।"
          ],
          "cells_en": [
            "C.1 (Long PYQ)",
            "What does the poet mean by \"reigning over the rich kingdom of sleep\"?",
            "Deep slumber erases his poverty and toil, crowning him monarch of peace and rest."
          ]
        }
      ]
    },
    "concept_md_hi": "### Panorama Part-2 अभ्यास प्रश्नोत्तर व शब्द-भंडार (The Sleeping Porter)\n\n#### 1. महत्वपूर्ण 2-अंकीय बोर्ड प्रश्न\n1. **Q: Why is the porter's body called 'an abode of fleas and lice'?**\n   - **Ans:** The porter lives in extreme poverty and cannot afford clean clothes or proper hygiene; wearing a dirty, sweat-stained cap and rags while toiling daily, his body becomes an abode of fleas and lice.\n2. **Q: Describe the condition of the porter's family in the hut on the cliff.**\n   - **Ans:** In their freezing hut on the cliff, his little son shivers with cold and suffers the pangs of hunger, while the mother desperately searches for wild nettles and vines to cook.\n3. **Q: Why does Laxmi Prasad Devkota call the porter 'the proud conqueror of nature'?**\n   - **Ans:** Even with a frail skeleton-like body, the porter carries 25 kilos six miles uphill through winter snows without giving up, proving human willpower triumphs over harsh nature.\n\n#### 2. Vocabulary & Spelling Drill\n- **BSEB Spellings:** `skeleton`, `sulphur`, `conqueror`, `shivering`, `slumber`, `reigning`, `twittering`, `mountain`.\n- **Antonyms:** `frail × strong`, `dirty × clean`, `sour × sweet`, `proud × humble`, `rich × poor`, `uphill × downhill`.",
    "concept_md_en": "### Complete Panorama Part-2 Exercises & Word Study (The Sleeping Porter)\n\n#### 1. High-Yield 2-Mark Board Questions\n1. **Q: Why is the porter's body described as 'an abode of fleas and lice'?**\n   - **Ans:** Grinding poverty leaves him in dirty, sweat-stained clothes without means for proper cleanliness, turning his weary body into an abode of fleas and lice.\n2. **Q: Describe the condition of the porter's family in the cliff hut.**\n   - **Ans:** In the icy cliff hut, his son shivers with cold and hunger while his mother searches for wild nettles and vines to feed the family.\n3. **Q: Why does the poet call the porter 'the proud conqueror of nature'?**\n   - **Ans:** Despite his frail frame, he braves freezing winter snows to haul a 25-kilo load six miles uphill, conquering nature through sheer human grit.\n\n#### 2. Spelling & Antonym Bank\n- **BSEB Spellings:** `skeleton`, `sulphur`, `conqueror`, `shivering`, `slumber`, `reigning`.\n- **Antonyms:** `frail × strong`, `dirty × clean`, `sour × sweet`, `rich × poor`, `uphill × downhill`.",
    "exam_tip_hi": "ध्यान दें: `reigning` (शासन करना) और `raining` (वर्षा होना) में भ्रम न हो — कविता के अंत में **reigning** over the rich kingdom of sleep है!",
    "exam_tip_en": "Spelling alert: **reigning** (ruling like a king), NOT raining! Remember: *reigning over the rich kingdom of sleep*.",
    "glossary_terms": [
      {
        "term_hi": "Abode (अबोड)",
        "term_en": "Abode",
        "pronunciation_hi": "अबोड",
        "definition_hi": "निवास-स्थान या घर।",
        "definition_en": "A place of residence; home or dwelling."
      },
      {
        "term_hi": "Conqueror (कॉन्करर)",
        "term_en": "Conqueror",
        "pronunciation_hi": "कॉन्करर",
        "definition_hi": "विजेता; कठिन बाधाओं पर विजय पाने वाला।",
        "definition_en": "One who overcomes or wins victory over great obstacles."
      }
    ],
    "quick_check": {
      "q_hi": "कुली के घर की स्थिति किस स्थान पर बताई गई है?",
      "q_en": "Where is the porter family hut situated?",
      "answer_hi": "एक **चट्टान पर (a hut on the cliff)**।",
      "answer_en": "It is **a hut on the cliff**."
    }
  }
]$json$::jsonb,
  quality_checks_json = jsonb_set(
    jsonb_set(
      COALESCE(quality_checks_json, '{}'::jsonb),
      '{visuals_count}',
      '6'::jsonb,
      true
    ),
    '{analogy_count}',
    '6'::jsonb,
    true
  ),
  version = GREATEST(COALESCE(version, 1), 2),
  updated_at = NOW()
WHERE chapter_id = 'bseb-10-eng-ch5';

INSERT INTO public.questions (
  id, subject_id, chapter_id, topic_tag, bank_pool, question_type, difficulty_tier, exam_year_tag,
  q_hi, q_en, options_json, correct_option, clue_hi, clue_en, explanation_hi, explanation_en,
  model_answer_hi, model_answer_en, memory_cues_json, marking_scheme_json, visual_asset_json, is_published
) VALUES
  (
    '10000018-0005-4000-8000-000000000015', 'bseb-10-eng', 'bseb-10-eng-ch5', 'BSEB Theme Lab', 'PRACTICE', 'SCENARIO_LAB', 'BOARD', 'BSEB 2024',
    '"Why does the poet call the porter the hero of the mountain?" के लिए सर्वश्रेष्ठ 2-अंकीय उत्तर चुनें:',
    'Choose the best 2-mark BSEB answer to "Why does Devkota call the porter the hero of the mountain?":',
    NULL, NULL,
    'दुर्बल शरीर के बावजूद 25 किलो बोझ, 6 मील बर्फ़ीली चढ़ाई और अदम्य साहस लिखें।', 'Highlight his courage in carrying 25 kilos six miles uphill in snow despite his frail body.',
    'दुर्बल कंकाल जैसे शरीर और गरीबी के बावजूद कुली 25 किलो बोझ लेकर बर्फ़ में 6 मील पहाड़ चढ़ता है — यही अदम्य साहस उसे पर्वत का नायक बनाता है।', 'Despite a frail skeleton-like frame and poverty, he hauls 25 kilos six miles up winter snows, making him a true hero of human endurance.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SCENARIO_LAB",
  "variant": "WRITING_TEMPLATE",
  "scene_title_hi": "बोर्ड उत्तर जाँच: पर्वत का नायक (Hero of the Mountain)",
  "scene_title_en": "Board Answer Check: Hero of the Mountain",
  "prompt_hi": "पूरे 2/2 अंक प्राप्त करने वाला उत्तर चुनें:",
  "prompt_en": "Select the answer that strictly meets the BSEB 2-mark rubric:",
  "scene_diagram": null,
  "choices": [
    {
      "id": "c1",
      "icon": "FileText",
      "label_hi": "दुर्बल कंकाल जैसे शरीर व गरीबी के बावजूद कुली 25 किलो बोझ लेकर सर्दी की बर्फ़ में 6 मील की खड़ी चढ़ाई पर विजय पाता है; उसका अदम्य साहस उसे पर्वत का नायक बनाता है।",
      "label_en": "Despite a frail skeleton-like frame and harsh poverty, the porter conquers a six-mile snowy uphill climb with a 25-kilo load; this indomitable courage makes him the hero of the mountain."
    },
    {
      "id": "c2",
      "icon": "PenTool",
      "label_hi": "क्योंकि कुली नेपाल के एक बड़े पहाड़ी महल का धनी मालिक था।",
      "label_en": "Because the porter owned a wealthy palace on top of the mountain."
    },
    {
      "id": "c3",
      "icon": "MessageSquare",
      "label_hi": "क्योंकि उसने बिना कोई बोझ उठाए आराम से पर्वत की सैर की थी।",
      "label_en": "Because he climbed the mountain leisurely without carrying any load."
    },
    {
      "id": "c4",
      "icon": "List",
      "label_hi": "क्योंकि वह दिनभर झोपड़ी में सोता रहता था और काम नहीं करता था।",
      "label_en": "Because he slept all day inside his hut without doing any work."
    }
  ],
  "correct_choice_id": "c1"
}$json$::jsonb,
    true
  ),
  (
    '10000018-0005-4000-8000-000000000016', 'bseb-10-eng', 'bseb-10-eng-ch5', 'Sulphur Smell MCQ', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2023',
    'कुली के पसीने से भीगे शरीर से किस प्रकार की गंध आती है?',
    'What kind of smell does the porter sweat-stained body emit?',
    $json$[{"key":"A","text_hi":"गुलाब जैसी मीठी खुशबू","text_en":"A rose-like sweet perfume"},{"key":"B","text_hi":"चंदन की सुगंध","text_en":"A sandalwood fragrance"},{"key":"C","text_hi":"वर्षा की मिट्टी की खुशबू","text_en":"The scent of wet earth"},{"key":"D","text_hi":"गंधक जैसी खट्टी गंध (Sulphur-like sour smell)","text_en":"A sulphur-like sour smell"}]$json$::jsonb, 'D',
    'कविता की पंक्ति में "sour smell" के साथ एक रासायनिक तत्व का नाम है।', 'Recall the yellow chemical element paired with "sour smell".',
    'कविता के अनुसार कुली के शरीर से गंधक जैसी खट्टी गंध (sulphur-like sour smell) आती है।', 'The poem specifically mentions a "sulphur-like sour smell".',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000018-0005-4000-8000-000000000017', 'bseb-10-eng', 'bseb-10-eng-ch5', 'Heart Simile MCQ', 'PRACTICE', 'MCQ', 'TOPPER', 'BSEB 2024',
    'चढ़ाई करते समय कुली का हृदय किसकी तरह फड़फड़ा / चहचहा (twittering) रहा है?',
    'While climbing uphill with his heavy load, the porter heart is twittering like a:',
    $json$[{"key":"A","text_hi":"चिड़िया (A bird)","text_en":"A bird"},{"key":"B","text_hi":"शेर (A lion)","text_en":"A lion"},{"key":"C","text_hi":"नदी (A river)","text_en":"A river"},{"key":"D","text_hi":"घंटी (A bell)","text_en":"A bell"}]$json$::jsonb, 'A',
    '"twittering" शब्द का प्रयोग पक्षियों की ध्वनि के लिए होता है।', 'The verb "twittering" describes the sound made by small feathered creatures.',
    'कविता कहती है — "Like a bird, his heart is twittering"।', 'Devkota uses the vivid simile: "Like a bird, his heart is twittering".',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000018-0005-4000-8000-000000000018', 'bseb-10-eng', 'bseb-10-eng-ch5', 'Exam Pool: Body Abode', 'EXAM_ONLY', 'MCQ', 'BOARD', 'BSEB 2022',
    'कविता के अनुसार कुली का शरीर किनका निवास-स्थान (abode) बना हुआ है?',
    'According to the poem, the porter body is an abode of:',
    $json$[{"key":"A","text_hi":"रेशम और आभूषण","text_en":"Silk and jewels"},{"key":"B","text_hi":"पिस्सू और जूँ (Fleas and lice)","text_en":"Fleas and lice"},{"key":"C","text_hi":"मधुमक्खियाँ और तितलियाँ","text_en":"Bees and butterflies"},{"key":"D","text_hi":"फूल और पत्तियाँ","text_en":"Flowers and leaves"}]$json$::jsonb, 'B',
    'अत्यधिक गरीबी और मैले कपड़ों के कारण शरीर पर लगने वाले दो छोटे जीव।', 'Two tiny insects linked with dirty, sweat-stained clothes in poverty.',
    'कविता की पंक्ति है: "His body is an abode of fleas and lice"।', 'The poet realistically writes: "His body is an abode of fleas and lice".',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000018-0005-4000-8000-000000000019', 'bseb-10-eng', 'bseb-10-eng-ch5', 'Exam Pool: Son Condition', 'EXAM_ONLY', 'MCQ', 'TOPPER', 'BSEB 2024',
    'चट्टान पर बनी झोपड़ी में कुली का पुत्र किस कारण काँप रहा है?',
    'Inside the hut on the cliff, why is the porter son shivering?',
    $json$[{"key":"A","text_hi":"तूफ़ान के डर से","text_en":"Out of fear of a storm"},{"key":"B","text_hi":"तेज़ बुखार से","text_en":"From high fever"},{"key":"C","text_hi":"पहाड़ी जानवरों के डर से","text_en":"From fear of wild beasts"},{"key":"D","text_hi":"ठंड और भूख की पीड़ा से (Cold and woes of hunger)","text_en":"With cold and woes of hunger"}]$json$::jsonb, 'D',
    'इसी कारण उसकी माँ जंगली साग व लताएँ (nettles and vines) खोज रही है।', 'That is why the mother is desperately searching for nettles and vines.',
    'झोपड़ी में उसका पुत्र ठंड से काँप रहा है और भूख की पीड़ा (woes of hunger) झेल रहा है।', 'His son shivers with winter cold and suffers the woes of hunger in the cliff hut.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000018-0005-4000-8000-000000000020', 'bseb-10-eng', 'bseb-10-eng-ch5', 'Cliff Hut Family 2M PYQ', 'PRACTICE', 'SHORT_2M', 'BOARD', 'BSEB 2024',
    'कुली के परिवार की दयनीय दशा का वर्णन "The Sleeping Porter" के आधार पर करें।',
    'Describe the pitiable condition of the porter family based on "The Sleeping Porter".',
    NULL, NULL,
    'चट्टान पर झोपड़ी, ठंड व भूख से काँपता बेटा, और nettles व vines खोजती माँ लिखें।', 'Mention the cliff hut, the shivering hungry son, and the mother searching for nettles and vines.',
    NULL, NULL,
    'कुली का परिवार एक बर्फीली **चट्टान पर बनी छोटी झोपड़ी (hut on the cliff)** में घोर गरीबी में रहता है। उसका नन्हा **पुत्र ठंड और भूख की पीड़ा से काँप रहा है**, जबकि **माँ** पेट भरने के लिए जंगली **बिच्छू-बूटी और लताएँ (nettles and vines)** खोज रही है।', 'The porter family lives in extreme poverty in a small **hut on a cliff**. His little **son shivers with winter cold and suffers the woes of hunger**, while the **mother** desperately searches for wild **nettles and vines** to feed them.',
    $json$[{"cue_hi":"चट्टान पर झोपड़ी + ठंड व भूख से काँपता बेटा","cue_en":"Hut on the cliff + son shivering with cold & hunger"},{"cue_hi":"माँ द्वारा nettles और vines की खोज","cue_en":"Mother searching for nettles and vines"}]$json$::jsonb,
    $json$[{"step_no":1,"marks":1,"criterion_hi":"चट्टान पर झोपड़ी तथा ठंड व भूख से काँपते पुत्र का उल्लेख","criterion_en":"Mentions cliff hut and son shivering with cold and hunger"},{"step_no":2,"marks":1,"criterion_hi":"माँ द्वारा nettles और vines खोजने का सटीक वर्णन","criterion_en":"Describes mother searching for nettles and vines"}]$json$::jsonb,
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
-- PART 2: NEW CHAPTERS CATALOG UPSERT (bseb-10-eng-ch6..ch12)
-- #############################################################################

INSERT INTO public.chapters (
  id, subject_id, chapter_no, title_en, title_hi, summary_en, summary_hi, bseb_weightage_marks, estimated_mins, is_published
) VALUES
  ('bseb-10-eng-ch6', 'bseb-10-eng', 6, 'Panorama Prose II: Indian Films, Acceptance Speech & Once Upon a Time', 'पैनोरमा गद्य भाग-2: भारतीय सिनेमा, स्वीकृति भाषण और एक समय की बात', 'Complete mastery of three landmark Panorama Part-2 prose chapters: Satyajit Ray critique of Indian cinema, Aung San Suu Kyi 1991 Nobel Acceptance Speech (delivered by Alexander Aris), and Toni Morrison 1993 Nobel parable "Once Upon a Time".', 'पैनोरमा भाग-2 के तीन प्रमुख गद्य पाठों का संपूर्ण अध्ययन: सत्यजीत राय का भारतीय सिनेमा विश्लेषण, आंग सान सू की का 1991 नोबेल स्वीकृति भाषण (अलेक्जेंडर एरिस द्वारा पठित), तथा टोनी मॉरिसन की 1993 नोबेल कथा "Once Upon a Time"।', 10, 22, true),
  ('bseb-10-eng-ch7', 'bseb-10-eng', 7, 'Panorama Prose III: The Unity of Indian Culture & Little Girls Wiser Than Men', 'पैनोरमा गद्य भाग-3: भारतीय संस्कृति की एकता और बड़ों से अधिक बुद्धिमान नन्ही लड़कियाँ', 'Complete study of Humayun Kabir classic lecture "The Unity of Indian Culture" (civilization vs culture, historical synthesis, vitality & toleration) and Leo Tolstoy Easter masterpiece "Little Girls Wiser Than Men" (Malasha, Akoulya, forgiveness over anger).', 'हुमायूँ कबीर के प्रसिद्ध व्याख्यान "The Unity of Indian Culture" (सभ्यता बनाम संस्कृति, ऐतिहासिक समन्वय, सहिष्णुता) तथा लियो टॉल्स्टॉय की कालजयी कहानी "Little Girls Wiser Than Men" (मलाशा और अकुलिया की क्षमाशीलता) का संपूर्ण अध्ययन।', 8, 20, true),
  ('bseb-10-eng-ch8', 'bseb-10-eng', 8, 'Panorama Poetry II: Ode on Solitude, Polythene Bag & Thinner Than a Crescent', 'पैनोरमा काव्य भाग-2: एकांत का गीत, पॉलिथीन बैग और अर्धचंद्र से भी कृश', 'Complete mastery of three unforgettable Panorama Part-2 poems: Alexander Pope "Ode on Solitude", Durga Prasad Panda eco-emotional poem "Polythene Bag", and Bihar own Maithil Kokil Vidyapati devotional lyric "Thinner Than a Crescent".', 'पैनोरमा भाग-2 की तीन प्रसिद्ध कविताओं का संपूर्ण अध्ययन: अलेक्जेंडर पोप की "Ode on Solitude", दुर्गा प्रसाद पांडा की "Polythene Bag", तथा बिहार के गौरव मैथिल कोकिल विद्यापति की मार्मिक कविता "Thinner Than a Crescent"।', 9, 22, true),
  ('bseb-10-eng-ch9', 'bseb-10-eng', 9, 'Panorama Poetry III: The Empty Heart, Koel & Martha', 'पैनोरमा काव्य भाग-3: रिक्त हृदय, कोयल और मार्था', 'Complete mastery of the final three Panorama Part-2 poems: Periasamy Thooran moral allegory on greed "The Empty Heart", Puran Singh passionate lyric "Koel", and Walter de la Mare dreamy storytelling poem "Martha".', 'पैनोरमा भाग-2 की अंतिम तीन कविताओं का संपूर्ण अध्ययन: पेरियासामी थूरन की लोभ-विरोधी कथा-कविता "The Empty Heart", पूरन सिंह का भावपूर्ण गीत "Koel", और वाल्टर डी ला मेयर की स्वप्निल कथा-कविता "Martha"।', 9, 22, true),
  ('bseb-10-eng-ch10', 'bseb-10-eng', 10, 'Panorama English Reader (Complete Supplementary Book — All 7 Stories)', 'पैनोरमा इंग्लिश रीडर (संपूर्ण पूरक पुस्तक — सभी 7 पाठ)', 'Complete mastery of all seven chapters of BSEB Panorama English Reader Part-2: January Night (Premchand), Allergy (Dr. Rana S.P. Singh), The Bet (Anton Chekhov), Quality (John Galsworthy), Sun and Moon (Katherine Mansfield), Two Horizons (Binapani Mohanty), and Love Defiled (Giridhar Jha).', 'बिहार बोर्ड पूरक पुस्तक "पैनोरमा इंग्लिश रीडर भाग-2" के सभी 7 पाठों का संपूर्ण अध्ययन: January Night (प्रेमचंद), Allergy (डॉ. राणा एस.पी. सिंह), The Bet (एंटन चेखव), Quality (जॉन गाल्सवर्दी), Sun and Moon (कैथरीन मैन्सफील्ड), Two Horizons (बीनापाणि मोहंती) और Love Defiled (गिरिधर झा)।', 10, 25, true),
  ('bseb-10-eng-ch11', 'bseb-10-eng', 11, 'Class 10 Board English Grammar Mastery — Tense, Voice, Narration & Translation', 'कक्षा 10 बोर्ड अंग्रेज़ी व्याकरण महारत — काल, वाच्य, कथन, अनुवाद और वर्तनी', 'Complete BSEB Class 10 Grammar toolkit covering Tense & Time, Active/Passive Voice, Direct/Indirect Narration, Prepositions, Modals, Subject-Verb Agreement, Idioms, Hindi-to-English Translation, and High-Frequency Board Spellings.', 'बिहार बोर्ड कक्षा 10 अंग्रेज़ी व्याकरण का संपूर्ण पैकेज: Tense, Active-Passive Voice, Direct-Indirect Narration, Prepositions, Modals, Subject-Verb Agreement, Idioms, हिंदी से अंग्रेज़ी अनुवाद और सही स्पेलिंग।', 30, 30, true),
  ('bseb-10-eng-ch12', 'bseb-10-eng', 12, 'Class 10 English Reading, Writing & BSEB 100-Mark Blueprint', 'कक्षा 10 अंग्रेज़ी पठन, लेखन कला एवं BSEB 100-अंक ब्लूप्रिंट', 'Complete mastery of the BSEB Class 10 English (Code 113) 100-Mark Blueprint: Unseen Prose & Poem Passages (20M), Paragraph/Essay Writing (5M), Formal Applications & Informal Letters, Notice, Message, Report & Speech Writing (15M) with top-scoring formats.', 'बिहार बोर्ड कक्षा 10 अंग्रेज़ी (कोड 113) के 100-अंक पेपर ब्लूप्रिंट का संपूर्ण मार्गदर्शन: अपठित गद्यांश व पद्यांश (20 अंक), अनुच्छेद लेखन (5 अंक), आवेदन-पत्र, अनौपचारिक पत्र, सूचना (Notice), संदेश (Message), रिपोर्ट और भाषण (15 अंक)।', 40, 30, true)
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

-- =============================================================================
-- CHAPTER 6: bseb-10-eng-ch6 — Panorama Prose II: Indian Films, Acceptance Speech & Once Upon a Time
-- =============================================================================

INSERT INTO public.chapter_notes (
  chapter_id, mindmap_json, sections_json, board_capsule_json, quality_checks_json, status, version
) VALUES (
  'bseb-10-eng-ch6',
  $json${
  "title_hi": "30-सेकंड माइंडमैप: पैनोरमा गद्य II (Ray · Suu Kyi · Morrison)",
  "title_en": "30-Second Mindmap: Panorama Prose II (Ray · Suu Kyi · Morrison)",
  "read_time_seconds": 30,
  "central_node": {
    "id": "eng6-root",
    "label_hi": "Panorama Prose II",
    "label_en": "Panorama Prose II (3 Essays)",
    "subtitle_hi": "Satyajit Ray · Aung San Suu Kyi · Toni Morrison",
    "subtitle_en": "Indian Films · Acceptance Speech · Once Upon a Time"
  },
  "branches": [
    {
      "id": "eng6-b1",
      "label_hi": "1. What is Wrong with Indian Films",
      "label_en": "1. What is Wrong with Indian Films",
      "color": "#1E3A8A",
      "children": [
        {
          "id": "eng6-b1-1",
          "label_hi": "लेखक: सत्यजीत राय (Our Films, Their Films)",
          "label_en": "Author: Satyajit Ray (from Our Films, Their Films)"
        },
        {
          "id": "eng6-b1-2",
          "label_hi": "दोष: हॉलीवुड की अंधी नकल, खराब स्क्रिप्ट व बनावटी तड़क-भड़क",
          "label_en": "Flaws: Blind Hollywood imitation, weak scripts & gloss"
        },
        {
          "id": "eng6-b1-3",
          "label_hi": "सराहना: धरती के लाल (IPTA) व नीचा नगर (1913: राजा हरिश्चंद्र)",
          "label_en": "Praised: Dharti Ke Lal & Neecha Nagar (1913: Raja Harishchandra)"
        }
      ]
    },
    {
      "id": "eng6-b2",
      "label_hi": "2. Acceptance Speech (1991)",
      "label_en": "2. Acceptance Speech (1991)",
      "color": "#059669",
      "children": [
        {
          "id": "eng6-b2-1",
          "label_hi": "वक्ता: अलेक्जेंडर एरिस (आंग सान सू की के ज्येष्ठ पुत्र)",
          "label_en": "Speaker: Alexander Aris (for mother Aung San Suu Kyi)"
        },
        {
          "id": "eng6-b2-2",
          "label_hi": "ओस्लो, 10 दिसंबर 1991 — नोबेल शांति पुरस्कार",
          "label_en": "Oslo, 10 Dec 1991 — Nobel Peace Prize (Burma/Myanmar)"
        },
        {
          "id": "eng6-b2-3",
          "label_hi": "मार्टिन लूथर किंग का कथन: भाईचारा हीरे-सोने से कीमती",
          "label_en": "Martin Luther King Jr.: brotherhood > diamonds, silver, gold"
        }
      ]
    },
    {
      "id": "eng6-b3",
      "label_hi": "3. Once Upon a Time (1993)",
      "label_en": "3. Once Upon a Time (1993)",
      "color": "#D97706",
      "children": [
        {
          "id": "eng6-b3-1",
          "label_hi": "लेखिका: टोनी मॉरिसन — साहित्य का नोबेल (1993)",
          "label_en": "Author: Toni Morrison — 1993 Nobel Prize in Literature"
        },
        {
          "id": "eng6-b3-2",
          "label_hi": "पात्र: नेत्रहीन, वृद्ध व बुद्धिमान अश्वेत स्त्री + युवा आगंतुक",
          "label_en": "Characters: Old blind wise Black woman + young visitors"
        },
        {
          "id": "eng6-b3-3",
          "label_hi": "प्रतीक: चिड़िया = भाषा (Language) · \"It is in your hands\"",
          "label_en": "Symbol: Bird = Language · \"It is in your hands\""
        }
      ]
    },
    {
      "id": "eng6-b4",
      "label_hi": "4. बोर्ड मैट्रिक 100% फोकस",
      "label_en": "4. Matric Board High-Yield Keys",
      "color": "#7C3AED",
      "children": [
        {
          "id": "eng6-b4-1",
          "label_hi": "वर्ष याद रखें: 1907 (short film), 1913 (feature), 1991 (Oslo), 1993 (Nobel)",
          "label_en": "Dates: 1907 short, 1913 feature, 1991 Oslo, 1993 Nobel"
        },
        {
          "id": "eng6-b4-2",
          "label_hi": "केंद्रीय संदेश: मौलिक कला, लोकतंत्र-शांति और जीवंत भाषा की ज़िम्मेदारी",
          "label_en": "Core themes: Authentic art, democracy/peace, responsible language"
        }
      ]
    }
  ]
}$json$::jsonb,
  $json$[
  {
    "id": "eng6-sec1-ray",
    "order": 1,
    "heading_hi": "1. What is Wrong with Indian Films — सत्यजीत राय का सिनेमा-दर्शन",
    "heading_en": "1. What is Wrong with Indian Films — Satyajit Ray Critique",
    "analogy_hi": "जैसे बिहार के किसी शादी-समारोह में असली पारंपरिक लोकगीत छोड़कर विदेशी धुन की अधूरी नकल करना अजीब लगता है, वैसे ही सत्यजीत राय कहते हैं कि भारतीय सिनेमा को हॉलीवुड की नकल छोड़ अपनी मिट्टी की सच्ची कहानी कहनी चाहिए।",
    "analogy_en": "Just as copying foreign fashion blindly erases local charm, Satyajit Ray argues Indian cinema must abandon Hollywood imitation and tell honest stories rooted in everyday Indian life.",
    "visual_diagram": {
      "type": "TIMELINE",
      "title_hi": "भारतीय सिनेमा के प्रमुख मील के पत्थर (सत्यजीत राय के निबंध से)",
      "title_en": "Key Milestones of Indian Cinema (From Satyajit Ray Essay)",
      "events": [
        {
          "year": "1907",
          "title_hi": "भारत की पहली लघु फ़िल्म (First Short Film)",
          "title_en": "First Short Film Produced in India",
          "detail_hi": "भारतीय सिनेमा की प्रारंभिक शुरुआत 1907 में लघु फ़िल्म से हुई।",
          "detail_en": "Indian film production began with the first short film in 1907."
        },
        {
          "year": "1913",
          "title_hi": "पहली फीचर फ़िल्म — राजा हरिश्चंद्र",
          "title_en": "First Indian Feature Film (1913)",
          "detail_hi": "दादासाहेब फाल्के की \"राजा हरिश्चंद्र\" से भारतीय फीचर फ़िल्म युग आरंभ हुआ।",
          "detail_en": "Marked the birth of full-length Indian feature cinema."
        },
        {
          "year": "1946–55",
          "title_hi": "यथार्थवादी सिनेमा: धरती के लाल, नीचा नगर, पथेर पांचाली",
          "title_en": "Realist Turn: Dharti Ke Lal, Neecha Nagar & Pather Panchali",
          "detail_hi": "सत्यजीत राय ने \"धरती के लाल\" (IPTA) और \"नीचा नगर\" को सही दिशा का ईमानदार प्रयास बताया।",
          "detail_en": "Ray praised Dharti Ke Lal and Neecha Nagar as rare honest steps toward realism.",
          "highlight": true
        },
        {
          "year": "1992",
          "title_hi": "सत्यजीत राय को ऑस्कर (Honorary) व भारत रत्न",
          "title_en": "Satyajit Ray — Honorary Oscar & Bharat Ratna",
          "detail_hi": "निबंध उनकी प्रसिद्ध पुस्तक \"Our Films, Their Films\" से संकलित है।",
          "detail_en": "This essay is taken from Ray classic book \"Our Films, Their Films\".",
          "highlight": true
        }
      ]
    },
    "concept_md_hi": "### सत्यजीत राय के निबंध के 4 मुख्य बिंदु\n1. **सिनेमा एक संपूर्ण कला है:** सिनेमा अकेले ही **कविता, संगीत, चित्रकला, नाटक, वास्तुकला (architecture) और विज्ञान** के कार्यों को जोड़ता है।\n2. **संख्या में आगे, गुणवत्ता में पीछे:** भारत हॉलीवुड के बाद दुनिया में **दूसरा सबसे बड़ा फ़िल्म निर्माता** है, फिर भी हमारी अधिकतर फ़िल्में अंतरराष्ट्रीय स्तर पर खरी नहीं उतरतीं।\n3. **मुख्य कमियाँ (Flaws):** भारतीय फ़िल्म निर्माता **हॉलीवुड की अंधी नकल** करते हैं, भारतीय जीवन के कच्चे यथार्थ (raw material of Indian life) की उपेक्षा करते हैं, कहानी में संगीत और अनावश्यक मेलोड्रामा ठूँसते हैं तथा **तालबद्ध दृश्य-प्रवाह (visual rhythm & economy)** का अभाव रखते हैं।\n4. **आशा की किरण:** राय ने **IPTA की 'धरती के लाल' (Dharti Ke Lal)** और **'नीचा नगर' (Neecha Nagar)** की सराहना की और सुझाव दिया कि भारतीय सिनेमा को **सादगी (simplicity), ईमानदारी (sincerity) और मौलिक भारतीय शैली** अपनानी चाहिए।",
    "concept_md_en": "### Four Core Ideas of Satyajit Ray Essay\n1. **Cinema as a Composite Art:** Cinema combines the functions of **poetry, music, painting, drama, architecture**, and modern **science**.\n2. **Quantity vs Quality:** Though India is the **second largest film producer** after Hollywood, very few Indian films meet international artistic standards.\n3. **Major Flaws:** Blind **imitation of Hollywood**, glossy melodrama, loud unnecessary songs, weak scripts, and failure to use the **raw material of real Indian life**.\n4. **Ray Solution:** Praising **Dharti Ke Lal** and **Neecha Nagar**, Ray urges Indian filmmakers to adopt **simplicity, honesty, visual economy**, and a distinct Indian idiom.",
    "exam_tip_hi": "पक्के MCQ: पुस्तक का नाम = **Our Films, Their Films** · पहली short film = **1907** · पहली feature film = **1913** · सराही गई फ़िल्में = **Dharti Ke Lal** व **Neecha Nagar**!",
    "exam_tip_en": "Guaranteed MCQs: Book = **Our Films, Their Films** · Short film = **1907** · Feature = **1913** · Praised films = **Dharti Ke Lal** & **Neecha Nagar**!",
    "glossary_terms": [
      {
        "term_hi": "Potent (पोटेंट)",
        "term_en": "Potent",
        "pronunciation_hi": "पोटेंट",
        "definition_hi": "अत्यंत शक्तिशाली और प्रभावशाली।",
        "definition_en": "Very powerful and influential."
      },
      {
        "term_hi": "Imitation (इमिटेशन)",
        "term_en": "Imitation",
        "pronunciation_hi": "इमिटेशन",
        "definition_hi": "बिना मौलिकता के किसी की नकल करना।",
        "definition_en": "Copying another style without originality."
      }
    ],
    "quick_check": {
      "q_hi": "सत्यजीत राय का निबंध 'What is Wrong with Indian Films' उनकी किस प्रसिद्ध पुस्तक से लिया गया है?",
      "q_en": "From which famous book by Satyajit Ray is 'What is Wrong with Indian Films' taken?",
      "answer_hi": "**Our Films, Their Films**।",
      "answer_en": "**Our Films, Their Films**."
    }
  },
  {
    "id": "eng6-sec2-suukyi",
    "order": 2,
    "heading_hi": "2. Acceptance Speech — आंग सान सू की (अलेक्जेंडर एरिस द्वारा पठित, 1991)",
    "heading_en": "2. Acceptance Speech — Aung San Suu Kyi (Delivered by Alexander Aris, 1991)",
    "analogy_hi": "सोचिए किसी स्वतंत्रता सेनानी को जेल में बंद कर दिया जाए और उसे विश्व का सबसे बड़ा शांति पुरस्कार मिले, तो उसका बेटा मंच पर खड़े होकर कहे — \"यह पुरस्कार मेरी माँ का नहीं, मेरे देश के हर संघर्षरत नागरिक का है!\" यही इस भाषण की आत्मा है।",
    "analogy_en": "Imagine a pro-democracy leader under house arrest whose son steps onto the Nobel stage to dedicate the prize to every suffering citizen—that selfless spirit defines this historic speech.",
    "visual_diagram": {
      "type": "FLOWCHART",
      "title_hi": "Acceptance Speech (ओस्लो, 10 दिसंबर 1991) — विचार प्रवाह",
      "title_en": "Acceptance Speech (Oslo, 10 Dec 1991) — Core Flow",
      "direction": "TB",
      "steps": [
        {
          "id": "as-s1",
          "label_hi": "1. पुरस्कार और परिस्थिति (10 दिसंबर 1991)",
          "label_en": "1. The Award & Context (10 Dec 1991)",
          "detail_hi": "आंग सान सू की बर्मा (म्यांमार) में नज़रबंद थीं; बड़े पुत्र अलेक्जेंडर एरिस ने ओस्लो में नोबेल शांति पुरस्कार ग्रहण किया।",
          "detail_en": "Under house arrest in Burma, Aung San Suu Kyi was represented in Oslo by her elder son Alexander Aris.",
          "accent": "indigo"
        },
        {
          "id": "as-s2",
          "label_hi": "2. बर्मा की जनता को समर्पण",
          "label_en": "2. Dedicated to All People of Burma",
          "detail_hi": "यह पुरस्कार केवल एक व्यक्ति का नहीं, बल्कि बर्मा के भिक्षुओं, छात्रों, महिलाओं और कैद नेताओं का सम्मान है।",
          "detail_en": "Aris declared the prize belongs to all men, women, children, monks, and students of Burma.",
          "accent": "emerald"
        },
        {
          "id": "as-s3",
          "label_hi": "3. मार्टिन लूथर किंग जूनियर का उद्धरण",
          "label_en": "3. Martin Luther King Jr. Quote",
          "detail_hi": "सच्चे भाईचारे और शांति का सौंदर्य हीरे, चाँदी या सोने से कहीं अधिक मूल्यवान है।",
          "detail_en": "The beauty of genuine brotherhood and peace is more precious than diamonds or silver or gold.",
          "accent": "amber"
        },
        {
          "id": "as-s4",
          "label_hi": "4. मानवता के लिए सार्वभौमिक संदेश",
          "label_en": "4. Universal Human Rights Vision",
          "detail_hi": "अत्याचार और उदासीनता से ऊपर उठकर मानवाधिकार, लोकतंत्र और शांति की वैश्विक जीत आवश्यक है।",
          "detail_en": "Humanity must rise above tyranny and indifference to uphold peace and democracy.",
          "accent": "slate"
        }
      ],
      "edges": [
        {
          "from": "as-s1",
          "to": "as-s2",
          "label_hi": "समर्पण",
          "label_en": "Dedication"
        },
        {
          "from": "as-s2",
          "to": "as-s3",
          "label_hi": "प्रेरणा",
          "label_en": "Inspiration"
        },
        {
          "from": "as-s3",
          "to": "as-s4",
          "label_hi": "संदेश",
          "label_en": "Vision"
        }
      ]
    },
    "concept_md_hi": "### Acceptance Speech के प्रमुख परीक्षा तथ्य\n- **नोबेल विजेता:** **आंग सान सू की (Aung San Suu Kyi)** — बर्मा (म्यांमार) की लोकतंत्र समर्थक नेता (National League for Democracy)।\n- **भाषण किसने पढ़ा?** उनके बड़े पुत्र **अलेक्जेंडर एरिस (Alexander Aris)** ने **10 दिसंबर 1991** को **ओस्लो (Oslo, नॉर्वे)** में, क्योंकि सू की बर्मा में नज़रबंद थीं।\n- **अन्य प्रमुख सम्मान:** नोबेल शांति पुरस्कार के अलावा उन्हें **रफ़्तो पुरस्कार (Rafto Prize)** और **सखारोव पुरस्कार (Sakharov Prize)** भी मिले।\n- **मार्टिन लूथर किंग जूनियर का अमर वाक्य:** *\"The beauty of genuine brotherhood and peace is more precious than diamonds or silver or gold.\"* — बिहार बोर्ड में यह पंक्ति बार-बार पूछी जाती है!",
    "concept_md_en": "### Essential Board Facts from Acceptance Speech\n- **Nobel Laureate:** **Aung San Suu Kyi**, pro-democracy leader of **Burma (Myanmar)**.\n- **Speaker at Oslo:** Her elder son **Alexander Aris** delivered the speech in **Oslo** on **10 December 1991** because she was detained under house arrest.\n- **Other Honours:** Besides the **Nobel Peace Prize**, she won the **Rafto Prize** and the **Sakharov Prize for Freedom of Thought**.\n- **Iconic Quote (Martin Luther King Jr.):** *\"The beauty of genuine brotherhood and peace is more precious than diamonds or silver or gold.\"*",
    "exam_tip_hi": "मैट्रिक के 3 सबसे लोकप्रिय MCQ: भाषण किसने दिया? -> **Alexander Aris** · कब? -> **10 December 1991 (Oslo)** · किसका उद्धरण है? -> **Martin Luther King Jr.**!",
    "exam_tip_en": "Top 3 Matric MCQs: Delivered by **Alexander Aris** · Date/City = **10 Dec 1991, Oslo** · Quoted leader = **Martin Luther King Jr.**!",
    "glossary_terms": [
      {
        "term_hi": "Tyranny (टिरनी)",
        "term_en": "Tyranny",
        "pronunciation_hi": "टिरनी",
        "definition_hi": "क्रूर, अन्यायपूर्ण और तानाशाही शासन।",
        "definition_en": "Cruel, oppressive, and unjust rule."
      },
      {
        "term_hi": "Emancipation (इमैन्सिपेशन)",
        "term_en": "Emancipation",
        "pronunciation_hi": "इमैन्सिपेशन",
        "definition_hi": "बंधन, अन्याय या दासता से मुक्ति।",
        "definition_en": "Liberation from oppression, bondage, or political restriction."
      }
    ],
    "quick_check": {
      "q_hi": "आंग सान सू की स्वयं ओस्लो में नोबेल शांति पुरस्कार लेने क्यों नहीं जा सकीं?",
      "q_en": "Why could Aung San Suu Kyi not attend the Nobel Peace Prize ceremony in Oslo herself?",
      "answer_hi": "क्योंकि वे बर्मा (म्यांमार) में सैन्य शासन द्वारा **नज़रबंद (under house arrest / detained)** थीं।",
      "answer_en": "Because she was **detained under house arrest** in Burma (Myanmar)."
    }
  },
  {
    "id": "eng6-sec3-morrison",
    "order": 3,
    "heading_hi": "3. Once Upon a Time — टोनी मॉरिसन की नोबेल कथा (1993)",
    "heading_en": "3. Once Upon a Time — Toni Morrison Nobel Parable (1993)",
    "analogy_hi": "सोचिए कुछ शरारती छात्र किसी नेत्रहीन गुरु की परीक्षा लेने मुट्ठी में एक चिड़िया छिपाकर पूछें — \"बताइए यह ज़िंदा है या मरी?\" गुरु कहें — \"यह तुम्हारे हाथों में है!\" यानी भाषा को जीवित रखना या मारना हमारे ही हाथ में है।",
    "analogy_en": "When teasing youths hide a bird in their hands to trick a blind wise woman by asking if it is dead or alive, her timeless reply—\"It is in your hands\"—makes them responsible for the life of language itself.",
    "visual_diagram": {
      "type": "SVG_DIAGRAM",
      "title_hi": "Once Upon a Time — प्रतीकात्मक रूपक आरेख (Symbolism Map)",
      "title_en": "Once Upon a Time — Literary Symbolism Map",
      "caption_hi": "टोनी मॉरिसन के 1993 नोबेल व्याख्यान में पात्रों और प्रतीकों का गहरा अर्थ",
      "caption_en": "Symbolic meanings of the characters and bird in Toni Morrison Nobel Lecture",
      "viewBox": "0 0 640 240",
      "elements": [
        {
          "kind": "rect",
          "x": 20,
          "y": 24,
          "width": 175,
          "height": 82,
          "rx": 12,
          "fill": "#EEF2FF",
          "stroke": "#1E3A8A",
          "strokeWidth": 2
        },
        {
          "kind": "label",
          "x": 107,
          "y": 54,
          "text_hi": "वृद्ध नेत्रहीन स्त्री",
          "text_en": "Old Blind Woman",
          "fill": "#1E3A8A",
          "fontSize": 13,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 107,
          "y": 78,
          "text_hi": "= अनुभवी लेखक (Writer)",
          "text_en": "= Practised Writer",
          "fill": "#334155",
          "fontSize": 11,
          "anchor": "middle"
        },
        {
          "kind": "rect",
          "x": 232,
          "y": 24,
          "width": 175,
          "height": 82,
          "rx": 12,
          "fill": "#FEF3C7",
          "stroke": "#D97706",
          "strokeWidth": 2
        },
        {
          "kind": "label",
          "x": 320,
          "y": 54,
          "text_hi": "हाथ में छिपी चिड़िया",
          "text_en": "Bird in Hand",
          "fill": "#B45309",
          "fontSize": 13,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 320,
          "y": 78,
          "text_hi": "= भाषा (Language)",
          "text_en": "= Language",
          "fill": "#334155",
          "fontSize": 11,
          "anchor": "middle"
        },
        {
          "kind": "rect",
          "x": 445,
          "y": 24,
          "width": 175,
          "height": 82,
          "rx": 12,
          "fill": "#ECFDF5",
          "stroke": "#059669",
          "strokeWidth": 2
        },
        {
          "kind": "label",
          "x": 532,
          "y": 54,
          "text_hi": "युवा आगंतुक (Youths)",
          "text_en": "Young Visitors",
          "fill": "#065F46",
          "fontSize": 13,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 532,
          "y": 78,
          "text_hi": "= नई पीढ़ी / पाठक",
          "text_en": "= New Generation",
          "fill": "#334155",
          "fontSize": 11,
          "anchor": "middle"
        },
        {
          "kind": "arrow",
          "x1": 195,
          "y1": 65,
          "x2": 230,
          "y2": 65,
          "stroke": "#475569",
          "strokeWidth": 2
        },
        {
          "kind": "arrow",
          "x1": 443,
          "y1": 65,
          "x2": 409,
          "y2": 65,
          "stroke": "#475569",
          "strokeWidth": 2
        },
        {
          "kind": "rect",
          "x": 90,
          "y": 144,
          "width": 460,
          "height": 68,
          "rx": 12,
          "fill": "#F5F3FF",
          "stroke": "#7C3AED",
          "strokeWidth": 2
        },
        {
          "kind": "label",
          "x": 320,
          "y": 173,
          "text_hi": "अमर उत्तर: \"It is in your hands!\" (यह तुम्हारे हाथों में है!)",
          "text_en": "Timeless Reply: \"It is in your hands!\"",
          "fill": "#5B21B6",
          "fontSize": 13,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 320,
          "y": 196,
          "text_hi": "संदेश: भाषा को जीवित रखना या दमनकारी बनाकर मार देना हमारी ज़िम्मेदारी है",
          "text_en": "Message: Keeping language alive or killing it is our shared responsibility",
          "fill": "#334155",
          "fontSize": 11,
          "anchor": "middle"
        },
        {
          "kind": "arrow",
          "x1": 320,
          "y1": 106,
          "x2": 320,
          "y2": 142,
          "stroke": "#7C3AED",
          "strokeWidth": 2
        }
      ]
    },
    "concept_md_hi": "### टोनी मॉरिसन की कथा 'Once Upon a Time' का सार\n- **लेखिका:** **टोनी मॉरिसन (Toni Morrison, 1931–2019)** — **1993** में साहित्य का नोबेल पुरस्कार जीतने वाली **पहली अफ्रीकी-अमेरिकी महिला**।\n- **कथा की पृष्ठभूमि:** शहर के बाहर अकेले एक छोटे घर में एक **वृद्ध, नेत्रहीन और बुद्धिमान अश्वेत स्त्री** रहती थी। वह **दासों की पुत्री (daughter of slaves)** थी और ग्रामीण समुदाय में एक **दिव्यदर्शी (clairvoyant)** के रूप में सम्मानित थी।\n- **युवाओं की शरारत:** कुछ युवा शहर से उसकी बुद्धिमानी को झूठा साबित करने आए। एक ने हाथ में **चिड़िया** छिपाकर पूछा — *\"बूढ़ी औरत, बताओ मेरे हाथ में जो चिड़िया है, वह जीवित है या मृत?\"*\n- **गूढ़ उत्तर:** लंबी चुप्पी के बाद स्त्री बोली — **\"मैं नहीं जानती कि चिड़िया जीवित है या मृत; मैं बस इतना जानती हूँ कि यह तुम्हारे हाथों में है (It is in your hands)।\"**\n- **प्रतीकवाद (Symbolism):** मॉरिसन स्पष्ट करती हैं कि **चिड़िया = भाषा (Language)** और **वृद्ध स्त्री = अनुभवी लेखक (practised writer)**। घृणा, झूठ और तानाशाही से भाषा मर जाती है, जबकि प्रेम और सत्य से भाषा जीवित रहती है।",
    "concept_md_en": "### Essence of Toni Morrison 'Once Upon a Time'\n- **Author:** **Toni Morrison (1931–2019)**, the **first African-American woman** to win the **Nobel Prize in Literature (1993)**.\n- **Setting & Protagonist:** Outside town lives an **old, blind, wise Black woman**, the **daughter of slaves**, revered by rural folk as a **clairvoyant** and rural prophet.\n- **The Test:** Mocking young visitors arrive to expose her as a fraud. Holding a bird, one asks: *\"Old woman, tell me whether the bird I am holding is living or dead.\"*\n- **The Wise Answer:** After a long silence, she answers: **\"I don't know whether the bird you are holding is dead or alive, but what I do know is that it is in your hands.\"**\n- **Symbolism:** The **bird** represents **language**, and the **old woman** represents a **practised writer**. Language lives or dies depending on how responsibly we use it.",
    "exam_tip_hi": "बोर्ड के 4 पक्के MCQ: टोनी मॉरिसन को नोबेल कब मिला? -> **1993** · वृद्ध स्त्री किसकी पुत्री थी? -> **Daughter of slaves** · चिड़िया किसका प्रतीक है? -> **Language** · स्त्री किसका प्रतीक है? -> **A practised writer**!",
    "exam_tip_en": "4 Guaranteed MCQs: Morrison Nobel year = **1993** · Old woman = **daughter of slaves / practised writer** · Bird = **Language**!",
    "glossary_terms": [
      {
        "term_hi": "Clairvoyant (क्लेयरवॉयंट)",
        "term_en": "Clairvoyant",
        "pronunciation_hi": "क्लेयरवॉयंट",
        "definition_hi": "अंतर्दृष्टि रखने वाला या भविष्य/छिपे सत्य को देखने वाला दिव्यदर्शी।",
        "definition_en": "A person believed to have deep insight beyond ordinary sight."
      },
      {
        "term_hi": "Oppressive (ऑप्रेसिव)",
        "term_en": "Oppressive",
        "pronunciation_hi": "ऑप्रेसिव",
        "definition_hi": "दमनकारी या अत्याचारी।",
        "definition_en": "Harsh, cruel, and limiting freedom."
      }
    ],
    "quick_check": {
      "q_hi": "टोनी मॉरिसन की कथा 'Once Upon a Time' में चिड़िया (bird) और वृद्ध स्त्री (old woman) किसके प्रतीक हैं?",
      "q_en": "In Toni Morrison 'Once Upon a Time', what do the bird and the old woman symbolize?",
      "answer_hi": "चिड़िया = **भाषा (Language)** और वृद्ध स्त्री = **अनुभवी लेखक (A practised writer)**।",
      "answer_en": "Bird = **Language**; Old woman = **A practised writer**."
    }
  },
  {
    "id": "eng6-sec4-compare",
    "order": 4,
    "heading_hi": "4. तीनों पाठों का तुलनात्मक चार्ट एवं 5-अंक सारांश फ़ॉर्मूला",
    "heading_en": "4. Master Comparison Matrix & 5-Mark Summary Formulas",
    "analogy_hi": "एक ही नज़र में तीनों महान लेखकों (सत्यजीत राय, आंग सान सू की, टोनी मॉरिसन) के देश, पुरस्कार, विधा और मुख्य संदेश की तुलना कर लेने से परीक्षा में कभी नाम या तथ्य आपस में नहीं उलझते।",
    "analogy_en": "Comparing Ray, Suu Kyi, and Morrison side by side prevents author-text mix-ups in the Matric OMR and subjective sections.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "Panorama Prose II — तीनों पाठों का एक-नज़र मास्टर चार्ट",
      "title_en": "Panorama Prose II — One-Glance Master Matrix",
      "caption_hi": "लेखक, विधा, वर्ष/स्रोत और केंद्रीय संदेश की तुलना",
      "caption_en": "Side-by-side comparison of authors, genres, dates, and central messages",
      "headers_hi": [
        "पाठ का नाम",
        "लेखक / वक्ता",
        "प्रमुख वर्ष व स्रोत",
        "केंद्रीय संदेश (Central Idea)"
      ],
      "headers_en": [
        "Chapter",
        "Author / Speaker",
        "Key Year & Source",
        "Central Message"
      ],
      "rows": [
        {
          "cells_hi": [
            "What is Wrong with Indian Films",
            "सत्यजीत राय (भारत)",
            "Our Films, Their Films (1907/1913)",
            "हॉलीवुड की नकल छोड़ मौलिक, सरल व यथार्थवादी भारतीय सिनेमा बनाएँ।"
          ],
          "cells_en": [
            "What is Wrong with Indian Films",
            "Satyajit Ray (India)",
            "Our Films, Their Films (1907/1913)",
            "Abandon Hollywood imitation; embrace sincere, simple Indian realism."
          ]
        },
        {
          "cells_hi": [
            "Acceptance Speech",
            "आंग सान सू की (वक्ता: अलेक्जेंडर एरिस)",
            "ओस्लो, 10 दिसंबर 1991 (नोबेल शांति)",
            "पुरस्कार बर्मा की जनता का है; भाईचारा व शांति हीरे-सोने से कीमती है।"
          ],
          "cells_en": [
            "Acceptance Speech",
            "Aung San Suu Kyi (via Alexander Aris)",
            "Oslo, 10 Dec 1991 (Nobel Peace)",
            "Prize belongs to Burma people; brotherhood & peace exceed gold."
          ]
        },
        {
          "cells_hi": [
            "Once Upon a Time",
            "टोनी मॉरिसन (अमेरिका)",
            "7 दिसंबर 1993 (नोबेल साहित्य)",
            "भाषा एक जीवित चिड़िया है; उसे बचाना या मारना हमारे हाथों में है।"
          ],
          "cells_en": [
            "Once Upon a Time",
            "Toni Morrison (USA)",
            "7 Dec 1993 (Nobel Literature)",
            "Language is a living bird; keeping it alive rests in our hands."
          ]
        }
      ]
    },
    "concept_md_hi": "### 5-अंक सारांश के त्वरित सूत्र\n- **Indian Films (Ray):** Indian cinema produces huge quantity yet suffers from Hollywood imitation, weak scripts, and gloss; Ray urges simplicity and authentic Indian imagery like *Dharti Ke Lal* and *Neecha Nagar*.\n- **Acceptance Speech (Suu Kyi):** Delivered by son Alexander Aris at Oslo in 1991, dedicating the Nobel Peace Prize to all Burmese citizens and echoing Martin Luther King Jr. that brotherhood and peace outweigh diamonds, silver, and gold.\n- **Once Upon a Time (Morrison):** A blind wise daughter of slaves replies *\"It is in your hands\"* to teasing youths holding a bird, teaching that language (the bird) survives only through responsible, caring human speech.",
    "concept_md_en": "### Rapid 5-Mark Summary Formulas\n- **Indian Films (Ray):** India is the world second largest film producer, yet blind Hollywood copying weakens quality; Ray calls for simple, sincere stories drawn from real Indian life.\n- **Acceptance Speech (Suu Kyi):** Alexander Aris accepted the 1991 Nobel Peace Prize in Oslo for his detained mother, dedicating it to Burma people and praising genuine brotherhood and peace.\n- **Once Upon a Time (Morrison):** Through the blind wise woman parable, Morrison warns that language—like the bird—is in our hands and must never be turned into oppressive dead speech.",
    "exam_tip_hi": "दोनों नोबेल भाषणों में अंतर स्पष्ट रखें: **1991 = Nobel Peace Prize (Aung San Suu Kyi / Oslo)** · **1993 = Nobel Prize in Literature (Toni Morrison / Stockholm)**!",
    "exam_tip_en": "Never mix the two Nobel speeches: **1991 = Peace (Aung San Suu Kyi, Oslo)** · **1993 = Literature (Toni Morrison)**!",
    "glossary_terms": [
      {
        "term_hi": "Laureate (लॉरिएट)",
        "term_en": "Laureate",
        "pronunciation_hi": "लॉरिएट",
        "definition_hi": "उच्च राष्ट्रीय या नोबेल सम्मान से विभूषित व्यक्ति।",
        "definition_en": "A person honoured with a prestigious award such as the Nobel Prize."
      },
      {
        "term_hi": "Parable (पैरेबल)",
        "term_en": "Parable",
        "pronunciation_hi": "पैरेबल",
        "definition_hi": "गहरा नैतिक या दार्शनिक संदेश देने वाली संक्षिप्त प्रतीकात्मक कथा।",
        "definition_en": "A short symbolic story designed to teach a deep moral or truth."
      }
    ],
    "quick_check": {
      "q_hi": "1991 और 1993 के नोबेल पुरस्कार विजेताओं के नाम और क्षेत्र बताएँ।",
      "q_en": "Name the 1991 and 1993 Nobel laureates featured in Panorama Prose II and their categories.",
      "answer_hi": "**1991:** आंग सान सू की (शांति / Peace) · **1993:** टोनी मॉरिसन (साहित्य / Literature)।",
      "answer_en": "**1991:** Aung San Suu Kyi (Peace) · **1993:** Toni Morrison (Literature)."
    }
  },
  {
    "id": "eng6-sec5-translation",
    "order": 5,
    "heading_hi": "5. पंक्ति-दर-पंक्ति प्रमुख उद्धरण व सरल हिंदी अनुवाद (Panorama Prose II)",
    "heading_en": "5. Key Extracts Line-by-Line Translation & Decoding (Panorama Prose II)",
    "analogy_hi": "इन छह मूल अंग्रेज़ी उद्धरणों का सटीक हिंदी अर्थ समझ लेने से पाठ-आधारित व्याख्या और Objective प्रश्न दोनों 100% पक्के हो जाते हैं।",
    "analogy_en": "Mastering these six authentic textbook quotations unlocks both reference-to-context questions and detail MCQs.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "तीनों गद्य पाठों की प्रमुख पंक्तियाँ व सरल हिंदी अनुवाद",
      "title_en": "Signature Extracts from All Three Prose Lessons & Translations",
      "caption_hi": "सत्यजीत राय, आंग सान सू की और टोनी मॉरिसन की प्रमुख पाठ्यपुस्तक पंक्तियाँ",
      "caption_en": "Key original lines from Ray, Suu Kyi, and Morrison with clear meaning",
      "headers_hi": [
        "पाठ",
        "मूल अंग्रेज़ी पंक्ति",
        "सरल हिंदी अनुवाद व प्रसंग"
      ],
      "headers_en": [
        "Lesson",
        "Original English Extract",
        "Meaning & Context"
      ],
      "rows": [
        {
          "cells_hi": [
            "Indian Films",
            "The cinema combines in various measures the functions of poetry, music, painting, drama, architecture and a host of other arts.",
            "सिनेमा विविध अनुपातों में कविता, संगीत, चित्रकला, नाटक, वास्तुकला तथा अन्य कलाओं के कार्यों को समाहित करता है।"
          ],
          "cells_en": [
            "Indian Films",
            "The cinema combines in various measures the functions of poetry, music, painting, drama, architecture and a host of other arts.",
            "Ray explains why cinema is the most potent composite art form."
          ]
        },
        {
          "cells_hi": [
            "Indian Films",
            "What our cinema needs above everything else is a style, an idiom, a sort of iconography of cinema, which would be uniquely and recognisably Indian.",
            "हमारे सिनेमा को सबसे अधिक एक ऐसी शैली और दृश्य-भाषा की आवश्यकता है जो विशिष्ट और स्पष्ट रूप से भारतीय हो।"
          ],
          "cells_en": [
            "Indian Films",
            "What our cinema needs above everything else is a style, an idiom, a sort of iconography of cinema, which would be uniquely and recognisably Indian.",
            "Ray core prescription: original Indian cinematic style over Hollywood copying."
          ]
        },
        {
          "cells_hi": [
            "Acceptance Speech",
            "I know that if she were free today my mother would, in thanking you, also ask you to pray that the oppressors and the oppressed should throw down their weapons.",
            "मैं जानता हूँ कि यदि मेरी माँ आज स्वतंत्र होतीं, तो आपको धन्यवाद देते हुए प्रार्थना करने को कहतीं कि अत्याचारी और पीड़ित दोनों हथियार त्याग दें।"
          ],
          "cells_en": [
            "Acceptance Speech",
            "I know that if she were free today my mother would, in thanking you, also ask you to pray that the oppressors and the oppressed should throw down their weapons.",
            "Alexander Aris emphasizes non-violence and reconciliation in Burma."
          ]
        },
        {
          "cells_hi": [
            "Acceptance Speech",
            "The beauty of genuine brotherhood and peace is more precious than diamonds or silver or gold.",
            "सच्चे भाईचारे और शांति का सौंदर्य हीरे, चाँदी या सोने से कहीं अधिक कीमती है।"
          ],
          "cells_en": [
            "Acceptance Speech",
            "The beauty of genuine brotherhood and peace is more precious than diamonds or silver or gold.",
            "Martin Luther King Jr. timeless quote cited in the 1991 Oslo speech."
          ]
        },
        {
          "cells_hi": [
            "Once Upon a Time",
            "Once upon a time there was an old woman. Blind but wise.",
            "एक समय की बात है, एक वृद्ध स्त्री थी। नेत्रहीन, परंतु अत्यंत बुद्धिमान।"
          ],
          "cells_en": [
            "Once Upon a Time",
            "Once upon a time there was an old woman. Blind but wise.",
            "Iconic fairy-tale opening introducing the daughter of slaves."
          ]
        },
        {
          "cells_hi": [
            "Once Upon a Time",
            "I do not know whether the bird you are holding is dead or alive, but what I do know is that it is in your hands. It is in your hands.",
            "मैं नहीं जानती कि तुम्हारे हाथ की चिड़िया जीवित है या मृत, पर मैं इतना जानती हूँ कि यह तुम्हारे हाथों में है।"
          ],
          "cells_en": [
            "Once Upon a Time",
            "I do not know whether the bird you are holding is dead or alive, but what I do know is that it is in your hands. It is in your hands.",
            "The wise woman shifts moral responsibility for language back to the youth."
          ]
        }
      ]
    },
    "concept_md_hi": "### महत्वपूर्ण उद्धरणों का संदर्भ और परीक्षा-उपयोग\n- **Iconography of cinema:** सत्यजीत राय चाहते हैं कि भारतीय फ़िल्मों में भारतीय जीवन, पहनावे, संगीत और समाज की सहज झलक हो — न कि हॉलीवुड की नकली चमक-दमक।\n- **Burmese monks & students:** अलेक्जेंडर एरिस बताते हैं कि बर्मा में **बौद्ध भिक्षुओं (monks)** को भी पीटा और अपमानित किया गया और कई नेता जेलों में हैं; फिर भी आशा और शांति की लौ बुझी नहीं है।\n- **Dead vs Living Language:** टोनी मॉरिसन चेतावनी देती हैं कि जो भाषा केवल दमन, जातिवाद या झूठे अहंकार की सेवा करती है, वह **मृत भाषा (dead language)** बन जाती है। सच्ची भाषा का उद्देश्य प्रेम, ज्ञान और मानवीय संवाद को जीवित रखना है।",
    "concept_md_en": "### Context & Exam Value of These Quotes\n- **Iconography of cinema:** Ray urges filmmakers to draw visual poetry from Indian streets, fields, and daily life rather than flashy Western imitations.\n- **Burmese struggle:** Alexander Aris highlights how monks, students, and political prisoners endured hardship for democracy, making the Nobel Prize a collective tribute.\n- **Living vs Dead Language:** Toni Morrison warns that oppressive, arrogant speech kills language, whereas caring storytelling keeps the bird of language alive.",
    "exam_tip_hi": "यदि 5-अंक उत्तर में किसी एक मूल वाक्य (जैसे *\"It is in your hands\"* या *\"more precious than diamonds or silver or gold\"*) को उद्धृत करें, तो परीक्षक तुरंत पूरे अंक देते हैं!",
    "exam_tip_en": "Quoting one exact textbook line like *\"It is in your hands\"* in your 5-mark answer immediately earns top examiner marks!",
    "glossary_terms": [
      {
        "term_hi": "Iconography (आइकनोग्राफ़ी)",
        "term_en": "Iconography",
        "pronunciation_hi": "आइकनोग्राफ़ी",
        "definition_hi": "दृश्य प्रतीकों, बिंबों और कलात्मक शैली की पहचान।",
        "definition_en": "Visual symbols, imagery, and recognizable artistic style."
      },
      {
        "term_hi": "Reconciliation (रीकंसिलिएशन)",
        "term_en": "Reconciliation",
        "pronunciation_hi": "रीकंसिलिएशन",
        "definition_hi": "टकराव समाप्त कर सद्भाव और मेल-मिलाप स्थापित करना।",
        "definition_en": "Restoring friendly harmony and peace after conflict."
      }
    ],
    "quick_check": {
      "q_hi": "मार्टिन लूथर किंग जूनियर के अनुसार हीरे, चाँदी या सोने से अधिक मूल्यवान क्या है?",
      "q_en": "According to the Martin Luther King Jr. quote, what is more precious than diamonds, silver, or gold?",
      "answer_hi": "**सच्चे भाईचारे और शांति का सौंदर्य** (The beauty of genuine brotherhood and peace)।",
      "answer_en": "**The beauty of genuine brotherhood and peace**."
    }
  },
  {
    "id": "eng6-sec6-exercises",
    "order": 6,
    "heading_hi": "6. संपूर्ण पाठ्यपुस्तक अभ्यास प्रश्नोत्तर एवं BSEB PYQs (Panorama Prose II)",
    "heading_en": "6. Complete Panorama Part-2 Textbook Q&A & BSEB PYQs (Panorama Prose II)",
    "analogy_hi": "इन पाठ्यपुस्तक अभ्यास प्रश्नों में बिहार बोर्ड के पिछले पाँच वर्षों के सभी प्रमुख 2-अंक और 5-अंक प्रश्न शामिल हैं।",
    "analogy_en": "These textbook exercise solutions directly address the most repeated 2-mark and 5-mark questions from recent BSEB Matric exams.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "Panorama Prose II — संपूर्ण पाठ्यपुस्तक अभ्यास व PYQ उत्तर बैंक",
      "title_en": "Panorama Prose II — Complete Textbook Q&A & PYQ Bank",
      "caption_hi": "तीनों गद्य पाठों के मुख्य पाठ्यपुस्तक प्रश्न और बोर्ड मॉडल उत्तर",
      "caption_en": "Concise model answers for all three lessons in Chapter 6",
      "headers_hi": [
        "पाठ",
        "पाठ्यपुस्तक / BSEB प्रश्न",
        "सटीक परीक्षा उत्तर"
      ],
      "headers_en": [
        "Lesson",
        "Textbook / BSEB Question",
        "Model Exam Answer"
      ],
      "rows": [
        {
          "cells_hi": [
            "Indian Films",
            "What is the most dominant influence on Indian films?",
            "हॉलीवुड (Hollywood) का अंधानुकरण भारतीय फ़िल्मों पर सबसे हावी प्रभाव रहा है।"
          ],
          "cells_en": [
            "Indian Films",
            "What is the most dominant influence on Indian films?",
            "Blind imitation of Hollywood is the most dominant negative influence on Indian films."
          ]
        },
        {
          "cells_hi": [
            "Indian Films",
            "Name two Indian films praised by Satyajit Ray.",
            "सत्यजीत राय ने \"धरती के लाल\" (Dharti Ke Lal) और \"नीचा नगर\" (Neecha Nagar) की सराहना की।"
          ],
          "cells_en": [
            "Indian Films",
            "Name two Indian films praised by Satyajit Ray.",
            "Satyajit Ray praised Dharti Ke Lal and Neecha Nagar as honest steps forward."
          ]
        },
        {
          "cells_hi": [
            "Acceptance Speech",
            "Why did Alexander Aris accept the Nobel Peace Prize?",
            "क्योंकि उनकी माता आंग सान सू की बर्मा में नज़रबंद थीं और स्वयं ओस्लो नहीं आ सकीं।"
          ],
          "cells_en": [
            "Acceptance Speech",
            "Why did Alexander Aris accept the Nobel Peace Prize?",
            "Because his mother Aung San Suu Kyi was under house arrest in Burma and could not attend."
          ]
        },
        {
          "cells_hi": [
            "Acceptance Speech",
            "To whom did Aris dedicate the Nobel Peace Prize?",
            "उन्होंने यह पुरस्कार बर्मा के सभी पुरुषों, स्त्रियों, बच्चों, भिक्षुओं और छात्रों को समर्पित किया।"
          ],
          "cells_en": [
            "Acceptance Speech",
            "To whom did Aris dedicate the Nobel Peace Prize?",
            "He dedicated the prize to all the suffering people of Burma striving for peace and democracy."
          ]
        },
        {
          "cells_hi": [
            "Once Upon a Time",
            "Who was the old woman and where did she live?",
            "वह दासों की पुत्री, एक नेत्रहीन किंतु बुद्धिमान अश्वेत स्त्री थी जो शहर के बाहर अकेले रहती थी।"
          ],
          "cells_en": [
            "Once Upon a Time",
            "Who was the old woman and where did she live?",
            "She was a blind, wise Black woman, daughter of slaves, living alone outside town."
          ]
        },
        {
          "cells_hi": [
            "Once Upon a Time",
            "What question did the young visitors ask the old woman?",
            "उन्होंने पूछा कि उनके हाथ में पकड़ी गई चिड़िया जीवित है या मृत (living or dead)।"
          ],
          "cells_en": [
            "Once Upon a Time",
            "What question did the young visitors ask the old woman?",
            "They asked whether the bird one of them held in hand was living or dead."
          ]
        },
        {
          "cells_hi": [
            "Once Upon a Time",
            "What does the old woman famous reply mean?",
            "\"यह तुम्हारे हाथों में है\" का अर्थ है कि भाषा और भविष्य की रक्षा करना नई पीढ़ी की ज़िम्मेदारी है।"
          ],
          "cells_en": [
            "Once Upon a Time",
            "What does the old woman famous reply mean?",
            "\"It is in your hands\" means protecting living language and human dignity is our responsibility."
          ]
        }
      ]
    },
    "concept_md_hi": "### पाठ्यपुस्तक के अतिरिक्त व्याकरण व शब्द-अभ्यास\n- **Word Formation:** `imitate -> imitation`, `oppress -> oppression / oppressor`, `brother -> brotherhood`, `wise -> wisdom`, `free -> freedom`, `simple -> simplicity`.\n- **BSEB High-Frequency Spellings:** `architecture`, `cinema`, `brotherhood`, `precious`, `democracy`, `clairvoyant`, `responsibility`, `language`.\n- **Important Antonyms:** `genuine × fake`, `precious × worthless`, `blind × sighted`, `oppressor × liberator`, `simple × complex`.",
    "concept_md_en": "### Textbook Word Study & Grammar Practice\n- **Word Formation:** `imitate -> imitation`, `oppress -> oppression`, `brother -> brotherhood`, `wise -> wisdom`, `simple -> simplicity`.\n- **BSEB Spellings:** `architecture`, `brotherhood`, `precious`, `democracy`, `clairvoyant`, `responsibility`.\n- **Antonyms:** `genuine × fake`, `precious × worthless`, `simple × complex`, `alive × dead`.",
    "exam_tip_hi": "बिहार बोर्ड में अक्सर `architecture` और `precious` की सही स्पेलिंग तथा `genuine` का विलोम पूछा जाता है।",
    "exam_tip_en": "Drill the exact spellings of `architecture` and `precious`, plus the antonym of `genuine` (`fake`).",
    "glossary_terms": [
      {
        "term_hi": "Genuine (जेनुइन)",
        "term_en": "Genuine",
        "pronunciation_hi": "जेनुइन",
        "definition_hi": "सच्चा, वास्तविक और ईमानदार।",
        "definition_en": "True, authentic, and sincere."
      },
      {
        "term_hi": "Idiom (इडियम)",
        "term_en": "Idiom",
        "pronunciation_hi": "इडियम",
        "definition_hi": "किसी कला या भाषा की विशिष्ट अभिव्यक्ति शैली।",
        "definition_en": "A characteristic mode of artistic or linguistic expression."
      }
    ],
    "quick_check": {
      "q_hi": "सत्यजीत राय के अनुसार भारतीय फ़िल्मों पर सबसे अधिक नकारात्मक प्रभाव किसका रहा है?",
      "q_en": "According to Satyajit Ray, what has been the most dominant negative influence on Indian cinema?",
      "answer_hi": "**हॉलीवुड (Hollywood)** की अंधी नकल का।",
      "answer_en": "Blind imitation of **Hollywood**."
    }
  }
]$json$::jsonb,
  $json${
  "important_formulas": [],
  "key_dates_or_facts": [
    {
      "tag": "Indian Films",
      "fact_hi": "लेखक: सत्यजीत राय · पुस्तक: Our Films, Their Films · 1907 (पहली short film), 1913 (पहली feature film)",
      "fact_en": "Author: Satyajit Ray · Book: Our Films, Their Films · 1907 short, 1913 feature"
    },
    {
      "tag": "Praised Films",
      "fact_hi": "धरती के लाल (IPTA) और नीचा नगर — भारतीय यथार्थवादी सिनेमा के शुरुआती सफल प्रयास",
      "fact_en": "Dharti Ke Lal (IPTA) & Neecha Nagar — praised by Ray for realism"
    },
    {
      "tag": "Acceptance Speech",
      "fact_hi": "आंग सान सू की (बर्मा) · वक्ता: अलेक्जेंडर एरिस · ओस्लो, 10 दिसंबर 1991 · नोबेल शांति पुरस्कार",
      "fact_en": "Aung San Suu Kyi (Burma) · Speaker: Alexander Aris · Oslo, 10 Dec 1991 · Nobel Peace Prize"
    },
    {
      "tag": "Once Upon a Time",
      "fact_hi": "लेखिका: टोनी मॉरिसन · 1993 साहित्य का नोबेल · चिड़िया = Language · वृद्ध स्त्री = Practised Writer",
      "fact_en": "Author: Toni Morrison · 1993 Nobel Literature · Bird = Language · Old Woman = Writer"
    }
  ],
  "common_bseb_mistakes": [
    {
      "mistake_hi": "यह लिख देना कि आंग सान सू की ने स्वयं ओस्लो में भाषण दिया।",
      "mistake_en": "Writing that Aung San Suu Kyi delivered the Oslo speech in person.",
      "fix_hi": "स्पष्ट लिखें: वे बर्मा में नज़रबंद थीं; भाषण उनके बड़े पुत्र **अलेक्जेंडर एरिस (Alexander Aris)** ने पढ़ा!",
      "fix_en": "Clarify: She was detained in Burma; her elder son **Alexander Aris** delivered it!"
    },
    {
      "mistake_hi": "टोनी मॉरिसन और आंग सान सू की के नोबेल वर्ष (1991 बनाम 1993) उलट देना।",
      "mistake_en": "Swapping the Nobel years of Suu Kyi (1991) and Morrison (1993).",
      "fix_hi": "क्रम याद रखें: **1991 = शांति (Suu Kyi)**, **1993 = साहित्य (Toni Morrison)**!",
      "fix_en": "Keep the order: **1991 = Peace (Suu Kyi)**, **1993 = Literature (Morrison)**!"
    }
  ],
  "high_yield_pyq_topics": [
    {
      "topic_hi": "भारतीय सिनेमा की कमियाँ व सत्यजीत राय के सुझाव",
      "topic_en": "Flaws of Indian Films & Ray Suggestions",
      "years": [
        "2021",
        "2023",
        "2024"
      ],
      "expected_marks": 5
    },
    {
      "topic_hi": "अलेक्जेंडर एरिस का ओस्लो भाषण व मार्टिन लूथर किंग का उद्धरण",
      "topic_en": "Alexander Aris Oslo Speech & MLK Quote",
      "years": [
        "2022",
        "2023",
        "2024"
      ],
      "expected_marks": 2
    },
    {
      "topic_hi": "Once Upon a Time — चिड़िया और भाषा का प्रतीकवाद",
      "topic_en": "Once Upon a Time — Symbolism of Bird & Language",
      "years": [
        "2021",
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
  'bseb-10-eng-ch6',
  3,
  'छात्र सत्यजीत राय के सिनेमा-चिंतन, आंग सान सू की के नोबेल शांति भाषण और टोनी मॉरिसन के भाषा-प्रतीकवाद को स्पष्ट रूप से समझा सकेंगे तथा सभी संबद्ध BSEB प्रश्न हल कर सकेंगे।',
  'Students will analyze Ray critique of Indian cinema, Suu Kyi 1991 Nobel Peace acceptance speech, and Morrison 1993 language parable, answering Matric MCQs and 2M/5M questions accurately.',
  $json$[
  {
    "period_no": 1,
    "duration_mins": 40,
    "phase_hi": "पीरियड 1: What is Wrong with Indian Films — चर्चा व तथ्य-चार्ट",
    "phase_en": "Period 1: What is Wrong with Indian Films — Discussion & Fact Chart",
    "teacher_action_hi": "छात्रों से पूछें कि उन्हें किस प्रकार की फ़िल्में सच्ची लगती हैं। फिर सत्यजीत राय का परिचय दें, 1907 व 1913 के वर्ष बोर्ड पर लिखें और हॉलीवुड नकल बनाम भारतीय सादगी की तुलना कराएँ।",
    "teacher_action_en": "Ask students what makes a film feel authentic. Introduce Satyajit Ray, write 1907/1913 milestones on the board, and contrast Hollywood imitation with Indian realism.",
    "student_check_hi": "पूछें: \"सत्यजीत राय ने किन दो भारतीय फ़िल्मों की प्रशंसा की?\"",
    "student_check_en": "Cold-call: \"Which two Indian films did Satyajit Ray praise?\""
  },
  {
    "period_no": 2,
    "duration_mins": 40,
    "phase_hi": "पीरियड 2: Acceptance Speech (1991) — सस्वर पाठ व शांति-मूल्य",
    "phase_en": "Period 2: Acceptance Speech (1991) — Model Reading & Peace Values",
    "teacher_action_hi": "ओस्लो, 10 दिसंबर 1991 का दृश्य समझाएँ। अलेक्जेंडर एरिस के भाषण के प्रमुख अंशों का सस्वर पाठ कराएँ और मार्टिन लूथर किंग का उद्धरण ब्लैकबोर्ड पर लिखकर सामूहिक उच्चारण कराएँ।",
    "teacher_action_en": "Set the Oslo 1991 scene. Lead choral reading of Alexander Aris key lines and highlight Martin Luther King Jr. brotherhood quote on the board.",
    "student_check_hi": "पूछें: \"आंग सान सू की की ओर से पुरस्कार किसने और कहाँ प्राप्त किया?\"",
    "student_check_en": "Check: \"Who accepted the Nobel Peace Prize for Suu Kyi and in which city?\""
  },
  {
    "period_no": 3,
    "duration_mins": 40,
    "phase_hi": "पीरियड 3: Once Upon a Time (1993) — कथा-अभिनय व बोर्ड अभ्यास",
    "phase_en": "Period 3: Once Upon a Time (1993) — Parable Role-Play & Board Drill",
    "teacher_action_hi": "एक छात्र को वृद्ध नेत्रहीन स्त्री और दो को युवा आगंतुक बनाकर संवाद अभिनय कराएँ। चिड़िया = भाषा का रूपक समझाएँ और तीनों पाठों के 10 मिश्रित PYQ हल कराएँ।",
    "teacher_action_en": "Enact the blind woman and young visitors dialogue. Explain Bird = Language symbolism and conduct a 10-question mixed BSEB drill.",
    "student_check_hi": "कमज़ोर छात्रों से बोलवाएँ: \"The bird stands for language, and it is in your hands.\"",
    "student_check_en": "Have every student recite: \"The bird stands for language, and it is in your hands.\""
  }
]$json$::jsonb,
  $json$[
  {
    "heading_hi": "ब्लैकबोर्ड मास्टर तालिका — Panorama Prose II",
    "heading_en": "Blackboard Master Table — Panorama Prose II",
    "points_hi": [
      "1. Indian Films -> Satyajit Ray (Our Films, Their Films) | 1907 short, 1913 feature | Dharti Ke Lal, Neecha Nagar",
      "2. Acceptance Speech -> Aung San Suu Kyi (via son Alexander Aris) | Oslo, 10 Dec 1991 | Nobel Peace Prize",
      "3. Once Upon a Time -> Toni Morrison | 1993 Nobel Literature | Bird = Language, Old Woman = Writer",
      "अमर पंक्तियाँ: Brotherhood > diamonds/silver/gold | \"It is in your hands!\""
    ],
    "points_en": [
      "1. Indian Films -> Satyajit Ray (Our Films, Their Films) | 1907 short, 1913 feature | Dharti Ke Lal, Neecha Nagar",
      "2. Acceptance Speech -> Aung San Suu Kyi (via son Alexander Aris) | Oslo, 10 Dec 1991 | Nobel Peace Prize",
      "3. Once Upon a Time -> Toni Morrison | 1993 Nobel Literature | Bird = Language, Old Woman = Writer",
      "Key quotes: Brotherhood > diamonds/silver/gold | \"It is in your hands!\""
    ]
  }
]$json$::jsonb,
  $json$[
  {
    "title_hi": "3-कॉर्नर त्वरित लेखक-प्रतीक पहचान खेल",
    "title_en": "3-Corner Rapid Author & Symbol Match Game",
    "materials_hi": "चॉक से कक्षा के 3 कोनों में नाम लिखें: Ray, Suu Kyi, Morrison",
    "materials_en": "Three chalk labels on classroom walls: Ray, Suu Kyi, Morrison",
    "steps_hi": "शिक्षक कोई संकेत बोलें (जैसे \"1913\", \"Oslo\", \"Bird = Language\", \"Neecha Nagar\", \"Alexander Aris\"); छात्र सही लेखक के कोने की ओर संकेत कर 1 वाक्य में तथ्य बताएँ।",
    "steps_en": "Teacher calls out clues (\"1913\", \"Oslo\", \"Bird = Language\", \"Neecha Nagar\"); students point to the matching author corner and state one fact."
  }
]$json$::jsonb,
  $json$[
  {
    "level": "FOUNDATION",
    "task_hi": "तीनों पाठों के लेखक, वर्ष और 6 कठिन शब्दों के अर्थ कॉपी में साफ-साफ लिखें।",
    "task_en": "Write the three authors, key dates, and 6 glossary words with meanings neatly."
  },
  {
    "level": "BOARD",
    "task_hi": "\"Once Upon a Time\" में वृद्ध स्त्री ने युवाओं को क्या उत्तर दिया और उसका क्या अर्थ है? 4 वाक्यों में लिखें।",
    "task_en": "What reply did the old woman give to the youths in \"Once Upon a Time\", and what does it symbolize? Answer in 4 sentences."
  },
  {
    "level": "CHALLENGE",
    "task_hi": "सत्यजीत राय के अनुसार भारतीय सिनेमा की 3 कमियाँ और 2 सुधार-सुझाव 5-अंक उत्तर के रूप में लिखें।",
    "task_en": "Write a 5-mark answer listing 3 flaws of Indian cinema and 2 remedies proposed by Satyajit Ray."
  }
]$json$::jsonb,
  $json$[
  {
    "misconception_hi": "छात्र समझते हैं कि टोनी मॉरिसन ने केवल किसी असली चिड़िया की कहानी लिखी है।",
    "misconception_en": "Students take the bird in \"Once Upon a Time\" only literally.",
    "correction_hi": "स्पष्ट बताएँ कि यह एक **प्रतीकात्मक कथा (parable)** है जिसमें चिड़िया = **भाषा** और वृद्ध स्त्री = **लेखक** है।",
    "correction_en": "Explain clearly that it is a **parable**: the bird symbolizes **language** and the blind woman a **writer**."
  },
  {
    "misconception_hi": "छात्र अलेक्जेंडर एरिस को आंग सान सू की का पति लिख देते हैं।",
    "misconception_en": "Students confuse Alexander Aris as Suu Kyi husband.",
    "correction_hi": "स्पष्ट करें: **अलेक्जेंडर एरिस उनके बड़े पुत्र (elder son)** हैं; उनके पति का नाम माइकल एरिस था।",
    "correction_en": "Clarify: **Alexander Aris is her elder son** (her husband was Michael Aris)."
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
    '10000018-0006-4000-8000-000000000001', 'bseb-10-eng', 'bseb-10-eng-ch6', 'Authors & Awards', 'PRACTICE', 'FLASHCARD', 'FOUNDATION', 'BSEB 2023',
    'Panorama Prose II के तीनों पाठों के लेखक और उनके प्रसिद्ध सम्मान बताएँ।',
    'Name the three authors in Panorama Prose II and their major honours.',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "FLASHCARD",
  "front_hi": "Indian Films, Acceptance Speech और Once Upon a Time के लेखक व पुरस्कार बताएँ।",
  "front_en": "Name the authors and honours for Indian Films, Acceptance Speech, and Once Upon a Time.",
  "back_hi": "1. Satyajit Ray (ऑस्कर/भारत रत्न) · 2. Aung San Suu Kyi (1991 नोबेल शांति, पुत्र Alexander Aris द्वारा पठित) · 3. Toni Morrison (1993 नोबेल साहित्य)।",
  "back_en": "1. Satyajit Ray (Oscar/Bharat Ratna) · 2. Aung San Suu Kyi (1991 Nobel Peace, read by son Alexander Aris) · 3. Toni Morrison (1993 Nobel Literature).",
  "pronunciation_hi": "सत्यजीत राय · आंग सान सू की · टोनी मॉरिसन",
  "mnemonic_hi": "ट्रिक: Ray (Cinema) -> Suu Kyi (1991 Peace) -> Morrison (1993 Literature)!",
  "mnemonic_en": "Hook: Ray (Cinema) -> Suu Kyi (1991 Peace) -> Morrison (1993 Literature)!"
}$json$::jsonb,
    true
  ),
  (
    '10000018-0006-4000-8000-000000000002', 'bseb-10-eng', 'bseb-10-eng-ch6', 'Vocabulary Flashcard', 'PRACTICE', 'FLASHCARD', 'FOUNDATION', NULL,
    'Clairvoyant और Tyranny का उच्चारण व अर्थ क्या है?',
    'Give the pronunciation and meaning of Clairvoyant and Tyranny.',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "FLASHCARD",
  "front_hi": "Clairvoyant और Tyranny शब्दों का उच्चारण व अर्थ बताएँ।",
  "front_en": "Give the pronunciation and meaning of \"Clairvoyant\" and \"Tyranny\".",
  "back_hi": "Clairvoyant (क्लेयरवॉयंट) = दिव्यदर्शी (गहरी अंतर्दृष्टि रखने वाला) · Tyranny (टिरनी) = क्रूर तानाशाही।",
  "back_en": "Clairvoyant = person with extraordinary insight · Tyranny = cruel, oppressive rule.",
  "pronunciation_hi": "क्लेयरवॉयंट · टिरनी",
  "mnemonic_hi": "वृद्ध स्त्री = Clairvoyant; बर्मा में सैन्य अत्याचार = Tyranny!",
  "mnemonic_en": "Old woman = Clairvoyant; oppressive rule in Burma = Tyranny!"
}$json$::jsonb,
    true
  ),
  (
    '10000018-0006-4000-8000-000000000003', 'bseb-10-eng', 'bseb-10-eng-ch6', 'Prose II Match', 'PRACTICE', 'MATCH_PAIRS', 'FOUNDATION', 'BSEB 2024',
    'स्तंभ A के पाठ/व्यक्ति को स्तंभ B के सही तथ्य से मिलाएँ:',
    'Match each item in Column A with its correct fact in Column B:',
    NULL, NULL,
    'सत्यजीत राय की पुस्तक, ओस्लो वक्ता, चिड़िया का प्रतीक और सराही गई फ़िल्म मिलाएँ।', 'Connect Ray book, Oslo speaker, bird symbol, and praised realist film.',
    'Our Films Their Films = सत्यजीत राय; Alexander Aris = 1991 ओस्लो भाषण; चिड़िया = भाषा; Dharti Ke Lal = यथार्थवादी भारतीय फ़िल्म।', 'Our Films Their Films = Ray; Alexander Aris = 1991 Oslo speech; Bird = Language; Dharti Ke Lal = praised realist film.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "MATCH_PAIRS",
  "instruction_hi": "सही जोड़े मिलाएँ",
  "instruction_en": "Match each Prose II element accurately",
  "pairs": [
    {
      "id": "e6-m1",
      "left_hi": "Our Films, Their Films",
      "left_en": "Our Films, Their Films",
      "right_hi": "सत्यजीत राय की प्रसिद्ध पुस्तक",
      "right_en": "Famous book by Satyajit Ray"
    },
    {
      "id": "e6-m2",
      "left_hi": "Alexander Aris",
      "left_en": "Alexander Aris",
      "right_hi": "ओस्लो (1991) में नोबेल भाषण पढ़ने वाले पुत्र",
      "right_en": "Son who delivered the 1991 Oslo Nobel speech"
    },
    {
      "id": "e6-m3",
      "left_hi": "Bird in Hand (Once Upon a Time)",
      "left_en": "Bird in Hand (Once Upon a Time)",
      "right_hi": "जीवित भाषा (Language) का प्रतीक",
      "right_en": "Symbol of living language"
    },
    {
      "id": "e6-m4",
      "left_hi": "Dharti Ke Lal & Neecha Nagar",
      "left_en": "Dharti Ke Lal & Neecha Nagar",
      "right_hi": "सत्यजीत राय द्वारा सराही गई फ़िल्में",
      "right_en": "Honest Indian realist films praised by Ray"
    }
  ]
}$json$::jsonb,
    true
  ),
  (
    '10000018-0006-4000-8000-000000000004', 'bseb-10-eng', 'bseb-10-eng-ch6', 'Sentence Builder 1', 'PRACTICE', 'SENTENCE_BUILDER', 'FOUNDATION', NULL,
    'सही अंग्रेज़ी वाक्य बनाएँ: "भाईचारा और शांति सोने से अधिक कीमती हैं।"',
    'Build the sentence: "Brotherhood and peace are more precious than gold"',
    NULL, NULL,
    'दो विषयों (Brotherhood and peace) के साथ plural verb "are" और तुलना में "than" आता है।', 'Use plural "are" for compound subject and "than" after "more precious".',
    'सही वाक्य: "Brotherhood and peace are more precious than gold"।', 'Correct sentence: "Brotherhood and peace are more precious than gold".',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SENTENCE_BUILDER",
  "prompt_hi": "भाईचारा और शांति सोने से अधिक कीमती हैं।",
  "prompt_en": "Assemble the core message of Acceptance Speech",
  "grammar_formula": "Noun + and + Noun + are + more + Adjective + than + Noun",
  "tokens": [
    "Brotherhood",
    "and",
    "peace",
    "are",
    "more",
    "precious",
    "than",
    "gold"
  ],
  "distractors": [
    "is",
    "then"
  ],
  "correct_sentence": "Brotherhood and peace are more precious than gold",
  "pronunciation_hi": "ब्रदरहुड ऐंड पीस आर मोर प्रेशस दैन गोल्ड"
}$json$::jsonb,
    true
  ),
  (
    '10000018-0006-4000-8000-000000000005', 'bseb-10-eng', 'bseb-10-eng-ch6', 'Sentence Builder 2', 'PRACTICE', 'SENTENCE_BUILDER', 'BOARD', NULL,
    'सही वाक्य सजाएँ: "चिड़िया तुम्हारे हाथों में है।"',
    'Build Toni Morrison key statement: "The bird is in your hands"',
    NULL, NULL,
    'एकवचन "The bird" के साथ "is" और स्थान के लिए "in" लगता है।', 'Singular subject "The bird" takes "is" followed by "in your hands".',
    'सही वाक्य: "The bird is in your hands"।', 'Correct sentence: "The bird is in your hands".',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SENTENCE_BUILDER",
  "prompt_hi": "चिड़िया तुम्हारे हाथों में है।",
  "prompt_en": "Build the iconic symbolic line from Once Upon a Time",
  "grammar_formula": "The + Singular Noun + is + in + Possessive + Plural Noun",
  "tokens": [
    "The",
    "bird",
    "is",
    "in",
    "your",
    "hands"
  ],
  "distractors": [
    "are",
    "hand"
  ],
  "correct_sentence": "The bird is in your hands",
  "pronunciation_hi": "द बर्ड इज़ इन योर हैंड्स"
}$json$::jsonb,
    true
  ),
  (
    '10000018-0006-4000-8000-000000000006', 'bseb-10-eng', 'bseb-10-eng-ch6', 'BSEB Symbolism Lab', 'PRACTICE', 'SCENARIO_LAB', 'BOARD', 'BSEB 2024',
    '"What does the old woman mean by saying It is in your hands?" के लिए सर्वश्रेष्ठ 2-अंकीय बोर्ड उत्तर चुनें:',
    'Choose the highest-scoring 2-mark BSEB answer to "What does the old woman mean by saying It is in your hands?":',
    NULL, NULL,
    'चिड़िया = भाषा और युवा पीढ़ी की नैतिक ज़िम्मेदारी को जोड़ें।', 'Connect the bird to language and moral responsibility resting with the younger generation.',
    'चिड़िया भाषा का प्रतीक है; वृद्ध स्त्री युवाओं को यह बोध कराती है कि भाषा को जीवंत व मानवीय बनाए रखना या दमन से मार देना उन्हीं की ज़िम्मेदारी है।', 'The bird symbolizes language; the blind wise woman reminds the youth that keeping language alive or killing it is their own responsibility.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SCENARIO_LAB",
  "variant": "WRITING_TEMPLATE",
  "scene_title_hi": "बोर्ड उत्तर मूल्यांकन: \"It is in your hands\"",
  "scene_title_en": "Board Answer Check: Meaning of \"It is in your hands\"",
  "prompt_hi": "पूरे 2/2 अंक दिलाने वाला उत्तर चुनें:",
  "prompt_en": "Select the answer that strictly meets the BSEB marking scheme:",
  "scene_diagram": null,
  "choices": [
    {
      "id": "c1",
      "icon": "FileText",
      "label_hi": "वृद्ध स्त्री को केवल इतना पता था कि युवाओं ने जंगल से एक तोता पकड़ा है।",
      "label_en": "The old woman simply guessed that the youths had caught a parrot from the woods."
    },
    {
      "id": "c2",
      "icon": "PenTool",
      "label_hi": "कथा में चिड़िया भाषा (Language) का प्रतीक है; वृद्ध स्त्री यह बताती है कि भाषा को जीवित व सार्थक रखना या दुरुपयोग से मार देना स्वयं नई पीढ़ी की ज़िम्मेदारी है।",
      "label_en": "The bird symbolizes language; the wise woman shifts responsibility onto the young visitors, teaching that keeping language alive or destroying it lies entirely in their hands."
    },
    {
      "id": "c3",
      "icon": "MessageSquare",
      "label_hi": "वह युवाओं को अपनी चिड़िया बाज़ार में बेच देने की सलाह दे रही थी।",
      "label_en": "She was advising the young visitors to sell the bird in the town market."
    },
    {
      "id": "c4",
      "icon": "List",
      "label_hi": "वह नेत्रहीन होने के कारण उत्तर देने से डरकर घर के अंदर भाग गई।",
      "label_en": "Being blind, she ran indoors in fear without answering them."
    }
  ],
  "correct_choice_id": "c2"
}$json$::jsonb,
    true
  ),
  (
    '10000018-0006-4000-8000-000000000007', 'bseb-10-eng', 'bseb-10-eng-ch6', 'Indian Films Author', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB 2023',
    '"What is Wrong with Indian Films" निबंध के लेखक कौन हैं?',
    'Who is the author of the essay "What is Wrong with Indian Films"?',
    $json$[{"key":"A","text_hi":"सत्यजीत राय (Satyajit Ray)","text_en":"Satyajit Ray"},{"key":"B","text_hi":"हुमायूँ कबीर","text_en":"Humayun Kabir"},{"key":"C","text_hi":"आर.सी. हचिंसन","text_en":"R.C. Hutchinson"},{"key":"D","text_hi":"जोन लेक्साऊ","text_en":"Joan Lexau"}]$json$::jsonb, 'A',
    'पथेर पांचाली के महान भारतीय फ़िल्म निर्देशक।', 'The legendary Indian filmmaker of Pather Panchali.',
    '"What is Wrong with Indian Films" प्रसिद्ध फ़िल्मकार सत्यजीत राय की पुस्तक Our Films, Their Films से लिया गया है।', 'Satyajit Ray wrote "What is Wrong with Indian Films" in his book Our Films, Their Films.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000018-0006-4000-8000-000000000008', 'bseb-10-eng', 'bseb-10-eng-ch6', 'First Feature Film', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB 2022',
    'निबंध के अनुसार भारत की पहली फीचर फ़िल्म किस वर्ष बनी थी?',
    'According to Satyajit Ray essay, in which year was the first feature film produced in India?',
    $json$[{"key":"A","text_hi":"1907","text_en":"1907"},{"key":"B","text_hi":"1913","text_en":"1913"},{"key":"C","text_hi":"1925","text_en":"1925"},{"key":"D","text_hi":"1947","text_en":"1947"}]$json$::jsonb, 'B',
    'पहली short film 1907 में और पहली feature film उसके 6 साल बाद बनी थी।', 'First short film was in 1907; first feature film came six years later.',
    'भारत की पहली फीचर फ़िल्म 1913 में बनी (जबकि पहली लघु फ़िल्म 1907 में बनी थी)।', 'India first feature film was produced in 1913 (following the first short film in 1907).',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000018-0006-4000-8000-000000000009', 'bseb-10-eng', 'bseb-10-eng-ch6', 'Acceptance Speech Speaker', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB 2024',
    'ओस्लो में आंग सान सू की की ओर से 1991 का नोबेल शांति पुरस्कार किसने ग्रहण किया?',
    'Who accepted the 1991 Nobel Peace Prize in Oslo on behalf of Aung San Suu Kyi?',
    $json$[{"key":"A","text_hi":"मार्टिन लूथर किंग जूनियर","text_en":"Martin Luther King Jr."},{"key":"B","text_hi":"उनके पिता","text_en":"Her father"},{"key":"C","text_hi":"उनके बड़े पुत्र अलेक्जेंडर एरिस (Alexander Aris)","text_en":"Her elder son Alexander Aris"},{"key":"D","text_hi":"बर्मा के राष्ट्रपति","text_en":"The President of Burma"}]$json$::jsonb, 'C',
    'सू की उस समय बर्मा में नज़रबंद थीं, इसलिए उनके बड़े बेटे ने मंच पर भाषण पढ़ा।', 'Her elder son spoke in Oslo while she remained under house arrest.',
    'आंग सान सू की के बड़े पुत्र अलेक्जेंडर एरिस ने 10 दिसंबर 1991 को ओस्लो में नोबेल शांति पुरस्कार ग्रहण किया।', 'Alexander Aris, Aung San Suu Kyi elder son, accepted the Nobel Peace Prize in Oslo on 10 December 1991.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000018-0006-4000-8000-000000000010', 'bseb-10-eng', 'bseb-10-eng-ch6', 'Once Upon a Time Author', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2023',
    '1993 में साहित्य का नोबेल पुरस्कार जीतने वाली "Once Upon a Time" की लेखिका कौन हैं?',
    'Who won the 1993 Nobel Prize in Literature and authored "Once Upon a Time"?',
    $json$[{"key":"A","text_hi":"महादेवी वर्मा","text_en":"Mahadevi Varma"},{"key":"B","text_hi":"जोन लेक्साऊ","text_en":"Joan Lexau"},{"key":"C","text_hi":"आंग सान सू की","text_en":"Aung San Suu Kyi"},{"key":"D","text_hi":"टोनी मॉरिसन (Toni Morrison)","text_en":"Toni Morrison"}]$json$::jsonb, 'D',
    'वे साहित्य का नोबेल जीतने वाली पहली अफ्रीकी-अमेरिकी महिला थीं।', 'She was the first African-American woman to win the Nobel Prize in Literature.',
    'टोनी मॉरिसन ने 1993 में साहित्य का नोबेल पुरस्कार जीता और "Once Upon a Time" व्याख्यान दिया।', 'Toni Morrison received the 1993 Nobel Prize in Literature and delivered "Once Upon a Time".',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000018-0006-4000-8000-000000000011', 'bseb-10-eng', 'bseb-10-eng-ch6', 'Bird Symbolism MCQ', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2024',
    '"Once Upon a Time" में युवाओं के हाथ में पकड़ी गई चिड़िया (bird) किसका प्रतीक है?',
    'In Toni Morrison "Once Upon a Time", the bird held by the young visitors symbolizes:',
    $json$[{"key":"A","text_hi":"भाषा (Language)","text_en":"Language"},{"key":"B","text_hi":"धन-संपत्ति","text_en":"Material wealth"},{"key":"C","text_hi":"युद्ध और हथियार","text_en":"War and weapons"},{"key":"D","text_hi":"सिनेमा कला","text_en":"Cinema art"}]$json$::jsonb, 'A',
    'एक लेखक का सबसे बड़ा माध्यम और साधन क्या होता है?', 'Think of the core medium that every writer protects and nurtures.',
    'टोनी मॉरिसन के अनुसार चिड़िया भाषा (Language) और वृद्ध स्त्री अनुभवी लेखक (practised writer) का प्रतीक है।', 'Morrison explicitly interprets the bird as language and the old woman as a practised writer.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000018-0006-4000-8000-000000000012', 'bseb-10-eng', 'bseb-10-eng-ch6', 'MLK Quote MCQ', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2022',
    'Acceptance Speech के अनुसार किसने कहा कि सच्चे भाईचारे व शांति का सौंदर्य हीरे, चाँदी या सोने से अधिक मूल्यवान है?',
    'According to "Acceptance Speech", who said that genuine brotherhood and peace are more precious than diamonds, silver, or gold?',
    $json$[{"key":"A","text_hi":"सत्यजीत राय","text_en":"Satyajit Ray"},{"key":"B","text_hi":"मार्टिन लूथर किंग जूनियर (Martin Luther King Jr.)","text_en":"Martin Luther King Jr."},{"key":"C","text_hi":"लियो टॉल्स्टॉय","text_en":"Leo Tolstoy"},{"key":"D","text_hi":"टोनी मॉरिसन","text_en":"Toni Morrison"}]$json$::jsonb, 'B',
    'अलेक्जेंडर एरिस ने अमेरिका के महान नागरिक अधिकार नेता को उद्धृत किया था।', 'Alexander Aris quoted the famous American civil rights Nobel laureate.',
    'अलेक्जेंडर एरिस ने अपने भाषण में मार्टिन लूथर किंग जूनियर का यह प्रसिद्ध कथन उद्धृत किया।', 'Alexander Aris quoted Martin Luther King Jr. in his 1991 Oslo speech.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000018-0006-4000-8000-000000000013', 'bseb-10-eng', 'bseb-10-eng-ch6', 'Ray Praised Films', 'PRACTICE', 'MCQ', 'TOPPER', 'BSEB 2024',
    'सत्यजीत राय ने भारतीय सिनेमा के यथार्थवादी प्रयास के रूप में किन दो फ़िल्मों की प्रशंसा की?',
    'Which two Indian films did Satyajit Ray praise as honest realistic efforts in his essay?',
    $json$[{"key":"A","text_hi":"शोले और दीवार","text_en":"Sholay and Deewar"},{"key":"B","text_hi":"मदर इंडिया और मुग़ल-ए-आज़म","text_en":"Mother India and Mughal-e-Azam"},{"key":"C","text_hi":"धरती के लाल और नीचा नगर (Dharti Ke Lal & Neecha Nagar)","text_en":"Dharti Ke Lal and Neecha Nagar"},{"key":"D","text_hi":"लगान और स्वदेश","text_en":"Lagaan and Swades"}]$json$::jsonb, 'C',
    'IPTA की एक फ़िल्म और चेतन आनंद की क्लासिक फ़िल्म याद करें।', 'Recall the IPTA film and the classic realistic social film named in the essay.',
    'सत्यजीत राय ने भारतीय यथार्थवादी सिनेमा के उदाहरण के रूप में "धरती के लाल" और "नीचा नगर" की सराहना की।', 'Satyajit Ray praised Dharti Ke Lal and Neecha Nagar as rare honest examples of Indian cinema.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000018-0006-4000-8000-000000000014', 'bseb-10-eng', 'bseb-10-eng-ch6', 'Old Woman Identity', 'PRACTICE', 'MCQ', 'TOPPER', 'BSEB 2023',
    '"Once Upon a Time" में नेत्रहीन किंतु बुद्धिमान वृद्ध स्त्री किसकी पुत्री थी?',
    'In "Once Upon a Time", whose daughter was the blind yet wise old Black woman?',
    $json$[{"key":"A","text_hi":"एक राजा की पुत्री","text_en":"Daughter of a king"},{"key":"B","text_hi":"एक व्यापारी की पुत्री","text_en":"Daughter of a merchant"},{"key":"C","text_hi":"एक न्यायाधीश की पुत्री","text_en":"Daughter of a judge"},{"key":"D","text_hi":"दासों की पुत्री (Daughter of slaves)","text_en":"Daughter of slaves"}]$json$::jsonb, 'D',
    'अफ्रीकी-अमेरिकी इतिहास की पीड़ा और विवेक से जुड़ा पृष्ठभूमि तथ्य।', 'Recall her African-American heritage highlighted at the start of the parable.',
    'कथा में वह नेत्रहीन बुद्धिमान अश्वेत स्त्री दासों की पुत्री (daughter of slaves) थी जो शहर के बाहर अकेले रहती थी।', 'Morrison introduces the blind wise woman as the daughter of slaves living alone outside town.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000018-0006-4000-8000-000000000015', 'bseb-10-eng', 'bseb-10-eng-ch6', 'Exam Pool: Ray Book', 'EXAM_ONLY', 'MCQ', 'BOARD', 'BSEB 2023',
    '"What is Wrong with Indian Films" सत्यजीत राय की किस प्रसिद्ध पुस्तक का अंश है?',
    '"What is Wrong with Indian Films" is taken from which famous book by Satyajit Ray?',
    $json$[{"key":"A","text_hi":"Our Films, Their Films","text_en":"Our Films, Their Films"},{"key":"B","text_hi":"Discovery of India","text_en":"Discovery of India"},{"key":"C","text_hi":"My Experiments with Truth","text_en":"My Experiments with Truth"},{"key":"D","text_hi":"Wings of Fire","text_en":"Wings of Fire"}]$json$::jsonb, 'A',
    'शीर्षक में भारतीय और विदेशी फ़िल्मों की तुलना है।', 'The book title directly contrasts Indian cinema with foreign cinema.',
    'यह निबंध सत्यजीत राय की प्रसिद्ध पुस्तक "Our Films, Their Films" से संकलित है।', 'The essay is adapted from Satyajit Ray celebrated book "Our Films, Their Films".',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000018-0006-4000-8000-000000000016', 'bseb-10-eng', 'bseb-10-eng-ch6', 'Exam Pool: Suu Kyi Country', 'EXAM_ONLY', 'MCQ', 'BOARD', 'BSEB 2022',
    'आंग सान सू की किस देश में लोकतंत्र और मानवाधिकार के लिए संघर्ष कर रही थीं?',
    'Aung San Suu Kyi was struggling for democracy and human rights in which country?',
    $json$[{"key":"A","text_hi":"नेपाल","text_en":"Nepal"},{"key":"B","text_hi":"बर्मा / म्यांमार (Burma / Myanmar)","text_en":"Burma (Myanmar)"},{"key":"C","text_hi":"श्रीलंका","text_en":"Sri Lanka"},{"key":"D","text_hi":"भूटान","text_en":"Bhutan"}]$json$::jsonb, 'B',
    'भारत के पूर्वी पड़ोसी देश का ऐतिहासिक नाम याद करें।', 'Recall India eastern neighbour formerly called Burma.',
    'आंग सान सू की बर्मा (म्यांमार) में लोकतंत्र और शांति के लिए संघर्षरत थीं।', 'Aung San Suu Kyi led the pro-democracy movement in Burma (Myanmar).',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000018-0006-4000-8000-000000000017', 'bseb-10-eng', 'bseb-10-eng-ch6', 'Exam Pool: First Short Film', 'EXAM_ONLY', 'MCQ', 'TOPPER', 'BSEB 2024',
    'सत्यजीत राय के अनुसार भारत में पहली लघु फ़िल्म (short film) किस वर्ष बनाई गई थी?',
    'According to Satyajit Ray, in which year was the first short film produced in India?',
    $json$[{"key":"A","text_hi":"1899","text_en":"1899"},{"key":"B","text_hi":"1902","text_en":"1902"},{"key":"C","text_hi":"1907","text_en":"1907"},{"key":"D","text_hi":"1920","text_en":"1920"}]$json$::jsonb, 'C',
    'पहली फीचर फ़िल्म 1913 से छह वर्ष पहले।', 'Six years before the 1913 feature film milestone.',
    'निबंध में उल्लेख है कि भारत में पहली लघु फ़िल्म (short film) 1907 में बनी थी।', 'Ray notes that the first short film in India was produced in 1907.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000018-0006-4000-8000-000000000018', 'bseb-10-eng', 'bseb-10-eng-ch6', 'Exam Pool: Suu Kyi Prizes', 'EXAM_ONLY', 'MCQ', 'TOPPER', 'BSEB 2024',
    'नोबेल शांति पुरस्कार के अतिरिक्त आंग सान सू की को कौन-से अन्य प्रमुख अंतरराष्ट्रीय पुरस्कार मिले थे?',
    'Besides the Nobel Peace Prize, which other major international honours did Aung San Suu Kyi receive?',
    $json$[{"key":"A","text_hi":"बुकर और पुलित्ज़र पुरस्कार","text_en":"Booker and Pulitzer Prizes"},{"key":"B","text_hi":"ऑस्कर और ग्रैमी पुरस्कार","text_en":"Oscar and Grammy Awards"},{"key":"C","text_hi":"ज्ञानपीठ और साहित्य अकादमी","text_en":"Jnanpith and Sahitya Akademi"},{"key":"D","text_hi":"रफ़्तो पुरस्कार और सखारोव पुरस्कार (Rafto & Sakharov Prizes)","text_en":"Rafto Prize and Sakharov Prize"}]$json$::jsonb, 'D',
    'पाठ्यपुस्तक के लेखक परिचय में मानवाधिकार के दो यूरोपीय पुरस्कारों का उल्लेख है।', 'Recall the two European human-rights prizes listed in the chapter introduction.',
    'आंग सान सू की को नोबेल शांति पुरस्कार के अलावा रफ़्तो पुरस्कार (Rafto Prize) और सखारोव पुरस्कार (Sakharov Prize) भी प्रदान किए गए।', 'Aung San Suu Kyi also won the Rafto Prize and the Sakharov Prize for Freedom of Thought.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000018-0006-4000-8000-000000000019', 'bseb-10-eng', 'bseb-10-eng-ch6', 'Ray Indian Cinema 2M', 'PRACTICE', 'SHORT_2M', 'BOARD', 'BSEB 2023',
    'सत्यजीत राय के अनुसार भारतीय फ़िल्मों की दो मुख्य कमियाँ क्या हैं और उन्हें कैसे सुधारा जा सकता है?',
    'According to Satyajit Ray, what are two main flaws of Indian films and how can they be improved?',
    NULL, NULL,
    'हॉलीवुड की नकल व कमजोर स्क्रिप्ट बताकर भारतीय जीवन की सादगी व मौलिक शैली का सुझाव दें।', 'Mention Hollywood imitation/weak scripts and Ray remedy of simplicity and Indian realism.',
    NULL, NULL,
    'सत्यजीत राय के अनुसार भारतीय फ़िल्मों की दो प्रमुख कमियाँ हैं — **हॉलीवुड की अंधी नकल** और **कमज़ोर पटकथा व अनावश्यक चमक-दमक**। इन्हें सुधारने के लिए फ़िल्मकारों को **सादगी (simplicity), ईमानदारी** और वास्तविक भारतीय जीवन से जुड़ी **मौलिक भारतीय शैली** अपनानी चाहिए।', 'According to Satyajit Ray, two chief flaws of Indian films are **blind imitation of Hollywood** and **weak scripts filled with gloss and melodrama**. Filmmakers can improve them by embracing **simplicity, sincerity**, and a distinct **Indian visual idiom** rooted in real life.',
    $json$[{"cue_hi":"दोष: हॉलीवुड नकल + कमजोर स्क्रिप्ट/चमक-दमक","cue_en":"Flaws: Hollywood imitation + weak scripts/gloss"},{"cue_hi":"सुधार: सादगी, ईमानदारी व मौलिक भारतीय शैली","cue_en":"Remedy: simplicity, sincerity & authentic Indian style"}]$json$::jsonb,
    $json$[{"step_no":1,"marks":1,"criterion_hi":"भारतीय फ़िल्मों की दो प्रमुख कमियों (हॉलीवुड नकल, कमजोर स्क्रिप्ट/मेलोड्रामा) का उल्लेख","criterion_en":"Identifies two core flaws (Hollywood imitation, gloss/weak scripts)"},{"step_no":2,"marks":1,"criterion_hi":"सत्यजीत राय के सुधार सुझाव (सादगी, यथार्थवाद व भारतीय शैली)","criterion_en":"States Ray remedy of simplicity and authentic Indian style"}]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000018-0006-4000-8000-000000000020', 'bseb-10-eng', 'bseb-10-eng-ch6', 'Once Upon a Time 5M', 'PRACTICE', 'LONG_5M', 'TOPPER', 'BSEB 2024',
    'टोनी मॉरिसन की कथा "Once Upon a Time" का सारांश लिखें तथा वृद्ध स्त्री के उत्तर "It is in your hands" के प्रतीकात्मक महत्व को स्पष्ट करें।',
    'Summarize Toni Morrison "Once Upon a Time" and explain the symbolic significance of the old woman reply "It is in your hands".',
    NULL, NULL,
    '1993 नोबेल, नेत्रहीन वृद्ध स्त्री, युवाओं का प्रश्न, "It is in your hands" तथा चिड़िया = भाषा का प्रतीकवाद लिखें।', 'Include 1993 Nobel context, blind daughter of slaves, the youths test, her reply, and Bird = Language symbolism.',
    NULL, NULL,
    '**"Once Upon a Time"** 1993 में साहित्य का नोबेल पुरस्कार जीतने वाली अफ्रीकी-अमेरिकी लेखिका **टोनी मॉरिसन** के नोबेल व्याख्यान का मार्मिक अंश है।

कथा में शहर के बाहर एक **वृद्ध, नेत्रहीन किंतु अत्यंत बुद्धिमान अश्वेत स्त्री** अकेले रहती है, जो दासों की पुत्री है और दिव्यदर्शी मानी जाती है। कुछ शरारती युवा उसकी परीक्षा लेने आते हैं। एक युवा हाथ में **चिड़िया** छिपाकर पूछता है — *"बताओ, मेरे हाथ में जो चिड़िया है, वह जीवित है या मृत?"* यदि वह "जीवित" कहे तो वे उसे मसलकर मार देंगे, और "मृत" कहे तो उड़ा देंगे।

लंबी शांति के बाद वह वृद्ध स्त्री गहरा उत्तर देती है — **"मैं नहीं जानती कि चिड़िया जीवित है या मृत, पर मैं इतना जानती हूँ कि यह तुम्हारे हाथों में है (It is in your hands)।"** टोनी मॉरिसन स्पष्ट करती हैं कि यहाँ **चिड़िया = भाषा (Language)** और **वृद्ध स्त्री = अनुभवी लेखक** है। यह संदेश देता है कि भाषा को सत्य व करुणा से जीवित रखना या दमन व घृणा से मार डालना पूर्णतः हमारी पीढ़ी के हाथों में है।', '**"Once Upon a Time"** is a celebrated parable from the **1993 Nobel Literature Lecture** delivered by African-American novelist **Toni Morrison**.

Outside town lives an **old, blind, wise Black woman**, the **daughter of slaves**, respected as a clairvoyant. One day, cynical young visitors come to prove her a fraud. Holding a bird in his hands, one youth asks: *"Old woman, is the bird I am holding living or dead?"* It is a clever trap—if she says alive, he can crush it; if dead, he can let it fly.

After a calm silence, the wise woman replies: **"I do not know whether the bird you are holding is dead or alive, but what I do know is that it is in your hands."** Morrison explains that the **bird symbolizes language** and the **old woman represents a practised writer**. Her answer shifts responsibility onto the young: keeping language alive through truth and empathy—or killing it through oppressive, dead speech—rests entirely in our hands.',
    $json$[{"cue_hi":"Toni Morrison · 1993 Nobel Literature Lecture","cue_en":"Toni Morrison · 1993 Nobel Literature Lecture"},{"cue_hi":"Blind wise daughter of slaves vs mocking youths","cue_en":"Blind wise daughter of slaves vs mocking youths"},{"cue_hi":"Reply: \"It is in your hands\"","cue_en":"Reply: \"It is in your hands\""},{"cue_hi":"Bird = Language · Old Woman = Practised Writer","cue_en":"Bird = Language · Old Woman = Practised Writer"}]$json$::jsonb,
    $json$[{"step_no":1,"marks":1,"criterion_hi":"लेखिका (Toni Morrison) व 1993 नोबेल संदर्भ का परिचय","criterion_en":"Introduces Toni Morrison and 1993 Nobel Lecture context"},{"step_no":2,"marks":1.5,"criterion_hi":"वृद्ध नेत्रहीन स्त्री और युवाओं के चिड़िया वाले प्रश्न का वर्णन","criterion_en":"Narrates the blind woman and the youths bird riddle"},{"step_no":3,"marks":1.5,"criterion_hi":"\"It is in your hands\" उत्तर और चिड़िया = भाषा, स्त्री = लेखक प्रतीकवाद","criterion_en":"Explains \"It is in your hands\" and Bird = Language symbolism"},{"step_no":4,"marks":1,"criterion_hi":"भाषा के प्रति नैतिक उत्तरदायित्व का स्पष्ट निष्कर्ष","criterion_en":"Concludes with moral responsibility toward living language"}]$json$::jsonb,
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

-- =============================================================================
-- CHAPTER 7: bseb-10-eng-ch7 — Panorama Prose III: The Unity of Indian Culture & Little Girls Wiser Than Men
-- =============================================================================

INSERT INTO public.chapter_notes (
  chapter_id, mindmap_json, sections_json, board_capsule_json, quality_checks_json, status, version
) VALUES (
  'bseb-10-eng-ch7',
  $json${
  "title_hi": "30-सेकंड माइंडमैप: पैनोरमा गद्य III (Kabir · Tolstoy)",
  "title_en": "30-Second Mindmap: Panorama Prose III (Kabir · Tolstoy)",
  "read_time_seconds": 30,
  "central_node": {
    "id": "eng7-root",
    "label_hi": "Panorama Prose III",
    "label_en": "Panorama Prose III (2 Classics)",
    "subtitle_hi": "Humayun Kabir · Leo Tolstoy",
    "subtitle_en": "Unity of Indian Culture · Little Girls Wiser Than Men"
  },
  "branches": [
    {
      "id": "eng7-b1",
      "label_hi": "1. हुमायूँ कबीर व भारतीय संस्कृति",
      "label_en": "1. Humayun Kabir & Indian Culture",
      "color": "#1E3A8A",
      "children": [
        {
          "id": "eng7-b1-1",
          "label_hi": "बड़ौदा विश्वविद्यालय व्याख्यान (Baroda University)",
          "label_en": "Adapted from Baroda University lecture"
        },
        {
          "id": "eng7-b1-2",
          "label_hi": "सभ्यता (Civilization) = समाज व्यवस्था · संस्कृति (Culture) = उसका पुष्प",
          "label_en": "Civilization = social order · Culture = its efflorescence"
        },
        {
          "id": "eng7-b1-3",
          "label_hi": "प्राचीन जड़ें: आर्यों से पूर्व (मोहनजोदड़ो व हड़प्पा)",
          "label_en": "Pre-Aryan roots: Mohenjo-daro & Harappa"
        }
      ]
    },
    {
      "id": "eng7-b2",
      "label_hi": "2. भारतीय संस्कृति की जीवंतता",
      "label_en": "2. Vitality & Toleration of India",
      "color": "#059669",
      "children": [
        {
          "id": "eng7-b2-1",
          "label_hi": "शक, हूण, यूनानी, अरब, तुर्क, मुग़ल — सब घुल-मिल गए",
          "label_en": "Sakas, Hunas, Greeks, Arabs, Turks — absorbed smoothly"
        },
        {
          "id": "eng7-b2-2",
          "label_hi": "सिद्धांत: \"जियो और जीने दो\" (Live and let live)",
          "label_en": "Principle: \"Live and let live\" & unity in diversity"
        }
      ]
    },
    {
      "id": "eng7-b3",
      "label_hi": "3. लियो टॉल्स्टॉय — ईस्टर कहानी",
      "label_en": "3. Leo Tolstoy — Easter Story",
      "color": "#D97706",
      "children": [
        {
          "id": "eng7-b3-1",
          "label_hi": "दो लड़कियाँ: मलाशा (छोटी, नीली फ्रॉक) व अकुलिया (बड़ी, पीली फ्रॉक)",
          "label_en": "Two girls: Malasha (younger, blue) & Akoulya (older, yellow)"
        },
        {
          "id": "eng7-b3-2",
          "label_hi": "कीचड़ के छींटे -> बड़ों का झगड़ा -> दादी माँ की सीख",
          "label_en": "Muddy splash -> adult brawl -> grandmother wisdom"
        }
      ]
    },
    {
      "id": "eng7-b4",
      "label_hi": "4. बोर्ड मैट्रिक मुख्य संदेश",
      "label_en": "4. Board High-Yield Takeaways",
      "color": "#7C3AED",
      "children": [
        {
          "id": "eng7-b4-1",
          "label_hi": "बच्चे तुरंत गुस्सा भूलकर नाली खोदते व लकड़ी की चिप तैराते हैं",
          "label_en": "Girls quickly forgive, dig a channel & float a wood chip"
        },
        {
          "id": "eng7-b4-2",
          "label_hi": "संदेश: एकता, सहिष्णुता और बच्चों जैसी निश्छल क्षमाशीलता",
          "label_en": "Message: Unity, tolerance & childlike forgiveness"
        }
      ]
    }
  ]
}$json$::jsonb,
  $json$[
  {
    "id": "eng7-sec1-kabir",
    "order": 1,
    "heading_hi": "1. The Unity of Indian Culture — हुमायूँ कबीर का ऐतिहासिक विश्लेषण",
    "heading_en": "1. The Unity of Indian Culture — Humayun Kabir Synthesis",
    "analogy_hi": "जैसे गंगा में यमुना, सोन, गंडक और कोसी मिलकर एक विशाल पवित्र धारा बन जाती हैं, वैसे ही भारतीय संस्कृति ने विभिन्न जातियों, भाषाओं और परंपराओं को अपने भीतर समेटकर \"विविधता में एकता\" रची है।",
    "analogy_en": "Just as many tributaries merge into the mighty Ganga, India absorbed diverse peoples and traditions to create an unbroken living culture of unity in diversity.",
    "visual_diagram": {
      "type": "TIMELINE",
      "title_hi": "भारतीय संस्कृति के निर्माण के प्रमुख ऐतिहासिक चरण (हुमायूँ कबीर)",
      "title_en": "Historical Layers of Indian Culture (Humayun Kabir)",
      "events": [
        {
          "year": "Pre-Aryan",
          "title_hi": "सिंधु घाटी सभ्यता — मोहनजोदड़ो व हड़प्पा",
          "title_en": "Pre-Aryan Civilization — Mohenjo-daro & Harappa",
          "detail_hi": "आर्यों के आगमन से पहले ही भारत में उन्नत नगरीय सभ्यता विद्यमान थी।",
          "detail_en": "Modern excavations proved an advanced civilization flourished before the Aryans.",
          "highlight": true
        },
        {
          "year": "Ancient Waves",
          "title_hi": "आर्य, शक (Sakas), हूण (Hunas) व यूनानी",
          "title_en": "Aryans, Sakas, Hunas & Greeks",
          "detail_hi": "ये सभी आक्रमणकारी और यात्री धीरे-धीरे भारतीय समाज में घुल-मिल गए।",
          "detail_en": "Invaders and travellers gradually merged into Indian society."
        },
        {
          "year": "Medieval",
          "title_hi": "अरब, तुर्क, अफ़गान और मुग़ल समन्वय",
          "title_en": "Arab, Turkish & Mughal Synthesis",
          "detail_hi": "कला, संगीत, वास्तुकला और भाषा में अद्भुत सांस्कृतिक संगम हुआ।",
          "detail_en": "Enriched Indian art, architecture, music, and shared heritage."
        },
        {
          "year": "Living Continuity",
          "title_hi": "ग्रीस-रोम मिटे, पर भारत की संस्कृति जीवित रही!",
          "title_en": "Unbroken Vitality Unlike Ancient Greece or Rome",
          "detail_hi": "सहिष्णुता (toleration) और \"जियो और जीने दो\" के कारण भारतीय धारा अखंड बनी रही।",
          "detail_en": "Toleration and \"live and let live\" kept Indian culture vibrantly alive.",
          "highlight": true
        }
      ]
    },
    "concept_md_hi": "### हुमायूँ कबीर के व्याख्यान के मुख्य सिद्धांत\n1. **लेखक व स्रोत:** **हुमायूँ कबीर (1906–1969)** प्रख्यात विद्वान, कवि व भारत के पूर्व शिक्षा मंत्री थे। यह पाठ **बड़ौदा विश्वविद्यालय (Baroda University)** में दिए गए उनके व्याख्यान का रूपांतरण है।\n2. **सभ्यता बनाम संस्कृति (Civilization vs Culture):**\n   - **सभ्यता (Civilization):** समाज का वह संगठन है जो संस्कृति के विकास के लिए अनुकूल परिस्थितियाँ तैयार करता है।\n   - **संस्कृति (Culture):** सभ्यता का **प्रस्फुटन या फूल (efflorescence of civilization)** है — अर्थात कला, नैतिकता, विचार और परिष्कृत जीवन-शैली। किसी समाज में सभ्यता बिना उच्च संस्कृति के हो सकती है, पर **सभ्यता के बिना संस्कृति संभव नहीं**।\n3. **आर्यों से पूर्व की जड़ें:** पहले माना जाता था कि आर्य सबसे पहले भारत आए, पर **मोहनजोदड़ो और हड़प्पा** की खुदाई ने सिद्ध कर दिया कि उनसे पहले भी यहाँ उन्नत सभ्यता थी।\n4. **अद्भुत जीवंतता (Vitality) व सहिष्णुता (Toleration):** प्राचीन मिस्र, बेबीलोन, ग्रीस और रोम की पुरानी संस्कृतियाँ समाप्त हो गईं, पर भारतीय संस्कृति **सहिष्णुता**, **अनुकूलनशीलता** और **'Live and let live'** के सिद्धांत से आज भी जीवंत है।",
    "concept_md_en": "### Core Ideas of Humayun Kabir Lecture\n1. **Author & Source:** **Humayun Kabir (1906–1969)**, renowned scholar, poet, and former Union Education Minister; adapted from his lecture at **Baroda University**.\n2. **Civilization vs Culture:**\n   - **Civilization** is the organization of society creating the conditions of culture.\n   - **Culture** is the **efflorescence (flowering) of civilization**—refinement in art, thought, and morals. There can be no culture without civilization, though a civilization may lack true culture.\n3. **Pre-Aryan Antiquity:** Excavations at **Mohenjo-daro and Harappa** proved that an advanced civilization existed in India even before the Aryans.\n4. **Vitality & Toleration:** Unlike ancient Greece, Rome, or Babylon, Indian culture survived through **vitality**, **unity in diversity**, and the spirit of **\"live and let live\"**.",
    "exam_tip_hi": "100% पक्के MCQ: संस्कृति क्या है? -> **Efflorescence of civilization** · व्याख्यान कहाँ दिया? -> **Baroda University** · आर्यों से पूर्व आक्रमणकारी? -> **Sakas and Hunas** (बाद में आए) व **Pre-Aryan = Mohenjo-daro/Harappa**!",
    "exam_tip_en": "High-yield MCQs: Culture = **efflorescence of civilization** · Venue = **Baroda University** · Pre-Aryan sites = **Mohenjo-daro & Harappa**!",
    "glossary_terms": [
      {
        "term_hi": "Efflorescence (एफ़्लोरेसेंस)",
        "term_en": "Efflorescence",
        "pronunciation_hi": "एफ़्लोरेसेंस",
        "definition_hi": "पुष्पित होना या पूर्ण विकास का सर्वोत्तम रूप।",
        "definition_en": "Full flowering or finest blossoming stage of development."
      },
      {
        "term_hi": "Toleration (टॉलरेशन)",
        "term_en": "Toleration",
        "pronunciation_hi": "टॉलरेशन",
        "definition_hi": "सहिष्णुता — अन्य विचारों, धर्मों व परंपराओं के प्रति सम्मान।",
        "definition_en": "Willingness to respect and coexist peacefully with diverse beliefs."
      }
    ],
    "quick_check": {
      "q_hi": "हुमायूँ कबीर ने संस्कृति (Culture) को सभ्यता (Civilization) का क्या कहा है?",
      "q_en": "How does Humayun Kabir define culture in relation to civilization?",
      "answer_hi": "संस्कृति सभ्यता का **प्रस्फुटन / फूल (efflorescence of civilization)** है।",
      "answer_en": "Culture is the **efflorescence of civilization**."
    }
  },
  {
    "id": "eng7-sec2-tolstoy",
    "order": 2,
    "heading_hi": "2. Little Girls Wiser Than Men — लियो टॉल्स्टॉय की ईस्टर कथा",
    "heading_en": "2. Little Girls Wiser Than Men — Leo Tolstoy Easter Story",
    "analogy_hi": "गाँव-मोहल्ले में अक्सर दो छोटे बच्चों की खेल-खेल की तकरार पर बड़े लोग आपस में भारी झगड़ा कर लेते हैं, जबकि पाँच मिनट बाद वही दोनों बच्चे फिर साथ खेलने लगते हैं! टॉल्स्टॉय की यही मार्मिक कहानी हमें बड़ों की मूर्खता और बच्चों के निश्छल हृदय का आईना दिखाती है।",
    "analogy_en": "Every village has seen adults erupt into a fierce feud over a tiny kids squabble—while five minutes later the children are happily playing together again! Tolstoy turns this everyday truth into an unforgettable masterpiece.",
    "visual_diagram": {
      "type": "FLOWCHART",
      "title_hi": "Little Girls Wiser Than Men — घटनाक्रम प्रवाह",
      "title_en": "Little Girls Wiser Than Men — Plot Sequence",
      "direction": "TB",
      "steps": [
        {
          "id": "lg-s1",
          "label_hi": "1. ईस्टर की सुबह व गड्ढे का पानी",
          "label_en": "1. Easter Morning & The Puddle",
          "detail_hi": "रूस के गाँव में बर्फ़ पिघल रही थी। नई फ्रॉक पहने अकुलिया (बड़ी, पीली) और मलाशा (छोटी, नीली) गड्ढे के पास मिलीं।",
          "detail_en": "On an early Easter morning, Akoulya (older, yellow frock) and Malasha (younger, blue frock) meet at a lane puddle.",
          "accent": "indigo"
        },
        {
          "id": "lg-s2",
          "label_hi": "2. कीचड़ के छींटे और थप्पड़",
          "label_en": "2. Muddy Splash & Mother Anger",
          "detail_hi": "मलाशा के पैर पटकने से गंदा पानी अकुलिया की नई फ्रॉक व चेहरे पर उछल पड़ा; अकुलिया की माँ ने मलाशा को थप्पड़ मार दिया।",
          "detail_en": "Malasha splashes muddy water onto Akoulya new frock; Akoulya mother angrily slaps Malasha.",
          "accent": "amber"
        },
        {
          "id": "lg-s3",
          "label_hi": "3. पूरे गाँव का झगड़ा व दादी माँ की गुहार",
          "label_en": "3. Village Quarrel & Grandmother Plea",
          "detail_hi": "माताएँ, पिता और गाँव के पुरुष लड़ने लगे। अकुलिया की बूढ़ी दादी माँ ईस्टर के दिन शांति की अपील करती रहीं, पर कोई न सुना।",
          "detail_en": "Parents and villagers gather shouting; Akoulya old grandmother begs them to stop on Easter, but nobody listens.",
          "accent": "slate"
        },
        {
          "id": "lg-s4",
          "label_hi": "4. नाली खुदाई, लकड़ी की चिप और बड़ों को शर्मिंदगी",
          "label_en": "4. Digging a Channel & Shaming the Adults",
          "detail_hi": "अकुलिया व मलाशा झगड़ा भूलकर पत्थर से नाली खोदती हैं और लकड़ी की चिप तैराकर हँसती हैं। उन्हें देख बड़े शर्मिंदा होकर लौट जाते हैं।",
          "detail_en": "The two girls forgive, dig a channel, and laugh chasing a wood chip; the grandmother shames the quarrelling men.",
          "accent": "emerald"
        }
      ],
      "edges": [
        {
          "from": "lg-s1",
          "to": "lg-s2",
          "label_hi": "छोटी चूक",
          "label_en": "Tiny mishap"
        },
        {
          "from": "lg-s2",
          "to": "lg-s3",
          "label_hi": "बड़ों का क्रोध",
          "label_en": "Adult anger"
        },
        {
          "from": "lg-s3",
          "to": "lg-s4",
          "label_hi": "बच्चों की क्षमा",
          "label_en": "Childlike grace"
        }
      ]
    },
    "concept_md_hi": "### लियो टॉल्स्टॉय की कहानी के प्रमुख पात्र और विवरण\n- **लेखक:** **लियो टॉल्स्टॉय (Leo Tolstoy, 1828–1910)** — रूस के महान उपन्यासकार (*War and Peace*, *Anna Karenina*)।\n- **अवसर:** **ईस्टर का पर्व (Easter holiday)** — बर्फ़ पिघलने का समय; स्लेजिंग (sledging) अभी खत्म हुई थी और गली में गंदे पानी की धारा बह रही थी।\n- **दो नन्ही लड़कियाँ:**\n  1. **अकुलिया (Akoulya):** थोड़ी बड़ी लड़की, **पीली/चमकीली फ्रॉक** पहने थी। उसने मलाशा से कहा कि जूते-मोज़े उतारकर सावधानी से उतरो।\n  2. **मलाशा (Malasha):** छोटी लड़की, **नीली फ्रॉक (blue frock)** पहने थी। पैर पटकने से कीचड़ के छींटे अकुलिया की फ्रॉक, आँखों व नाक पर जा पड़े।\n- **बूढ़ी दादी माँ (Akoulya's Old Grandmother):** शांति की आवाज़! उन्होंने लड़ते पुरुषों को याद दिलाया कि आज ईस्टर है और खेलती हुई दोनों लड़कियों की ओर इशारा कर कहा — *\"ये नन्ही बच्चियाँ तुम सब बड़ों से अधिक बुद्धिमान हैं!\"*",
    "concept_md_en": "### Characters & Vivid Details of Tolstoy Story\n- **Author:** **Leo Tolstoy (1828–1910)**, great Russian novelist and moral thinker.\n- **Occasion:** **Early Easter morning** when winter snow was melting and water ran down the village lane.\n- **The Two Little Girls:**\n  1. **Akoulya:** Slightly older girl in a bright/yellow holiday frock; warned Malasha to take off shoes and stockings and step carefully.\n  2. **Malasha:** Younger girl in a **blue frock**; plumped her foot down, splashing muddy water onto Akoulya frock, nose, and eyes.\n- **Akoulya Old Grandmother:** Tries in vain to stop the furious villagers until she points to Akoulya and Malasha laughing together as they float a **wood chip** down a channel they dug—proving little girls are wiser than quarrelling men!",
    "exam_tip_hi": "पक्के MCQ: त्योहार = **Easter** · बड़ी लड़की = **Akoulya** · छोटी लड़की = **Malasha** · झगड़ा रोकने की कोशिश किसने की? -> **Akoulya's old grandmother**!",
    "exam_tip_en": "Guaranteed MCQs: Festival = **Easter** · Older girl = **Akoulya** · Younger = **Malasha** · Peacemaker = **Akoulya old grandmother**!",
    "glossary_terms": [
      {
        "term_hi": "Puddle (पडल)",
        "term_en": "Puddle",
        "pronunciation_hi": "पडल",
        "definition_hi": "वर्षा या पिघली बर्फ़ से रास्ते में भरा छोटा कीचड़-युक्त गड्ढा।",
        "definition_en": "A small shallow pool of rainwater or melted snow on the ground."
      },
      {
        "term_hi": "Channel (चैनल)",
        "term_en": "Channel",
        "pronunciation_hi": "चैनल",
        "definition_hi": "पानी बहाने के लिए ज़मीन पर खोदी गई छोटी नाली।",
        "definition_en": "A small narrow groove dug to let water flow through."
      }
    ],
    "quick_check": {
      "q_hi": "अकुलिया और मलाशा ने झगड़ा भूलकर गड्ढे के पास मिलकर क्या किया?",
      "q_en": "After forgetting their quarrel, what did Akoulya and Malasha do together by the puddle?",
      "answer_hi": "उन्होंने पत्थर व लकड़ी से **एक नाली (channel) खोदी** और उसमें **लकड़ी की चिप (chip of wood)** तैराकर हँसने लगीं।",
      "answer_en": "They dug a **channel** to drain the puddle into the street and laughed chasing a floating **chip of wood**."
    }
  },
  {
    "id": "eng7-sec3-synthesis",
    "order": 3,
    "heading_hi": "3. सभ्यता बनाम संस्कृति तथा बच्चों बनाम बड़ों का व्यवहार (तुलनात्मक विश्लेषण)",
    "heading_en": "3. Civilization vs Culture & Children vs Adults Contrast",
    "analogy_hi": "दोनों पाठ एक ही महान मानवीय मूल्य सिखाते हैं — समाज में टकराव नहीं, बल्कि सहिष्णुता, एकता और क्षमा ही सच्ची सभ्यता और बुद्धिमत्ता है।",
    "analogy_en": "Both chapters share one timeless human truth: toleration, harmony, and quick forgiveness define true wisdom far better than pride or anger.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "Panorama Prose III — दो प्रमुख बोर्ड तुलनाएँ",
      "title_en": "Panorama Prose III — Two Key Board Contrasts",
      "caption_hi": "सभ्यता बनाम संस्कृति (कबीर) तथा नन्ही लड़कियाँ बनाम बड़े पुरुष (टॉल्स्टॉय)",
      "caption_en": "Civilization vs Culture (Kabir) and Little Girls vs Grown Men (Tolstoy)",
      "headers_hi": [
        "तुलना का आधार",
        "पक्ष 1",
        "पक्ष 2"
      ],
      "headers_en": [
        "Basis of Contrast",
        "Side 1",
        "Side 2"
      ],
      "rows": [
        {
          "cells_hi": [
            "अर्थ (कबीर)",
            "सभ्यता (Civilization): समाज का बाहरी संगठन व व्यवस्था",
            "संस्कृति (Culture): कला, नैतिकता व सभ्यता का प्रस्फुटन (efflorescence)"
          ],
          "cells_en": [
            "Definition (Kabir)",
            "Civilization: Social organization creating conditions for culture",
            "Culture: The efflorescence (flowering) of civilization"
          ]
        },
        {
          "cells_hi": [
            "इतिहास (कबीर)",
            "ग्रीस व रोम की प्राचीन संस्कृतियाँ समय के साथ लुप्त हुईं",
            "भारतीय संस्कृति सहिष्णुता व जीवंतता से निरंतर जीवित रही"
          ],
          "cells_en": [
            "History (Kabir)",
            "Ancient Greek and Roman cultures perished over time",
            "Indian culture endured through vitality and toleration"
          ]
        },
        {
          "cells_hi": [
            "क्रोध की अवधि (टॉल्स्टॉय)",
            "अकुलिया व मलाशा: क्षणिक नाराज़गी के बाद तुरंत क्षमा व खेल",
            "गाँव के बड़े: मामूली छींटे पर गालियाँ, धक्का-मुक्की और महायुद्ध जैसी स्थिति"
          ],
          "cells_en": [
            "Duration of Anger (Tolstoy)",
            "Akoulya & Malasha: Instant forgiveness and joyful play",
            "Village adults: Escalated a tiny splash into a street brawl"
          ]
        },
        {
          "cells_hi": [
            "विवेक (टॉल्स्टॉय)",
            "बच्चियाँ: निश्छल हृदय, ईस्टर की सच्ची भावना का पालन",
            "बड़े पुरुष: अहंकार में अंधे होकर दादी माँ की सीख भी अनसुनी की"
          ],
          "cells_en": [
            "Wisdom (Tolstoy)",
            "Little girls: Innocent hearts honouring the true spirit of Easter",
            "Grown men: Blinded by ego until shamed by the children"
          ]
        }
      ]
    },
    "concept_md_hi": "### परीक्षा के लिए साझा मानवीय संदेश\n- **हुमायूँ कबीर का निष्कर्ष:** भारतीय संस्कृति किसी एक धर्म, भाषा या नस्ल तक सीमित नहीं है। इसकी महानता **'विविधता में एकता' (Unity in Diversity)** और **'जियो और जीने दो' (Live and let live)** में निहित है।\n- **लियो टॉल्स्टॉय का निष्कर्ष:** कहानी के अंत में दादी माँ बाइबिल की प्रसिद्ध पंक्ति याद दिलाती हैं — *\"जब तक तुम छोटे बच्चों जैसे निश्छल नहीं बनोगे, स्वर्ग के राज्य में प्रवेश नहीं कर सकोगे।\"* यही कारण है कि शीर्षक है — **Little Girls Wiser Than Men**।",
    "concept_md_en": "### Shared Human Values for High-Scoring Answers\n- **Humayun Kabir Conclusion:** Indian culture belongs to no single race or creed; its unbroken greatness lies in **unity in diversity** and **live and let live**.\n- **Leo Tolstoy Conclusion:** The grandmother reminds the shamed men of the Gospel truth: *\"Except ye turn and become as little children, ye shall in no wise enter into the kingdom of heaven.\"* That is why the little girls prove wiser than grown men.",
    "exam_tip_hi": "शीर्षक की सार्थकता (Justify the title 'Little Girls Wiser Than Men') बिहार बोर्ड का अत्यंत प्रिय 5-अंकीय प्रश्न है!",
    "exam_tip_en": "Justifying the title 'Little Girls Wiser Than Men' is one of the most repeated 5-mark BSEB subjective questions!",
    "glossary_terms": [
      {
        "term_hi": "Vitality (वाइटैलिटी)",
        "term_en": "Vitality",
        "pronunciation_hi": "वाइटैलिटी",
        "definition_hi": "जीवन-शक्ति, ऊर्जा और निरंतर बने रहने की क्षमता।",
        "definition_en": "Enduring life force, energy, and capacity to survive change."
      },
      {
        "term_hi": "Ashamed (अशेम्ड)",
        "term_en": "Ashamed",
        "pronunciation_hi": "अशेम्ड",
        "definition_hi": "अपनी गलती पर लज्जित या शर्मिंदा होना।",
        "definition_en": "Feeling embarrassed or guilty after realizing one foolishness."
      }
    ],
    "quick_check": {
      "q_hi": "गाँव के झगड़ते हुए बड़े पुरुष अंत में क्यों शर्मिंदा होकर अपने-अपने घर लौट गए?",
      "q_en": "Why did the quarrelling village men finally feel ashamed and return home?",
      "answer_hi": "क्योंकि उन्होंने देखा कि जिन दो नन्ही लड़कियों के कारण वे लड़ रहे थे, वे खुद झगड़ा भूलकर **हँसते हुए साथ खेल रही थीं**।",
      "answer_en": "Because they saw the two little girls—over whom they were fighting—already reconciled and **laughing together**."
    }
  },
  {
    "id": "eng7-sec4-summary",
    "order": 4,
    "heading_hi": "4. दोनों पाठों का 5-वाक्य सारांश फ़ॉर्मूला (Board Summary Kit)",
    "heading_en": "4. 5-Sentence Summary Formulas for Both Lessons",
    "analogy_hi": "परीक्षा में समय सीमित होता है — इन 5-5 सटीक अंग्रेज़ी वाक्यों को याद रखकर आप किसी भी 5-अंक सारांश प्रश्न में पूरे अंक पा सकते हैं।",
    "analogy_en": "Keeping these crisp 5-sentence templates ready ensures you write clean, error-free 5-mark summaries under exam time pressure.",
    "visual_diagram": {
      "type": "FLOWCHART",
      "title_hi": "5-अंक उत्तर लेखन संरचना (Introduction -> Core -> Climax -> Moral)",
      "title_en": "5-Mark Answer Blueprint (Intro -> Core -> Climax -> Moral)",
      "direction": "LR",
      "steps": [
        {
          "id": "s7-1",
          "label_hi": "1. लेखक व परिचय",
          "label_en": "1. Author & Intro",
          "detail_hi": "नाम, विधा व पृष्ठभूमि (1 अंक)",
          "detail_en": "Name, genre & context (1M)",
          "accent": "indigo"
        },
        {
          "id": "s7-2",
          "label_hi": "2. मुख्य तर्क/घटना",
          "label_en": "2. Core Event/Idea",
          "detail_hi": "2-3 सटीक पाठ्यपुस्तक तथ्य (1.5 अंक)",
          "detail_en": "2-3 exact textbook details (1.5M)",
          "accent": "emerald"
        },
        {
          "id": "s7-3",
          "label_hi": "3. चरम बिंदु/प्रमाण",
          "label_en": "3. Climax/Proof",
          "detail_hi": "सहिष्णुता या नाली-खेल प्रसंग (1.5 अंक)",
          "detail_en": "Toleration or puddle-channel climax (1.5M)",
          "accent": "amber"
        },
        {
          "id": "s7-4",
          "label_hi": "4. नैतिक निष्कर्ष",
          "label_en": "4. Clear Conclusion",
          "detail_hi": "एकता या क्षमा का संदेश (1 अंक)",
          "detail_en": "Message of unity or forgiveness (1M)",
          "accent": "slate"
        }
      ],
      "edges": [
        {
          "from": "s7-1",
          "to": "s7-2"
        },
        {
          "from": "s7-2",
          "to": "s7-3"
        },
        {
          "from": "s7-3",
          "to": "s7-4"
        }
      ]
    },
    "concept_md_hi": "### 5-वाक्य सारांश — The Unity of Indian Culture\n1. **\"The Unity of Indian Culture\"** is an insightful lecture by **Humayun Kabir** delivered at Baroda University.\n2. He explains that **civilization** organizes society while **culture** is the **efflorescence** of civilization.\n3. Excavations at **Mohenjo-daro and Harappa** prove India had an advanced civilization even before the Aryans.\n4. Waves of Sakas, Hunas, Greeks, Arabs, and Turks blended smoothly into Indian life.\n5. Thus Indian culture remains vibrantly alive through **unity in diversity**, toleration, and **\"live and let live\"**.\n\n### 5-वाक्य सारांश — Little Girls Wiser Than Men\n1. **\"Little Girls Wiser Than Men\"** is a touching Easter story by Russian master **Leo Tolstoy**.\n2. Two little girls, **Akoulya** and **Malasha**, meet in new holiday frocks beside a muddy lane puddle.\n3. When Malasha accidentally splashes Akoulya frock, their mothers and village men erupt into a bitter street quarrel.\n4. Ignoring the adult brawl, the two girls quickly forgive each other, dig a channel, and laugh chasing a wood chip.\n5. Akoulya **old grandmother** points to them, shaming the adults and proving children are wiser than angry men.",
    "concept_md_en": "### 5-Sentence Summary — The Unity of Indian Culture\n1. **\"The Unity of Indian Culture\"** is a classic lecture by **Humayun Kabir** at Baroda University.\n2. He defines **civilization** as social organization and **culture** as the **efflorescence** of civilization.\n3. Discoveries at **Mohenjo-daro and Harappa** confirm India rich pre-Aryan heritage.\n4. Over centuries, Sakas, Hunas, Greeks, Arabs, and Turks blended harmoniously into India living culture.\n5. Its secret of survival is **vitality**, **toleration**, and the spirit of **\"live and let live\"**.\n\n### 5-Sentence Summary — Little Girls Wiser Than Men\n1. **\"Little Girls Wiser Than Men\"** is a famous Easter story by **Leo Tolstoy**.\n2. Two young girls, **Akoulya** and **Malasha**, play near a muddy puddle in their new holiday frocks.\n3. An accidental splash turns their mothers and village men into a loud, foolish quarrel.\n4. Meanwhile, the two girls forgive each other at once, dig a small channel, and laugh floating a wood chip.\n5. Seeing them play happily, the quarrelling men feel ashamed, proving little children are wiser than egoistic adults.",
    "exam_tip_hi": "उत्तर-पुस्तिका में **Humayun Kabir, Efflorescence, Mohenjo-daro, Akoulya, Malasha, Easter** जैसे कीवर्ड अंडरलाइन करें।",
    "exam_tip_en": "Underline key terms like **Humayun Kabir, Efflorescence, Mohenjo-daro, Akoulya, Malasha, Easter** in your exam sheet.",
    "glossary_terms": [
      {
        "term_hi": "Synthesis (सिंथेसिस)",
        "term_en": "Synthesis",
        "pronunciation_hi": "सिंथेसिस",
        "definition_hi": "विभिन्न तत्वों या संस्कृतियों का सामंजस्यपूर्ण मेल।",
        "definition_en": "Harmonious blending of diverse elements into a unified whole."
      },
      {
        "term_hi": "Forgiveness (फ़ॉरगिवनेस)",
        "term_en": "Forgiveness",
        "pronunciation_hi": "फ़ॉरगिवनेस",
        "definition_hi": "क्रोध त्यागकर दूसरों की भूल को क्षमा कर देना।",
        "definition_en": "Letting go of anger and pardoning someone mistake."
      }
    ],
    "quick_check": {
      "q_hi": "अकुलिया और मलाशा में बड़ी कौन थी और किसकी फ्रॉक पर कीचड़ के छींटे पड़े?",
      "q_en": "Who was older between Akoulya and Malasha, and whose new frock got splashed with mud?",
      "answer_hi": "**अकुलिया (Akoulya)** बड़ी थी और उसी की नई फ्रॉक पर मलाशा के पैर पटकने से कीचड़ के छींटे पड़े।",
      "answer_en": "**Akoulya** was older, and muddy water splashed onto **Akoulya** new frock."
    }
  },
  {
    "id": "eng7-sec5-translation",
    "order": 5,
    "heading_hi": "5. पंक्ति-दर-पंक्ति प्रमुख उद्धरण व सरल हिंदी अनुवाद (Panorama Prose III)",
    "heading_en": "5. Key Extracts Line-by-Line Translation & Decoding (Panorama Prose III)",
    "analogy_hi": "पाठ्यपुस्तक की मूल अंग्रेज़ी पंक्तियों को हिंदी अर्थ के साथ पढ़ लेने से हर Objective और Reference प्रश्न स्पष्ट हो जाता है।",
    "analogy_en": "Reading original textbook sentences paired with clear Hindi translations guarantees full accuracy on extract-based questions.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "Panorama Prose III — मूल पंक्तियाँ व सरल हिंदी अनुवाद",
      "title_en": "Panorama Prose III — Original Lines & Hindi Translations",
      "caption_hi": "हुमायूँ कबीर और लियो टॉल्स्टॉय के पाठों के 6 सर्वाधिक महत्वपूर्ण अंश",
      "caption_en": "Six high-yield extracts from Kabir and Tolstoy with clear meanings",
      "headers_hi": [
        "पाठ",
        "मूल अंग्रेज़ी पंक्ति",
        "सरल हिंदी अनुवाद व भावार्थ"
      ],
      "headers_en": [
        "Lesson",
        "Original English Line",
        "Clear Meaning & Context"
      ],
      "rows": [
        {
          "cells_hi": [
            "Indian Culture",
            "Civilization is the organization of society which creates the condition of culture. Culture is the efflorescence of civilization.",
            "सभ्यता समाज का वह संगठन है जो संस्कृति की परिस्थितियाँ बनाता है; संस्कृति सभ्यता का प्रस्फुटन (फूल) है।"
          ],
          "cells_en": [
            "Indian Culture",
            "Civilization is the organization of society which creates the condition of culture. Culture is the efflorescence of civilization.",
            "Kabir classic distinction between civilization and culture."
          ]
        },
        {
          "cells_hi": [
            "Indian Culture",
            "Modern research has proved that there were invaders even before the Aryans poured into this land.",
            "आधुनिक शोध ने सिद्ध कर दिया है कि आर्यों के इस भूमि में आने से पहले भी यहाँ लोग व उन्नत सभ्यता थी।"
          ],
          "cells_en": [
            "Indian Culture",
            "Modern research has proved that there were invaders even before the Aryans poured into this land.",
            "Points to pre-Aryan Mohenjo-daro and Harappa discoveries."
          ]
        },
        {
          "cells_hi": [
            "Indian Culture",
            "The ancient world threw up fine flowers of civilization in many lands, but with the exception of India and China they are all dead and gone.",
            "प्राचीन विश्व में अनेक देशों में सुंदर सभ्यताएँ खिलीं, पर भारत और चीन के अपवाद को छोड़कर वे सब लुप्त हो गईं।"
          ],
          "cells_en": [
            "Indian Culture",
            "The ancient world threw up fine flowers of civilization in many lands, but with the exception of India and China they are all dead and gone.",
            "Highlights the rare unbroken continuity of Indian culture."
          ]
        },
        {
          "cells_hi": [
            "Little Girls",
            "It was an early Easter. Sledging was only just over; snow still lay in the yards, and water ran in streams down the village street.",
            "उस वर्ष ईस्टर जल्दी आ गया था। स्लेजिंग अभी खत्म हुई थी; आँगनों में बर्फ़ पड़ी थी और गाँव की गली में पानी की धाराएँ बह रही थीं।"
          ],
          "cells_en": [
            "Little Girls",
            "It was an early Easter. Sledging was only just over; snow still lay in the yards, and water ran in streams down the village street.",
            "Sets the crisp Russian village scene on Easter morning."
          ]
        },
        {
          "cells_hi": [
            "Little Girls",
            "Do not go in so, Malasha; your mother will scold you. I will take off my shoes and stockings, and you take off yours.",
            "ऐसे अंदर मत जाओ मलाशा; तुम्हारी माँ डाँटेंगी। मैं अपने जूते-मोज़े उतारती हूँ, तुम भी अपने उतार लो।"
          ],
          "cells_en": [
            "Little Girls",
            "Do not go in so, Malasha; your mother will scold you. I will take off my shoes and stockings, and you take off yours.",
            "Shows Akoulya sensible caution before the muddy splash."
          ]
        },
        {
          "cells_hi": [
            "Little Girls",
            "Are you not ashamed of yourselves? To go fighting on account of these lassies, when they themselves have forgotten all about it!",
            "क्या तुम्हें शर्म नहीं आती? इन नन्ही बच्चियों के लिए लड़ रहे हो, जबकि ये खुद सब कुछ भूल चुकी हैं!"
          ],
          "cells_en": [
            "Little Girls",
            "Are you not ashamed of yourselves? To go fighting on account of these lassies, when they themselves have forgotten all about it!",
            "The old grandmother rebukes and shames the quarrelling men."
          ]
        }
      ]
    },
    "concept_md_hi": "### प्रमुख संदर्भ बिंदु\n- **भारत और चीन का उल्लेख:** हुमायूँ कबीर बताते हैं कि प्राचीन सभ्यताओं में केवल **भारत (India)** और **चीन (China)** की सांस्कृतिक धारा प्राचीन काल से आज तक अटूट बनी रही।\n- **अकुलिया की सूझबूझ:** गड्ढे में उतरते समय अकुलिया ने फ्रॉक ऊपर उठाकर (tucking up her frock) सावधानी बरती थी, और झगड़े के बाद उसी ने पत्थर से नाली खोदने की पहल की — फिर मलाशा ने लकड़ी की छोटी छड़ी से उसकी मदद की।",
    "concept_md_en": "### Key Contextual Takeaways\n- **India & China:** Kabir notes that among great ancient civilizations, only **India and China** preserved an unbroken living cultural continuity into modern times.\n- **Akoulya Initiative:** After the splash, it was Akoulya who calmly wiped her frock, went back to the puddle, and started digging a channel with a **pebble**, soon joined by Malasha with a **chip of wood**.",
    "exam_tip_hi": "सूक्ष्म MCQ तथ्य: प्राचीन संस्कृतियों में कौन जीवित रहीं? -> **India and China** · अकुलिया ने नाली किससे खोदी? -> **A pebble / stone**!",
    "exam_tip_en": "Detail MCQs: Surviving ancient cultures = **India and China** · Akoulya dug the channel with a **pebble/stone**!",
    "glossary_terms": [
      {
        "term_hi": "Lassies (लैसीज़)",
        "term_en": "Lassies",
        "pronunciation_hi": "लैसीज़",
        "definition_hi": "नन्ही लड़कियाँ या बालिकाएँ (स्नेहपूर्ण शब्द)।",
        "definition_en": "Young girls (affectionate traditional term)."
      },
      {
        "term_hi": "Sledging (स्लेजिंग)",
        "term_en": "Sledging",
        "pronunciation_hi": "स्लेजिंग",
        "definition_hi": "बर्फ़ पर बिना पहिए की गाड़ी (स्लेज) फिसलाने का शीतकालीन खेल।",
        "definition_en": "Sliding over snow on a wooden sledge during winter."
      }
    ],
    "quick_check": {
      "q_hi": "हुमायूँ कबीर के अनुसार भारत के अलावा किस अन्य प्राचीन देश की संस्कृति आज तक जीवित रही है?",
      "q_en": "According to Humayun Kabir, which other ancient civilization besides India has survived continuously?",
      "answer_hi": "**चीन (China)**।",
      "answer_en": "**China**."
    }
  },
  {
    "id": "eng7-sec6-exercises",
    "order": 6,
    "heading_hi": "6. संपूर्ण पाठ्यपुस्तक अभ्यास प्रश्नोत्तर एवं BSEB PYQs (Panorama Prose III)",
    "heading_en": "6. Complete Panorama Part-2 Textbook Q&A & BSEB PYQs (Panorama Prose III)",
    "analogy_hi": "दोनों गद्य पाठों के पाठ्यपुस्तक अभ्यास और बिहार बोर्ड PYQs को एक साथ तैयार कर लेने से इस इकाई से एक भी अंक नहीं कटेगा।",
    "analogy_en": "Reviewing all textbook Q&As alongside past BSEB questions locks down full marks from Panorama Prose III.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "Panorama Prose III — संपूर्ण अभ्यास व PYQ उत्तर बैंक",
      "title_en": "Panorama Prose III — Complete Q&A & PYQ Bank",
      "caption_hi": "हुमायूँ कबीर और लियो टॉल्स्टॉय के पाठों के मॉडल उत्तर",
      "caption_en": "Exam-ready answers for all exercises in Chapter 7",
      "headers_hi": [
        "पाठ",
        "पाठ्यपुस्तक / BSEB प्रश्न",
        "सटीक परीक्षा उत्तर"
      ],
      "headers_en": [
        "Lesson",
        "Textbook / BSEB Question",
        "Model Exam Answer"
      ],
      "rows": [
        {
          "cells_hi": [
            "Indian Culture",
            "Who has delivered the speech \"The Unity of Indian Culture\"?",
            "हुमायूँ कबीर (Humayun Kabir) ने बड़ौदा विश्वविद्यालय में यह व्याख्यान दिया।"
          ],
          "cells_en": [
            "Indian Culture",
            "Who has delivered the speech \"The Unity of Indian Culture\"?",
            "Humayun Kabir delivered this lecture at Baroda University."
          ]
        },
        {
          "cells_hi": [
            "Indian Culture",
            "How does Humayun Kabir define culture?",
            "संस्कृति सभ्यता का प्रस्फुटन (efflorescence of civilization) है — समाज का कलात्मक व नैतिक उत्कर्ष।"
          ],
          "cells_en": [
            "Indian Culture",
            "How does Humayun Kabir define culture?",
            "He defines culture as the efflorescence (flowering) of civilization."
          ]
        },
        {
          "cells_hi": [
            "Indian Culture",
            "What is the most remarkable feature of Indian culture?",
            "विविधता में एकता (unity in diversity), सहिष्णुता (toleration) और निरंतर जीवंतता इसकी सबसे बड़ी विशेषता है।"
          ],
          "cells_en": [
            "Indian Culture",
            "What is the most remarkable feature of Indian culture?",
            "Unity in diversity, toleration, and unbroken vitality are its chief features."
          ]
        },
        {
          "cells_hi": [
            "Little Girls",
            "Which festival is referred to in \"Little Girls Wiser Than Men\"?",
            "इस कहानी में ईस्टर (Easter) पर्व का उल्लेख है।"
          ],
          "cells_en": [
            "Little Girls",
            "Which festival is referred to in \"Little Girls Wiser Than Men\"?",
            "The story is set during the Christian festival of Easter."
          ]
        },
        {
          "cells_hi": [
            "Little Girls",
            "Why did Akoulya shout at Malasha?",
            "क्योंकि मलाशा ने गड्ढे में पैर पटककर अकुलिया की नई फ्रॉक, नाक और आँखों पर कीचड़ उछाल दिया था।"
          ],
          "cells_en": [
            "Little Girls",
            "Why did Akoulya shout at Malasha?",
            "Because Malasha splashed muddy water onto Akoulya new holiday frock and face."
          ]
        },
        {
          "cells_hi": [
            "Little Girls",
            "Why did the two mothers start quarrelling?",
            "अकुलिया की माँ ने मलाशा को थप्पड़ मार दिया, जिसके विरोध में मलाशा की माँ बाहर आकर झगड़ने लगी।"
          ],
          "cells_en": [
            "Little Girls",
            "Why did the two mothers start quarrelling?",
            "Akoulya mother slapped Malasha, provoking Malasha mother to rush out and abuse her."
          ]
        },
        {
          "cells_hi": [
            "Little Girls",
            "Why did the old woman say the girls were wiser than men?",
            "क्योंकि बड़े अहंकार में लड़ते रहे जबकि दोनों बच्चियों ने तुरंत क्षमा कर साथ खेलना शुरू कर दिया।"
          ],
          "cells_en": [
            "Little Girls",
            "Why did the old woman say the girls were wiser than men?",
            "Because the girls forgave and played happily while the adults kept fighting foolishly."
          ]
        }
      ]
    },
    "concept_md_hi": "### पाठ्यपुस्तक व्याकरण व शब्द-अभ्यास (Chapter 7)\n- **Correct Spellings (BSEB PYQ):** `civilization`, `efflorescence`, `toleration`, `diversity`, `quarrelling`, `stockings`, `ashamed`, `grandmother`.\n- **Antonyms:** `unity × disunity`, `ancient × modern`, `toleration × intolerance`, `wise × foolish`, `forgive × punish`, `clean × muddy`.\n- **Verb Forms:** `splash -> splashed`, `scold -> scolded`, `forgive -> forgave -> forgiven`, `dig -> dug -> dug`.",
    "concept_md_en": "### Textbook Grammar & Spelling Bank (Chapter 7)\n- **BSEB Spellings:** `civilization`, `efflorescence`, `toleration`, `diversity`, `quarrelling`, `stockings`, `ashamed`.\n- **Antonyms:** `unity × disunity`, `ancient × modern`, `wise × foolish`, `clean × muddy`.\n- **Irregular Verbs:** `forgive -> forgave -> forgiven`, `dig -> dug -> dug`.",
    "exam_tip_hi": "`quarrelling` (डबल 'l') और `civilization` की स्पेलिंग बिहार बोर्ड में बार-बार पूछी जाती है!",
    "exam_tip_en": "Watch the spelling of `quarrelling` (double l in British English) and `civilization` in Matric MCQs!",
    "glossary_terms": [
      {
        "term_hi": "Brawl (ब्रॉल)",
        "term_en": "Brawl",
        "pronunciation_hi": "ब्रॉल",
        "definition_hi": "शोरगुल भरा सार्वजनिक झगड़ा या हाथापाई।",
        "definition_en": "A noisy, disorderly public fight or quarrel."
      },
      {
        "term_hi": "Continuity (कॉन्टिन्युइटी)",
        "term_en": "Continuity",
        "pronunciation_hi": "कॉन्टिन्युइटी",
        "definition_hi": "बिना टूटे निरंतर चलते रहने का गुण।",
        "definition_en": "Unbroken persistence and flow across centuries."
      }
    ],
    "quick_check": {
      "q_hi": "'Forgive' क्रिया का Past Tense (V2) और Past Participle (V3) रूप क्या है?",
      "q_en": "What are the V2 and V3 forms of the verb 'forgive'?",
      "answer_hi": "**Forgave** (V2) और **Forgiven** (V3)।",
      "answer_en": "**Forgave** (V2) and **Forgiven** (V3)."
    }
  }
]$json$::jsonb,
  $json${
  "important_formulas": [],
  "key_dates_or_facts": [
    {
      "tag": "Indian Culture",
      "fact_hi": "लेखक: हुमायूँ कबीर · बड़ौदा विश्वविद्यालय व्याख्यान · Culture = Efflorescence of civilization",
      "fact_en": "Author: Humayun Kabir · Baroda University lecture · Culture = Efflorescence of civilization"
    },
    {
      "tag": "Pre-Aryan Proof",
      "fact_hi": "मोहनजोदड़ो व हड़प्पा की खुदाई · जीवित प्राचीन संस्कृतियाँ: भारत और चीन",
      "fact_en": "Mohenjo-daro & Harappa excavations · Surviving ancient cultures: India & China"
    },
    {
      "tag": "Little Girls",
      "fact_hi": "लेखक: लियो टॉल्स्टॉय (रूस) · पर्व: ईस्टर (Easter) · पात्र: अकुलिया (बड़ी), मलाशा (छोटी), बूढ़ी दादी माँ",
      "fact_en": "Author: Leo Tolstoy (Russia) · Festival: Easter · Characters: Akoulya, Malasha, Old Grandmother"
    },
    {
      "tag": "Core Moral",
      "fact_hi": "एकता, सहिष्णुता (\"Live and let live\") तथा बच्चों जैसी निश्छल क्षमाशीलता",
      "fact_en": "Unity in diversity, toleration (\"Live and let live\"), and childlike forgiveness"
    }
  ],
  "common_bseb_mistakes": [
    {
      "mistake_hi": "अकुलिया और मलाशा की उम्र व भूमिका उलट देना।",
      "mistake_en": "Mixing up Akoulya and Malasha roles.",
      "fix_hi": "याद रखें: **अकुलिया (Akoulya) बड़ी** थी (उसी की फ्रॉक पर छींटे पड़े); **मलाशा (Malasha) छोटी** थी (जिसने पैर पटका और थप्पड़ खाया)!",
      "fix_en": "Remember: **Akoulya** was older (her frock got splashed); **Malasha** was younger (splashed mud and got slapped)!"
    },
    {
      "mistake_hi": "सभ्यता (Civilization) और संस्कृति (Culture) को एक ही अर्थ लिख देना।",
      "mistake_en": "Treating civilization and culture as identical.",
      "fix_hi": "अंतर लिखें: सभ्यता = समाज व्यवस्था; संस्कृति = सभ्यता का **प्रस्फुटन (efflorescence)**।",
      "fix_en": "Distinguish clearly: Civilization = social organization; Culture = its **efflorescence**."
    }
  ],
  "high_yield_pyq_topics": [
    {
      "topic_hi": "सभ्यता और संस्कृति में अंतर (हुमायूँ कबीर)",
      "topic_en": "Civilization vs Culture (Humayun Kabir)",
      "years": [
        "2021",
        "2023",
        "2024"
      ],
      "expected_marks": 2
    },
    {
      "topic_hi": "भारतीय संस्कृति की जीवंतता व सहिष्णुता",
      "topic_en": "Vitality & Toleration of Indian Culture",
      "years": [
        "2022",
        "2024"
      ],
      "expected_marks": 5
    },
    {
      "topic_hi": "शीर्षक की सार्थकता: Little Girls Wiser Than Men",
      "topic_en": "Title Justification: Little Girls Wiser Than Men",
      "years": [
        "2021",
        "2022",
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
  'bseb-10-eng-ch7',
  2,
  'छात्र हुमायूँ कबीर द्वारा प्रतिपादित सभ्यता-संस्कृति अंतर व भारतीय एकता को समझ सकेंगे तथा लियो टॉल्स्टॉय की कहानी से क्षमाशीलता का महत्व स्पष्ट कर सकेंगे।',
  'Students will differentiate civilization from culture per Humayun Kabir and explain the moral of forgiveness in Leo Tolstoy Easter story.',
  $json$[
  {
    "period_no": 1,
    "duration_mins": 40,
    "phase_hi": "पीरियड 1: The Unity of Indian Culture — नदियों का उदाहरण व ऐतिहासिक चार्ट",
    "phase_en": "Period 1: The Unity of Indian Culture — River Analogy & Historical Chart",
    "teacher_action_hi": "गंगा व उसकी सहायक नदियों के उदाहरण से \"विविधता में एकता\" समझाएँ। बोर्ड पर Civilization बनाम Culture का दो-स्तंभ चार्ट बनाएँ और मोहनजोदड़ो, शक, हूण, सहिष्णुता के बिंदु स्पष्ट करें।",
    "teacher_action_en": "Use the Ganga tributaries analogy for unity in diversity. Draw a two-column Civilization vs Culture board table and trace pre-Aryan to modern synthesis.",
    "student_check_hi": "पूछें: \"क्या सभ्यता के बिना संस्कृति संभव है? हुमायूँ कबीर क्या कहते हैं?\"",
    "student_check_en": "Ask: \"Can culture exist without civilization according to Humayun Kabir?\""
  },
  {
    "period_no": 2,
    "duration_mins": 40,
    "phase_hi": "पीरियड 2: Little Girls Wiser Than Men — कहानी वाचन, संवाद व बोर्ड अभ्यास",
    "phase_en": "Period 2: Little Girls Wiser Than Men — Storytelling, Role-Play & Drill",
    "teacher_action_hi": "ईस्टर की सुबह का सजीव वर्णन करें। छात्रों से अकुलिया, मलाशा और दादी माँ के संवाद पढ़वाएँ। अंत में दोनों पाठों के 8 मैट्रिक PYQ हल कराएँ।",
    "teacher_action_en": "Narrate the Russian Easter morning vividly. Have students read Akoulya, Malasha, and Grandmother lines aloud, then solve 8 Matric PYQs.",
    "student_check_hi": "पूछें: \"बूढ़ी दादी माँ ने झगड़ते पुरुषों को शर्मिंदा करने के लिए किस ओर इशारा किया?\"",
    "student_check_en": "Ask: \"What did the old grandmother point at to shame the fighting men?\""
  }
]$json$::jsonb,
  $json$[
  {
    "heading_hi": "ब्लैकबोर्ड मैट्रिक बॉक्स — Panorama Prose III",
    "heading_en": "Blackboard Matric Box — Panorama Prose III",
    "points_hi": [
      "1. The Unity of Indian Culture -> Humayun Kabir (Baroda Univ.) | Culture = Efflorescence of civilization",
      "Pre-Aryan: Mohenjo-daro & Harappa | Surviving ancient cultures: India & China | Motto: Live and let live",
      "2. Little Girls Wiser Than Men -> Leo Tolstoy (Russia) | Festival: Easter",
      "Akoulya (बड़ी, पीली फ्रॉक) + Malasha (छोटी, नीली फ्रॉक) | Peacemaker: Old Grandmother"
    ],
    "points_en": [
      "1. The Unity of Indian Culture -> Humayun Kabir (Baroda Univ.) | Culture = Efflorescence of civilization",
      "Pre-Aryan: Mohenjo-daro & Harappa | Surviving ancient cultures: India & China | Motto: Live and let live",
      "2. Little Girls Wiser Than Men -> Leo Tolstoy (Russia) | Festival: Easter",
      "Akoulya (older) + Malasha (younger, blue frock) | Peacemaker: Old Grandmother"
    ]
  }
]$json$::jsonb,
  $json$[
  {
    "title_hi": "5-मिनट \"शांति-दूत दादी माँ\" कक्षा संवाद गतिविधि",
    "title_en": "5-Minute \"Peacemaker Grandmother\" Classroom Dialogue",
    "materials_hi": "केवल ब्लैकबोर्ड व 4 छात्र स्वयंसेवक (अकुलिया, मलाशा, 2 बड़े, दादी माँ)",
    "materials_en": "Zero-cost role-play with 4–5 student volunteers",
    "steps_hi": "दो छात्र छोटे विवाद का अभिनय करें और दादी माँ बना छात्र 2 सरल अंग्रेज़ी वाक्यों में शांति व क्षमा का संदेश दे। पूरी कक्षा सही वाक्य दोहराए।",
    "steps_en": "Volunteers act out the brief quarrel and the grandmother reconciliation line in simple English; the class repeats the moral."
  }
]$json$::jsonb,
  $json$[
  {
    "level": "FOUNDATION",
    "task_hi": "Civilization, Culture, Efflorescence, Toleration, Puddle और Channel के अर्थ व वाक्य लिखें।",
    "task_en": "Write meanings and one simple sentence each for Civilization, Culture, Efflorescence, Toleration, Puddle, and Channel."
  },
  {
    "level": "BOARD",
    "task_hi": "हुमायूँ कबीर के अनुसार सभ्यता और संस्कृति में क्या अंतर है? 3 वाक्यों में लिखें।",
    "task_en": "How does Humayun Kabir distinguish civilization from culture? Answer in 3 crisp sentences."
  },
  {
    "level": "CHALLENGE",
    "task_hi": "सिद्ध करें कि लियो टॉल्स्टॉय की कहानी का शीर्षक \"Little Girls Wiser Than Men\" पूर्णतः सार्थक है (5 अंक)।",
    "task_en": "Justify the title \"Little Girls Wiser Than Men\" in a 5-mark well-structured answer."
  }
]$json$::jsonb,
  $json$[
  {
    "misconception_hi": "छात्र लिख देते हैं कि आर्य ही भारत के सबसे प्राचीन निवासी थे।",
    "misconception_en": "Students state Aryans were the very first inhabitants of India.",
    "correction_hi": "स्पष्ट बताएँ: हुमायूँ कबीर कहते हैं कि **मोहनजोदड़ो व हड़प्पा** की खोज ने आर्यों से पूर्व की उन्नत सभ्यता सिद्ध कर दी।",
    "correction_en": "Clarify: Kabir cites **Mohenjo-daro and Harappa** as proof of advanced pre-Aryan civilization."
  },
  {
    "misconception_hi": "छात्र क्रिसमस (Christmas) को टॉल्स्टॉय की कहानी का पर्व लिख देते हैं।",
    "misconception_en": "Students write Christmas instead of Easter.",
    "correction_hi": "स्पष्ट याद कराएँ: यह कहानी **ईस्टर (Easter)** की सुबह पर आधारित है जब सर्दी की बर्फ़ पिघल रही थी।",
    "correction_en": "Reinforce: The festival is **Easter**, right as winter snow melts."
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
    '10000018-0007-4000-8000-000000000001', 'bseb-10-eng', 'bseb-10-eng-ch7', 'Authors & Themes', 'PRACTICE', 'FLASHCARD', 'FOUNDATION', 'BSEB 2023',
    '"The Unity of Indian Culture" और "Little Girls Wiser Than Men" के लेखक व विषय बताएँ।',
    'Name the authors and themes of "The Unity of Indian Culture" and "Little Girls Wiser Than Men".',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "FLASHCARD",
  "front_hi": "Panorama Prose III के दोनों पाठों के लेखक, देश और मुख्य विषय बताएँ।",
  "front_en": "Give the authors, nationalities, and themes of both chapters in Panorama Prose III.",
  "back_hi": "1. Humayun Kabir (भारत) — भारतीय संस्कृति की एकता व सहिष्णुता · 2. Leo Tolstoy (रूस) — ईस्टर के दिन अकुलिया-मलाशा की क्षमाशीलता।",
  "back_en": "1. Humayun Kabir (India) — unity & toleration of Indian culture · 2. Leo Tolstoy (Russia) — childlike forgiveness of Akoulya & Malasha at Easter.",
  "pronunciation_hi": "हुमायूँ कबीर · लियो टॉल्स्टॉय",
  "mnemonic_hi": "ट्रिक: Kabir = Culture (Unity) · Tolstoy = Two little girls (Easter)!",
  "mnemonic_en": "Hook: Kabir = Culture (Unity) · Tolstoy = Two little girls (Easter)!"
}$json$::jsonb,
    true
  ),
  (
    '10000018-0007-4000-8000-000000000002', 'bseb-10-eng', 'bseb-10-eng-ch7', 'Vocabulary Flashcard', 'PRACTICE', 'FLASHCARD', 'FOUNDATION', NULL,
    'Efflorescence और Toleration का उच्चारण व अर्थ बताएँ।',
    'Give the pronunciation and meaning of Efflorescence and Toleration.',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "FLASHCARD",
  "front_hi": "Efflorescence और Toleration का उच्चारण व हिंदी-अंग्रेज़ी अर्थ बताएँ।",
  "front_en": "Define \"Efflorescence\" and \"Toleration\" with pronunciation.",
  "back_hi": "Efflorescence (एफ़्लोरेसेंस) = प्रस्फुटन / फूल खिलना (संस्कृति सभ्यता का फूल है) · Toleration (टॉलरेशन) = सहिष्णुता।",
  "back_en": "Efflorescence = full flowering/blossoming · Toleration = respectful coexistence with differing views.",
  "pronunciation_hi": "एफ़्लोरेसेंस · टॉलरेशन",
  "mnemonic_hi": "Flower शब्द से याद रखें: Efflorescence = खिलता हुआ फूल (Culture)!",
  "mnemonic_en": "Spot \"flor\" (flower) inside Efflorescence -> Culture is the flower of civilization!"
}$json$::jsonb,
    true
  ),
  (
    '10000018-0007-4000-8000-000000000003', 'bseb-10-eng', 'bseb-10-eng-ch7', 'Prose III Match', 'PRACTICE', 'MATCH_PAIRS', 'FOUNDATION', 'BSEB 2024',
    'स्तंभ A को स्तंभ B के सही तथ्य से मिलाएँ:',
    'Match each item in Column A with its correct match in Column B:',
    NULL, NULL,
    'बड़ौदा विश्वविद्यालय, मोहनजोदड़ो, मलाशा और दादी माँ को सही प्रसंग से जोड़ें।', 'Link Baroda University, Mohenjo-daro, Malasha, and the old grandmother accurately.',
    'Baroda University = हुमायूँ कबीर का व्याख्यान; Mohenjo-daro = आर्य-पूर्व सभ्यता; Malasha = नीली फ्रॉक वाली छोटी लड़की; Old Grandmother = झगड़ा रोकने वाली शांति-दूत।', 'Baroda University = Kabir lecture; Mohenjo-daro = pre-Aryan civilization; Malasha = younger girl in blue frock; Old Grandmother = peacemaker.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "MATCH_PAIRS",
  "instruction_hi": "सही जोड़े मिलाएँ",
  "instruction_en": "Match each Prose III detail accurately",
  "pairs": [
    {
      "id": "e7-m1",
      "left_hi": "Baroda University",
      "left_en": "Baroda University",
      "right_hi": "जहाँ हुमायूँ कबीर ने व्याख्यान दिया",
      "right_en": "Where Humayun Kabir delivered his lecture"
    },
    {
      "id": "e7-m2",
      "left_hi": "Mohenjo-daro & Harappa",
      "left_en": "Mohenjo-daro & Harappa",
      "right_hi": "आर्यों से पूर्व की उन्नत भारतीय सभ्यता",
      "right_en": "Proof of advanced pre-Aryan Indian civilization"
    },
    {
      "id": "e7-m3",
      "left_hi": "Malasha (मलाशा)",
      "left_en": "Malasha",
      "right_hi": "छोटी लड़की जिसने गड्ढे में पैर पटका",
      "right_en": "Younger girl in blue frock who splashed mud"
    },
    {
      "id": "e7-m4",
      "left_hi": "Akoulya Old Grandmother",
      "left_en": "Akoulya Old Grandmother",
      "right_hi": "जिसने लड़ते पुरुषों को शांति व क्षमा की सीख दी",
      "right_en": "Elderly peacemaker who shamed the fighting men"
    }
  ]
}$json$::jsonb,
    true
  ),
  (
    '10000018-0007-4000-8000-000000000004', 'bseb-10-eng', 'bseb-10-eng-ch7', 'Sentence Builder 1', 'PRACTICE', 'SENTENCE_BUILDER', 'FOUNDATION', NULL,
    'सही अंग्रेज़ी वाक्य बनाएँ: "संस्कृति सभ्यता का प्रस्फुटन है।"',
    'Build Humayun Kabir classic definition: "Culture is the efflorescence of civilization"',
    NULL, NULL,
    'एकवचन "Culture" के साथ "is" और "the efflorescence of" क्रम याद रखें।', 'Singular "Culture" takes "is" followed by "the efflorescence of civilization".',
    'सही वाक्य: "Culture is the efflorescence of civilization"।', 'Correct sentence: "Culture is the efflorescence of civilization".',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SENTENCE_BUILDER",
  "prompt_hi": "संस्कृति सभ्यता का प्रस्फुटन है।",
  "prompt_en": "Assemble Humayun Kabir famous definition of culture",
  "grammar_formula": "Noun + is + the + Noun + of + Noun",
  "tokens": [
    "Culture",
    "is",
    "the",
    "efflorescence",
    "of",
    "civilization"
  ],
  "distractors": [
    "are",
    "from"
  ],
  "correct_sentence": "Culture is the efflorescence of civilization",
  "pronunciation_hi": "कल्चर इज़ द एफ़्लोरेसेंस ऑफ़ सिविलाइज़ेशन"
}$json$::jsonb,
    true
  ),
  (
    '10000018-0007-4000-8000-000000000005', 'bseb-10-eng', 'bseb-10-eng-ch7', 'Sentence Builder 2', 'PRACTICE', 'SENTENCE_BUILDER', 'BOARD', NULL,
    'सही वाक्य सजाएँ: "नन्ही लड़कियाँ बड़ों से अधिक बुद्धिमान होती हैं।"',
    'Build the sentence: "Little girls are wiser than grown men"',
    NULL, NULL,
    'बहुवचन "Little girls" के साथ "are" और तुलनात्मक विशेषण "wiser than" लगता है।', 'Plural "Little girls" takes "are" + comparative "wiser than".',
    'सही वाक्य: "Little girls are wiser than grown men"।', 'Correct sentence: "Little girls are wiser than grown men".',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SENTENCE_BUILDER",
  "prompt_hi": "नन्ही लड़कियाँ बड़ों से अधिक बुद्धिमान होती हैं।",
  "prompt_en": "Build the core moral of Leo Tolstoy story",
  "grammar_formula": "Adjective + Plural Noun + are + Comparative + than + Adjective + Plural Noun",
  "tokens": [
    "Little",
    "girls",
    "are",
    "wiser",
    "than",
    "grown",
    "men"
  ],
  "distractors": [
    "is",
    "wisest"
  ],
  "correct_sentence": "Little girls are wiser than grown men",
  "pronunciation_hi": "लिटिल गर्ल्स आर वाइज़र दैन ग्रोन मेन"
}$json$::jsonb,
    true
  ),
  (
    '10000018-0007-4000-8000-000000000006', 'bseb-10-eng', 'bseb-10-eng-ch7', 'BSEB Moral Lab', 'PRACTICE', 'SCENARIO_LAB', 'BOARD', 'BSEB 2024',
    '"Why did the village men feel ashamed at the end of Little Girls Wiser Than Men?" का सर्वश्रेष्ठ 2-अंकीय उत्तर चुनें:',
    'Choose the best 2-mark BSEB answer to "Why did the village men feel ashamed at the end of the story?":',
    NULL, NULL,
    'दादी माँ का इशारा + दोनों बच्चियों का झगड़ा भूलकर नाली में चिप तैराकर हँसना।', 'Include the grandmother pointing to the two girls happily playing after forgiving each other.',
    'दादी माँ के इशारे पर बड़ों ने देखा कि अकुलिया व मलाशा झगड़ा भूलकर हँसते हुए साथ खेल रही हैं; अपनी व्यर्थ लड़ाई पर बड़े लज्जित हो गए।', 'When the grandmother pointed to Akoulya and Malasha laughing together over their channel and wood chip, the men realized how foolish their quarrel was.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SCENARIO_LAB",
  "variant": "WRITING_TEMPLATE",
  "scene_title_hi": "बोर्ड उत्तर जाँच: बड़ों की शर्मिंदगी का कारण",
  "scene_title_en": "Board Answer Check: Why the Adults Felt Ashamed",
  "prompt_hi": "पूरे 2/2 अंक दिलाने वाला सटीक उत्तर चुनें:",
  "prompt_en": "Select the answer that strictly meets the BSEB 2-mark rubric:",
  "scene_diagram": null,
  "choices": [
    {
      "id": "c1",
      "icon": "FileText",
      "label_hi": "क्योंकि गाँव में अचानक तेज़ बर्फ़बारी शुरू हो गई थी।",
      "label_en": "Because a heavy snowstorm suddenly forced them indoors."
    },
    {
      "id": "c2",
      "icon": "PenTool",
      "label_hi": "क्योंकि अकुलिया की नई फ्रॉक बिल्कुल सूखी और साफ़ थी।",
      "label_en": "Because Akoulya frock had never gotten muddy at all."
    },
    {
      "id": "c3",
      "icon": "MessageSquare",
      "label_hi": "दादी माँ के दिखाने पर बड़ों ने देखा कि अकुलिया और मलाशा झगड़ा भूलकर नाली खोदते व लकड़ी की चिप तैराते हुए हँस रही हैं; अपनी मूर्खतापूर्ण लड़ाई पर बड़े शर्मिंदा हो गए।",
      "label_en": "When the old grandmother pointed to Akoulya and Malasha already reconciled and laughing over their little water channel and wood chip, the men felt deeply ashamed of their foolish quarrel."
    },
    {
      "id": "c4",
      "icon": "List",
      "label_hi": "क्योंकि गाँव के मुखिया ने उन पर भारी जुर्माना लगा दिया था।",
      "label_en": "Because the village headman fined every adult for shouting."
    }
  ],
  "correct_choice_id": "c3"
}$json$::jsonb,
    true
  ),
  (
    '10000018-0007-4000-8000-000000000007', 'bseb-10-eng', 'bseb-10-eng-ch7', 'Kabir Author MCQ', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB 2023',
    '"The Unity of Indian Culture" के लेखक कौन हैं?',
    'Who is the author of "The Unity of Indian Culture"?',
    $json$[{"key":"A","text_hi":"हुमायूँ कबीर (Humayun Kabir)","text_en":"Humayun Kabir"},{"key":"B","text_hi":"सत्यजीत राय","text_en":"Satyajit Ray"},{"key":"C","text_hi":"लियो टॉल्स्टॉय","text_en":"Leo Tolstoy"},{"key":"D","text_hi":"महादेवी वर्मा","text_en":"Mahadevi Varma"}]$json$::jsonb, 'A',
    'वे प्रसिद्ध भारतीय विद्वान और पूर्व शिक्षा मंत्री थे।', 'He was an eminent Indian scholar and former Education Minister.',
    '"The Unity of Indian Culture" हुमायूँ कबीर के बड़ौदा विश्वविद्यालय व्याख्यान का रूपांतरण है।', 'Humayun Kabir authored "The Unity of Indian Culture" from his Baroda University lecture.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000018-0007-4000-8000-000000000008', 'bseb-10-eng', 'bseb-10-eng-ch7', 'Tolstoy Author MCQ', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB 2024',
    '"Little Girls Wiser Than Men" किस महान रूसी लेखक की कहानी है?',
    '"Little Girls Wiser Than Men" was written by which great Russian writer?',
    $json$[{"key":"A","text_hi":"एंटन चेखव","text_en":"Anton Chekhov"},{"key":"B","text_hi":"लियो टॉल्स्टॉय (Leo Tolstoy)","text_en":"Leo Tolstoy"},{"key":"C","text_hi":"मैक्सिम गोर्की","text_en":"Maxim Gorky"},{"key":"D","text_hi":"आर.सी. हचिंसन","text_en":"R.C. Hutchinson"}]$json$::jsonb, 'B',
    'वे War and Peace के विश्व-प्रसिद्ध लेखक थे।', 'The celebrated Russian author of War and Peace.',
    '"Little Girls Wiser Than Men" महान रूसी लेखक लियो टॉल्स्टॉय की कहानी है।', 'Leo Tolstoy wrote "Little Girls Wiser Than Men".',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000018-0007-4000-8000-000000000009', 'bseb-10-eng', 'bseb-10-eng-ch7', 'Easter Festival MCQ', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB 2022',
    '"Little Girls Wiser Than Men" की घटना किस त्योहार के दिन घटती है?',
    'The events of "Little Girls Wiser Than Men" take place on which festival?',
    $json$[{"key":"A","text_hi":"क्रिसमस (Christmas)","text_en":"Christmas"},{"key":"B","text_hi":"नववर्ष (New Year)","text_en":"New Year"},{"key":"C","text_hi":"ईस्टर (Easter)","text_en":"Easter"},{"key":"D","text_hi":"होली (Holi)","text_en":"Holi"}]$json$::jsonb, 'C',
    'कहानी की पहली ही पंक्ति है — "It was an early ____."', 'Recall the opening sentence: "It was an early ____."',
    'यह कहानी ईस्टर (Easter) पर्व की सुबह पर आधारित है।', 'The story opens on an early Easter morning.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000018-0007-4000-8000-000000000010', 'bseb-10-eng', 'bseb-10-eng-ch7', 'Culture Definition MCQ', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2024',
    'हुमायूँ कबीर के अनुसार संस्कृति (Culture) हमेशा सभ्यता (Civilization) का क्या होती है?',
    'According to Humayun Kabir, culture is always an __________ of civilization.',
    $json$[{"key":"A","text_hi":"विरोधी (Opposition)","text_en":"Opposition"},{"key":"B","text_hi":"प्रतिलिपि (Imitation)","text_en":"Imitation"},{"key":"C","text_hi":"अवरोध (Obstacle)","text_en":"Obstacle"},{"key":"D","text_hi":"प्रस्फुटन / फूल (Efflorescence)","text_en":"Efflorescence"}]$json$::jsonb, 'D',
    'इसका अर्थ होता है सभ्यता का पूर्ण खिलना या उत्कर्ष।', 'Look for the literary word meaning full flowering or blossoming.',
    'हुमायूँ कबीर लिखते हैं: "Culture is the efflorescence of civilization"।', 'Humayun Kabir explicitly defines culture as the efflorescence of civilization.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000018-0007-4000-8000-000000000011', 'bseb-10-eng', 'bseb-10-eng-ch7', 'Pre-Aryan Sites MCQ', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2023',
    'आर्यों के आने से पहले भारत में उन्नत सभ्यता के प्रमाण किन दो प्राचीन स्थलों की खुदाई से मिले?',
    'Excavations at which two ancient sites proved an advanced civilization existed in India before the Aryans?',
    $json$[{"key":"A","text_hi":"मोहनजोदड़ो और हड़प्पा (Mohenjo-daro & Harappa)","text_en":"Mohenjo-daro and Harappa"},{"key":"B","text_hi":"एथेंस और रोम","text_en":"Athens and Rome"},{"key":"C","text_hi":"डबलिन और लंदन","text_en":"Dublin and London"},{"key":"D","text_hi":"ओस्लो और मॉस्को","text_en":"Oslo and Moscow"}]$json$::jsonb, 'A',
    'सिंधु घाटी सभ्यता के दो विश्व-प्रसिद्ध नगर।', 'The two iconic Indus Valley civilization cities.',
    'मोहनजोदड़ो और हड़प्पा की खुदाई ने सिद्ध किया कि आर्यों से पूर्व भी भारत में समृद्ध सभ्यता थी।', 'Mohenjo-daro and Harappa proved India had an advanced pre-Aryan civilization.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000018-0007-4000-8000-000000000012', 'bseb-10-eng', 'bseb-10-eng-ch7', 'Malasha Splash MCQ', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2023',
    'गड्ढे में पैर पटककर किसने अकुलिया की नई फ्रॉक पर कीचड़ के छींटे उछाल दिए?',
    'Who plumped her foot into the puddle and splashed muddy water onto Akoulya new frock?',
    $json$[{"key":"A","text_hi":"अकुलिया की माँ","text_en":"Akoulya mother"},{"key":"B","text_hi":"मलाशा (Malasha)","text_en":"Malasha"},{"key":"C","text_hi":"बूढ़ी दादी माँ","text_en":"The old grandmother"},{"key":"D","text_hi":"एक पड़ोसी लड़का","text_en":"A neighbour boy"}]$json$::jsonb, 'B',
    'नीली फ्रॉक पहने छोटी लड़की का नाम याद करें।', 'Name the younger girl dressed in a blue frock.',
    'छोटी लड़की मलाशा (Malasha) के पैर पटकने से अकुलिया की फ्रॉक पर कीचड़ उछल पड़ा।', 'Younger girl Malasha plumped her foot down, splashing mud onto Akoulya frock.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000018-0007-4000-8000-000000000013', 'bseb-10-eng', 'bseb-10-eng-ch7', 'Peacemaker MCQ', 'PRACTICE', 'MCQ', 'TOPPER', 'BSEB 2024',
    'ईस्टर के दिन झगड़ते हुए गाँव वालों को शांत करने का प्रयास किसने किया?',
    'Who stepped among the quarrelling villagers on Easter morning to calm them down?',
    $json$[{"key":"A","text_hi":"गाँव का सिपाही","text_en":"The village policeman"},{"key":"B","text_hi":"मलाशा के पिता","text_en":"Malasha father"},{"key":"C","text_hi":"अकुलिया की बूढ़ी दादी माँ (Akoulya old grandmother)","text_en":"Akoulya old grandmother"},{"key":"D","text_hi":"गाँव का शिक्षक","text_en":"The village teacher"}]$json$::jsonb, 'C',
    'एक वृद्ध महिला ने ईस्टर की पवित्रता याद दिलाई और अंत में खेलती बच्चियों की ओर इशारा किया।', 'An elderly family member appealed for peace on Easter and later pointed to the playing girls.',
    'अकुलिया की बूढ़ी दादी माँ (Akoulya old grandmother) ने लड़ते लोगों को शांत करने और शर्मिंदा करने की भूमिका निभाई।', 'Akoulya old grandmother tried to stop the fight and eventually shamed the men by pointing to the girls.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000018-0007-4000-8000-000000000014', 'bseb-10-eng', 'bseb-10-eng-ch7', 'Surviving Cultures MCQ', 'PRACTICE', 'MCQ', 'TOPPER', 'BSEB 2024',
    'हुमायूँ कबीर के अनुसार प्राचीन सभ्यताओं में भारत के साथ किस एक अन्य देश की संस्कृति आज तक जीवित रही है?',
    'According to Humayun Kabir, along with India, which other ancient civilization has remained continuously alive?',
    $json$[{"key":"A","text_hi":"प्राचीन ग्रीस (Greece)","text_en":"Ancient Greece"},{"key":"B","text_hi":"प्राचीन रोम (Rome)","text_en":"Ancient Rome"},{"key":"C","text_hi":"बेबीलोन (Babylon)","text_en":"Babylon"},{"key":"D","text_hi":"चीन (China)","text_en":"China"}]$json$::jsonb, 'D',
    'एशिया का एक अन्य प्राचीन पड़ोसी देश।', 'India ancient Asian neighbour mentioned in the essay.',
    'कबीर कहते हैं कि प्राचीन सभ्यताओं में केवल भारत और चीन (India and China) की संस्कृतियाँ निरंतर जीवित रहीं।', 'Kabir observes that with the exception of India and China, other ancient civilizations perished.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000018-0007-4000-8000-000000000015', 'bseb-10-eng', 'bseb-10-eng-ch7', 'Exam Pool: Lecture Venue', 'EXAM_ONLY', 'MCQ', 'BOARD', 'BSEB 2023',
    'हुमायूँ कबीर ने "The Unity of Indian Culture" व्याख्यान किस विश्वविद्यालय में दिया था?',
    'At which university did Humayun Kabir deliver the lecture "The Unity of Indian Culture"?',
    $json$[{"key":"A","text_hi":"बड़ौदा विश्वविद्यालय (Baroda University)","text_en":"Baroda University"},{"key":"B","text_hi":"ऑक्सफोर्ड विश्वविद्यालय","text_en":"Oxford University"},{"key":"C","text_hi":"पटना विश्वविद्यालय","text_en":"Patna University"},{"key":"D","text_hi":"दिल्ली विश्वविद्यालय","text_en":"Delhi University"}]$json$::jsonb, 'A',
    'गुजरात का एक प्रसिद्ध विश्वविद्यालय जिसका उल्लेख पाठ के आरंभ में है।', 'Recall the Gujarat university mentioned in the author note.',
    'यह निबंध बड़ौदा विश्वविद्यालय (Baroda University) में हुमायूँ कबीर के व्याख्यान का रूपांतरण है।', 'The essay is adapted from Humayun Kabir lecture at Baroda University.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000018-0007-4000-8000-000000000016', 'bseb-10-eng', 'bseb-10-eng-ch7', 'Exam Pool: Malasha Frock', 'EXAM_ONLY', 'MCQ', 'BOARD', 'BSEB 2022',
    'टॉल्स्टॉय की कहानी में छोटी लड़की मलाशा किस रंग की फ्रॉक पहने थी?',
    'In Tolstoy story, what colour frock was little Malasha wearing?',
    $json$[{"key":"A","text_hi":"काली (Black)","text_en":"Black"},{"key":"B","text_hi":"नीली (Blue)","text_en":"Blue"},{"key":"C","text_hi":"हरी (Green)","text_en":"Green"},{"key":"D","text_hi":"सफ़ेद (White)","text_en":"White"}]$json$::jsonb, 'B',
    'आकाश के रंग जैसी फ्रॉक!', 'The colour of a clear spring sky.',
    'कहानी के अनुसार छोटी मलाशा नीली फ्रॉक (blue frock) पहने थी और बड़ी अकुलिया पीली फ्रॉक पहने थी।', 'Malasha wore a blue holiday frock while older Akoulya wore a yellow one.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000018-0007-4000-8000-000000000017', 'bseb-10-eng', 'bseb-10-eng-ch7', 'Exam Pool: Floating Toy', 'EXAM_ONLY', 'MCQ', 'TOPPER', 'BSEB 2024',
    'नाली खोदने के बाद अकुलिया और मलाशा बहते पानी में क्या तैराकर हँस रही थीं?',
    'After digging a channel from the puddle, what did Akoulya and Malasha float down the stream laughing?',
    $json$[{"key":"A","text_hi":"कागज़ की नाव","text_en":"A paper boat"},{"key":"B","text_hi":"एक सिक्का","text_en":"A silver coin"},{"key":"C","text_hi":"लकड़ी की एक चिप (A chip of wood)","text_en":"A chip of wood"},{"key":"D","text_hi":"एक रबर की गेंद","text_en":"A rubber ball"}]$json$::jsonb, 'C',
    'मलाशा के हाथ में लकड़ी का छोटा टुकड़ा था।', 'Recall the tiny wooden piece carried along by the stream.',
    'दोनों लड़कियाँ नाली के बहते पानी में लकड़ी की एक चिप (a chip of wood) तैराकर खिलखिला रही थीं।', 'They laughed happily watching a chip of wood float down their channel into the street.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000018-0007-4000-8000-000000000018', 'bseb-10-eng', 'bseb-10-eng-ch7', 'Exam Pool: Indian Motto', 'EXAM_ONLY', 'MCQ', 'TOPPER', 'BSEB 2024',
    'हुमायूँ कबीर के अनुसार भारतीय संस्कृति की सहिष्णुता किस मूल सिद्धांत में व्यक्त होती है?',
    'According to Humayun Kabir, the spirit of toleration in Indian culture is best expressed by:',
    $json$[{"key":"A","text_hi":"केवल शक्ति की जीत","text_en":"Might is right"},{"key":"B","text_hi":"अकेले चलो और सबसे दूर रहो","text_en":"Isolate from all others"},{"key":"C","text_hi":"अतीत को भूल जाओ","text_en":"Forget all history"},{"key":"D","text_hi":"जियो और जीने दो (Live and let live)","text_en":"Live and let live"}]$json$::jsonb, 'D',
    'शांतिपूर्ण सह-अस्तित्व का चार शब्दों वाला प्रसिद्ध सूत्र।', 'A famous four-word principle of peaceful coexistence.',
    'भारतीय संस्कृति में विभिन्न परंपराओं के सह-अस्तित्व को कबीर "Live and let live" (जियो और जीने दो) कहते हैं।', 'Kabir celebrates the tolerant Indian outlook summed up as "Live and let live".',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000018-0007-4000-8000-000000000019', 'bseb-10-eng', 'bseb-10-eng-ch7', 'Civilization vs Culture 2M', 'PRACTICE', 'SHORT_2M', 'BOARD', 'BSEB 2023',
    'हुमायूँ कबीर के अनुसार सभ्यता (Civilization) और संस्कृति (Culture) में क्या अंतर है?',
    'How does Humayun Kabir distinguish between civilization and culture?',
    NULL, NULL,
    'सभ्यता = समाज का संगठन; संस्कृति = सभ्यता का प्रस्फुटन (efflorescence)।', 'Define civilization as social organization and culture as the efflorescence of civilization.',
    NULL, NULL,
    'हुमायूँ कबीर के अनुसार **सभ्यता (Civilization)** समाज का वह संगठन है जो संस्कृति के विकास की परिस्थितियाँ निर्मित करता है, जबकि **संस्कृति (Culture)** सभ्यता का **प्रस्फुटन या फूल (efflorescence)** है। सभ्यता के बिना संस्कृति नहीं हो सकती, पर सभ्यता बिना उच्च संस्कृति के हो सकती है।', 'According to Humayun Kabir, **civilization** is the organization of society that creates the conditions for culture, whereas **culture** is the **efflorescence (flowering) of civilization**. There can be no culture without civilization, though a civilization may exist without refined culture.',
    $json$[{"cue_hi":"Civilization = organization of society","cue_en":"Civilization = organization of society"},{"cue_hi":"Culture = efflorescence of civilization","cue_en":"Culture = efflorescence of civilization"}]$json$::jsonb,
    $json$[{"step_no":1,"marks":1,"criterion_hi":"सभ्यता को समाज के संगठन के रूप में स्पष्ट करना","criterion_en":"Defines civilization as social organization creating conditions"},{"step_no":2,"marks":1,"criterion_hi":"संस्कृति को सभ्यता का प्रस्फुटन (efflorescence) बताना","criterion_en":"Defines culture as the efflorescence of civilization"}]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000018-0007-4000-8000-000000000020', 'bseb-10-eng', 'bseb-10-eng-ch7', 'Title Justification 5M', 'PRACTICE', 'LONG_5M', 'TOPPER', 'BSEB 2024',
    'सिद्ध करें कि लियो टॉल्स्टॉय की कहानी का शीर्षक "Little Girls Wiser Than Men" पूर्णतः उपयुक्त और सार्थक है।',
    'Justify the appropriateness of the title "Little Girls Wiser Than Men" in Leo Tolstoy story.',
    NULL, NULL,
    'ईस्टर की सुबह, अकुलिया-मलाशा का कीचड़ प्रसंग, बड़ों का झगड़ा, लड़कियों की क्षमा और दादी माँ का निष्कर्ष लिखें।', 'Trace the Easter morning splash, adult brawl, girls swift reconciliation, and grandmother rebuke.',
    NULL, NULL,
    'महान रूसी लेखक **लियो टॉल्स्टॉय** की कहानी **"Little Girls Wiser Than Men"** का शीर्षक पूर्णतः सार्थक और मार्मिक है।

ईस्टर पर्व की सुबह दो नन्ही लड़कियाँ — **अकुलिया** और **मलाशा** — नए कपड़ों में गली के कीचड़ भरे गड्ढे के पास मिलती हैं। मलाशा के पैर पटकने से अकुलिया की नई फ्रॉक पर कीचड़ के छींटे पड़ जाते हैं। यह एक छोटी-सी अनजानी भूल थी, पर अकुलिया की माँ ने मलाशा को थप्पड़ मार दिया। देखते ही देखते दोनों माताएँ, पिता और पूरा गाँव गाली-गलौज व मारपीट पर उतर आया। अकुलिया की **बूढ़ी दादी माँ** उन्हें ईस्टर के दिन शांत करने की कोशिश करती रहीं, पर अहंकारी बड़ों ने एक न सुनी।

उधर, दोनों बच्चियों ने अपना क्रोध तुरंत भुला दिया। अकुलिया ने पत्थर से नाली खोदी, मलाशा ने मदद की और दोनों लकड़ी की चिप तैराते हुए खिलखिलाने लगीं। जब दादी माँ ने बड़ों को उनका यह प्रेम दिखाया, तो वे लज्जित होकर लौट गए। स्पष्ट है कि **क्षमा, प्रेम और विवेक में वे नन्ही लड़कियाँ झगड़ालू बड़ों से कहीं अधिक बुद्धिमान थीं।**', 'The title of **Leo Tolstoy** classic story **"Little Girls Wiser Than Men"** is completely apt and deeply meaningful.

On an early **Easter** morning, two young girls—**Akoulya** and **Malasha**—meet beside a muddy puddle in their new frocks. When Malasha accidentally splashes mud onto Akoulya frock, Akoulya mother angrily slaps Malasha. Soon both mothers, fathers, and village men erupt into a fierce, foolish street quarrel, ignoring even Akoulya **old grandmother** who begs for peace on Easter.

Meanwhile, the two girls forget their anger within minutes. Akoulya digs a channel with a pebble, Malasha joins in, and both run laughing beside a floating **chip of wood**. When the grandmother points to them, the quarrelling men feel thoroughly ashamed and go home. By choosing swift forgiveness and joy over pride and hatred, the little girls prove truly **wiser than grown men**.',
    $json$[{"cue_hi":"Leo Tolstoy · Early Easter morning","cue_en":"Leo Tolstoy · Early Easter morning"},{"cue_hi":"Malasha muddy splash -> adult street brawl","cue_en":"Malasha muddy splash -> adult street brawl"},{"cue_hi":"Girls forgive, dig channel, float wood chip","cue_en":"Girls forgive, dig channel, float wood chip"},{"cue_hi":"Old grandmother shames men -> title justified","cue_en":"Old grandmother shames men -> title justified"}]$json$::jsonb,
    $json$[{"step_no":1,"marks":1,"criterion_hi":"लेखक (Leo Tolstoy), ईस्टर प्रसंग व अकुलिया-मलाशा का परिचय","criterion_en":"Introduces Leo Tolstoy, Easter setting, and Akoulya & Malasha"},{"step_no":2,"marks":1.5,"criterion_hi":"कीचड़ के छींटों से बड़ों के मूर्खतापूर्ण झगड़े का विस्तार","criterion_en":"Describes how the splash escalates into an adult brawl"},{"step_no":3,"marks":1.5,"criterion_hi":"बच्चियों की त्वरित क्षमा, नाली खुदाई व लकड़ी की चिप का खेल","criterion_en":"Explains the girls forgiveness, channel digging, and joyful play"},{"step_no":4,"marks":1,"criterion_hi":"दादी माँ की सीख द्वारा शीर्षक की पूर्ण सार्थकता सिद्ध करना","criterion_en":"Justifies title through grandmother rebuke and moral lesson"}]$json$::jsonb,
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

-- =============================================================================
-- CHAPTER 8: bseb-10-eng-ch8 — Panorama Poetry II: Ode on Solitude, Polythene Bag & Thinner Than a Crescent
-- =============================================================================

INSERT INTO public.chapter_notes (
  chapter_id, mindmap_json, sections_json, board_capsule_json, quality_checks_json, status, version
) VALUES (
  'bseb-10-eng-ch8',
  $json${
  "title_hi": "30-सेकंड माइंडमैप: पैनोरमा काव्य II (Pope · Panda · Vidyapati)",
  "title_en": "30-Second Mindmap: Panorama Poetry II (Pope · Panda · Vidyapati)",
  "read_time_seconds": 30,
  "central_node": {
    "id": "eng8-root",
    "label_hi": "Panorama Poetry II",
    "label_en": "Panorama Poetry II (3 Poems)",
    "subtitle_hi": "Alexander Pope · Durga Prasad Panda · Vidyapati",
    "subtitle_en": "Ode on Solitude · Polythene Bag · Thinner Than a Crescent"
  },
  "branches": [
    {
      "id": "eng8-b1",
      "label_hi": "1. Ode on Solitude (Alexander Pope)",
      "label_en": "1. Ode on Solitude (Alexander Pope)",
      "color": "#1E3A8A",
      "children": [
        {
          "id": "eng8-b1-1",
          "label_hi": "सुखी मनुष्य: कुछ पैतृक एकड़ भूमि में संतुष्ट",
          "label_en": "Happy man: content with a few paternal acres"
        },
        {
          "id": "eng8-b1-2",
          "label_hi": "मवेशी (दूध), खेत (रोटी), भेड़ें (ऊन), पेड़ (छाँव व ईंधन)",
          "label_en": "Herds (milk), fields (bread), flocks (attire), trees (shade/fire)"
        },
        {
          "id": "eng8-b1-3",
          "label_hi": "इच्छा: अनदेखा-अनजाना जीना व बिना कब्र-पत्थर विदा होना",
          "label_en": "Wish: live unseen, unknown; die unlamented without a stone"
        }
      ]
    },
    {
      "id": "eng8-b2",
      "label_hi": "2. Polythene Bag (Durga Prasad Panda)",
      "label_en": "2. Polythene Bag (Durga Prasad Panda)",
      "color": "#059669",
      "children": [
        {
          "id": "eng8-b2-1",
          "label_hi": "प्रतीक: पॉलिथीन बैग = मन की चोट (Hurt)",
          "label_en": "Metaphor: Polythene bag = emotional hurt"
        },
        {
          "id": "eng8-b2-2",
          "label_hi": "छूने पर चरचराहट (squeaky), जलने पर तीखी गंध (pungent)",
          "label_en": "Squeaky noise when touched; pungent smell when burnt"
        },
        {
          "id": "eng8-b2-3",
          "label_hi": "धरती में नहीं घुलता; रोग के कीटाणु बढ़ते रहते हैं",
          "label_en": "Never dissolves in earth crust; germs of disease keep growing"
        }
      ]
    },
    {
      "id": "eng8-b3",
      "label_hi": "3. Thinner Than a Crescent (Vidyapati)",
      "label_en": "3. Thinner Than a Crescent (Vidyapati)",
      "color": "#D97706",
      "children": [
        {
          "id": "eng8-b3-1",
          "label_hi": "कवि: विद्यापति (मैथिल कोकिल, बिहार का गौरव)",
          "label_en": "Poet: Vidyapati (Maithil Kokil, Pride of Mithila, Bihar)"
        },
        {
          "id": "eng8-b3-2",
          "label_hi": "पात्र: राधा का कृष्ण (माधव) से विरह-दुख — सखी का संदेश",
          "label_en": "Theme: Radha separation from Madhava (Krishna) told by friend"
        },
        {
          "id": "eng8-b3-3",
          "label_hi": "आँसुओं की नदी; शरीर आकाश के अर्धचंद्र से भी पतला",
          "label_en": "Tears carve a river; Radha grows thinner than a crescent"
        }
      ]
    },
    {
      "id": "eng8-b4",
      "label_hi": "4. बोर्ड मैट्रिक प्रमुख बिंदु",
      "label_en": "4. Board High-Yield Takeaways",
      "color": "#7C3AED",
      "children": [
        {
          "id": "eng8-b4-1",
          "label_hi": "पर्यावरण + संतोष + भक्ति-विरह के तीन अनूठे रंग",
          "label_en": "Three rich poetic moods: Contentment, Ecology, Devotion"
        },
        {
          "id": "eng8-b4-2",
          "label_hi": "पक्के MCQ: Paternal acres, Pungent smell, Lord Krishna/Madhava",
          "label_en": "Top MCQs: Paternal acres, Pungent smell, Madhava/Radha"
        }
      ]
    }
  ]
}$json$::jsonb,
  $json$[
  {
    "id": "eng8-sec1-pope",
    "order": 1,
    "heading_hi": "1. Ode on Solitude — अलेक्जेंडर पोप का संतोष-दर्शन",
    "heading_en": "1. Ode on Solitude — Alexander Pope Ideal of Happy Contentment",
    "analogy_hi": "बिहार के किसी शांत गाँव का आत्मनिर्भर किसान सोचिए — जिसके पास अपने खेत, गाय-भैंस और आम के बाग हों, जो किसी की चापलूसी न करे और चैन की नींद सोए! अलेक्जेंडर पोप ने मात्र 12 वर्ष की उम्र में ऐसे ही सुखी मनुष्य का अमर गीत लिखा।",
    "analogy_en": "Picture a self-reliant village farmer whose own cows, fields, and trees provide every daily need—Alexander Pope captured this timeless ideal of peaceful contentment when barely twelve years old.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "Ode on Solitude — आत्मनिर्भर सुखी मनुष्य को प्रकृति क्या देती है?",
      "title_en": "Ode on Solitude — Nature Gifts to the Happy Self-Reliant Man",
      "caption_hi": "अलेक्जेंडर पोप की कविता के अनुसार चारों प्राकृतिक वरदान (हर साल MCQ में आते हैं!)",
      "caption_en": "Four natural gifts listed in Stanza 2 of Alexander Pope Ode on Solitude",
      "headers_hi": [
        "प्राकृतिक स्रोत (Source)",
        "सुखी मनुष्य को क्या मिलता है?",
        "अंग्रेज़ी पंक्ति का मुख्य शब्द"
      ],
      "headers_en": [
        "Natural Source",
        "What It Provides",
        "Exact Poem Keyword"
      ],
      "rows": [
        {
          "cells_hi": [
            "मवेशी (Herds)",
            "शुद्ध दूध",
            "milk"
          ],
          "cells_en": [
            "Herds",
            "Fresh milk",
            "milk"
          ]
        },
        {
          "cells_hi": [
            "खेत (Fields)",
            "अनाज और रोटी",
            "bread"
          ],
          "cells_en": [
            "Fields",
            "Daily bread",
            "bread"
          ]
        },
        {
          "cells_hi": [
            "भेड़ों के झुंड (Flocks)",
            "ऊन के वस्त्र (पोशाक)",
            "attire"
          ],
          "cells_en": [
            "Flocks",
            "Woollen clothing",
            "attire"
          ]
        },
        {
          "cells_hi": [
            "पेड़ (Trees)",
            "गर्मी में छाँव और सर्दी में आग (ईंधन)",
            "in summer shade, in winter fire"
          ],
          "cells_en": [
            "Trees",
            "Shade in summer and fire in winter",
            "shade / fire"
          ]
        }
      ]
    },
    "concept_md_hi": "### Ode on Solitude के मुख्य बिंदु (Alexander Pope, 1688–1744)\n- **सुखी मनुष्य की पहचान:** वह जिसकी इच्छाएँ और चिंताएँ केवल कुछ **पैतृक एकड़ भूमि (a few paternal acres)** तक सीमित हों और जो अपनी ही भूमि की शुद्ध हवा में साँस ले।\n- **समय का सहज प्रवाह:** उसके घंटे, दिन और वर्ष बिना तनाव के कोमलता से बीतते हैं — क्योंकि उसके पास **शरीर का स्वास्थ्य (health of body)**, **मन की शांति (peace of mind)**, रात में गहरी नींद, **अध्ययन व विश्राम (study and ease)** और शांत ध्यान (**meditation**) है।\n- **अंतिम कामना (Stanza 5):** कवि प्रसिद्धि या दिखावा नहीं चाहते — वे कहते हैं: *\"Thus let me live, unseen, unknown; Thus unlamented let me die; Steal from the world, and not a stone / Tell where I lie.\"* (न कोई शोक मनाए, न मेरी कब्र पर कोई पत्थर लगे!)।",
    "concept_md_en": "### Core Highlights of Ode on Solitude (Alexander Pope, 1688–1744)\n- **The Happy Man:** Content to breathe his native air within a few **paternal acres**, relying on herds (milk), fields (bread), flocks (attire), and trees (summer shade and winter fire).\n- **Unruffled Life:** His hours, days, and years slide softly away blessed with **health of body**, **peace of mind**, sound sleep by night, **study and ease**, sweet recreation, and quiet **meditation**.\n- **Humble Final Wish:** He asks to live **unseen and unknown**, die **unlamented**, and depart quietly without even a gravestone marking where he lies.",
    "exam_tip_hi": "पक्के MCQ: `Flocks` क्या देते हैं? -> **Attire (वस्त्र)** · `Trees` क्या देते हैं? -> **Shade in summer, fire in winter** · `Steal from the world` = चुपचाप संसार से विदा होना!",
    "exam_tip_en": "Guaranteed MCQs: **Flocks -> attire** · **Trees -> shade in summer, fire in winter** · Final wish = **live unseen, unknown; die unlamented**!",
    "glossary_terms": [
      {
        "term_hi": "Solitude (सॉलिट्यूड)",
        "term_en": "Solitude",
        "pronunciation_hi": "सॉलिट्यूड",
        "definition_hi": "शांत, सुखद एकांतवास।",
        "definition_en": "Peaceful state of being happily alone."
      },
      {
        "term_hi": "Attire (अटायर)",
        "term_en": "Attire",
        "pronunciation_hi": "अटायर",
        "definition_hi": "वस्त्र या पहनावा (भेड़ों के ऊन से प्राप्त)।",
        "definition_en": "Clothing or dress (supplied by flocks of sheep)."
      }
    ],
    "quick_check": {
      "q_hi": "अलेक्जेंडर पोप की कविता में सुखी मनुष्य को भेड़ों के झुंड (flocks) और पेड़ (trees) क्रमशः क्या देते हैं?",
      "q_en": "In Pope Ode on Solitude, what do flocks and trees provide the happy man?",
      "answer_hi": "भेड़ें **वस्त्र (attire)** देती हैं और पेड़ **गर्मी में छाँव व सर्दी में ईंधन (fire)** देते हैं।",
      "answer_en": "Flocks yield **attire** (clothing), and trees yield **shade in summer and fire in winter**."
    }
  },
  {
    "id": "eng8-sec2-polythene",
    "order": 2,
    "heading_hi": "2. Polythene Bag — दुर्गा प्रसाद पांडा की पर्यावरण-संवेदना कविता",
    "heading_en": "2. Polythene Bag — Durga Prasad Panda Eco-Emotional Poem",
    "analogy_hi": "सड़क किनारे फेंकी प्लास्टिक की थैली सालों मिट्टी में पड़ी रहती है, कभी गलती नहीं! कवि दुर्गा प्रसाद पांडा ठीक यही तुलना मन की पुरानी चोट (Hurt) से करते हैं — जो दिल के भीतर पड़ी रहती है और ज़रा-सी बात पर फिर दुख देने लगती है।",
    "analogy_en": "A discarded plastic bag never rots in soil—Durga Prasad Panda brilliantly compares this indestructible pollutant to emotional \"hurt\" buried inside the human heart.",
    "visual_diagram": {
      "type": "FLOWCHART",
      "title_hi": "Polythene Bag = मन की चोट (Hurt) — चार समानांतर गुण",
      "title_en": "Polythene Bag = Emotional Hurt — Four Parallel Traits",
      "direction": "TB",
      "steps": [
        {
          "id": "pb-1",
          "label_hi": "1. कभी नहीं घुलता (Never Dissolves)",
          "label_en": "1. Never Dissolves in Earth Crust",
          "detail_hi": "पॉलिथीन मिट्टी में नहीं सड़ती — ठीक वैसे ही मन की गहरी चोट (hurt) आसानी से नहीं मिटती।",
          "detail_en": "Just as polythene never dissolves in soil, deep emotional hurt lingers.",
          "accent": "indigo"
        },
        {
          "id": "pb-2",
          "label_hi": "2. छूने पर चरचराहट (Squeaky Noise)",
          "label_en": "2. Squeaky Noise When Touched",
          "detail_hi": "थैली छूने पर कर्कश आवाज़ करती है; पुराने घाव छूने पर मन कराह उठता है।",
          "detail_en": "Touching polythene makes a squeaky noise, just as touching old wounds causes pain.",
          "accent": "amber"
        },
        {
          "id": "pb-3",
          "label_hi": "3. जलाने पर तीखी गंध (Pungent Smell)",
          "label_en": "3. Exudes Pungent Smell When Burnt",
          "detail_hi": "जलाने पर ज़हरीली तीखी दुर्गंध फैलती है; छोड़ देने पर पर्यावरण प्रदूषित होता है।",
          "detail_en": "Burning it releases a pungent smell; leaving it behind pollutes the environment.",
          "accent": "slate"
        },
        {
          "id": "pb-4",
          "label_hi": "4. दुख के कूड़ेदान में छिपे कीटाणु",
          "label_en": "4. Germs Growing in Grief Garbage Bin",
          "detail_hi": "प्रेम की हल्की गर्माहट से थोड़ा पिघलता है, पर दुख के भीतर छिपे रोग के कीटाणु बढ़ते रहते हैं।",
          "detail_en": "Melts slightly with a touch of warmth, yet germs of disease keep growing deep inside.",
          "accent": "emerald"
        }
      ],
      "edges": [
        {
          "from": "pb-1",
          "to": "pb-2"
        },
        {
          "from": "pb-2",
          "to": "pb-3"
        },
        {
          "from": "pb-3",
          "to": "pb-4"
        }
      ]
    },
    "concept_md_hi": "### Polythene Bag कविता के प्रमुख परीक्षा बिंदु (Durga Prasad Panda)\n- **कवि:** **दुर्गा प्रसाद पांडा (Durga Prasad Panda)** — समकालीन भारतीय अंग्रेज़ी व ओड़िया कवि।\n- **दोहरा संदेश:** यह कविता एक साथ **पर्यावरण चेतावनी** (पॉलिथीन का विनाशकारी प्रदूषण) और **मनोवैज्ञानिक सत्य** (मानसिक चोट व दुख का स्थायी प्रभाव) को जोड़ती है।\n- **चार अचूक तथ्य:**\n  1. **When touched:** यह चरचराहट की आवाज़ (`squeaky noise`) करता है।\n  2. **When burnt:** यह तीखी दुर्गंध (`pungent smell`) छोड़ता है।\n  3. **When left to itself:** यह पर्यावरण को प्रदूषित (`pollutes the environment`) करता है।\n  4. **With a little touch of warmth:** स्नेह की हल्की गर्माहट से थोड़ा पिघलता है, पर *\"deep inside the grief's garbage bin\"* में दबे **रोग के कीटाणु (germs of disease)** निरंतर बढ़ते रहते हैं।",
    "concept_md_en": "### High-Yield Facts from Polythene Bag (Durga Prasad Panda)\n- **Poet:** **Durga Prasad Panda**, noted contemporary Indian English and Odia poet.\n- **Dual Theme:** Links environmental damage caused by non-biodegradable polythene with the stubborn persistence of human emotional **hurt**.\n- **Four Exam-Ready Traits:**\n  1. **When touched:** Makes a **squeaky noise**.\n  2. **When burnt:** Exudes a **pungent smell**.\n  3. **When left to itself:** **Pollutes the environment**.\n  4. **Touch of warmth:** Melts down a little, yet buried deep inside **grief garbage bin**, **germs of disease** keep growing!",
    "exam_tip_hi": "ये 4 जोड़े रट लें: `touched -> squeaky noise`, `burnt -> pungent smell`, `left to itself -> pollutes environment`, `never dissolves -> earth crust`!",
    "exam_tip_en": "Lock these 4 pairs: `touched -> squeaky noise`, `burnt -> pungent smell`, `left -> pollutes environment`, `never dissolves -> earth crust`!",
    "glossary_terms": [
      {
        "term_hi": "Pungent (पंजेंट)",
        "term_en": "Pungent",
        "pronunciation_hi": "पंजेंट",
        "definition_hi": "अत्यंत तीखी और चुभने वाली दुर्गंध।",
        "definition_en": "Sharp, strong, and unpleasant smell."
      },
      {
        "term_hi": "Squeaky (स्क्वीकी)",
        "term_en": "Squeaky",
        "pronunciation_hi": "स्क्वीकी",
        "definition_hi": "तीखी चरचराहट या चूँ-चूँ की ध्वनि।",
        "definition_en": "Making a sharp, high-pitched creaking or rustling sound."
      }
    ],
    "quick_check": {
      "q_hi": "पॉलिथीन बैग को जलाने पर क्या निकलता है और इसे छूने पर कैसी आवाज़ आती है?",
      "q_en": "What happens when a polythene bag is burnt, and what sound does it make when touched?",
      "answer_hi": "जलाने पर **तीखी दुर्गंध (pungent smell)** निकलती है और छूने पर **चरचराहट की आवाज़ (squeaky noise)** आती है।",
      "answer_en": "When burnt it exudes a **pungent smell**, and when touched it makes a **squeaky noise**."
    }
  },
  {
    "id": "eng8-sec3-vidyapati",
    "order": 3,
    "heading_hi": "3. Thinner Than a Crescent — मैथिल कोकिल विद्यापति (बिहार का गौरव)",
    "heading_en": "3. Thinner Than a Crescent — Vidyapati (Pride of Mithila, Bihar)",
    "analogy_hi": "बिहार की पावन भूमि मिथिला (मधुबनी-दरभंगा) में आज भी विद्यापति के मधुर पद घर-घर में गाए जाते हैं! इस कविता में राधा की एक सखी भगवान श्रीकृष्ण (माधव) के पास जाकर राधा के गहरे विरह-दुख का मार्मिक संदेश सुनाती है।",
    "analogy_en": "Born in Mithila, Bihar, the legendary Maithil Kokil Vidyapati captures Radha unbearable sorrow of separation from Lord Krishna through a touching report delivered by her loyal friend.",
    "visual_diagram": {
      "type": "SVG_DIAGRAM",
      "title_hi": "Thinner Than a Crescent — राधा के विरह का काव्य-चित्र (विद्यापति)",
      "title_en": "Thinner Than a Crescent — Vidyapati Imagery of Radha Separation",
      "caption_hi": "सखी द्वारा माधव (श्रीकृष्ण) को सुनाया गया राधा की चार दशाओं का वर्णन",
      "caption_en": "Four moving images reported by Radha friend to Lord Krishna (Madhava)",
      "viewBox": "0 0 640 230",
      "elements": [
        {
          "kind": "rect",
          "x": 20,
          "y": 20,
          "width": 280,
          "height": 82,
          "rx": 10,
          "fill": "#EEF2FF",
          "stroke": "#1E3A8A",
          "strokeWidth": 2
        },
        {
          "kind": "label",
          "x": 160,
          "y": 48,
          "text_hi": "1. आँसुओं की नदी (River of Tears)",
          "text_en": "1. River Carved by Tears",
          "fill": "#1E3A8A",
          "fontSize": 13,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 160,
          "y": 74,
          "text_hi": "राधा के अश्रुओं से नदी बह निकली, तट पर बैठी हैं",
          "text_en": "Her tears carve a river; she sits brooding beside it",
          "fill": "#334155",
          "fontSize": 11,
          "anchor": "middle"
        },
        {
          "kind": "rect",
          "x": 340,
          "y": 20,
          "width": 280,
          "height": 82,
          "rx": 10,
          "fill": "#FEF3C7",
          "stroke": "#D97706",
          "strokeWidth": 2
        },
        {
          "kind": "label",
          "x": 480,
          "y": 48,
          "text_hi": "2. भ्रमित उत्तर (Confused Replies)",
          "text_en": "2. Confused Answers to Friends",
          "fill": "#B45309",
          "fontSize": 13,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 480,
          "y": 74,
          "text_hi": "एक प्रश्न पूछने पर कुछ और ही उत्तर देती हैं",
          "text_en": "Asked one thing, she speaks of another",
          "fill": "#334155",
          "fontSize": 11,
          "anchor": "middle"
        },
        {
          "kind": "rect",
          "x": 20,
          "y": 126,
          "width": 280,
          "height": 82,
          "rx": 10,
          "fill": "#ECFDF5",
          "stroke": "#059669",
          "strokeWidth": 2
        },
        {
          "kind": "label",
          "x": 160,
          "y": 154,
          "text_hi": "3. अर्धचंद्र से भी कृश (Thinner Than Crescent)",
          "text_en": "3. Thinner Than a Crescent",
          "fill": "#065F46",
          "fontSize": 13,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 160,
          "y": 180,
          "text_hi": "राधा प्रतिदिन आकाश के अर्धचंद्र से भी पतली हो रहीं",
          "text_en": "Each day she grows thinner than the crescent moon",
          "fill": "#334155",
          "fontSize": 11,
          "anchor": "middle"
        },
        {
          "kind": "rect",
          "x": 340,
          "y": 126,
          "width": 280,
          "height": 82,
          "rx": 10,
          "fill": "#F5F3FF",
          "stroke": "#7C3AED",
          "strokeWidth": 2
        },
        {
          "kind": "label",
          "x": 480,
          "y": 154,
          "text_hi": "4. सखी की माधव से पुकार",
          "text_en": "4. Friend Urgent Appeal to Madhava",
          "fill": "#5B21B6",
          "fontSize": 13,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 480,
          "y": 180,
          "text_hi": "हे माधव! सखियों ने आशा छोड़ दी, शीघ्र दर्शन दें",
          "text_en": "O Madhava, come before hope fades away",
          "fill": "#334155",
          "fontSize": 11,
          "anchor": "middle"
        }
      ]
    },
    "concept_md_hi": "### विद्यापति और 'Thinner Than a Crescent' का भावार्थ\n- **कवि परिचय (बिहार का गौरव):** **विद्यापति (लगभग 1352–1448)** का जन्म बिहार के **मधुबनी ज़िले के बिसफी (Bisapi)** गाँव में हुआ था। मधुर मैथिली पदों के कारण वे **'मैथिल कोकिल' (Cuckoo of Mithila)** कहलाते हैं।\n- **कविता का संदर्भ:** यह कविता **राधा की एक सखी** द्वारा **भगवान श्रीकृष्ण (माधव)** को दिए गए संदेश (report) के रूप में लिखी गई है।\n- **अतिशयोक्ति अलंकार (Hyperbole) और भक्ति-विरह:**\n  - राधा के आँसुओं ने मानो एक **नदी (river)** बहा दी है, जिसके किनारे वे उदास बैठी रहती हैं।\n  - वे इतनी खोई रहती हैं कि सखियाँ एक बात पूछती हैं और वे दूसरा ही उत्तर देती हैं।\n  - विरह में सूखकर राधा **आकाश के अर्धचंद्र (crescent in the sky)** से भी अधिक पतली हो गई हैं।\n  - सखी दौड़कर माधव (कृष्ण) के पास आती है ताकि वे राधा की सुध लें।",
    "concept_md_en": "### Vidyapati & Core Meaning of 'Thinner Than a Crescent'\n- **Poet (Pride of Bihar):** **Vidyapati (c. 1352–1448)**, born in **Bisapi (Madhubani, Bihar)**, revered across India as **Maithil Kokil** for his immortal Maithili devotional songs of Radha and Krishna.\n- **Dramatic Situation:** One of **Radha friends** rushes to **Lord Krishna (Madhava)** to report Radha pitiable condition in separation.\n- **Vivid Poetic Hyperbole:**\n  - Radha continuous tears have carved a **river** beside which she sits brooding.\n  - Lost in thoughts of Krishna, she gives confused answers to her companions.\n  - Day by day she grows **\"thinner than a crescent in the sky\"**.\n  - Her friends have lost hope and urge Madhava to hurry back to comfort her.",
    "exam_tip_hi": "पक्के मैट्रिक MCQ: कवि = **Vidyapati (Madhubani, Bihar)** · किसने किसको रिपोर्ट दी? -> **Radha friend to Lord Krishna (Madhava)** · राधा किससे पतली हो गई हैं? -> **A crescent in the sky**!",
    "exam_tip_en": "Guaranteed MCQs: Poet = **Vidyapati (Madhubani, Bihar)** · Speaker = **Radha friend** · Listener = **Lord Krishna (Madhava)** · Simile = **thinner than a crescent**!",
    "glossary_terms": [
      {
        "term_hi": "Crescent (क्रिसेंट)",
        "term_en": "Crescent",
        "pronunciation_hi": "क्रिसेंट",
        "definition_hi": "दूज या तीज का अत्यंत पतला अर्धचंद्र (हँसिए के आकार का चाँद)।",
        "definition_en": "The thin curved shape of the waxing or waning moon."
      },
      {
        "term_hi": "Brooding (ब्रूडिंग)",
        "term_en": "Brooding",
        "pronunciation_hi": "ब्रूडिंग",
        "definition_hi": "गहरे दुख और चिंता में डूबकर चुपचाप सोचना।",
        "definition_en": "Sitting in deep, sorrowful, silent thought."
      }
    ],
    "quick_check": {
      "q_hi": "विद्यापति का जन्म बिहार के किस ज़िले में हुआ था और कविता में 'Madhava' किसे कहा गया है?",
      "q_en": "In which district of Bihar was Vidyapati born, and who is addressed as 'Madhava' in the poem?",
      "answer_hi": "विद्यापति का जन्म **मधुबनी ज़िले (बिसफी ग्राम)** में हुआ था; 'माधव' **भगवान श्रीकृष्ण (Lord Krishna)** को कहा गया है।",
      "answer_en": "Vidyapati was born in **Madhubani district (Bisapi)**, and 'Madhava' refers to **Lord Krishna**."
    }
  },
  {
    "id": "eng8-sec4-compare",
    "order": 4,
    "heading_hi": "4. तीनों कविताओं का तुलनात्मक चार्ट एवं 5-अंक सारांश फ़ॉर्मूला",
    "heading_en": "4. Comparison Matrix & 5-Mark Summary Formulas (Poetry II)",
    "analogy_hi": "तीनों कविताओं के कवि, प्रमुख प्रतीक और एक-वाक्य संदेश एक ही तालिका में याद रखने से मैट्रिक पेपर में 100% सटीकता मिलती है।",
    "analogy_en": "Memorizing all three poets, symbols, and core themes side by side guarantees flawless Matric recall.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "Panorama Poetry II — तीनों कविताओं का मास्टर चार्ट",
      "title_en": "Panorama Poetry II — Master Comparison Chart",
      "caption_hi": "कवि, विधा/शैली, प्रमुख प्रतीक और केंद्रीय भाव की तुलना",
      "caption_en": "Poet, key imagery, and central message across all three poems",
      "headers_hi": [
        "कविता",
        "कवि",
        "प्रमुख प्रतीक / बिंब",
        "केंद्रीय संदेश"
      ],
      "headers_en": [
        "Poem",
        "Poet",
        "Key Imagery / Symbol",
        "Central Message"
      ],
      "rows": [
        {
          "cells_hi": [
            "Ode on Solitude",
            "अलेक्जेंडर पोप (इंग्लैंड)",
            "पैतृक एकड़, दूध, रोटी, ऊन, छाँव व आग",
            "संतोष, आत्मनिर्भरता व शांत एकांत ही सच्चा सुख है।"
          ],
          "cells_en": [
            "Ode on Solitude",
            "Alexander Pope (England)",
            "Paternal acres, herds, fields, flocks, trees",
            "Simple contentment and peaceful solitude bring true happiness."
          ]
        },
        {
          "cells_hi": [
            "Polythene Bag",
            "दुर्गा प्रसाद पांडा (भारत)",
            "न घुलने वाली पॉलिथीन = मन की चोट (Hurt)",
            "पॉलिथीन प्रकृति को और पुरानी चोट मन को प्रदूषित करती है।"
          ],
          "cells_en": [
            "Polythene Bag",
            "Durga Prasad Panda (India)",
            "Indestructible polythene = lingering hurt",
            "Polythene pollutes nature just as buried hurt poisons the heart."
          ]
        },
        {
          "cells_hi": [
            "Thinner Than a Crescent",
            "विद्यापति (मिथिला, बिहार)",
            "आँसुओं की नदी, आकाश का अर्धचंद्र",
            "कृष्ण-विरह में राधा की अनन्य भक्ति और मार्मिक पीड़ा।"
          ],
          "cells_en": [
            "Thinner Than a Crescent",
            "Vidyapati (Mithila, Bihar)",
            "River of tears, crescent moon in the sky",
            "Radha intense devotion and pining in separation from Krishna."
          ]
        }
      ]
    },
    "concept_md_hi": "### 5-अंक सारांश सूत्र (Poetry II)\n- **Ode on Solitude:** Alexander Pope praises the happy self-reliant man living on a few paternal acres, blessed with milk, bread, woollen attire, shade, fire, health, and peace, wishing to live unseen and die unlamented.\n- **Polythene Bag:** Durga Prasad Panda compares human hurt to a polythene bag that never dissolves in earth crust, squeaks when touched, smells pungent when burnt, and breeds germs of disease in grief garbage bin.\n- **Thinner Than a Crescent:** Bihar poet Vidyapati portrays Radha friend telling Madhava (Krishna) that Radha tears have carved a river and she grows thinner than a crescent moon pining for him.",
    "concept_md_en": "### 5-Mark Summary Formulas (Poetry II)\n- **Ode on Solitude:** Pope celebrates the quiet happy man bounded by a few paternal acres, enjoying health, peace, study, and ease, and wishing to depart unseen without a gravestone.\n- **Polythene Bag:** Panda equates lingering hurt to a polythene bag that never dissolves, makes a squeaky noise, exudes a pungent smell when burnt, and pollutes nature.\n- **Thinner Than a Crescent:** Vidyapati captures Radha friend urgently informing Lord Krishna (Madhava) that Radha sits beside a river of tears and has grown thinner than a crescent in separation.",
    "exam_tip_hi": "तीनों कवियों के देश/राज्य याद रखें: **Alexander Pope (England)** · **Durga Prasad Panda (Odisha, India)** · **Vidyapati (Mithila, Bihar)**!",
    "exam_tip_en": "Keep poet origins sharp: **Alexander Pope (England)** · **Durga Prasad Panda (Odisha, India)** · **Vidyapati (Mithila, Bihar)**!",
    "glossary_terms": [
      {
        "term_hi": "Unlamented (अनलैमेंटेड)",
        "term_en": "Unlamented",
        "pronunciation_hi": "अनलैमेंटेड",
        "definition_hi": "बिना किसी शोक या विलाप के।",
        "definition_en": "Not mourned or wept over after death."
      },
      {
        "term_hi": "Hyperbole (हाइपरबली)",
        "term_en": "Hyperbole",
        "pronunciation_hi": "हाइपरबली",
        "definition_hi": "अतिशयोक्ति अलंकार — भाव को गहरा करने के लिए बढ़ा-चढ़ाकर वर्णन (जैसे आँसुओं की नदी)।",
        "definition_en": "Poetic exaggeration used for deep emotional effect (e.g., a river of tears)."
      }
    ],
    "quick_check": {
      "q_hi": "'Her tears carved a river' पंक्ति में कौन-सा काव्य-अलंकार (Poetic Device) प्रयुक्त है?",
      "q_en": "Which poetic device is used in the line 'Her tears carved a river'?",
      "answer_hi": "**Hyperbole (अतिशयोक्ति अलंकार)**।",
      "answer_en": "**Hyperbole**."
    }
  },
  {
    "id": "eng8-sec5-translation",
    "order": 5,
    "heading_hi": "5. पंक्ति-दर-पंक्ति मूल काव्यांश व सरल हिंदी अनुवाद (Panorama Poetry II)",
    "heading_en": "5. Line-by-Line Stanza Translation & Decoding (Panorama Poetry II)",
    "analogy_hi": "तीनों कविताओं की मुख्य मूल पंक्तियों का सरल हिंदी अनुवाद पढ़ लेने से कविता के भाव व Objective दोनों पूरी तरह स्पष्ट हो जाते हैं।",
    "analogy_en": "Reading the original poetic lines with direct Hindi translations makes every stanza crystal clear for board answers.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "Panorama Poetry II — प्रमुख मूल पंक्तियाँ व सरल हिंदी अनुवाद",
      "title_en": "Panorama Poetry II — Key Original Lines & Translations",
      "caption_hi": "तीनों कविताओं के 6 सर्वाधिक पूछे जाने वाले काव्यांश व उनका अर्थ",
      "caption_en": "Six most examined poetic extracts from Chapter 8 with meanings",
      "headers_hi": [
        "कविता",
        "मूल अंग्रेज़ी पंक्तियाँ",
        "सरल हिंदी अनुवाद व भावार्थ"
      ],
      "headers_en": [
        "Poem",
        "Original English Lines",
        "Simple Meaning"
      ],
      "rows": [
        {
          "cells_hi": [
            "Ode on Solitude",
            "Happy the man, whose wish and care / A few paternal acres bound, / Content to breathe his native air, / In his own ground.",
            "सुखी है वह मनुष्य जिसकी इच्छाएँ व चिंताएँ कुछ पैतृक एकड़ भूमि तक सीमित हैं, जो अपनी ही मातृभूमि की हवा में साँस लेकर संतुष्ट है।"
          ],
          "cells_en": [
            "Ode on Solitude",
            "Happy the man, whose wish and care / A few paternal acres bound, / Content to breathe his native air, / In his own ground.",
            "Opening stanza celebrating simple, rooted contentment."
          ]
        },
        {
          "cells_hi": [
            "Ode on Solitude",
            "Thus let me live, unseen, unknown; / Thus unlamented let me die; / Steal from the world, and not a stone / Tell where I lie.",
            "इस प्रकार मुझे अनदेखा-अनजाना जीने दो, बिना शोक मनाए विदा होने दो; मैं संसार से चुपचाप चला जाऊँ और कोई पत्थर मेरी कब्र न बताए।"
          ],
          "cells_en": [
            "Ode on Solitude",
            "Thus let me live, unseen, unknown; / Thus unlamented let me die; / Steal from the world, and not a stone / Tell where I lie.",
            "Closing stanza expressing total humility and detachment from fame."
          ]
        },
        {
          "cells_hi": [
            "Polythene Bag",
            "Hurt is such a strange polythene bag / which never gets dissolved into the earth crust.",
            "मन की चोट एक ऐसे विचित्र पॉलिथीन बैग जैसी है जो धरती की ऊपरी परत में कभी नहीं घुलती।"
          ],
          "cells_en": [
            "Polythene Bag",
            "Hurt is such a strange polythene bag / which never gets dissolved into the earth crust.",
            "Opening metaphor linking emotional hurt to non-biodegradable polythene."
          ]
        },
        {
          "cells_hi": [
            "Polythene Bag",
            "When touched it makes a squeaky noise, / when burnt it exudes a pungent smell, / when left to itself it pollutes the environment.",
            "छूने पर यह चरचराहट की आवाज़ करता है, जलाने पर तीखी दुर्गंध फैलाता है, और यूँ ही छोड़ देने पर पर्यावरण को प्रदूषित करता है।"
          ],
          "cells_en": [
            "Polythene Bag",
            "When touched it makes a squeaky noise, / when burnt it exudes a pungent smell, / when left to itself it pollutes the environment.",
            "Lists the three harmful physical properties of a polythene bag."
          ]
        },
        {
          "cells_hi": [
            "Thinner Than a Crescent",
            "Her tears carved a river, / And she broods on its bank, / Hurt and confused.",
            "उसके आँसुओं ने एक नदी बना दी है, और वह आहत व व्याकुल होकर उसके तट पर बैठी सोचती रहती है।"
          ],
          "cells_en": [
            "Thinner Than a Crescent",
            "Her tears carved a river, / And she broods on its bank, / Hurt and confused.",
            "Vividly pictures Radha inconsolable grief in separation from Krishna."
          ]
        },
        {
          "cells_hi": [
            "Thinner Than a Crescent",
            "O Madhava, I have run to call you. / Radha each day grows thinner, / Thinner than the crescent in the sky.",
            "हे माधव! मैं आपको बुलाने दौड़ी आई हूँ। राधा प्रतिदिन आकाश के अर्धचंद्र से भी अधिक पतली होती जा रही हैं।"
          ],
          "cells_en": [
            "Thinner Than a Crescent",
            "O Madhava, I have run to call you. / Radha each day grows thinner, / Thinner than the crescent in the sky.",
            "Friend heartfelt appeal to Lord Krishna to return to Radha."
          ]
        }
      ]
    },
    "concept_md_hi": "### काव्य-सौंदर्य के मुख्य बिंदु\n- **Alexander Pope:** सरल, संतुलित छंद (Abab rhyme scheme) में सादा जीवन और उच्च विचार की महिमा।\n- **Durga Prasad Panda:** आधुनिक मुक्त छंद (Free verse) में प्लास्टिक प्रदूषण और मानवीय संवेदना का अद्वितीय मेल।\n- **Vidyapati:** भारतीय भक्ति-काव्य की कोमलता, संगीत और विरह-वेदना का चरम उत्कर्ष।",
    "concept_md_en": "### Poetic Craft Highlights\n- **Alexander Pope:** Crisp balanced quatrains praising simple rural self-reliance.\n- **Durga Prasad Panda:** Modern free verse blending ecological urgency with emotional insight.\n- **Vidyapati:** Classic Maithili bhakti lyricism capturing tender devotion and longing.",
    "exam_tip_hi": "सप्रसंग व्याख्या या 2-अंक प्रश्न में **'paternal acres'**, **'grief garbage bin'** और **'crescent in the sky'** वाक्यांशों का उपयोग करें!",
    "exam_tip_en": "Include exact phrases like **'paternal acres'**, **'grief garbage bin'**, and **'crescent in the sky'** to impress evaluators!",
    "glossary_terms": [
      {
        "term_hi": "Exude (एग्ज़्यूड)",
        "term_en": "Exude",
        "pronunciation_hi": "एग्ज़्यूड",
        "definition_hi": "धीरे-धीरे बाहर छोड़ना या उत्सर्जित करना (गंध आदि)।",
        "definition_en": "To discharge or give off slowly (such as a strong smell)."
      },
      {
        "term_hi": "Paternal (पैटर्नल)",
        "term_en": "Paternal",
        "pronunciation_hi": "पैटर्नल",
        "definition_hi": "पिता या पूर्वजों से विरासत में प्राप्त (पैतृक)।",
        "definition_en": "Inherited from one father or ancestors."
      }
    ],
    "quick_check": {
      "q_hi": "'Polythene Bag' कविता में मन की चोट किस चीज़ के अंदर छिपी पड़ी रहती है?",
      "q_en": "In 'Polythene Bag', where does the polythene bag of hurt remain buried deep inside?",
      "answer_hi": "**दुख के कूड़ेदान (grief's garbage bin)** के भीतर।",
      "answer_en": "Deep inside **grief garbage bin**."
    }
  },
  {
    "id": "eng8-sec6-exercises",
    "order": 6,
    "heading_hi": "6. संपूर्ण पाठ्यपुस्तक अभ्यास प्रश्नोत्तर एवं BSEB PYQs (Panorama Poetry II)",
    "heading_en": "6. Complete Panorama Part-2 Textbook Q&A & BSEB PYQs (Panorama Poetry II)",
    "analogy_hi": "तीनों कविताओं के सभी B.1 और B.2 पाठ्यपुस्तक अभ्यास प्रश्नों के सटीक उत्तर यहाँ एक साथ संकलित हैं।",
    "analogy_en": "All official textbook exercises and past Matric exam answers for Chapter 8 are compiled here in exam-ready form.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "Panorama Poetry II — संपूर्ण अभ्यास व PYQ उत्तर बैंक",
      "title_en": "Panorama Poetry II — Complete Q&A & PYQ Bank",
      "caption_hi": "तीनों कविताओं के पाठ्यपुस्तक एवं बोर्ड प्रश्नों के मॉडल उत्तर",
      "caption_en": "Model exam answers for all three poems in Chapter 8",
      "headers_hi": [
        "कविता",
        "पाठ्यपुस्तक / BSEB प्रश्न",
        "सटीक परीक्षा उत्तर"
      ],
      "headers_en": [
        "Poem",
        "Textbook / BSEB Question",
        "Model Exam Answer"
      ],
      "rows": [
        {
          "cells_hi": [
            "Ode on Solitude",
            "Who is a happy man according to Alexander Pope?",
            "जिसकी इच्छाएँ कुछ पैतृक एकड़ में सीमित हों और जो अपनी भूमि पर आत्मनिर्भर व शांत जीवन जिए।"
          ],
          "cells_en": [
            "Ode on Solitude",
            "Who is a happy man according to Alexander Pope?",
            "One whose wishes are bounded by a few paternal acres and who lives peacefully and self-reliantly."
          ]
        },
        {
          "cells_hi": [
            "Ode on Solitude",
            "How does the poet wish to live and die?",
            "कवि अनदेखा-अनजाना जीना और बिना किसी शोक या कब्र-पत्थर के चुपचाप विदा होना चाहते हैं।"
          ],
          "cells_en": [
            "Ode on Solitude",
            "How does the poet wish to live and die?",
            "He wishes to live unseen and unknown, and die unlamented without even a gravestone."
          ]
        },
        {
          "cells_hi": [
            "Polythene Bag",
            "Why does the poet compare hurt to a polythene bag?",
            "क्योंकि जैसे पॉलिथीन धरती में कभी नहीं घुलता, वैसे ही मन की चोट भी आसानी से नहीं मिटती।"
          ],
          "cells_en": [
            "Polythene Bag",
            "Why does the poet compare hurt to a polythene bag?",
            "Because neither polythene in soil nor deep emotional hurt in the heart dissolves easily."
          ]
        },
        {
          "cells_hi": [
            "Polythene Bag",
            "What happens when a polythene bag gets a little warmth?",
            "प्रेम की हल्की गर्माहट से वह थोड़ा पिघलता है, पर भीतर रोग के कीटाणु बढ़ते रहते हैं।"
          ],
          "cells_en": [
            "Polythene Bag",
            "What happens when a polythene bag gets a little warmth?",
            "It melts down a little, yet germs of disease keep growing inside grief garbage bin."
          ]
        },
        {
          "cells_hi": [
            "Thinner Than a Crescent",
            "Why is Radha crying in Vidyapati poem?",
            "भगवान श्रीकृष्ण (माधव) से विरह के कारण राधा का हृदय व्याकुल है और वे निरंतर रो रही हैं।"
          ],
          "cells_en": [
            "Thinner Than a Crescent",
            "Why is Radha crying in Vidyapati poem?",
            "Radha is weeping uncontrollably because she is separated from Lord Krishna (Madhava)."
          ]
        },
        {
          "cells_hi": [
            "Thinner Than a Crescent",
            "What did Radha friend tell Lord Krishna?",
            "सखी ने कहा कि राधा के आँसुओं से नदी बह निकली है और वे अर्धचंद्र से भी पतली हो गई हैं।"
          ],
          "cells_en": [
            "Thinner Than a Crescent",
            "What did Radha friend tell Lord Krishna?",
            "She reported that Radha tears carved a river and she grows thinner than a crescent moon."
          ]
        }
      ]
    },
    "concept_md_hi": "### पाठ्यपुस्तक शब्द-भंडार व वर्तनी (Chapter 8)\n- **Correct Spellings (BSEB PYQ):** `solitude`, `paternal`, `meditation`, `polythene`, `environment`, `pungent`, `crescent`, `confused`.\n- **Antonyms:** `happy × unhappy`, `known × unknown`, `innocence × guilt`, `warmth × coldness`, `thinner × thicker`, `hope × despair`.",
    "concept_md_en": "### Textbook Vocabulary & Spellings (Chapter 8)\n- **BSEB Spellings:** `solitude`, `paternal`, `meditation`, `polythene`, `pungent`, `crescent`, `confused`.\n- **Antonyms:** `happy × unhappy`, `known × unknown`, `innocence × guilt`, `hope × despair`.",
    "exam_tip_hi": "स्पेलिंग टेस्ट के लिए `crescent` (s के बाद c!) और `polythene` अवश्य अभ्यास करें।",
    "exam_tip_en": "Drill the exact spelling of `crescent` (c-r-e-s-c-e-n-t) and `polythene` for Matric MCQs.",
    "glossary_terms": [
      {
        "term_hi": "Recreation (रिक्रिएशन)",
        "term_en": "Recreation",
        "pronunciation_hi": "रिक्रिएशन",
        "definition_hi": "मनोरंजन या मन को तरोताज़ा करने वाला आनंद।",
        "definition_en": "Pleasant, refreshing leisure activity."
      },
      {
        "term_hi": "Dissolve (डिज़ॉल्व)",
        "term_en": "Dissolve",
        "pronunciation_hi": "डिज़ॉल्व",
        "definition_hi": "मिट्टी या द्रव में पूरी तरह घुलकर मिल जाना।",
        "definition_en": "To break down and disappear completely into soil or liquid."
      }
    ],
    "quick_check": {
      "q_hi": "'Ode on Solitude' में सुखी मनुष्य के रात और दिन किन दो गुणों के मेल से बीतते हैं?",
      "q_en": "In 'Ode on Solitude', what pair of habits fills the happy man days along with sound sleep by night?",
      "answer_hi": "**अध्ययन और विश्राम (Study and ease)** तथा **निर्दोषता और ध्यान (Innocence and meditation)**।",
      "answer_en": "**Study and ease** together with **innocence and meditation**."
    }
  }
]$json$::jsonb,
  $json${
  "important_formulas": [],
  "key_dates_or_facts": [
    {
      "tag": "Ode on Solitude",
      "fact_hi": "कवि: Alexander Pope · Herds=milk, Fields=bread, Flocks=attire, Trees=shade/fire",
      "fact_en": "Poet: Alexander Pope · Herds=milk, Fields=bread, Flocks=attire, Trees=shade/fire"
    },
    {
      "tag": "Polythene Bag",
      "fact_hi": "कवि: Durga Prasad Panda · Touched=squeaky, Burnt=pungent smell, Left=pollutes",
      "fact_en": "Poet: Durga Prasad Panda · Touched=squeaky, Burnt=pungent smell, Left=pollutes"
    },
    {
      "tag": "Thinner Than a Crescent",
      "fact_hi": "कवि: Vidyapati (मैथिल कोकिल, मधुबनी, बिहार) · राधा-कृष्ण विरह · सखी का माधव को संदेश",
      "fact_en": "Poet: Vidyapati (Maithil Kokil, Madhubani, Bihar) · Radha-Krishna · Friend report to Madhava"
    }
  ],
  "common_bseb_mistakes": [
    {
      "mistake_hi": "यह लिख देना कि राधा स्वयं श्रीकृष्ण से बात कर रही हैं।",
      "mistake_en": "Writing that Radha speaks directly to Krishna in the poem.",
      "fix_hi": "सटीक तथ्य: कविता में **राधा की एक सखी (Radha friend)** दौड़कर श्रीकृष्ण (माधव) को राधा की दशा बताती है!",
      "fix_en": "Be exact: **Radha friend** runs to Lord Krishna (Madhava) to report Radha condition!"
    },
    {
      "mistake_hi": "Flocks (भेड़ें) और Herds (मवेशी) के उपहार आपस में बदल देना।",
      "mistake_en": "Swapping what herds and flocks give in Ode on Solitude.",
      "fix_hi": "याद रखें: **Herds = milk**, **Flocks = attire (ऊन/वस्त्र)**!",
      "fix_en": "Keep clear: **Herds = milk**, **Flocks = attire (wool/clothing)**!"
    }
  ],
  "high_yield_pyq_topics": [
    {
      "topic_hi": "Ode on Solitude — सुखी मनुष्य के लक्षण",
      "topic_en": "Ode on Solitude — Qualities of a Happy Man",
      "years": [
        "2021",
        "2023",
        "2024"
      ],
      "expected_marks": 5
    },
    {
      "topic_hi": "Polythene Bag — चोट से तुलना व पर्यावरणीय हानि",
      "topic_en": "Polythene Bag — Hurt Metaphor & Pollution",
      "years": [
        "2022",
        "2023",
        "2024"
      ],
      "expected_marks": 2
    },
    {
      "topic_hi": "Thinner Than a Crescent — राधा की विरह दशा",
      "topic_en": "Thinner Than a Crescent — Radha Condition",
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
  'bseb-10-eng-ch8',
  3,
  'छात्र पोप के संतोष-दर्शन, पांडा की पॉलिथीन-चोट उपमा और बिहार के महाकवि विद्यापति के भक्ति-विरह काव्य का रसास्वादन व बोर्ड उत्तर-लेखन कर सकेंगे।',
  'Students will analyze Pope contentment ideal, Panda eco-emotional metaphor, and Bihar poet Vidyapati devotional imagery, mastering Matric MCQs and Q&A.',
  $json$[
  {
    "period_no": 1,
    "duration_mins": 40,
    "phase_hi": "पीरियड 1: Ode on Solitude — सस्वर पाठ व 4 प्राकृतिक उपहार तालिका",
    "phase_en": "Period 1: Ode on Solitude — Choral Recitation & 4 Gifts Table",
    "teacher_action_hi": "कविता की सभी 5 चौपाइयों का लयबद्ध सस्वर पाठ कराएँ। बोर्ड पर Herds-Milk, Fields-Bread, Flocks-Attire, Trees-Shade/Fire तालिका लिखें।",
    "teacher_action_en": "Lead rhythmic choral recitation of all five stanzas and map the four gifts table on the board.",
    "student_check_hi": "पूछें: \"अलेक्जेंडर पोप जीवन के अंत में अपनी कब्र के बारे में क्या चाहते हैं?\"",
    "student_check_en": "Ask: \"What is Pope final wish regarding his death and grave?\""
  },
  {
    "period_no": 2,
    "duration_mins": 40,
    "phase_hi": "पीरियड 2: Polythene Bag — प्लास्टिक प्रयोग व चोट का रूपक",
    "phase_en": "Period 2: Polythene Bag — Real-Life Ecology Link & Hurt Metaphor",
    "teacher_action_hi": "छात्रों से पूछें कि गाँव/बाज़ार में प्लास्टिक थैली कितने साल में गलती है। फिर squeaky, pungent और grief garbage bin का अर्थ समझाएँ।",
    "teacher_action_en": "Discuss local plastic litter, then unpack squeaky noise, pungent smell, and the metaphor of emotional hurt.",
    "student_check_hi": "पूछें: \"पॉलिथीन बैग छूने, जलाने और छोड़ने पर क्रमशः क्या करता है?\"",
    "student_check_en": "Check: \"What happens when polythene is touched, burnt, or left alone?\""
  },
  {
    "period_no": 3,
    "duration_mins": 40,
    "phase_hi": "पीरियड 3: Thinner Than a Crescent — मैथिल कोकिल विद्यापति गौरव व PYQ अभ्यास",
    "phase_en": "Period 3: Thinner Than a Crescent — Bihar Pride Vidyapati & PYQ Drill",
    "teacher_action_hi": "मधुबनी-मिथिला के महाकवि विद्यापति की गौरव-गाथा सुनाएँ। राधा के आँसुओं की नदी और अर्धचंद्र की उपमा समझाकर तीनों कविताओं के 10 PYQ हल कराएँ।",
    "teacher_action_en": "Celebrate Bihar own Vidyapati from Madhubani, unpack the river of tears and crescent imagery, and drill 10 mixed PYQs.",
    "student_check_hi": "पूछें: \"कविता में श्रीकृष्ण के पास दौड़कर कौन जाता है और क्यों?\"",
    "student_check_en": "Ask: \"Who runs to Lord Krishna in the poem and why?\""
  }
]$json$::jsonb,
  $json$[
  {
    "heading_hi": "ब्लैकबोर्ड काव्य बॉक्स — Panorama Poetry II",
    "heading_en": "Blackboard Poetry Box — Panorama Poetry II",
    "points_hi": [
      "1. Ode on Solitude (Alexander Pope): Herds=Milk | Fields=Bread | Flocks=Attire | Trees=Shade & Fire",
      "2. Polythene Bag (Durga Prasad Panda): Hurt = Polythene | Touched=Squeaky | Burnt=Pungent | Left=Pollutes",
      "3. Thinner Than a Crescent (Vidyapati, Madhubani): Radha friend -> Madhava (Krishna) | River of tears | Crescent moon"
    ],
    "points_en": [
      "1. Ode on Solitude (Alexander Pope): Herds=Milk | Fields=Bread | Flocks=Attire | Trees=Shade & Fire",
      "2. Polythene Bag (Durga Prasad Panda): Hurt = Polythene | Touched=Squeaky | Burnt=Pungent | Left=Pollutes",
      "3. Thinner Than a Crescent (Vidyapati, Bihar): Radha friend -> Madhava (Krishna) | River of tears | Crescent moon"
    ]
  }
]$json$::jsonb,
  $json$[
  {
    "title_hi": "5-मिनट \"कविता की पंक्ति पहचानो\" मौखिक क्विज़",
    "title_en": "5-Minute \"Spot the Poem & Poet\" Oral Quiz",
    "materials_hi": "ब्लैकबोर्ड पर लिखी 6 मुख्य काव्य-पंक्तियाँ",
    "materials_en": "6 signature lines written on the chalkboard",
    "steps_hi": "शिक्षक कोई वाक्यांश बोलें (\"paternal acres\", \"pungent smell\", \"carved a river\", \"unseen unknown\"); दो टीमें बारी-बारी कविता और कवि का नाम बताएँ।",
    "steps_en": "Teacher reads phrases (\"paternal acres\", \"pungent smell\", \"carved a river\"); two teams identify the poem and poet."
  }
]$json$::jsonb,
  $json$[
  {
    "level": "FOUNDATION",
    "task_hi": "Solitude, Attire, Pungent, Squeaky, Crescent और Brooding के उच्चारण व अर्थ 2 बार लिखें।",
    "task_en": "Write pronunciation and meanings of Solitude, Attire, Pungent, Squeaky, Crescent, and Brooding twice."
  },
  {
    "level": "BOARD",
    "task_hi": "दुर्गा प्रसाद पांडा ने मन की चोट की तुलना पॉलिथीन बैग से क्यों की है? 3 सरल वाक्यों में लिखें।",
    "task_en": "Why does Durga Prasad Panda compare hurt to a polythene bag? Answer in 3 simple sentences."
  },
  {
    "level": "CHALLENGE",
    "task_hi": "\"Ode on Solitude\" के आधार पर अलेक्जेंडर पोप के आदर्श सुखी मनुष्य का 5-अंकीय सारांश लिखें।",
    "task_en": "Write a 5-mark summary of Alexander Pope ideal happy man in \"Ode on Solitude\"."
  }
]$json$::jsonb,
  $json$[
  {
    "misconception_hi": "छात्र सोचते हैं कि \"Polythene Bag\" केवल प्लास्टिक प्रदूषण पर साधारण निबंध-कविता है।",
    "misconception_en": "Students think \"Polythene Bag\" is only about plastic waste.",
    "correction_hi": "स्पष्ट बताएँ कि पॉलिथीन बैग यहाँ **मानसिक पीड़ा / चोट (emotional hurt)** का शक्तिशाली रूपक (metaphor) भी है।",
    "correction_en": "Highlight that the polythene bag is a powerful dual metaphor for **emotional hurt** buried in the heart."
  },
  {
    "misconception_hi": "छात्र विद्यापति को किसी अन्य राज्य का आधुनिक कवि समझ लेते हैं।",
    "misconception_en": "Students fail to recognize Vidyapati Bihar heritage.",
    "correction_hi": "गर्व से बताएँ: **विद्यापति (मैथिल कोकिल)** 14वीं–15वीं सदी में **बिहार के मधुबनी (मिथिला)** की महान विभूति थे।",
    "correction_en": "Celebrate Bihar heritage: **Vidyapati (Maithil Kokil)** hailed from **Madhubani, Mithila, Bihar**."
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
    '10000018-0008-4000-8000-000000000001', 'bseb-10-eng', 'bseb-10-eng-ch8', 'Poets Flashcard', 'PRACTICE', 'FLASHCARD', 'FOUNDATION', 'BSEB 2023',
    'Panorama Poetry II की तीनों कविताओं के कवि और केंद्रीय प्रतीक बताएँ।',
    'Name the three poets of Panorama Poetry II and their signature symbols.',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "FLASHCARD",
  "front_hi": "Ode on Solitude, Polythene Bag और Thinner Than a Crescent के कवि व प्रतीक बताएँ।",
  "front_en": "Give the poets and core symbols of Ode on Solitude, Polythene Bag, and Thinner Than a Crescent.",
  "back_hi": "1. Alexander Pope (Paternal acres / संतोष) · 2. Durga Prasad Panda (Polythene = Hurt) · 3. Vidyapati (Crescent moon / राधा-कृष्ण विरह)।",
  "back_en": "1. Alexander Pope (Paternal acres / contentment) · 2. Durga Prasad Panda (Polythene = Hurt) · 3. Vidyapati (Crescent moon / Radha devotion).",
  "pronunciation_hi": "अलेक्जेंडर पोप · दुर्गा प्रसाद पांडा · विद्यापति",
  "mnemonic_hi": "ट्रिक: Pope (Peace) -> Panda (Polythene) -> Vidyapati (Viraha)!",
  "mnemonic_en": "Hook: Pope (Peace) -> Panda (Polythene) -> Vidyapati (Viraha)!"
}$json$::jsonb,
    true
  ),
  (
    '10000018-0008-4000-8000-000000000002', 'bseb-10-eng', 'bseb-10-eng-ch8', 'Vocabulary Flashcard', 'PRACTICE', 'FLASHCARD', 'FOUNDATION', NULL,
    'Pungent और Crescent का उच्चारण व अर्थ बताएँ।',
    'Give the pronunciation and meaning of Pungent and Crescent.',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "FLASHCARD",
  "front_hi": "Pungent और Crescent शब्दों का उच्चारण व अर्थ बताएँ।",
  "front_en": "Define \"Pungent\" and \"Crescent\" with pronunciation.",
  "back_hi": "Pungent (पंजेंट) = तीखी दुर्गंध (जलाने पर पॉलिथीन से) · Crescent (क्रिसेंट) = पतला अर्धचंद्र (दूज का चाँद)।",
  "back_en": "Pungent = sharp, strong unpleasant smell · Crescent = thin curved shape of the young moon.",
  "pronunciation_hi": "पंजेंट · क्रिसेंट",
  "mnemonic_hi": "Polythene burnt -> Pungent smell · Radha thinner -> Crescent in sky!",
  "mnemonic_en": "Burnt polythene -> Pungent · Radha pining -> Crescent!"
}$json$::jsonb,
    true
  ),
  (
    '10000018-0008-4000-8000-000000000003', 'bseb-10-eng', 'bseb-10-eng-ch8', 'Poetry II Match', 'PRACTICE', 'MATCH_PAIRS', 'FOUNDATION', 'BSEB 2024',
    'स्तंभ A को स्तंभ B के सही काव्यात्मक तथ्य से मिलाएँ:',
    'Match each item in Column A with its correct poetic detail in Column B:',
    NULL, NULL,
    'Flocks, burnt polythene, Madhava और paternal acres को सही अर्थ से मिलाएँ।', 'Connect flocks, burnt polythene, Madhava, and paternal acres.',
    'Flocks = attire (वस्त्र); Burnt polythene = pungent smell; Madhava = Lord Krishna; Paternal acres = Ode on Solitude।', 'Flocks yield attire; burnt polythene exudes pungent smell; Madhava is Lord Krishna; paternal acres bound the happy man.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "MATCH_PAIRS",
  "instruction_hi": "सही जोड़े मिलाएँ",
  "instruction_en": "Match each Poetry II image accurately",
  "pairs": [
    {
      "id": "e8-m1",
      "left_hi": "Flocks (भेड़ों के झुंड)",
      "left_en": "Flocks",
      "right_hi": "सुखी मनुष्य को वस्त्र (attire) देते हैं",
      "right_en": "Supply woollen attire in Ode on Solitude"
    },
    {
      "id": "e8-m2",
      "left_hi": "Burnt Polythene Bag",
      "left_en": "Burnt Polythene Bag",
      "right_hi": "तीखी दुर्गंध (pungent smell) छोड़ता है",
      "right_en": "Exudes a pungent smell"
    },
    {
      "id": "e8-m3",
      "left_hi": "Madhava (माधव)",
      "left_en": "Madhava",
      "right_hi": "भगवान श्रीकृष्ण जिन्हें राधा की सखी बुलाती है",
      "right_en": "Lord Krishna addressed by Radha friend"
    },
    {
      "id": "e8-m4",
      "left_hi": "Germs of Disease",
      "left_en": "Germs of Disease",
      "right_hi": "दुख के कूड़ेदान में निरंतर बढ़ते रहते हैं",
      "right_en": "Keep growing deep inside grief garbage bin"
    }
  ]
}$json$::jsonb,
    true
  ),
  (
    '10000018-0008-4000-8000-000000000004', 'bseb-10-eng', 'bseb-10-eng-ch8', 'Sentence Builder 1', 'PRACTICE', 'SENTENCE_BUILDER', 'FOUNDATION', NULL,
    'सही अंग्रेज़ी वाक्य बनाएँ: "पॉलिथीन बैग धरती में कभी नहीं घुलता।"',
    'Build the line: "A polythene bag never dissolves in earth"',
    NULL, NULL,
    'एकवचन "A polythene bag" के साथ क्रिया में "-s" (dissolves) लगता है।', 'Singular subject "A polythene bag" takes "dissolves".',
    'सही वाक्य: "A polythene bag never dissolves in earth"।', 'Correct sentence: "A polythene bag never dissolves in earth".',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SENTENCE_BUILDER",
  "prompt_hi": "पॉलिथीन बैग धरती में कभी नहीं घुलता।",
  "prompt_en": "Assemble this key fact from Polythene Bag",
  "grammar_formula": "A + Noun Phrase + never + Verb(s) + in + Noun",
  "tokens": [
    "A",
    "polythene",
    "bag",
    "never",
    "dissolves",
    "in",
    "earth"
  ],
  "distractors": [
    "dissolve",
    "on"
  ],
  "correct_sentence": "A polythene bag never dissolves in earth",
  "pronunciation_hi": "अ पॉलिथीन बैग नेवर डिज़ॉल्व्ज़ इन अर्थ"
}$json$::jsonb,
    true
  ),
  (
    '10000018-0008-4000-8000-000000000005', 'bseb-10-eng', 'bseb-10-eng-ch8', 'Sentence Builder 2', 'PRACTICE', 'SENTENCE_BUILDER', 'BOARD', NULL,
    'सही वाक्य सजाएँ: "राधा अर्धचंद्र से भी पतली होती जा रही हैं।"',
    'Build the key line: "Radha grows thinner than a crescent"',
    NULL, NULL,
    'तुलना के लिए "thinner than" और एकवचन "Radha" के साथ "grows" आएगा।', 'Use singular "grows" with comparative "thinner than".',
    'सही वाक्य: "Radha grows thinner than a crescent"।', 'Correct sentence: "Radha grows thinner than a crescent".',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SENTENCE_BUILDER",
  "prompt_hi": "राधा अर्धचंद्र से भी पतली होती जा रही हैं।",
  "prompt_en": "Build the iconic title image from Vidyapati poem",
  "grammar_formula": "Proper Noun + Verb(s) + Comparative + than + a + Noun",
  "tokens": [
    "Radha",
    "grows",
    "thinner",
    "than",
    "a",
    "crescent"
  ],
  "distractors": [
    "grow",
    "then"
  ],
  "correct_sentence": "Radha grows thinner than a crescent",
  "pronunciation_hi": "राधा ग्रोज़ थिनर दैन अ क्रिसेंट"
}$json$::jsonb,
    true
  ),
  (
    '10000018-0008-4000-8000-000000000006', 'bseb-10-eng', 'bseb-10-eng-ch8', 'BSEB Poetry Lab', 'PRACTICE', 'SCENARIO_LAB', 'BOARD', 'BSEB 2024',
    '"Why does Durga Prasad Panda compare hurt to a polythene bag?" के लिए सर्वोत्तम 2-अंकीय उत्तर चुनें:',
    'Choose the highest-scoring 2-mark BSEB answer to "Why does Durga Prasad Panda compare hurt to a polythene bag?":',
    NULL, NULL,
    'धरती में न घुलना, छूने पर पीड़ा/चरचराहट और दुख के भीतर छिपे रहना जोड़ें।', 'Connect non-dissolving polythene with lingering emotional pain buried inside grief.',
    'जैसे पॉलिथीन धरती में कभी नहीं घुलता और छूने/जलाने पर कष्ट व प्रदूषण देता है, वैसे ही मन की चोट दुख के भीतर दबी रहकर बार-बार पीड़ा देती है।', 'Just as a polythene bag never dissolves in soil and harms when touched or burnt, emotional hurt lingers in the heart and keeps breeding pain.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SCENARIO_LAB",
  "variant": "WRITING_TEMPLATE",
  "scene_title_hi": "बोर्ड उत्तर जाँच: पॉलिथीन बैग और मन की चोट",
  "scene_title_en": "Board Answer Check: Polythene Bag & Hurt Metaphor",
  "prompt_hi": "पूरे 2/2 अंक दिलाने वाला सटीक उत्तर चुनें:",
  "prompt_en": "Select the answer that strictly meets the BSEB 2-mark rubric:",
  "scene_diagram": null,
  "choices": [
    {
      "id": "c1",
      "icon": "FileText",
      "label_hi": "क्योंकि पॉलिथीन बाज़ार में बहुत सस्ती और उपयोगी होती है।",
      "label_en": "Because polythene bags are cheap and convenient for shopping."
    },
    {
      "id": "c2",
      "icon": "PenTool",
      "label_hi": "क्योंकि पॉलिथीन वर्षा के पानी में तुरंत घुलकर गायब हो जाती है।",
      "label_en": "Because polythene dissolves immediately in rainwater."
    },
    {
      "id": "c3",
      "icon": "MessageSquare",
      "label_hi": "क्योंकि कवि केवल रंगीन थैलियों की सुंदरता की प्रशंसा कर रहे हैं।",
      "label_en": "Because the poet is admiring the bright colours of plastic bags."
    },
    {
      "id": "c4",
      "icon": "List",
      "label_hi": "जैसे पॉलिथीन बैग धरती में कभी नहीं घुलता, छूने पर चरचराता है व जलाने पर तीखी गंध देता है, वैसे ही मन की चोट दुख के कूड़ेदान में दबी रहकर भीतर पीड़ा व रोग के कीटाणु बढ़ाती है।",
      "label_en": "Just as a polythene bag never dissolves in earth crust, squeaks when touched, and emits a pungent smell when burnt, emotional hurt stays buried in grief garbage bin breeding lasting pain."
    }
  ],
  "correct_choice_id": "c4"
}$json$::jsonb,
    true
  ),
  (
    '10000018-0008-4000-8000-000000000007', 'bseb-10-eng', 'bseb-10-eng-ch8', 'Ode Author MCQ', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB 2023',
    '"Ode on Solitude" कविता के रचयिता कौन हैं?',
    'Who composed the poem "Ode on Solitude"?',
    $json$[{"key":"A","text_hi":"अलेक्जेंडर पोप (Alexander Pope)","text_en":"Alexander Pope"},{"key":"B","text_hi":"विलियम कूपर","text_en":"William Cowper"},{"key":"C","text_hi":"दुर्गा प्रसाद पांडा","text_en":"Durga Prasad Panda"},{"key":"D","text_hi":"वाल्टर डी ला मेयर","text_en":"Walter de la Mare"}]$json$::jsonb, 'A',
    '18वीं शताब्दी के प्रसिद्ध अंग्रेज़ी कवि जिन्होंने यह कविता लगभग 12 वर्ष की उम्र में लिखी।', 'The celebrated 18th-century English neoclassical poet.',
    '"Ode on Solitude" अलेक्जेंडर पोप द्वारा रचित प्रसिद्ध कविता है।', 'Alexander Pope wrote "Ode on Solitude".',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000018-0008-4000-8000-000000000008', 'bseb-10-eng', 'bseb-10-eng-ch8', 'Polythene Author MCQ', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB 2024',
    '"Polythene Bag" कविता किस कवि ने लिखी है?',
    'Who is the poet of "Polythene Bag"?',
    $json$[{"key":"A","text_hi":"लक्ष्मी प्रसाद देवकोटा","text_en":"Laxmi Prasad Devkota"},{"key":"B","text_hi":"दुर्गा प्रसाद पांडा (Durga Prasad Panda)","text_en":"Durga Prasad Panda"},{"key":"C","text_hi":"पूरन सिंह","text_en":"Puran Singh"},{"key":"D","text_hi":"विद्यापति","text_en":"Vidyapati"}]$json$::jsonb, 'B',
    'समकालीन भारतीय अंग्रेज़ी व ओड़िया कवि।', 'Contemporary Indian English and Odia poet.',
    '"Polythene Bag" दुर्गा प्रसाद पांडा द्वारा रचित है।', 'Durga Prasad Panda authored "Polythene Bag".',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000018-0008-4000-8000-000000000009', 'bseb-10-eng', 'bseb-10-eng-ch8', 'Vidyapati Poet MCQ', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB 2023',
    '"Thinner Than a Crescent" कविता के रचनाकार और "मैथिल कोकिल" कौन हैं?',
    'Who is the poet of "Thinner Than a Crescent", celebrated as Maithil Kokil?',
    $json$[{"key":"A","text_hi":"सूरदास","text_en":"Surdas"},{"key":"B","text_hi":"तुलसीदास","text_en":"Tulsidas"},{"key":"C","text_hi":"विद्यापति (Vidyapati)","text_en":"Vidyapati"},{"key":"D","text_hi":"कबीरदास","text_en":"Kabirdas"}]$json$::jsonb, 'C',
    'बिहार के मधुबनी (मिथिला) के अमर महाकवि।', 'The immortal poet of Mithila, Bihar.',
    'बिहार के महान कवि विद्यापति "Thinner Than a Crescent" के रचयिता हैं।', 'Vidyapati, the Maithil Kokil of Bihar, composed "Thinner Than a Crescent".',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000018-0008-4000-8000-000000000010', 'bseb-10-eng', 'bseb-10-eng-ch8', 'Trees Gifts MCQ', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2024',
    '"Ode on Solitude" में पेड़ सुखी मनुष्य को गर्मी में छाँव और सर्दी में क्या देते हैं?',
    'In "Ode on Solitude", trees yield shade in summer and what in winter?',
    $json$[{"key":"A","text_hi":"दूध (Milk)","text_en":"Milk"},{"key":"B","text_hi":"ऊन (Wool)","text_en":"Wool"},{"key":"C","text_hi":"रोटी (Bread)","text_en":"Bread"},{"key":"D","text_hi":"आग / ईंधन (Fire)","text_en":"Fire"}]$json$::jsonb, 'D',
    'पंक्ति याद करें: "Whose trees in summer yield him shade, / In winter ____."', 'Complete the line: "Whose trees in summer yield him shade, / In winter ____."',
    'पेड़ सुखी मनुष्य को गर्मी में छाँव (shade) और सर्दी में आग (fire) प्रदान करते हैं।', 'Trees yield shade in summer and fire (firewood) in winter.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000018-0008-4000-8000-000000000011', 'bseb-10-eng', 'bseb-10-eng-ch8', 'Burnt Polythene MCQ', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2022',
    'पॉलिथीन बैग को जलाने पर वह कैसी गंध छोड़ता है?',
    'When a polythene bag is burnt, what kind of smell does it exude?',
    $json$[{"key":"A","text_hi":"तीखी दुर्गंध (Pungent smell)","text_en":"A pungent smell"},{"key":"B","text_hi":"मीठी सुगंध","text_en":"A sweet scent"},{"key":"C","text_hi":"ताज़ी हवा","text_en":"Fresh air"},{"key":"D","text_hi":"कोई गंध नहीं","text_en":"No smell at all"}]$json$::jsonb, 'A',
    'कविता की पंक्ति: "when burnt it exudes a ______ smell."', 'Recall the exact adjective used before "smell".',
    'जलाने पर पॉलिथीन बैग तीखी दुर्गंध (pungent smell) छोड़ता है।', 'When burnt, a polythene bag exudes a pungent smell.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000018-0008-4000-8000-000000000012', 'bseb-10-eng', 'bseb-10-eng-ch8', 'Radha Tears MCQ', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2024',
    '"Thinner Than a Crescent" के अनुसार राधा के आँसुओं ने क्या बना दिया है?',
    'According to "Thinner Than a Crescent", what have Radha tears carved?',
    $json$[{"key":"A","text_hi":"एक पर्वत","text_en":"A mountain"},{"key":"B","text_hi":"एक नदी (A river)","text_en":"A river"},{"key":"C","text_hi":"एक उपवन","text_en":"A grove"},{"key":"D","text_hi":"एक महल","text_en":"A palace"}]$json$::jsonb, 'B',
    'राधा उसी के तट (bank) पर उदास बैठी रहती हैं।', 'She sits brooding on its bank.',
    'कविता कहती है — "Her tears carved a river, and she broods on its bank"।', 'Vidyapati writes: "Her tears carved a river, and she broods on its bank".',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000018-0008-4000-8000-000000000013', 'bseb-10-eng', 'bseb-10-eng-ch8', 'Polythene Touch MCQ', 'PRACTICE', 'MCQ', 'TOPPER', 'BSEB 2023',
    '"Polythene Bag" में थैली को छूने (when touched) पर कैसी आवाज़ आती है?',
    'In "Polythene Bag", what sound does the bag make when touched?',
    $json$[{"key":"A","text_hi":"मधुर संगीत","text_en":"Sweet music"},{"key":"B","text_hi":"गंभीर गर्जना","text_en":"Deep thunder"},{"key":"C","text_hi":"चरचराहट की आवाज़ (A squeaky noise)","text_en":"A squeaky noise"},{"key":"D","text_hi":"पूर्ण सन्नाटा","text_en":"Complete silence"}]$json$::jsonb, 'C',
    'पंक्ति: "When touched it makes a ______ noise."', 'Recall the exact sound adjective for touching plastic.',
    'पॉलिथीन बैग छूने पर चरचराहट की आवाज़ (squeaky noise) करता है।', 'When touched, the polythene bag makes a squeaky noise.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000018-0008-4000-8000-000000000014', 'bseb-10-eng', 'bseb-10-eng-ch8', 'Madhava Identity MCQ', 'PRACTICE', 'MCQ', 'TOPPER', 'BSEB 2024',
    'विद्यापति की कविता में सखी किसके पास दौड़कर राधा की दशा की सूचना देती है?',
    'In Vidyapati poem, to whom does Radha friend run to report Radha condition?',
    $json$[{"key":"A","text_hi":"राजा जनक","text_en":"King Janaka"},{"key":"B","text_hi":"अर्जुन","text_en":"Arjuna"},{"key":"C","text_hi":"सुदामा","text_en":"Sudama"},{"key":"D","text_hi":"भगवान श्रीकृष्ण / माधव (Lord Krishna)","text_en":"Lord Krishna (Madhava)"}]$json$::jsonb, 'D',
    'कविता में उन्हें "O Madhava" कहकर संबोधित किया गया है।', 'He is addressed as "O Madhava" in the poem.',
    'राधा की सखी भगवान श्रीकृष्ण (माधव) के पास दौड़कर राधा के विरह की सूचना देती है।', 'Radha friend runs to Lord Krishna (Madhava) to tell him of Radha sorrow.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000018-0008-4000-8000-000000000015', 'bseb-10-eng', 'bseb-10-eng-ch8', 'Exam Pool: Flocks Gift', 'EXAM_ONLY', 'MCQ', 'BOARD', 'BSEB 2023',
    '"Ode on Solitude" में भेड़ों के झुंड (flocks) सुखी मनुष्य को क्या प्रदान करते हैं?',
    'In "Ode on Solitude", what do flocks supply to the happy man?',
    $json$[{"key":"A","text_hi":"वस्त्र (Attire)","text_en":"Attire"},{"key":"B","text_hi":"दूध (Milk)","text_en":"Milk"},{"key":"C","text_hi":"रोटी (Bread)","text_en":"Bread"},{"key":"D","text_hi":"छाँव (Shade)","text_en":"Shade"}]$json$::jsonb, 'A',
    'भेड़ों के ऊन से पहनने की कौन-सी वस्तु बनती है?', 'Wool from flocks provides clothing.',
    'कविता के अनुसार "Whose flocks supply him with attire" (भेड़ें वस्त्र देती हैं)।', 'Pope writes: "Whose flocks supply him with attire".',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000018-0008-4000-8000-000000000016', 'bseb-10-eng', 'bseb-10-eng-ch8', 'Exam Pool: Germs Growing', 'EXAM_ONLY', 'MCQ', 'BOARD', 'BSEB 2024',
    '"Polythene Bag" के अंत में दुख के कूड़ेदान (grief garbage bin) के भीतर क्या लगातार बढ़ते रहते हैं?',
    'At the close of "Polythene Bag", what keeps on growing deep inside grief garbage bin?',
    $json$[{"key":"A","text_hi":"सुंदर फूल","text_en":"Beautiful flowers"},{"key":"B","text_hi":"रोग के कीटाणु (Germs of disease)","text_en":"Germs of disease"},{"key":"C","text_hi":"मीठे फल","text_en":"Sweet fruits"},{"key":"D","text_hi":"वर्षा की बूँदें","text_en":"Raindrops"}]$json$::jsonb, 'B',
    'यह पंक्ति पॉलिथीन और अनसुलझे दुख दोनों से उत्पन्न होने वाले रोग की चेतावनी देती है।', 'Recall the closing warning about hidden sickness inside garbage.',
    'कवि कहते हैं कि दुख के कूड़ेदान में दबे पॉलिथीन बैग के भीतर रोग के कीटाणु (germs of disease) बढ़ते रहते हैं।', 'Panda warns that "the germs of the disease keep on growing" deep inside grief garbage bin.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000018-0008-4000-8000-000000000017', 'bseb-10-eng', 'bseb-10-eng-ch8', 'Exam Pool: Pope Death Wish', 'EXAM_ONLY', 'MCQ', 'TOPPER', 'BSEB 2022',
    'अलेक्जेंडर पोप की अंतिम इच्छा क्या है कि उनकी मृत्यु के बाद उनकी कब्र पर क्या न हो?',
    'In the final stanza of "Ode on Solitude", Alexander Pope wishes that after his death not even a __________ should tell where he lies.',
    $json$[{"key":"A","text_hi":"पेड़ (Tree)","text_en":"Tree"},{"key":"B","text_hi":"फूल (Flower)","text_en":"Flower"},{"key":"C","text_hi":"पत्थर / समाधि-शिला (Stone)","text_en":"Stone"},{"key":"D","text_hi":"नदी (River)","text_en":"River"}]$json$::jsonb, 'C',
    'अंतिम दो पंक्तियाँ: "Steal from the world, and not a ____ / Tell where I lie."', 'Complete the famous closing couplet.',
    'पोप लिखते हैं — "Steal from the world, and not a stone / Tell where I lie" (न कोई पत्थर बताए कि मैं कहाँ लेटा हूँ)।', 'Pope closes with: "Steal from the world, and not a stone / Tell where I lie."',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000018-0008-4000-8000-000000000018', 'bseb-10-eng', 'bseb-10-eng-ch8', 'Exam Pool: Vidyapati District', 'EXAM_ONLY', 'MCQ', 'TOPPER', 'BSEB 2024',
    'महान कवि विद्यापति का संबंध बिहार के किस ऐतिहासिक ज़िले और क्षेत्र से था?',
    'Great poet Vidyapati hailed from which district of Bihar?',
    $json$[{"key":"A","text_hi":"गया (Gaya)","text_en":"Gaya"},{"key":"B","text_hi":"भागलपुर (Bhagalpur)","text_en":"Bhagalpur"},{"key":"C","text_hi":"रोहतास (Rohtas)","text_en":"Rohtas"},{"key":"D","text_hi":"मधुबनी / मिथिला (Madhubani)","text_en":"Madhubani (Mithila)"}]$json$::jsonb, 'D',
    'उन्हें "मैथिल कोकिल" कहा जाता है और उनका जन्म ग्राम बिसफी में हुआ था।', 'He is called Maithil Kokil and was born at Bisapi.',
    'विद्यापति का जन्म बिहार के मधुबनी ज़िले के बिसफी ग्राम (मिथिला क्षेत्र) में हुआ था।', 'Vidyapati was born in Bisapi village in Madhubani district (Mithila), Bihar.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000018-0008-4000-8000-000000000019', 'bseb-10-eng', 'bseb-10-eng-ch8', 'Radha Condition 2M', 'PRACTICE', 'SHORT_2M', 'BOARD', 'BSEB 2024',
    'विद्यापति की कविता "Thinner Than a Crescent" के आधार पर राधा की विरह-दशा का वर्णन करें।',
    'Describe Radha pitiable condition in separation from Krishna based on Vidyapati "Thinner Than a Crescent".',
    NULL, NULL,
    'आँसुओं की नदी, भ्रमित उत्तर और आकाश के अर्धचंद्र से भी पतली होने का उल्लेख करें।', 'Mention the river of tears, confused replies, and growing thinner than a crescent moon.',
    NULL, NULL,
    'भगवान श्रीकृष्ण (माधव) से वियोग के कारण राधा अत्यंत दुखी हैं। उनके निरंतर बहते **आँसुओं ने एक नदी** बना दी है जिसके तट पर वे उदास बैठी रहती हैं। सखियों के प्रश्नों का वे भ्रमित उत्तर देती हैं और प्रतिदिन **आकाश के अर्धचंद्र से भी अधिक पतली** होती जा रही हैं।', 'Separated from Lord Krishna (Madhava), Radha is deeply heartbroken. Her continuous **tears have carved a river** beside which she sits brooding. She gives confused answers to her friends and grows day by day **thinner than a crescent in the sky**.',
    $json$[{"cue_hi":"आँसुओं की नदी + तट पर उदास बैठना","cue_en":"Tears carved a river + brooding on its bank"},{"cue_hi":"अर्धचंद्र से भी पतली + भ्रमित उत्तर","cue_en":"Thinner than crescent + confused replies"}]$json$::jsonb,
    $json$[{"step_no":1,"marks":1,"criterion_hi":"कृष्ण-विरह व आँसुओं से नदी बनने का उल्लेख","criterion_en":"Mentions separation from Krishna and river of tears"},{"step_no":2,"marks":1,"criterion_hi":"भ्रमित उत्तर व अर्धचंद्र से भी कृश होने का वर्णन","criterion_en":"Describes confused replies and growing thinner than a crescent"}]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000018-0008-4000-8000-000000000020', 'bseb-10-eng', 'bseb-10-eng-ch8', 'Ode on Solitude 5M', 'PRACTICE', 'LONG_5M', 'TOPPER', 'BSEB 2023',
    'अलेक्जेंडर पोप की कविता "Ode on Solitude" का सारांश लिखें और बताएँ कि कवि के अनुसार एक सुखी मनुष्य के क्या लक्षण हैं।',
    'Write the summary of Alexander Pope "Ode on Solitude" and explain the traits of a truly happy man.',
    NULL, NULL,
    'पैतृक एकड़, चार प्राकृतिक उपहार (दूध, रोटी, वस्त्र, छाँव/आग), शांत जीवन (स्वास्थ्य, शांति, अध्ययन) और अंतिम नम्र इच्छा लिखें।', 'Cover paternal acres, four gifts of nature, peaceful daily routine, and the poet humble final wish.',
    NULL, NULL,
    '**"Ode on Solitude"** 18वीं शताब्दी के प्रसिद्ध अंग्रेज़ी कवि **अलेक्जेंडर पोप** की सुंदर कविता है, जो सादे, संतोषी और एकांत जीवन की महिमा गाती है।

कवि के अनुसार वही मनुष्य वास्तव में सुखी है जिसकी इच्छाएँ कुछ **पैतृक एकड़ भूमि (a few paternal acres)** तक सीमित हों और जो अपनी मातृभूमि की शुद्ध हवा में साँस लेकर संतुष्ट रहे। वह पूर्णतः आत्मनिर्भर होता है — उसके **मवेशी दूध**, **खेत रोटी**, **भेड़ों के झुंड ऊन के वस्त्र (attire)** और **पेड़ गर्मी में छाँव व सर्दी में ईंधन (fire)** देते हैं।

ऐसे मनुष्य के घंटे, दिन और वर्ष बिना किसी चिंता के सहजता से बीतते हैं। उसे **शरीर का स्वास्थ्य**, **मन की शांति**, रात में गहरी नींद, **अध्ययन व विश्राम (study and ease)** और शांत ध्यान का सुख मिलता है। अंत में कवि प्रार्थना करते हैं कि वे प्रसिद्धि से दूर अनदेखे-अनजाने जिएँ और बिना किसी शोक या कब्र-पत्थर के चुपचाप संसार से विदा हो जाएँ।', '**"Ode on Solitude"** is a celebrated poem by **Alexander Pope** praising the quiet beauty of a simple, contented, self-reliant life.

According to Pope, a truly happy man limits his wishes to a few **paternal acres** and delights in breathing his native air. Nature supplies all his needs: his **herds** give milk, his **fields** give bread, his **flocks** supply woollen **attire**, and his **trees** yield **shade in summer and fire in winter**.

Free from urban greed and anxiety, his hours, days, and years glide softly by with **health of body**, **peace of mind**, sound sleep at night, balanced **study and ease**, sweet recreation, and quiet **meditation**. In the closing stanza, the poet humbly wishes to live **unseen and unknown**, die **unlamented**, and slip quietly from the world without even a gravestone marking his resting place.',
    $json$[{"cue_hi":"Alexander Pope · Content with few paternal acres","cue_en":"Alexander Pope · Content with few paternal acres"},{"cue_hi":"Herds=milk, Fields=bread, Flocks=attire, Trees=shade/fire","cue_en":"Herds=milk, Fields=bread, Flocks=attire, Trees=shade/fire"},{"cue_hi":"Health of body, peace of mind, study and ease","cue_en":"Health of body, peace of mind, study and ease"},{"cue_hi":"Live unseen, unknown; die unlamented without a stone","cue_en":"Live unseen, unknown; die unlamented without a stone"}]$json$::jsonb,
    $json$[{"step_no":1,"marks":1,"criterion_hi":"कवि (Alexander Pope) व पैतृक भूमि पर संतोषी जीवन का परिचय","criterion_en":"Introduces Alexander Pope and contentment on paternal acres"},{"step_no":2,"marks":1.5,"criterion_hi":"चारों प्राकृतिक उपहारों (दूध, रोटी, वस्त्र, छाँव/आग) का सटीक वर्णन","criterion_en":"Lists herds/milk, fields/bread, flocks/attire, trees/shade & fire"},{"step_no":3,"marks":1.5,"criterion_hi":"स्वास्थ्य, मानसिक शांति, अध्ययन-विश्राम और ध्यान का उल्लेख","criterion_en":"Covers health, peace of mind, sound sleep, study and ease"},{"step_no":4,"marks":1,"criterion_hi":"अंतिम पद की विनम्र इच्छा (unseen, unknown, not a stone)","criterion_en":"Concludes with Pope humble wish to live unseen and die unlamented"}]$json$::jsonb,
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

-- =============================================================================
-- CHAPTER 9: bseb-10-eng-ch9 — Panorama Poetry III: The Empty Heart, Koel & Martha
-- =============================================================================

INSERT INTO public.chapter_notes (
  chapter_id, mindmap_json, sections_json, board_capsule_json, quality_checks_json, status, version
) VALUES (
  'bseb-10-eng-ch9',
  $json${
  "title_hi": "30-सेकंड माइंडमैप: पैनोरमा काव्य III (Thooran · Puran Singh · de la Mare)",
  "title_en": "30-Second Mindmap: Panorama Poetry III (Thooran · Puran Singh · de la Mare)",
  "read_time_seconds": 30,
  "central_node": {
    "id": "eng9-root",
    "label_hi": "Panorama Poetry III",
    "label_en": "Panorama Poetry III (3 Poems)",
    "subtitle_hi": "Periasamy Thooran · Puran Singh · Walter de la Mare",
    "subtitle_en": "The Empty Heart · Koel · Martha"
  },
  "branches": [
    {
      "id": "eng9-b1",
      "label_hi": "1. The Empty Heart (Periasamy Thooran)",
      "label_en": "1. The Empty Heart (Periasamy Thooran)",
      "color": "#1E3A8A",
      "children": [
        {
          "id": "eng9-b1-1",
          "label_hi": "कल्पवृक्ष (Kalpaka) से धनी लोभी व्यक्ति की प्रार्थना",
          "label_en": "Greedy rich man prays to Wish-yielding Tree (Kalpaka)"
        },
        {
          "id": "eng9-b1-2",
          "label_hi": "7 भरे चाँदी के घड़े + 8वाँ आधा भरा घड़ा (सोने का)",
          "label_en": "7 full silver pitchers of gold + 1 eighth half-filled pot"
        },
        {
          "id": "eng9-b1-3",
          "label_hi": "आधा घड़ा भरने की धुन में मृत्यु — श्राप खाली हृदय में है!",
          "label_en": "Dies trying to fill 8th pot — curse is the void in the heart!"
        }
      ]
    },
    {
      "id": "eng9-b2",
      "label_hi": "2. Koel (Puran Singh)",
      "label_en": "2. Koel (Puran Singh)",
      "color": "#059669",
      "children": [
        {
          "id": "eng9-b2-1",
          "label_hi": "आम के हरे पत्तों में छिपी काली कोयल से कवि का संवाद",
          "label_en": "Poet questions black Koel hidden among green mango leaves"
        },
        {
          "id": "eng9-b2-2",
          "label_hi": "प्रेम की अग्नि (fire of love) से पंख झुलसे; \"मेरा प्रियतम कहाँ है?\"",
          "label_en": "Fire of love charred her wings; cries \"Where is my Beloved?\""
        }
      ]
    },
    {
      "id": "eng9-b3",
      "label_hi": "3. Martha (Walter de la Mare)",
      "label_en": "3. Martha (Walter de la Mare)",
      "color": "#D97706",
      "children": [
        {
          "id": "eng9-b3-1",
          "label_hi": "हेज़ल घाटी (hazel glen) में कहानियाँ सुनाती मार्था",
          "label_en": "Martha tells magical stories in the hazel glen"
        },
        {
          "id": "eng9-b3-2",
          "label_hi": "भूरी-धूसर आँखें (clear grey eyes), मुड़े घुटनों पर पतले हाथ",
          "label_en": "Clear grey eyes, slim hands clasped round bended knees"
        },
        {
          "id": "eng9-b3-3",
          "label_hi": "श्रोता बच्चे कोहनियों के बल लेटकर परियाँ व बौने देखते",
          "label_en": "Children rest on elbows watching fairies and gnomes appear"
        }
      ]
    },
    {
      "id": "eng9-b4",
      "label_hi": "4. बोर्ड मैट्रिक प्रमुख बिंदु",
      "label_en": "4. Board High-Yield Takeaways",
      "color": "#7C3AED",
      "children": [
        {
          "id": "eng9-b4-1",
          "label_hi": "पक्के MCQ: 7+1 pitchers, Kalpaka, Mango leaves, Hazel glen, Clear grey eyes",
          "label_en": "Top MCQs: 7+1 pitchers, Kalpaka, Mango leaves, Hazel glen, Grey eyes"
        },
        {
          "id": "eng9-b4-2",
          "label_hi": "संदेश: लोभ का विनाश, प्रेम की तड़प व बचपन की जादुई स्मृति",
          "label_en": "Themes: Ruin of greed, fire of love, magic of childhood tales"
        }
      ]
    }
  ]
}$json$::jsonb,
  $json$[
  {
    "id": "eng9-sec1-thooran",
    "order": 1,
    "heading_hi": "1. The Empty Heart — पेरियासामी थूरन की लोभ-विरोधी कथा-कविता",
    "heading_en": "1. The Empty Heart — Periasamy Thooran Allegory Against Greed",
    "analogy_hi": "सोचिए किसी के पास सात भरे हुए खज़ाने के घड़े हों, पर वह आठवें आधे घड़े को भरने के चक्कर में अपना परिवार, नींद और जान सब गँवा दे! तमिल कवि पेरियासामी थूरन दिखाते हैं कि कमी जेब में नहीं, बल्कि \"रिक्त हृदय (Empty Heart)\" में होती है।",
    "analogy_en": "Imagine receiving seven full pots of gold yet ruining your health and family trying to top up a half-filled eighth pot—Periasamy Thooran proves the curse is not a half-filled purse, but an empty, greedy heart.",
    "visual_diagram": {
      "type": "FLOWCHART",
      "title_hi": "The Empty Heart — लोभ से विनाश तक 4 पड़ाव",
      "title_en": "The Empty Heart — 4 Stages from Greed to Ruin",
      "direction": "TB",
      "steps": [
        {
          "id": "eh-1",
          "label_hi": "1. कल्पवृक्ष (Kalpaka) से प्रार्थना",
          "label_en": "1. Prayer to Wish-Yielding Tree (Kalpaka)",
          "detail_hi": "धनी व्यक्ति पहले से संपन्न था, फिर भी संतुष्ट न होकर उसने कल्पवृक्ष से एक घड़ा सोना माँगा।",
          "detail_en": "Already rich yet discontent, the man prayed to the Kalpaka tree for a pot of gold.",
          "accent": "indigo"
        },
        {
          "id": "eh-2",
          "label_hi": "2. सात भरे + एक आधा घड़ा (7 + 1 Pitchers)",
          "label_en": "2. Seven Full + Eighth Half-Full Pitcher",
          "detail_hi": "कल्पवृक्ष ने सात पूरे चाँदी के घड़े और एक आठवाँ आधा भरा घड़ा दिया।",
          "detail_en": "The tree granted seven glistening full silver pitchers plus a half-filled eighth pot.",
          "accent": "amber"
        },
        {
          "id": "eh-3",
          "label_hi": "3. पागलपन भरी दौड़ व परिवार की उपेक्षा",
          "label_en": "3. Obsessive Toil & Neglect of Family",
          "detail_hi": "आठवाँ घड़ा भरने की सनक में उसने माँ, पत्नी और बच्चों को भुला दिया; मुर्गा बाँग देने से पहले जागता और आधी रात तक काम करता।",
          "detail_en": "Obsessed with filling the eighth pot, he forgot mother, wife, and children, toiling past midnight.",
          "accent": "slate"
        },
        {
          "id": "eh-4",
          "label_hi": "4. अकाल मृत्यु व अमर नैतिक शिक्षा",
          "label_en": "4. Sudden Death & Timeless Moral",
          "detail_hi": "आठवाँ घड़ा भरने से पहले ही वह मर गया — आधा बटुआ बुरा नहीं, खाली हृदय (void in the heart) ही असली अभिशाप है!",
          "detail_en": "He died before filling it: nothing is wrong with a half-filled purse; the void in the heart is the curse!",
          "accent": "emerald"
        }
      ],
      "edges": [
        {
          "from": "eh-1",
          "to": "eh-2"
        },
        {
          "from": "eh-2",
          "to": "eh-3"
        },
        {
          "from": "eh-3",
          "to": "eh-4"
        }
      ]
    },
    "concept_md_hi": "### The Empty Heart के मुख्य तथ्य (Periasamy Thooran)\n- **कवि व अनुवादक:** प्रसिद्ध तमिल कवि **पेरियासामी थूरन (Periasamy Thooran, 1908–1987)**; अंग्रेज़ी अनुवाद **एस. स्वामीनाथन (S. Swaminathan)**।\n- **वरदान का रहस्य:** धनी व्यक्ति ने केवल **एक घड़ा सोना (one pot of gold)** माँगा था, लेकिन **कल्पवृक्ष (Wish-yielding tree / Kalpaka)** ने उसकी परीक्षा लेने के लिए **सात पूरे चाँदी के घड़े** और **आठवाँ आधा भरा घड़ा** दिया।\n- **त्रासद अंत:** आठवें घड़े ने उसके लोभ की आग भड़का दी। उसने सही-गलत सभी तरीकों से धन बटोरा, स्वास्थ्य खोया और घड़ा भरने से पहले ही प्राण त्याग दिए।\n- **अमर पंक्ति (100% BSEB PYQ):** *\"There is nothing wrong with a half-filled purse; 'tis the **void in the heart** that is the curse!\"*",
    "concept_md_en": "### Essential Board Facts from The Empty Heart\n- **Poet & Translator:** Renowned Tamil poet **Periasamy Thooran (1908–1987)**, translated by **S. Swaminathan**.\n- **The Boon:** Though he prayed for **one pot of gold**, the **Wish-yielding Tree (Kalpaka)** gave him **seven full silver pitchers** plus an **eighth half-filled pot**.\n- **Tragic Obsession:** Neglecting mother, wife, children, food, and sleep, he worked before cock-crow till past midnight and died without ever filling that eighth pot.\n- **Closing Moral:** *\"There is nothing wrong with a half-filled purse; 'tis the **void in the heart** that is the curse!\"*",
    "exam_tip_hi": "पक्के MCQ: कितने भरे घड़े? -> **Seven full silver pitchers** · आधा घड़ा कौन-सा था? -> **The eighth pot** · वृक्ष का नाम? -> **Kalpaka (Wish-yielding Tree)**!",
    "exam_tip_en": "Guaranteed MCQs: Full pitchers = **Seven** · Half-filled = **Eighth** · Tree = **Kalpaka (Wish-yielding Tree)**!",
    "glossary_terms": [
      {
        "term_hi": "Void (वॉइड)",
        "term_en": "Void",
        "pronunciation_hi": "वॉइड",
        "definition_hi": "खालीपन या असंतोष की गहरी रिक्तता।",
        "definition_en": "A deep emptiness or hollow lack of contentment."
      },
      {
        "term_hi": "Pitcher (पिचर)",
        "term_en": "Pitcher",
        "pronunciation_hi": "पिचर",
        "definition_hi": "पानी या धन रखने का बड़ा घड़ा/कलश।",
        "definition_en": "A large vessel or pot for holding liquid or gold."
      }
    ],
    "quick_check": {
      "q_hi": "कल्पवृक्ष (Kalpaka) ने धनी व्यक्ति को कुल कितने घड़े दिए थे?",
      "q_en": "How many silver pitchers in total did the Kalpaka tree give the rich man?",
      "answer_hi": "कुल **आठ (8) घड़े** — **सात पूरे भरे हुए** और **आठवाँ आधा भरा हुआ**।",
      "answer_en": "**Eight pitchers** in total — **seven full** and an **eighth half-filled**."
    }
  },
  {
    "id": "eng9-sec2-koel",
    "order": 2,
    "heading_hi": "2. Koel — पूरन सिंह का प्रेम-विरह गीत",
    "heading_en": "2. Koel — Puran Singh Passionate Song of Love",
    "analogy_hi": "बिहार में वसंत आते ही आम के बगीचों (अमराई) में जब मंजर फूटते हैं, तो काली कोयल की तीखी कूक पूरे गाँव में गूँज उठती है! कवि पूरन सिंह पूछते हैं — \"हे काली कोयल, किस बिजली ने तेरे पंख जलाकर कोयले जैसे काले कर दिए?\" कोयल उत्तर देती है — \"प्रेम की आग ने!\"",
    "analogy_en": "Every Bihar spring, the black Koel haunting cry echoes from blossoming mango groves—Puran Singh turns this familiar call into a fiery dialogue about the burning pain of true love.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "Koel — कवि के प्रश्न और कोयल का मार्मिक उत्तर",
      "title_en": "Koel — The Poet Questions & The Koel Fiery Reply",
      "caption_hi": "पूरन सिंह की कविता का प्रश्नोत्तर-आधारित काव्य ढाँचा",
      "caption_en": "Dialogue structure between the poet and the black cuckoo (Koel)",
      "headers_hi": [
        "वक्ता",
        "मुख्य काव्य-बिंब (Poetic Image)",
        "गहरा अर्थ (Meaning)"
      ],
      "headers_en": [
        "Speaker",
        "Key Poetic Image",
        "Deeper Meaning"
      ],
      "rows": [
        {
          "cells_hi": [
            "कवि का प्रश्न 1",
            "What lightning fell? What singed thy wings?",
            "किस बिजली ने तुम्हारे पंखों को झुलसाकर काला कर दिया, फिर भी तुम इतनी तरोताज़ा क्यों हो?"
          ],
          "cells_en": [
            "Poet Q1",
            "What lightning fell? What singed thy wings?",
            "Wonders what turned the Koel coal-black yet left her voice vibrant."
          ]
        },
        {
          "cells_hi": [
            "कवि का प्रश्न 2",
            "Hidden in the mango-leaves, thou singest high-pitched strains!",
            "आम के पत्तों में छिपी तुम्हारी तीखी कूक मेरे हृदय पर चिंगारियाँ बरसाती है।"
          ],
          "cells_en": [
            "Poet Q2",
            "Hidden in the mango-leaves, thou singest high-pitched strains!",
            "Her passionate notes rain sparks of longing on the poet soul."
          ]
        },
        {
          "cells_hi": [
            "कोयल का उत्तर",
            "The Fire of Love has charred my wings — Where is my Beloved?",
            "प्रेम की अग्नि ने मेरे पंख जला दिए हैं; आम के मंजर देखकर मेरी व्याकुलता और बढ़ जाती है।"
          ],
          "cells_en": [
            "Koel Reply",
            "The Fire of Love has charred my wings — Where is my Beloved?",
            "Explains that longing for her Beloved burns her heart whenever mango blossoms appear."
          ]
        }
      ]
    },
    "concept_md_hi": "### Koel कविता के मुख्य परीक्षा बिंदु (Puran Singh, 1881–1931)\n- **कवि:** **पूरन सिंह (Puran Singh)** — प्रसिद्ध पंजाबी व अंग्रेज़ी कवि।\n- **परिवेश:** कोयल **आम के हरे पत्तों (mango leaves)** में छिपकर गा रही है। चारों ओर **आम के मंजर (mango blossoms)** खिले हैं और गुलाब दहक रहे हैं।\n- **कोयल के काले रंग का काव्यात्मक कारण:** कवि पूछते हैं कि उसे किस बिजली ने झुलसा दिया (`singed thy wings`) और कौन-सी आग उसे तरोताज़ा रखते हुए भी जला रही है (`fresh, yet charred`)। कोयल बताती है कि **प्रेम की आग (The Fire of Love)** ने उसके पंख जलाकर काले कर दिए हैं!\n- **कोयल की बेचैनी:** वसंत में खिले आम के मंजर देखकर कोयल अपने प्रियतम को याद कर तड़प उठती है और बार-बार पुकारती है — **\"Where is my Beloved?\"**",
    "concept_md_en": "### Core Board Points from Koel (Puran Singh, 1881–1931)\n- **Poet:** **Puran Singh**, renowned Punjabi and English lyric poet.\n- **Setting:** The black **Koel** hides among lush green **mango leaves**, pouring out high-pitched fiery notes that wake the poet soul and set roses ablaze.\n- **Why Her Wings Are Charred:** The poet asks what lightning singed her wings; the Koel replies that the **Fire of Love** has charred her wings.\n- **Cause of Restlessness:** Seeing the blooming **mango blossoms** intensifies her longing as she cries relentlessly: **\"Where is my Beloved?\"**",
    "exam_tip_hi": "पक्के MCQ: कोयल कहाँ छिपी है? -> **In mango leaves** · पंख किसने जलाए? -> **The Fire of Love** · बेचैनी किससे बढ़ती है? -> **Sight of mango blossoms**!",
    "exam_tip_en": "Guaranteed MCQs: Hiding place = **mango leaves** · What charred her wings? -> **Fire of Love** · Trigger = **mango blossoms**!",
    "glossary_terms": [
      {
        "term_hi": "Charred (चार्ड)",
        "term_en": "Charred",
        "pronunciation_hi": "चार्ड",
        "definition_hi": "आग से जलकर कोयले जैसा काला हो जाना।",
        "definition_en": "Burnt black by intense fire."
      },
      {
        "term_hi": "Singed (सिंज्ड)",
        "term_en": "Singed",
        "pronunciation_hi": "सिंज्ड",
        "definition_hi": "हल्का झुलसा हुआ।",
        "definition_en": "Slightly burnt or scorched at the edges."
      }
    ],
    "quick_check": {
      "q_hi": "पूरन सिंह की कविता के अनुसार कोयल के पंख किस कारण जलकर काले हो गए हैं?",
      "q_en": "According to Puran Singh poem, what has charred the Koel wings?",
      "answer_hi": "**प्रेम की अग्नि (The Fire of Love)** ने।",
      "answer_en": "**The Fire of Love**."
    }
  },
  {
    "id": "eng9-sec3-martha",
    "order": 3,
    "heading_hi": "3. Martha — वाल्टर डी ला मेयर की जादुई कथा-स्मृति",
    "heading_en": "3. Martha — Walter de la Mare Dreamy World of Storytelling",
    "analogy_hi": "बचपन में दादी या नानी के पास बैठकर परियों और राजा-रानी की कहानियाँ सुनते हुए जैसे पूरी दुनिया थम जाती थी, ठीक वैसा ही जादुई वातावरण कवि ने \"हेज़ल घाटी\" में कहानी सुनाती मार्था के माध्यम से रचा है।",
    "analogy_en": "Just like losing track of time while listening to a grandparent childhood tales under evening skies, Walter de la Mare recreates the spellbinding magic of Martha storytelling in the hazel glen.",
    "visual_diagram": {
      "type": "SVG_DIAGRAM",
      "title_hi": "Martha — मार्था का रूप-चित्रण और कथा-जादू (Walter de la Mare)",
      "title_en": "Martha — Visual Portrait & Enchantment (Walter de la Mare)",
      "caption_hi": "हेज़ल घाटी में मार्था की मुद्रा, आँखें, श्रोता बच्चे और परियों का स्वप्न-लोक",
      "caption_en": "Martha posture, clear grey eyes, captivated children, and dreamlike fairies",
      "viewBox": "0 0 640 230",
      "elements": [
        {
          "kind": "rect",
          "x": 20,
          "y": 20,
          "width": 190,
          "height": 85,
          "rx": 10,
          "fill": "#EEF2FF",
          "stroke": "#1E3A8A",
          "strokeWidth": 2
        },
        {
          "kind": "label",
          "x": 115,
          "y": 48,
          "text_hi": "स्थान व आरंभ",
          "text_en": "Setting & Opening",
          "fill": "#1E3A8A",
          "fontSize": 13,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 115,
          "y": 74,
          "text_hi": "Hazel glen · \"Once upon a time\"",
          "text_en": "Hazel glen · \"Once upon a time\"",
          "fill": "#334155",
          "fontSize": 11,
          "anchor": "middle"
        },
        {
          "kind": "rect",
          "x": 225,
          "y": 20,
          "width": 190,
          "height": 85,
          "rx": 10,
          "fill": "#ECFDF5",
          "stroke": "#059669",
          "strokeWidth": 2
        },
        {
          "kind": "label",
          "x": 320,
          "y": 48,
          "text_hi": "मार्था का रूप (Portrait)",
          "text_en": "Martha Portrait",
          "fill": "#065F46",
          "fontSize": 13,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 320,
          "y": 74,
          "text_hi": "Clear grey eyes · Slim hands",
          "text_en": "Clear grey eyes · Slim hands",
          "fill": "#334155",
          "fontSize": 11,
          "anchor": "middle"
        },
        {
          "kind": "rect",
          "x": 430,
          "y": 20,
          "width": 190,
          "height": 85,
          "rx": 10,
          "fill": "#FEF3C7",
          "stroke": "#D97706",
          "strokeWidth": 2
        },
        {
          "kind": "label",
          "x": 525,
          "y": 48,
          "text_hi": "मुग्ध श्रोता बच्चे",
          "text_en": "Spellbound Listeners",
          "fill": "#B45309",
          "fontSize": 13,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 525,
          "y": 74,
          "text_hi": "कोहनियों के बल लेटकर सुनना",
          "text_en": "Sitting at ease on elbows",
          "fill": "#334155",
          "fontSize": 11,
          "anchor": "middle"
        },
        {
          "kind": "rect",
          "x": 95,
          "y": 134,
          "width": 450,
          "height": 74,
          "rx": 12,
          "fill": "#F5F3FF",
          "stroke": "#7C3AED",
          "strokeWidth": 2
        },
        {
          "kind": "label",
          "x": 320,
          "y": 164,
          "text_hi": "जादुई प्रभाव: परियाँ (Fairies) व बौने (Gnomes) हरी रोशनी से निकलते",
          "text_en": "Magic Effect: Fairies & Gnomes steal out of leaf-green light",
          "fill": "#5B21B6",
          "fontSize": 13,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 320,
          "y": 188,
          "text_hi": "ऊँचे आकाश में बादल थम जाते और मार्था की सुंदरता स्वप्न-सी धुँधला जाती",
          "text_en": "Clouds stand still high in the sky as her beauty fades into a dream",
          "fill": "#334155",
          "fontSize": 11,
          "anchor": "middle"
        },
        {
          "kind": "arrow",
          "x1": 320,
          "y1": 105,
          "x2": 320,
          "y2": 132,
          "stroke": "#7C3AED",
          "strokeWidth": 2
        }
      ]
    },
    "concept_md_hi": "### Martha कविता के मुख्य परीक्षा तथ्य (Walter de la Mare, 1873–1956)\n- **कवि:** **वाल्टर डी ला मेयर (Walter de la Mare)** — बचपन, स्वप्न और रहस्य के प्रसिद्ध अंग्रेज़ी कवि।\n- **कहानी का स्थान व आरंभ:** मार्था **हेज़ल की हरी घाटी (hazel glen)** में हर कहानी इस जादुई वाक्य से शुरू करती थी — **\"Once... once upon a time...\"**।\n- **मार्था का रूप-सौंदर्य:** उसकी **साफ़ भूरी-धूसर आँखें (clear grey eyes)** थीं, उसके **पतले हाथ (slim hands)** उसके मुड़े हुए घुटनों के चारों ओर लिपटे रहते थे, उसकी ठोड़ी शांत और सिर छोटा व सुंदर था।\n- **श्रोताओं पर प्रभाव:** बच्चे अपनी **कोहनियों के बल लेटकर (lounging on their elbows)** मंत्रमुग्ध होकर उसे देखते। जैसे-जैसे उसकी आवाज़ गूँजती, पत्तियों की हरी रोशनी में **परियाँ (fairies)** और **बौने (gnomes)** जीवंत हो उठते और आकाश में बादल मानो ठहर जाते!",
    "concept_md_en": "### Essential Facts from Martha (Walter de la Mare, 1873–1956)\n- **Poet:** **Walter de la Mare**, celebrated English poet of childhood wonder and mystery.\n- **Setting & Opening:** Martha told enchanting tales in the **hazel glen**, always beginning with **\"Once... once upon a time...\"**.\n- **Physical Portrait:** She had **clear grey eyes**, **slim hands** clasped round her **bended knees**, a quiet chin, and a grave, small lovely head.\n- **Magical Atmosphere:** Children sat resting on their **elbows**, staring in silent wonder while **fairies and gnomes** seemed to steal out of the leaf-green light and clouds stood still overhead.",
    "exam_tip_hi": "पक्के मैट्रिक MCQ: स्थान = **Hazel glen** · आँखों का रंग = **Clear grey eyes** · क्या प्रकट होते थे? -> **Fairies and gnomes** · हाथ कहाँ रहते थे? -> **Clasped round her bended knees**!",
    "exam_tip_en": "Guaranteed MCQs: Place = **hazel glen** · Eye colour = **clear grey** · Creatures = **fairies and gnomes** · Hands = **clasped round bended knees**!",
    "glossary_terms": [
      {
        "term_hi": "Glen (ग्लेन)",
        "term_en": "Glen",
        "pronunciation_hi": "ग्लेन",
        "definition_hi": "पहाड़ियों या पेड़ों के बीच की शांत, संकरी हरी घाटी।",
        "definition_en": "A quiet, narrow green valley among hills or trees."
      },
      {
        "term_hi": "Gnomes (नोम्स)",
        "term_en": "Gnomes",
        "pronunciation_hi": "नोम्स",
        "definition_hi": "लोककथाओं के छोटे काल्पनिक जादुई बौने जीव।",
        "definition_en": "Tiny mythical fairy-tale creatures believed to guard woods or earth."
      }
    ],
    "quick_check": {
      "q_hi": "मार्था की आँखों का रंग कैसा था और वह कहानियाँ कहाँ सुनाती थी?",
      "q_en": "What colour were Martha eyes, and where did she tell her stories?",
      "answer_hi": "उसकी **साफ़ भूरी-धूसर आँखें (clear grey eyes)** थीं और वह **हेज़ल घाटी (hazel glen)** में कहानियाँ सुनाती थी।",
      "answer_en": "She had **clear grey eyes**, and she told stories in the **hazel glen**."
    }
  },
  {
    "id": "eng9-sec4-compare",
    "order": 4,
    "heading_hi": "4. तीनों कविताओं का तुलनात्मक चार्ट एवं 5-अंक सारांश फ़ॉर्मूला",
    "heading_en": "4. Comparison Matrix & 5-Mark Summary Formulas (Poetry III)",
    "analogy_hi": "इन तीनों कविताओं के कवि, प्रतीक और केंद्रीय संदेश को एक तालिका में संजो लेने से अंतिम-क्षण की दोहराई 30 सेकंड में हो जाती है।",
    "analogy_en": "This side-by-side matrix makes last-minute revision of all three Chapter 9 poems fast and mistake-free.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "Panorama Poetry III — मास्टर तुलना तालिका",
      "title_en": "Panorama Poetry III — Master Comparison Matrix",
      "caption_hi": "कवि, प्रमुख प्रतीक और मूल शिक्षा का एक-नज़र सार",
      "caption_en": "Poets, imagery, and themes across all three poems in Chapter 9",
      "headers_hi": [
        "कविता",
        "कवि",
        "प्रमुख प्रतीक / पात्र",
        "केंद्रीय संदेश"
      ],
      "headers_en": [
        "Poem",
        "Poet",
        "Key Symbol / Motif",
        "Central Message"
      ],
      "rows": [
        {
          "cells_hi": [
            "The Empty Heart",
            "पेरियासामी थूरन (तमिल)",
            "कल्पवृक्ष, 7 भरे + 8वाँ आधा घड़ा",
            "लोभ मनुष्य को नष्ट कर देता है; संतोष ही सच्चा धन है।"
          ],
          "cells_en": [
            "The Empty Heart",
            "Periasamy Thooran (Tamil)",
            "Kalpaka tree, 7 full + 8th half pot",
            "Insatiable greed destroys life; the curse is an empty heart."
          ]
        },
        {
          "cells_hi": [
            "Koel",
            "पूरन सिंह (पंजाबी-अंग्रेज़ी)",
            "आम के पत्ते, मंजर, प्रेम की अग्नि",
            "सच्चे प्रेम की विरह-अग्नि में जलती कोयल की भावपूर्ण पुकार।"
          ],
          "cells_en": [
            "Koel",
            "Puran Singh (Punjabi-English)",
            "Mango leaves, blossoms, Fire of Love",
            "Passionate longing of true love burning within the black Koel."
          ]
        },
        {
          "cells_hi": [
            "Martha",
            "वाल्टर डी ला मेयर (इंग्लैंड)",
            "हेज़ल घाटी, भूरी आँखें, परियाँ व बौने",
            "बचपन की जादुई कथा-वाचन कला और स्वप्निल स्मृतियाँ।"
          ],
          "cells_en": [
            "Martha",
            "Walter de la Mare (England)",
            "Hazel glen, grey eyes, fairies & gnomes",
            "Enchanting power of childhood storytelling and wistful memory."
          ]
        }
      ]
    },
    "concept_md_hi": "### 5-अंक सारांश सूत्र (Poetry III)\n- **The Empty Heart:** Periasamy Thooran tells of a greedy rich man granted seven full gold pitchers and an eighth half-filled pot by the Kalpaka tree; obsessed with filling the eighth pot, he neglects his family and dies, proving the void in the heart is the real curse.\n- **Koel:** Puran Singh asks the black cuckoo hidden in mango leaves what charred her wings; she answers that the Fire of Love burned her wings and blooming mango blossoms deepen her cry for her Beloved.\n- **Martha:** Walter de la Mare recalls Martha telling enchanting tales beginning \"Once upon a time\" in the hazel glen, her clear grey eyes and voice summoning fairies and gnomes for spellbound children.",
    "concept_md_en": "### 5-Mark Summary Formulas (Poetry III)\n- **The Empty Heart:** Thooran warns against greed through a rich man who receives seven full pitchers and an eighth half-filled pot from the Kalpaka tree, killing himself trying to fill it.\n- **Koel:** Puran Singh portrays the black Koel hidden among mango leaves crying for her Beloved because the Fire of Love has charred her wings.\n- **Martha:** De la Mare captures Martha storytelling spell in the hazel glen, where her clear grey eyes and quiet voice bring fairies and gnomes alive before dreamy children.",
    "exam_tip_hi": "ध्यान दें: **Walter de la Mare** की कविता Class 10 में *Martha* है (जबकि Class 12 में *An Epitaph*) — दोनों में उनका स्वप्निल रहस्यवाद समान है!",
    "exam_tip_en": "Remember: In Class 10 Panorama, **Walter de la Mare** is the poet of **Martha**!",
    "glossary_terms": [
      {
        "term_hi": "Allegory (ऐलिगरी)",
        "term_en": "Allegory",
        "pronunciation_hi": "ऐलिगरी",
        "definition_hi": "नैतिक शिक्षा देने वाली रूपक-कथा।",
        "definition_en": "A symbolic story teaching a clear moral truth."
      },
      {
        "term_hi": "Tranquil (ट्रैंक्विल)",
        "term_en": "Tranquil",
        "pronunciation_hi": "ट्रैंक्विल",
        "definition_hi": "अत्यंत शांत, सौम्य और निश्चल।",
        "definition_en": "Deeply calm, peaceful, and undisturbed."
      }
    ],
    "quick_check": {
      "q_hi": "'The Empty Heart' कविता का तमिल से अंग्रेज़ी में अनुवाद किसने किया है?",
      "q_en": "Who translated 'The Empty Heart' from Tamil into English?",
      "answer_hi": "**एस. स्वामीनाथन (S. Swaminathan)** ने।",
      "answer_en": "**S. Swaminathan**."
    }
  },
  {
    "id": "eng9-sec5-translation",
    "order": 5,
    "heading_hi": "5. पंक्ति-दर-पंक्ति मूल काव्यांश व सरल हिंदी अनुवाद (Panorama Poetry III)",
    "heading_en": "5. Line-by-Line Stanza Translation & Decoding (Panorama Poetry III)",
    "analogy_hi": "इन छह मूल काव्यांशों का सीधा हिंदी अनुवाद समझ लेने से किसी भी पंक्ति पर आधारित MCQ या व्याख्या तुरंत बन जाएगी।",
    "analogy_en": "Mastering these six original poetic extracts with Hindi meanings ensures complete clarity for both MCQs and explanations.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "Panorama Poetry III — प्रमुख मूल पंक्तियाँ व सरल हिंदी अनुवाद",
      "title_en": "Panorama Poetry III — Original Extracts & Translations",
      "caption_hi": "तीनों कविताओं की 6 सबसे महत्वपूर्ण पंक्तियाँ और उनका सरल अर्थ",
      "caption_en": "Six core extracts from Thooran, Puran Singh, and Walter de la Mare",
      "headers_hi": [
        "कविता",
        "मूल अंग्रेज़ी पंक्तियाँ",
        "सरल हिंदी अनुवाद व भावार्थ"
      ],
      "headers_en": [
        "Poem",
        "Original English Lines",
        "Simple Meaning"
      ],
      "rows": [
        {
          "cells_hi": [
            "The Empty Heart",
            "The man was rich, but not content. / Morning, noon, and night he went / To the Wish-yielding Tree and prayed: / O Kalpaka, I seek your aid!",
            "वह व्यक्ति धनी था, पर संतुष्ट नहीं था। सुबह, दोपहर और रात वह कल्पवृक्ष के पास जाकर प्रार्थना करता: हे कल्पक, मेरी सहायता करो!"
          ],
          "cells_en": [
            "The Empty Heart",
            "The man was rich, but not content. / Morning, noon, and night he went / To the Wish-yielding Tree and prayed: / O Kalpaka, I seek your aid!",
            "Introduces the rich yet dissatisfied man begging the Kalpaka tree."
          ]
        },
        {
          "cells_hi": [
            "The Empty Heart",
            "There is nothing wrong with a half-filled purse; / It is the void in the heart that is the curse!",
            "आधे भरे बटुए में कोई दोष नहीं है; वास्तव में हृदय का खालीपन (असंतोष) ही सबसे बड़ा अभिशाप है!"
          ],
          "cells_en": [
            "The Empty Heart",
            "There is nothing wrong with a half-filled purse; / It is the void in the heart that is the curse!",
            "Concluding moral identifying inner greed—not poverty—as the true curse."
          ]
        },
        {
          "cells_hi": [
            "Koel",
            "Koel! What lightning fell? What singed thy wings? / What keeps thee fresh, yet charred?",
            "हे कोयल! कौन-सी बिजली गिरी? किसने तुम्हारे पंख झुलसा दिए? कौन-सी चीज़ तुम्हें तरोताज़ा रखते हुए भी जलाती है?"
          ],
          "cells_en": [
            "Koel",
            "Koel! What lightning fell? What singed thy wings? / What keeps thee fresh, yet charred?",
            "Opening question marveling at the Koel coal-black wings and lively song."
          ]
        },
        {
          "cells_hi": [
            "Koel",
            "The Fire of Love has charred my wings, and made me anew. / I am restless! Where is my Beloved?",
            "प्रेम की अग्नि ने मेरे पंख जला दिए हैं और मुझे नया रूप दिया है। मैं व्याकुल हूँ! मेरा प्रियतम कहाँ है?"
          ],
          "cells_en": [
            "Koel",
            "The Fire of Love has charred my wings, and made me anew. / I am restless! Where is my Beloved?",
            "The Koel reveals love fiery pain as the source of her restless cry."
          ]
        },
        {
          "cells_hi": [
            "Martha",
            "Once... once upon a time... / Over and over again, / Martha would tell us her stories, / In the hazel glen.",
            "एक बार... एक समय की बात है... बार-बार मार्था हमें हेज़ल की घाटी में अपनी कहानियाँ सुनाया करती थी।"
          ],
          "cells_en": [
            "Martha",
            "Once... once upon a time... / Over and over again, / Martha would tell us her stories, / In the hazel glen.",
            "Opening stanza setting the nostalgic storytelling mood in the hazel glen."
          ]
        },
        {
          "cells_hi": [
            "Martha",
            "Hers were those clear grey eyes / You watch, and the story seems / Told by their beautifulness / Tranquil as dreams.",
            "उसकी वे साफ़ भूरी-धूसर आँखें थीं जिन्हें देखते हुए लगता मानो कहानी स्वयं उनके स्वप्निल सौंदर्य द्वारा कही जा रही हो।"
          ],
          "cells_en": [
            "Martha",
            "Hers were those clear grey eyes / You watch, and the story seems / Told by their beautifulness / Tranquil as dreams.",
            "Shows how Martha serene grey eyes cast a dreamlike spell over listeners."
          ]
        }
      ]
    },
    "concept_md_hi": "### भाषा और भाव का सूक्ष्म अवलोकन\n- **The Empty Heart:** तुकांत दोहों (rhyming couplets) की तेज़ गति लोभी व्यक्ति की बेचैन दौड़ को जीवंत करती है।\n- **Koel:** आग, बिजली, चिंगारी (`sparks`) और दहकते गुलाब (`roses on fire`) के बिंब प्रेम की तीव्रता दर्शाते हैं।\n- **Martha:** कोमल स्वर, थमे हुए बादल (`clouds stood still`) और पत्तियों की हरी रोशनी (`leaf-green light`) बचपन की मीठी यादों को जादुई बनाते हैं।",
    "concept_md_en": "### Style & Imagery Notes\n- **The Empty Heart:** Brisk rhyming couplets mirror the greedy man frantic race toward ruin.\n- **Koel:** Fiery imagery (lightning, sparks, charred wings, roses on fire) conveys intense love.\n- **Martha:** Soft musical rhythm, still clouds, and leaf-green light create a timeless dreamscape.",
    "exam_tip_hi": "बोर्ड प्रश्न में `sparks` (चिंगारियाँ) किसकी कूक से बरसती हैं? -> **Koel's high-pitched strains**!",
    "exam_tip_en": "Detail tip: In *Koel*, her high-pitched strains rain **sparks** on the poet soul and set **roses on fire**!",
    "glossary_terms": [
      {
        "term_hi": "Strains (स्ट्रेन्स)",
        "term_en": "Strains",
        "pronunciation_hi": "स्ट्रेन्स",
        "definition_hi": "गीत या संगीत की मधुर तानें / स्वर-लहरी।",
        "definition_en": "Melodic notes or passages of song."
      },
      {
        "term_hi": "Wistful (विस्टफ़ुल)",
        "term_en": "Wistful",
        "pronunciation_hi": "विस्टफ़ुल",
        "definition_hi": "मीठी उदासी और बीते समय की याद से भरा।",
        "definition_en": "Filled with gentle, nostalgic longing for the past."
      }
    ],
    "quick_check": {
      "q_hi": "मार्था कहानी सुनाते समय अपने पतले हाथ कहाँ रखती थी?",
      "q_en": "Where did Martha clasp her slim hands while telling her stories?",
      "answer_hi": "अपने **मुड़े हुए घुटनों के चारों ओर (round her bended knees)**।",
      "answer_en": "**Clasped round her bended knees**."
    }
  },
  {
    "id": "eng9-sec6-exercises",
    "order": 6,
    "heading_hi": "6. संपूर्ण पाठ्यपुस्तक अभ्यास प्रश्नोत्तर एवं BSEB PYQs (Panorama Poetry III)",
    "heading_en": "6. Complete Panorama Part-2 Textbook Q&A & BSEB PYQs (Panorama Poetry III)",
    "analogy_hi": "तीनों कविताओं के सभी पाठ्यपुस्तक अभ्यास प्रश्न और बिहार बोर्ड PYQs यहाँ संक्षिप्त व सटीक रूप में दिए गए हैं।",
    "analogy_en": "All textbook comprehension exercises and BSEB PYQs for Chapter 9 are organized below for rapid mastery.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "Panorama Poetry III — संपूर्ण अभ्यास व PYQ उत्तर बैंक",
      "title_en": "Panorama Poetry III — Complete Q&A & PYQ Bank",
      "caption_hi": "तीनों कविताओं के मुख्य पाठ्यपुस्तक व बोर्ड प्रश्नों के मॉडल उत्तर",
      "caption_en": "Exam-ready answers for all three poems in Chapter 9",
      "headers_hi": [
        "कविता",
        "पाठ्यपुस्तक / BSEB प्रश्न",
        "सटीक परीक्षा उत्तर"
      ],
      "headers_en": [
        "Poem",
        "Textbook / BSEB Question",
        "Model Exam Answer"
      ],
      "rows": [
        {
          "cells_hi": [
            "The Empty Heart",
            "Why was the rich man not happy despite his wealth?",
            "क्योंकि उसके हृदय में असंतोष व लोभ का खालीपन था; वह और अधिक सोना चाहता था।"
          ],
          "cells_en": [
            "The Empty Heart",
            "Why was the rich man not happy despite his wealth?",
            "Because greed left a void in his heart and he craved ever more gold."
          ]
        },
        {
          "cells_hi": [
            "The Empty Heart",
            "What did the Wish-yielding Tree give him?",
            "कल्पवृक्ष ने उसे सात पूरे भरे चाँदी के घड़े और आठवाँ आधा भरा घड़ा दिया।"
          ],
          "cells_en": [
            "The Empty Heart",
            "What did the Wish-yielding Tree give him?",
            "The Kalpaka tree gave him seven full silver pitchers and an eighth half-filled pot."
          ]
        },
        {
          "cells_hi": [
            "Koel",
            "Why is the Koel praised as restless in the poem?",
            "क्योंकि आम के मंजर देखकर उसे अपने प्रियतम की याद सताती है और वह व्याकुल होकर पुकारती है।"
          ],
          "cells_en": [
            "Koel",
            "Why is the Koel restless in the poem?",
            "Because the sight of blooming mango blossoms intensifies her longing for her Beloved."
          ]
        },
        {
          "cells_hi": [
            "Koel",
            "What happens to the roses when the Koel sings?",
            "कोयल के भावपूर्ण गीत की चिंगारियों से गुलाब मानो प्रेम की आग से दहक उठते हैं।"
          ],
          "cells_en": [
            "Koel",
            "What happens to the roses when the Koel sings?",
            "The Koel fiery song rains sparks and sets the roses metaphorically on fire."
          ]
        },
        {
          "cells_hi": [
            "Martha",
            "How did the children sit while listening to Martha?",
            "बच्चे घास में अपनी कोहनियों के बल आराम से लेटकर मंत्रमुग्ध होकर मार्था को देखते रहते थे।"
          ],
          "cells_en": [
            "Martha",
            "How did the children sit while listening to Martha?",
            "They sat at ease lounging on their elbows, staring at her in silent wonder."
          ]
        },
        {
          "cells_hi": [
            "Martha",
            "What magical beings appeared in Martha stories?",
            "उसकी कहानियों में हरी रोशनी के बीच परियाँ (fairies) और बौने (gnomes) प्रकट होते प्रतीत होते थे।"
          ],
          "cells_en": [
            "Martha",
            "What magical beings appeared in Martha stories?",
            "Fairies and gnomes seemed to steal out of the leaf-green light in her stories."
          ]
        }
      ]
    },
    "concept_md_hi": "### पाठ्यपुस्तक शब्द-भंडार व वर्तनी (Chapter 9)\n- **Correct Spellings (BSEB PYQ):** `pitcher`, `glistening`, `lightning`, `blossoms`, `restless`, `tranquil`, `beautifulness`, `gnomes`.\n- **Antonyms:** `rich × poor`, `content × discontent`, `full × empty`, `fresh × stale`, `quiet × noisy`, `beautiful × ugly`.",
    "concept_md_en": "### Textbook Spellings & Antonyms (Chapter 9)\n- **BSEB Spellings:** `pitcher`, `glistening`, `lightning`, `blossoms`, `restless`, `tranquil`, `gnomes`.\n- **Antonyms:** `rich × poor`, `content × discontent`, `full × empty`, `quiet × noisy`.",
    "exam_tip_hi": "ध्यान रखें: `lightning` (आकाशीय बिजली, बीच में 'e' नहीं!) और `gnomes` (शुरुआती 'g' silent है!) बिहार बोर्ड की पसंदीदा स्पेलिंग हैं।",
    "exam_tip_en": "Spelling check: `lightning` (no 'e' after t!) and `gnomes` (silent initial g)!",
    "glossary_terms": [
      {
        "term_hi": "Glistening (ग्लिस्निंग)",
        "term_en": "Glistening",
        "pronunciation_hi": "ग्लिस्निंग",
        "definition_hi": "चमकता या दमकता हुआ (चाँदी के घड़ों के लिए)।",
        "definition_en": "Shining brightly with reflected light."
      },
      {
        "term_hi": "Blossoms (ब्लॉसम्स)",
        "term_en": "Blossoms",
        "pronunciation_hi": "ब्लॉसम्स",
        "definition_hi": "पेड़ों पर खिलने वाले ताज़े फूल या आम के मंजर।",
        "definition_en": "Fresh flowers blooming on trees, such as mango blossoms."
      }
    ],
    "quick_check": {
      "q_hi": "'The Empty Heart' में धनी व्यक्ति किस समय काम शुरू करता था और कब तक करता रहता था?",
      "q_en": "In 'The Empty Heart', from what time till when did the greedy man toil to fill the eighth pot?",
      "answer_hi": "**मुर्गे की बाँग से पहले (before cock-crow)** से लेकर **आधी रात के बाद (past midnight)** तक।",
      "answer_en": "From **before cock-crow** until **past midnight**."
    }
  }
]$json$::jsonb,
  $json${
  "important_formulas": [],
  "key_dates_or_facts": [
    {
      "tag": "The Empty Heart",
      "fact_hi": "कवि: Periasamy Thooran (तमिल) · अनुवादक: S. Swaminathan · 7 भरे + 8वाँ आधा घड़ा · Kalpaka वृक्ष",
      "fact_en": "Poet: Periasamy Thooran · Translator: S. Swaminathan · 7 full + 8th half pot · Kalpaka tree"
    },
    {
      "tag": "Koel",
      "fact_hi": "कवि: Puran Singh · आम के पत्तों में छिपी कोयल · Fire of Love से झुलसे पंख · \"Where is my Beloved?\"",
      "fact_en": "Poet: Puran Singh · Hidden in mango leaves · Fire of Love charred wings · \"Where is my Beloved?\""
    },
    {
      "tag": "Martha",
      "fact_hi": "कवि: Walter de la Mare · स्थान: Hazel glen · Clear grey eyes · Slim hands · Fairies & gnomes",
      "fact_en": "Poet: Walter de la Mare · Setting: Hazel glen · Clear grey eyes · Slim hands · Fairies & gnomes"
    }
  ],
  "common_bseb_mistakes": [
    {
      "mistake_hi": "आधे भरे घड़े को सातवाँ घड़ा लिख देना।",
      "mistake_en": "Calling the half-filled pot the seventh pot.",
      "fix_hi": "सटीक गिनती याद रखें: **सात (7) पूरे भरे घड़े** थे और **आठवाँ (8th) घड़ा आधा भरा** था!",
      "fix_en": "Keep the exact count: **seven (7) full pitchers** plus an **eighth (8th) half-filled pot**!"
    },
    {
      "mistake_hi": "मार्था की आँखों का रंग नीला या काला लिख देना।",
      "mistake_en": "Writing blue or black for Martha eye colour.",
      "fix_hi": "कविता की सटीक पंक्ति: **\"clear grey eyes\"** (साफ़ भूरी-धूसर आँखें)!",
      "fix_en": "Exact poem phrase: **\"clear grey eyes\"**!"
    }
  ],
  "high_yield_pyq_topics": [
    {
      "topic_hi": "The Empty Heart — लोभ और आठवें घड़े की कथा",
      "topic_en": "The Empty Heart — Greed & The Eighth Pot",
      "years": [
        "2021",
        "2023",
        "2024"
      ],
      "expected_marks": 5
    },
    {
      "topic_hi": "Koel — कोयल के काले पंख व बेचैनी का कारण",
      "topic_en": "Koel — Charred Wings & Restlessness",
      "years": [
        "2022",
        "2024"
      ],
      "expected_marks": 2
    },
    {
      "topic_hi": "Martha — रूप-वर्णन और कथा-वाचन का जादू",
      "topic_en": "Martha — Portrait & Storytelling Spell",
      "years": [
        "2021",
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
  'bseb-10-eng-ch9',
  3,
  'छात्र पेरियासामी थूरन की लोभ-विरोधी कथा, पूरन सिंह के कोयल गीत और वाल्टर डी ला मेयर की मार्था कविता का भावार्थ, प्रतीक और बोर्ड उत्तर स्पष्ट कर सकेंगे।',
  'Students will explain the moral of greed in The Empty Heart, fiery love imagery in Koel, and dreamy storytelling in Martha, excelling on Matric questions.',
  $json$[
  {
    "period_no": 1,
    "duration_mins": 40,
    "phase_hi": "पीरियड 1: The Empty Heart — 7+1 घड़ों का ब्लैकबोर्ड चित्र व नैतिक संवाद",
    "phase_en": "Period 1: The Empty Heart — 7+1 Pitchers Board Sketch & Moral",
    "teacher_action_hi": "ब्लैकबोर्ड पर 7 भरे और 1 आधा भरा घड़ा बनाकर कहानी सुनाएँ। अंतिम दोहे (\"void in the heart\") का सस्वर वाचन कराएँ।",
    "teacher_action_en": "Draw 7 full pots and 1 half-filled pot on the chalkboard, narrate the greedy man fate, and recite the closing moral aloud.",
    "student_check_hi": "पूछें: \"धनी व्यक्ति ने अपने परिवार व स्वास्थ्य को किसके चक्कर में खो दिया?\"",
    "student_check_en": "Ask: \"What obsession made the rich man neglect his family and health?\""
  },
  {
    "period_no": 2,
    "duration_mins": 40,
    "phase_hi": "पीरियड 2: Koel — वसंत के आम्र-बगीचे का संदर्भ व संवाद पाठ",
    "phase_en": "Period 2: Koel — Bihar Mango Grove Hook & Dialogue Recitation",
    "teacher_action_hi": "बिहार के आम के बागों में कोयल की कूक से जोड़कर पाठ शुरू करें। एक पंक्ति समूह (कवि) और दूसरा समूह (कोयल) बनकर कविता पढ़वाएँ।",
    "teacher_action_en": "Connect to Bihar spring mango groves; split class into Poet and Koel groups for choral dialogue reading.",
    "student_check_hi": "पूछें: \"कोयल के अनुसार उसके पंख किस आग से झुलसकर काले हुए हैं?\"",
    "student_check_en": "Check: \"What fire charred the Koel wings according to her reply?\""
  },
  {
    "period_no": 3,
    "duration_mins": 40,
    "phase_hi": "पीरियड 3: Martha — कथा-स्मृति चर्चा व तीनों कविताओं का PYQ टेस्ट",
    "phase_en": "Period 3: Martha — Storytelling Reflection & Combined PYQ Quiz",
    "teacher_action_hi": "छात्रों से उनकी बचपन की पसंदीदा कहानी पूछें, फिर मार्था के रूप-वर्णन (hazel glen, clear grey eyes, slim hands) को बोर्ड पर रेखांकित करें और 10 PYQ हल कराएँ।",
    "teacher_action_en": "Ask students about favorite childhood stories, map Martha visual details on the board, and run a 10-question mixed PYQ check.",
    "student_check_hi": "पूछें: \"मार्था अपनी कहानियाँ कहाँ और किन शब्दों से शुरू करती थी?\"",
    "student_check_en": "Ask: \"Where and with what exact words did Martha begin her stories?\""
  }
]$json$::jsonb,
  $json$[
  {
    "heading_hi": "ब्लैकबोर्ड काव्य बॉक्स — Panorama Poetry III",
    "heading_en": "Blackboard Poetry Box — Panorama Poetry III",
    "points_hi": [
      "1. The Empty Heart (Periasamy Thooran): Kalpaka Tree | 7 Full + 8th Half Pot | Curse = Void in the heart",
      "2. Koel (Puran Singh): Hidden in mango leaves | Charred by Fire of Love | Mango blossoms -> \"Where is my Beloved?\"",
      "3. Martha (Walter de la Mare): Hazel glen | Clear grey eyes | Slim hands on knees | Fairies & gnomes"
    ],
    "points_en": [
      "1. The Empty Heart (Periasamy Thooran): Kalpaka Tree | 7 Full + 8th Half Pot | Curse = Void in the heart",
      "2. Koel (Puran Singh): Hidden in mango leaves | Charred by Fire of Love | Mango blossoms -> \"Where is my Beloved?\"",
      "3. Martha (Walter de la Mare): Hazel glen | Clear grey eyes | Slim hands on knees | Fairies & gnomes"
    ]
  }
]$json$::jsonb,
  $json$[
  {
    "title_hi": "5-मिनट \"तीन कविताएँ, तीन संदेश\" जोड़ी अभ्यास",
    "title_en": "5-Minute \"Three Poems, Three Lessons\" Pair Drill",
    "materials_hi": "केवल नोटबुक व पेंसिल",
    "materials_en": "Notebooks and pencils only",
    "steps_hi": "दो-दो छात्र आपस में एक-एक शब्द बोलें (\"Kalpaka\", \"Charred\", \"Hazel glen\", \"Eighth pot\", \"Grey eyes\") और साथी 5 सेकंड में कविता, कवि व अर्थ बताए।",
    "steps_en": "In pairs, one student says a cue word (\"Kalpaka\", \"Charred\", \"Hazel glen\"); the partner names the poem, poet, and fact within 5 seconds."
  }
]$json$::jsonb,
  $json$[
  {
    "level": "FOUNDATION",
    "task_hi": "Void, Pitcher, Charred, Singed, Glen और Gnomes के अर्थ लिखकर प्रत्येक से एक वाक्य बनाएँ।",
    "task_en": "Write meanings and one simple sentence each for Void, Pitcher, Charred, Singed, Glen, and Gnomes."
  },
  {
    "level": "BOARD",
    "task_hi": "मार्था के रूप-सौंदर्य और उसके कहानी सुनाने के ढंग का वर्णन 4 सरल वाक्यों में करें।",
    "task_en": "Describe Martha appearance and manner of storytelling in 4 simple sentences."
  },
  {
    "level": "CHALLENGE",
    "task_hi": "\"The Empty Heart\" कविता का 5-अंकीय सारांश लिखकर स्पष्ट करें कि सच्चा अभिशाप क्या है।",
    "task_en": "Write a 5-mark summary of \"The Empty Heart\" explaining why the void in the heart is the real curse."
  }
]$json$::jsonb,
  $json$[
  {
    "misconception_hi": "छात्र लिखते हैं कि कल्पवृक्ष ने धनी व्यक्ति को केवल एक घड़ा सोना दिया।",
    "misconception_en": "Students write the tree gave only one pot of gold.",
    "correction_hi": "अंतर स्पष्ट करें: उसने **एक घड़ा माँगा था**, पर कल्पवृक्ष ने **सात पूरे भरे और आठवाँ आधा भरा घड़ा** दिया!",
    "correction_en": "Clarify: He **asked for one**, but the tree granted **seven full silver pitchers plus a half-filled eighth pot**!"
  },
  {
    "misconception_hi": "छात्र कोयल के काले रंग का कारण केवल धूप या मौसम लिख देते हैं।",
    "misconception_en": "Students attribute the Koel black colour to sunlight.",
    "correction_hi": "कविता के अनुसार स्पष्ट लिखें: **प्रेम की अग्नि (The Fire of Love)** ने कोयल के पंख झुलसाकर काले कर दिए हैं।",
    "correction_en": "Cite the poem directly: **The Fire of Love** has charred the Koel wings."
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
    '10000018-0009-4000-8000-000000000001', 'bseb-10-eng', 'bseb-10-eng-ch9', 'Poets Flashcard', 'PRACTICE', 'FLASHCARD', 'FOUNDATION', 'BSEB 2023',
    'Panorama Poetry III की तीनों कविताओं के कवि और मुख्य प्रतीक बताएँ।',
    'Name the three poets of Panorama Poetry III and their core motifs.',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "FLASHCARD",
  "front_hi": "The Empty Heart, Koel और Martha के कवि व प्रमुख प्रतीक बताएँ।",
  "front_en": "Give the poets and motifs of The Empty Heart, Koel, and Martha.",
  "back_hi": "1. Periasamy Thooran (Kalpaka व 8वाँ आधा घड़ा) · 2. Puran Singh (प्रेम की अग्नि व आम के मंजर) · 3. Walter de la Mare (हेज़ल घाटी व परियाँ)।",
  "back_en": "1. Periasamy Thooran (Kalpaka & 8th half pot) · 2. Puran Singh (Fire of Love & mango blossoms) · 3. Walter de la Mare (Hazel glen & fairies).",
  "pronunciation_hi": "पेरियासामी थूरन · पूरन सिंह · वाल्टर डी ला मेयर",
  "mnemonic_hi": "ट्रिक: Thooran (Tree/Greed) -> Puran Singh (Prem/Koel) -> de la Mare (Dream/Martha)!",
  "mnemonic_en": "Hook: Thooran (Tree/Greed) -> Puran Singh (Koel/Love) -> de la Mare (Martha/Dreams)!"
}$json$::jsonb,
    true
  ),
  (
    '10000018-0009-4000-8000-000000000002', 'bseb-10-eng', 'bseb-10-eng-ch9', 'Vocabulary Flashcard', 'PRACTICE', 'FLASHCARD', 'FOUNDATION', NULL,
    'Charred और Glen का उच्चारण व अर्थ बताएँ।',
    'Give the pronunciation and meaning of Charred and Glen.',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "FLASHCARD",
  "front_hi": "Charred और Glen शब्दों का उच्चारण व अर्थ बताएँ।",
  "front_en": "Give the pronunciation and meaning of \"Charred\" and \"Glen\".",
  "back_hi": "Charred (चार्ड) = आग से जलकर काला पड़ा हुआ · Glen (ग्लेन) = शांत, संकरी हरी घाटी (जैसे hazel glen)।",
  "back_en": "Charred = burnt black by fire · Glen = quiet, narrow green valley.",
  "pronunciation_hi": "चार्ड · ग्लेन",
  "mnemonic_hi": "Koel wings = Charred · Martha stories = Hazel glen!",
  "mnemonic_en": "Koel wings = Charred · Martha stories = Hazel glen!"
}$json$::jsonb,
    true
  ),
  (
    '10000018-0009-4000-8000-000000000003', 'bseb-10-eng', 'bseb-10-eng-ch9', 'Poetry III Match', 'PRACTICE', 'MATCH_PAIRS', 'FOUNDATION', 'BSEB 2024',
    'स्तंभ A को स्तंभ B के सही काव्यात्मक तथ्य से मिलाएँ:',
    'Match each item in Column A with its correct match in Column B:',
    NULL, NULL,
    'Kalpaka, Fire of Love, Clear grey eyes और Fairies & gnomes को सही कविता से जोड़ें।', 'Match Kalpaka, Fire of Love, clear grey eyes, and fairies & gnomes.',
    'Kalpaka = कल्पवृक्ष (The Empty Heart); Fire of Love = कोयल के पंख; Clear grey eyes = मार्था की आँखें; Mango leaves = कोयल का आश्रय।', 'Kalpaka = Wish-yielding Tree; Fire of Love = charred Koel wings; Clear grey eyes = Martha; Mango leaves = where Koel hides.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "MATCH_PAIRS",
  "instruction_hi": "सही जोड़े मिलाएँ",
  "instruction_en": "Match each Poetry III element accurately",
  "pairs": [
    {
      "id": "e9-m1",
      "left_hi": "Kalpaka (कल्पवृक्ष)",
      "left_en": "Kalpaka",
      "right_hi": "इच्छा पूर्ण करने वाला वृक्ष (The Empty Heart)",
      "right_en": "Wish-yielding Tree in The Empty Heart"
    },
    {
      "id": "e9-m2",
      "left_hi": "The Fire of Love",
      "left_en": "The Fire of Love",
      "right_hi": "जिसने कोयल के पंख झुलसाकर काले कर दिए",
      "right_en": "What charred the Koel wings"
    },
    {
      "id": "e9-m3",
      "left_hi": "Clear Grey Eyes",
      "left_en": "Clear Grey Eyes",
      "right_hi": "कहानी सुनाती मार्था की सुंदर शांत आँखें",
      "right_en": "Martha serene storytelling eyes"
    },
    {
      "id": "e9-m4",
      "left_hi": "Green Mango Leaves",
      "left_en": "Green Mango Leaves",
      "right_hi": "जहाँ छिपकर काली कोयल ऊँचे सुर में गाती है",
      "right_en": "Where the black Koel hides and sings"
    }
  ]
}$json$::jsonb,
    true
  ),
  (
    '10000018-0009-4000-8000-000000000004', 'bseb-10-eng', 'bseb-10-eng-ch9', 'Sentence Builder 1', 'PRACTICE', 'SENTENCE_BUILDER', 'FOUNDATION', NULL,
    'सही अंग्रेज़ी वाक्य बनाएँ: "प्रेम की आग ने कोयल के पंख जला दिए हैं।"',
    'Build the line: "The fire of love has charred her wings"',
    NULL, NULL,
    'एकवचन "The fire of love" के साथ "has + V3 (charred)" आता है।', 'Singular subject "The fire of love" takes Present Perfect "has charred".',
    'सही वाक्य: "The fire of love has charred her wings"।', 'Correct sentence: "The fire of love has charred her wings".',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SENTENCE_BUILDER",
  "prompt_hi": "प्रेम की आग ने उसके पंख झुलसा दिए हैं।",
  "prompt_en": "Assemble the Koel iconic answer",
  "grammar_formula": "The + Noun + of + Noun + has + V3 + Possessive + Plural Noun",
  "tokens": [
    "The",
    "fire",
    "of",
    "love",
    "has",
    "charred",
    "her",
    "wings"
  ],
  "distractors": [
    "have",
    "char"
  ],
  "correct_sentence": "The fire of love has charred her wings",
  "pronunciation_hi": "द फ़ायर ऑफ़ लव हैज़ चार्ड हर विंग्ज़"
}$json$::jsonb,
    true
  ),
  (
    '10000018-0009-4000-8000-000000000005', 'bseb-10-eng', 'bseb-10-eng-ch9', 'Sentence Builder 2', 'PRACTICE', 'SENTENCE_BUILDER', 'BOARD', NULL,
    'सही वाक्य सजाएँ: "मार्था हेज़ल घाटी में कहानियाँ सुनाती थी।"',
    'Build the sentence: "Martha told her stories in the hazel glen"',
    NULL, NULL,
    'Past tense "told" के बाद "her stories" और स्थान के लिए "in the hazel glen" आएगा।', 'Follow S + V2 (told) + Object (her stories) + Place (in the hazel glen).',
    'सही वाक्य: "Martha told her stories in the hazel glen"।', 'Correct sentence: "Martha told her stories in the hazel glen".',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SENTENCE_BUILDER",
  "prompt_hi": "मार्था हेज़ल घाटी में अपनी कहानियाँ सुनाती थी।",
  "prompt_en": "Build the central scene of Walter de la Mare poem",
  "grammar_formula": "Subject + V2 + Possessive + Noun + in + the + Noun Phrase",
  "tokens": [
    "Martha",
    "told",
    "her",
    "stories",
    "in",
    "the",
    "hazel",
    "glen"
  ],
  "distractors": [
    "tells",
    "at"
  ],
  "correct_sentence": "Martha told her stories in the hazel glen",
  "pronunciation_hi": "मार्था टोल्ड हर स्टोरीज़ इन द हेज़ल ग्लेन"
}$json$::jsonb,
    true
  ),
  (
    '10000018-0009-4000-8000-000000000006', 'bseb-10-eng', 'bseb-10-eng-ch9', 'BSEB Moral Lab', 'PRACTICE', 'SCENARIO_LAB', 'BOARD', 'BSEB 2024',
    '"What does the poet mean by saying the void in the heart is the curse?" का सर्वश्रेष्ठ 2-अंकीय उत्तर चुनें:',
    'Choose the best 2-mark BSEB answer to "What does Periasamy Thooran mean by saying the void in the heart is the curse?":',
    NULL, NULL,
    'आधा बटुआ नहीं बल्कि मन का अंतहीन लोभ और असंतोष ही विनाश का कारण है।', 'Focus on endless greed and inner discontent rather than lack of money.',
    'कवि बताते हैं कि सीमित धन (आधा बटुआ) कोई समस्या नहीं है; असली अभिशाप हृदय का अंतहीन लोभ और असंतोष है, जो धनी व्यक्ति को भी नष्ट कर देता है।', 'A half-filled purse is harmless; the real curse is insatiable greed and discontent inside the heart, which ruined even a rich man.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SCENARIO_LAB",
  "variant": "WRITING_TEMPLATE",
  "scene_title_hi": "बोर्ड उत्तर जाँच: खाली हृदय का अभिशाप",
  "scene_title_en": "Board Answer Check: The Void in the Heart",
  "prompt_hi": "पूरे 2/2 अंक दिलाने वाला सटीक उत्तर चुनें:",
  "prompt_en": "Select the answer that strictly meets the BSEB 2-mark rubric:",
  "scene_diagram": null,
  "choices": [
    {
      "id": "c1",
      "icon": "FileText",
      "label_hi": "कवि का आशय है कि सीमित धन (आधा बटुआ) बुरा नहीं है; असली अभिशाप हृदय में छिपा अंतहीन लोभ और असंतोष है, जिसने सात घड़े सोने के बाद भी धनी व्यक्ति के प्राण ले लिए।",
      "label_en": "The poet means there is no harm in limited wealth (a half-filled purse); the true curse is insatiable greed and discontent in the heart, which destroyed the rich man despite seven full gold pitchers."
    },
    {
      "id": "c2",
      "icon": "PenTool",
      "label_hi": "कवि कहते हैं कि कल्पवृक्ष ने गलती से घड़ों में पत्थर भर दिए थे।",
      "label_en": "The poet says the Kalpaka tree accidentally filled the pitchers with stones."
    },
    {
      "id": "c3",
      "icon": "MessageSquare",
      "label_hi": "कवि का आशय है कि धनी व्यक्ति को और अधिक परिश्रम कर आठवाँ घड़ा भर लेना चाहिए था।",
      "label_en": "The poet advises the rich man to work harder to fill the eighth pot."
    },
    {
      "id": "c4",
      "icon": "List",
      "label_hi": "कवि के अनुसार निर्धन होना ही जीवन का सबसे बड़ा और एकमात्र दुख है।",
      "label_en": "According to the poet, having a half-filled purse is the greatest curse."
    }
  ],
  "correct_choice_id": "c1"
}$json$::jsonb,
    true
  ),
  (
    '10000018-0009-4000-8000-000000000007', 'bseb-10-eng', 'bseb-10-eng-ch9', 'Empty Heart Poet', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB 2023',
    '"The Empty Heart" कविता के मूल कवि कौन हैं?',
    'Who is the poet of "The Empty Heart"?',
    $json$[{"key":"A","text_hi":"पेरियासामी थूरन (Periasamy Thooran)","text_en":"Periasamy Thooran"},{"key":"B","text_hi":"पूरन सिंह","text_en":"Puran Singh"},{"key":"C","text_hi":"विद्यापति","text_en":"Vidyapati"},{"key":"D","text_hi":"अलेक्जेंडर पोप","text_en":"Alexander Pope"}]$json$::jsonb, 'A',
    'प्रसिद्ध तमिल कवि जिनकी रचना का अनुवाद एस. स्वामीनाथन ने किया।', 'Renowned Tamil poet translated by S. Swaminathan.',
    '"The Empty Heart" प्रसिद्ध तमिल कवि पेरियासामी थूरन की रचना है।', 'Periasamy Thooran composed "The Empty Heart".',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000018-0009-4000-8000-000000000008', 'bseb-10-eng', 'bseb-10-eng-ch9', 'Koel Poet MCQ', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB 2024',
    '"Koel" कविता किस कवि द्वारा रचित है?',
    'Who wrote the poem "Koel"?',
    $json$[{"key":"A","text_hi":"दुर्गा प्रसाद पांडा","text_en":"Durga Prasad Panda"},{"key":"B","text_hi":"पूरन सिंह (Puran Singh)","text_en":"Puran Singh"},{"key":"C","text_hi":"वाल्टर डी ला मेयर","text_en":"Walter de la Mare"},{"key":"D","text_hi":"लक्ष्मी प्रसाद देवकोटा","text_en":"Laxmi Prasad Devkota"}]$json$::jsonb, 'B',
    'पंजाबी और अंग्रेज़ी के प्रसिद्ध भावुक कवि।', 'Celebrated Punjabi and English lyric poet.',
    '"Koel" पूरन सिंह द्वारा रचित भावपूर्ण कविता है।', 'Puran Singh authored the poem "Koel".',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000018-0009-4000-8000-000000000009', 'bseb-10-eng', 'bseb-10-eng-ch9', 'Martha Poet MCQ', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB 2023',
    '"Martha" कविता के रचयिता कौन हैं?',
    'Who is the poet of "Martha"?',
    $json$[{"key":"A","text_hi":"विलियम कूपर","text_en":"William Cowper"},{"key":"B","text_hi":"अलेक्जेंडर पोप","text_en":"Alexander Pope"},{"key":"C","text_hi":"वाल्टर डी ला मेयर (Walter de la Mare)","text_en":"Walter de la Mare"},{"key":"D","text_hi":"लियो टॉल्स्टॉय","text_en":"Leo Tolstoy"}]$json$::jsonb, 'C',
    'बचपन और स्वप्न-लोक के प्रसिद्ध अंग्रेज़ी कवि।', 'Famous English poet of childhood dreams and mystery.',
    '"Martha" वाल्टर डी ला मेयर द्वारा रचित प्रसिद्ध कविता है।', 'Walter de la Mare composed "Martha".',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000018-0009-4000-8000-000000000010', 'bseb-10-eng', 'bseb-10-eng-ch9', 'Eighth Pot MCQ', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2024',
    'कल्पवृक्ष ने धनी व्यक्ति को सात भरे हुए घड़ों के साथ कौन-सा आधा भरा घड़ा दिया था?',
    'Along with seven full silver pitchers, which pot did the Kalpaka tree give half-filled?',
    $json$[{"key":"A","text_hi":"पाँचवाँ घड़ा","text_en":"The fifth pot"},{"key":"B","text_hi":"छठा घड़ा","text_en":"The sixth pot"},{"key":"C","text_hi":"दसवाँ घड़ा","text_en":"The tenth pot"},{"key":"D","text_hi":"आठवाँ घड़ा (The eighth pot)","text_en":"The eighth pot"}]$json$::jsonb, 'D',
    'सात पूरे घड़ों के ठीक बाद वाला घड़ा!', 'The pot immediately following the seven full pitchers.',
    'सात भरे हुए चाँदी के घड़ों के साथ आठवाँ घड़ा (eighth pot) आधा भरा था, जिसे भरने की सनक में उसकी मृत्यु हो गई।', 'The Kalpaka tree gave seven full silver pitchers and a half-filled eighth pot.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000018-0009-4000-8000-000000000011', 'bseb-10-eng', 'bseb-10-eng-ch9', 'Koel Hiding Place', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2023',
    'पूरन सिंह की कविता में काली कोयल कहाँ छिपी हुई गा रही है?',
    'Where does the black Koel conceal herself while singing in Puran Singh poem?',
    $json$[{"key":"A","text_hi":"आम के पत्तों में (In mango leaves)","text_en":"Among mango leaves"},{"key":"B","text_hi":"बरगद की जड़ों में","text_en":"Under banyan roots"},{"key":"C","text_hi":"कमल के तालाब में","text_en":"In a lotus pond"},{"key":"D","text_hi":"बर्फ़ की पहाड़ियों में","text_en":"In snowy hills"}]$json$::jsonb, 'A',
    'वसंत में मंजर वाले वृक्ष के हरे पत्तों में!', 'Hidden among the green leaves of the tree bearing blossoms in spring.',
    'कोयल आम के हरे पत्तों (mango leaves) में छिपकर ऊँचे सुर में गाती है।', 'The Koel is concealed among green mango leaves.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000018-0009-4000-8000-000000000012', 'bseb-10-eng', 'bseb-10-eng-ch9', 'Martha Setting MCQ', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2024',
    'मार्था बच्चों को अपनी जादुई कहानियाँ किस स्थान पर सुनाती थी?',
    'Where did Martha tell her enchanting stories to the children?',
    $json$[{"key":"A","text_hi":"शहर के पुस्तकालय में","text_en":"In the city library"},{"key":"B","text_hi":"हेज़ल घाटी में (In the hazel glen)","text_en":"In the hazel glen"},{"key":"C","text_hi":"समुद्र के किनारे","text_en":"By the seashore"},{"key":"D","text_hi":"विद्यालय के मैदान में","text_en":"In the school ground"}]$json$::jsonb, 'B',
    'कविता की चौथी पंक्ति याद करें: "In the ______."', 'Recall line 4 of the poem.',
    'मार्था बच्चों को हेज़ल की शांत घाटी (in the hazel glen) में कहानियाँ सुनाती थी।', 'Martha told her stories in the hazel glen.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000018-0009-4000-8000-000000000013', 'bseb-10-eng', 'bseb-10-eng-ch9', 'Koel Restlessness MCQ', 'PRACTICE', 'MCQ', 'TOPPER', 'BSEB 2024',
    'कविता के अनुसार किस दृश्य को देखकर कोयल की व्याकुलता और अधिक बढ़ जाती है?',
    'According to "Koel", the sight of what intensifies the Koel fire of longing?',
    $json$[{"key":"A","text_hi":"सूखे रेगिस्तान","text_en":"Dry deserts"},{"key":"B","text_hi":"बर्फ़ के पहाड़","text_en":"Snowy mountains"},{"key":"C","text_hi":"आम के मंजर (Mango blossoms)","text_en":"Mango blossoms"},{"key":"D","text_hi":"शहर की इमारतें","text_en":"Tall city buildings"}]$json$::jsonb, 'C',
    'वसंत में आम के पेड़ों पर खिलने वाले सुगंधित फूल।', 'Fragrant spring flowers blooming on mango trees.',
    'आम के मंजर (mango blossoms) देखकर कोयल के मन में प्रियतम से मिलने की व्याकुलता और भड़क उठती है।', 'The sight of mango blossoms fires the Koel restlessness as she calls for her Beloved.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000018-0009-4000-8000-000000000014', 'bseb-10-eng', 'bseb-10-eng-ch9', 'Martha Eyes MCQ', 'PRACTICE', 'MCQ', 'TOPPER', 'BSEB 2023',
    'वाल्टर डी ला मेयर ने मार्था की आँखों का रंग कैसा बताया है?',
    'How does Walter de la Mare describe the colour of Martha eyes?',
    $json$[{"key":"A","text_hi":"गहरी काली","text_en":"Deep black"},{"key":"B","text_hi":"चमकीली नीली","text_en":"Bright blue"},{"key":"C","text_hi":"सुनहरी भूरी","text_en":"Golden brown"},{"key":"D","text_hi":"साफ़ भूरी-धूसर (Clear grey)","text_en":"Clear grey"}]$json$::jsonb, 'D',
    'पंक्ति: "Hers were those ______ eyes."', 'Recall the exact two-word description before "eyes".',
    'कविता की पंक्ति के अनुसार मार्था की आँखें साफ़ भूरी-धूसर ("clear grey eyes") थीं।', 'De la Mare writes: "Hers were those clear grey eyes".',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000018-0009-4000-8000-000000000015', 'bseb-10-eng', 'bseb-10-eng-ch9', 'Exam Pool: Kalpaka Tree', 'EXAM_ONLY', 'MCQ', 'BOARD', 'BSEB 2023',
    '"The Empty Heart" में धनी व्यक्ति ने किस इच्छा-पूर्ति वृक्ष से प्रार्थना की थी?',
    'To which Wish-yielding Tree did the rich man pray in "The Empty Heart"?',
    $json$[{"key":"A","text_hi":"कल्पक / कल्पवृक्ष (Kalpaka)","text_en":"Kalpaka"},{"key":"B","text_hi":"नीम का पेड़","text_en":"Neem tree"},{"key":"C","text_hi":"देवदार वृक्ष","text_en":"Cedar tree"},{"key":"D","text_hi":"खजूर का पेड़","text_en":"Palm tree"}]$json$::jsonb, 'A',
    'भारतीय परंपरा का प्रसिद्ध इच्छा-पूर्ति वृक्ष।', 'Traditional Indian Wish-yielding Tree named in the opening stanza.',
    'धनी व्यक्ति ने कल्पक (Kalpaka / Wish-yielding Tree) से सोने के घड़े की प्रार्थना की थी।', 'He prayed morning, noon, and night to the Kalpaka (Wish-yielding Tree).',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000018-0009-4000-8000-000000000016', 'bseb-10-eng', 'bseb-10-eng-ch9', 'Exam Pool: Koel Wings', 'EXAM_ONLY', 'MCQ', 'BOARD', 'BSEB 2024',
    'कोयल के अनुसार उसके पंख किस कारण जलकर काले हो गए हैं?',
    'According to the Koel own reply, what has charred her wings?',
    $json$[{"key":"A","text_hi":"जंगल की आग","text_en":"A forest wildfire"},{"key":"B","text_hi":"प्रेम की अग्नि (The Fire of Love)","text_en":"The Fire of Love"},{"key":"C","text_hi":"ग्रीष्म की लू","text_en":"Summer heatwaves"},{"key":"D","text_hi":"चिमनी का धुआँ","text_en":"Chimney smoke"}]$json$::jsonb, 'B',
    'कोयल विरह में अपने प्रियतम को पुकार रही है।', 'Recall the emotional fire burning inside her heart.',
    'कोयल उत्तर देती है कि प्रेम की अग्नि (The Fire of Love) ने उसके पंख जलाकर काले कर दिए हैं।', 'The Koel replies that the Fire of Love has charred her wings.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000018-0009-4000-8000-000000000017', 'bseb-10-eng', 'bseb-10-eng-ch9', 'Exam Pool: Martha Creatures', 'EXAM_ONLY', 'MCQ', 'TOPPER', 'BSEB 2022',
    'मार्था की कहानियों के दौरान पत्तियों की हरी रोशनी से कौन-से जादुई पात्र निकलते प्रतीत होते थे?',
    'During Martha stories, which magical creatures seemed to steal out of the leaf-green light?',
    $json$[{"key":"A","text_hi":"सिंह और बाघ","text_en":"Lions and tigers"},{"key":"B","text_hi":"राजा और सैनिक","text_en":"Kings and soldiers"},{"key":"C","text_hi":"परियाँ और बौने (Fairies and gnomes)","text_en":"Fairies and gnomes"},{"key":"D","text_hi":"मछलियाँ और हंस","text_en":"Fishes and swans"}]$json$::jsonb, 'C',
    'लोककथाओं के दो प्रसिद्ध छोटे जादुई जीव याद करें।', 'Recall the two classic fairy-tale beings named in stanza 4.',
    'मार्था की कहानियों के जादू से परियाँ और बौने (fairies and gnomes) हरी रोशनी में जीवंत हो उठते थे।', 'Fairies and gnomes seemed to steal out in the leaf-green light as Martha spoke.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000018-0009-4000-8000-000000000018', 'bseb-10-eng', 'bseb-10-eng-ch9', 'Exam Pool: Pitchers Metal', 'EXAM_ONLY', 'MCQ', 'TOPPER', 'BSEB 2024',
    '"The Empty Heart" में कल्पवृक्ष द्वारा दिए गए सात चमकदार घड़े किस धातु के बने थे (जिनमें सोना भरा था)?',
    'In "The Empty Heart", the seven glistening pitchers filled with gold coins were made of:',
    $json$[{"key":"A","text_hi":"लोहा (Iron)","text_en":"Iron"},{"key":"B","text_hi":"मिट्टी (Clay)","text_en":"Clay"},{"key":"C","text_hi":"ताँबा (Copper)","text_en":"Copper"},{"key":"D","text_hi":"चाँदी (Silver)","text_en":"Silver"}]$json$::jsonb, 'D',
    'कविता की पंक्ति: "Seven ______ pitchers were now with him."', 'Recall the precious white metal paired with "pitchers".',
    'कल्पवृक्ष ने सोने के सिक्कों से भरे सात चमकदार चाँदी के घड़े (seven silver pitchers) दिए थे।', 'The tree granted seven glistening silver pitchers brimming with gold coins.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000018-0009-4000-8000-000000000019', 'bseb-10-eng', 'bseb-10-eng-ch9', 'Martha Portrait 2M', 'PRACTICE', 'SHORT_2M', 'BOARD', 'BSEB 2023',
    'वाल्टर डी ला मेयर की कविता "Martha" के आधार पर मार्था के रूप-रंग और कहानी सुनाने की शैली का वर्णन करें।',
    'Describe Martha appearance and storytelling manner based on Walter de la Mare poem "Martha".',
    NULL, NULL,
    'हेज़ल घाटी, साफ़ भूरी आँखें, मुड़े घुटनों पर पतले हाथ और परियों-बौनों का जादुई वातावरण लिखें।', 'Mention hazel glen, clear grey eyes, slim hands on bended knees, and her dreamy storytelling spell.',
    NULL, NULL,
    'मार्था **हेज़ल की हरी घाटी (hazel glen)** में *"Once... once upon a time..."* कहकर कहानियाँ सुनाती थी। उसकी **साफ़ भूरी-धूसर आँखें (clear grey eyes)** थीं और वह अपने **पतले हाथ मुड़े हुए घुटनों पर** रखकर शांत भाव से बोलती थी। उसकी जादुई आवाज़ से बच्चे मंत्रमुग्ध हो जाते थे और हरी रोशनी में परियाँ व बौने सजीव लगने लगते थे।', 'Martha told enchanting tales in the **hazel glen**, always starting with *"Once... once upon a time..."*. She had **clear grey eyes**, a quiet lovely face, and sat with her **slim hands clasped round her bended knees**. Her dreamy voice spellbound the children, making fairies and gnomes seem alive in the leaf-green light.',
    $json$[{"cue_hi":"Hazel glen + \"Once upon a time\"","cue_en":"Hazel glen + \"Once upon a time\""},{"cue_hi":"Clear grey eyes + slim hands on bended knees","cue_en":"Clear grey eyes + slim hands on bended knees"}]$json$::jsonb,
    $json$[{"step_no":1,"marks":1,"criterion_hi":"मार्था के रूप (clear grey eyes, slim hands on bended knees) का वर्णन","criterion_en":"Describes Martha clear grey eyes and slim hands on knees"},{"step_no":2,"marks":1,"criterion_hi":"हेज़ल घाटी में कहानी सुनाने व श्रोताओं पर जादुई प्रभाव का उल्लेख","criterion_en":"Mentions hazel glen setting and magical spell on children"}]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000018-0009-4000-8000-000000000020', 'bseb-10-eng', 'bseb-10-eng-ch9', 'Empty Heart 5M', 'PRACTICE', 'LONG_5M', 'TOPPER', 'BSEB 2024',
    'पेरियासामी थूरन की कविता "The Empty Heart" का सारांश लिखें और सिद्ध करें कि अंतहीन लोभ मनुष्य को विनाश की ओर ले जाता है।',
    'Write the summary of Periasamy Thooran "The Empty Heart" and show how insatiable greed leads to human ruin.',
    NULL, NULL,
    'धनी व्यक्ति की असंतुष्टि, कल्पवृक्ष से 7 भरे + 8वाँ आधा घड़ा मिलना, परिवार की उपेक्षा, अकाल मृत्यु और अंतिम संदेश लिखें।', 'Trace the rich man prayer to Kalpaka, 7+1 pitchers, obsessive toil, sudden death, and the closing moral.',
    NULL, NULL,
    '**"The Empty Heart"** प्रसिद्ध तमिल कवि **पेरियासामी थूरन** की सशक्त नैतिक कविता है (अंग्रेज़ी अनुवाद: एस. स्वामीनाथन), जो अंतहीन लोभ के विनाशकारी परिणाम को दर्शाती है।

कविता का नायक पहले से धनी था, पर संतुष्ट नहीं था। उसने **कल्पवृक्ष (Kalpaka / Wish-yielding Tree)** से एक घड़ा सोने की प्रार्थना की। कल्पवृक्ष ने उसे सोने से भरे **सात चमकदार चाँदी के घड़े** और साथ में एक **आठवाँ आधा भरा घड़ा** प्रदान किया। सात भरे घड़ों से खुश होने के बजाय, वह उस आधे भरे आठवें घड़े को भरने के पागलपन में डूब गया।

उसने अपनी माँ, पत्नी और बच्चों को भुला दिया, मुर्गे की बाँग से पहले जागकर आधी रात के बाद तक हर सही-गलत ढंग से धन बटोरता रहा। निरंतर थकान व चिंता से उसका स्वास्थ्य टूट गया और आठवाँ घड़ा भरने से पहले ही वह मर गया। कवि अमर संदेश देते हैं — **आधे भरे बटुए में कोई दोष नहीं, बल्कि हृदय का खालीपन (void in the heart) ही वास्तविक अभिशाप है।**', '**"The Empty Heart"** by Tamil poet **Periasamy Thooran** (translated by S. Swaminathan) is a powerful moral allegory illustrating how insatiable greed destroys human happiness and life.

Although already wealthy, a greedy man was never content and prayed to the **Kalpaka (Wish-yielding Tree)** for a pot of gold. The tree granted him **seven glistening silver pitchers** brimming with gold coins, along with an **eighth pot only half-filled**. Instead of rejoicing over seven full pots, the man became obsessed with filling the half-empty eighth pot.

Blinded by greed, he neglected his mother, wife, and children, toiling recklessly from before cock-crow until past midnight and trying every trick to gather gold. Exhausted in body and soul, he died before the eighth pitcher was ever filled. The poet concludes memorably: **there is nothing wrong with a half-filled purse; it is the void in the heart that is the real curse.**',
    $json$[{"cue_hi":"Periasamy Thooran · Kalpaka (Wish-yielding Tree)","cue_en":"Periasamy Thooran · Kalpaka (Wish-yielding Tree)"},{"cue_hi":"7 full silver pitchers + 8th half-filled pot","cue_en":"7 full silver pitchers + 8th half-filled pot"},{"cue_hi":"Neglected family, worked day & night, died unfulfilled","cue_en":"Neglected family, worked day & night, died unfulfilled"},{"cue_hi":"Moral: Void in the heart is the real curse","cue_en":"Moral: Void in the heart is the real curse"}]$json$::jsonb,
    $json$[{"step_no":1,"marks":1,"criterion_hi":"कवि (Periasamy Thooran) व लोभी धनी व्यक्ति की कल्पवृक्ष से प्रार्थना","criterion_en":"Introduces Periasamy Thooran and prayer to Kalpaka tree"},{"step_no":2,"marks":1.5,"criterion_hi":"सात भरे चाँदी के घड़े व आठवें आधे घड़े का वरदान","criterion_en":"Describes seven full pitchers and half-filled eighth pot"},{"step_no":3,"marks":1.5,"criterion_hi":"परिवार की उपेक्षा, दिन-रात परिश्रम व अकाल मृत्यु का वर्णन","criterion_en":"Explains obsession, family neglect, and untimely death"},{"step_no":4,"marks":1,"criterion_hi":"अंतिम नैतिक शिक्षा (\"void in the heart is the curse\")","criterion_en":"Concludes with the exact moral on inner greed"}]$json$::jsonb,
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

-- =============================================================================
-- CHAPTER 10: bseb-10-eng-ch10 — Panorama English Reader (Complete Supplementary Book — All 7 Stories)
-- =============================================================================

INSERT INTO public.chapter_notes (
  chapter_id, mindmap_json, sections_json, board_capsule_json, quality_checks_json, status, version
) VALUES (
  'bseb-10-eng-ch10',
  $json${
  "title_hi": "30-सेकंड माइंडमैप: पैनोरमा इंग्लिश रीडर (सभी 7 पाठ)",
  "title_en": "30-Second Mindmap: Panorama English Reader (All 7 Lessons)",
  "read_time_seconds": 30,
  "central_node": {
    "id": "eng10-root",
    "label_hi": "Panorama Reader (7 पाठ)",
    "label_en": "Panorama Reader (7 Lessons)",
    "subtitle_hi": "BSEB कक्षा 10 पूरक पुस्तक — 100% कवरेज",
    "subtitle_en": "BSEB Class 10 Supplementary Book — Full Coverage"
  },
  "branches": [
    {
      "id": "eng10-b1",
      "label_hi": "1. January Night & Allergy",
      "label_en": "1. January Night & Allergy",
      "color": "#1E3A8A",
      "children": [
        {
          "id": "eng10-b1-1",
          "label_hi": "January Night (प्रेमचंद): हल्कू, मुन्नी, जबरा कुत्ता, सहना, ₹3 कंबल, नीलगाय",
          "label_en": "January Night (Premchand): Halku, Munni, Jabra, Sahna, Rs 3, nilgais"
        },
        {
          "id": "eng10-b1-2",
          "label_hi": "Allergy (डॉ. राणा एस.पी. सिंह): प्रतिरक्षा विकार, एलर्जन, ECP/IgE, एंटीहिस्टामाइन",
          "label_en": "Allergy (Dr. Rana S.P. Singh): Immune malfunction, allergens, ECP, antihistamines"
        }
      ]
    },
    {
      "id": "eng10-b2",
      "label_hi": "2. The Bet & Quality",
      "label_en": "2. The Bet & Quality",
      "color": "#059669",
      "children": [
        {
          "id": "eng10-b2-1",
          "label_hi": "The Bet (एंटन चेखव): बैंकर बनाम 25-वर्षीय वकील, 15 वर्ष कैद, 20 लाख रूबल त्याग",
          "label_en": "The Bet (Chekhov): Banker vs lawyer, 15 yrs, 2M roubles renounced 5 hrs early"
        },
        {
          "id": "eng10-b2-2",
          "label_hi": "Quality (जॉन गाल्सवर्दी): मिस्टर गेस्लर (जर्मन मोची), कला के प्रति निष्ठा, भुखमरी",
          "label_en": "Quality (Galsworthy): Mr. Gessler brothers, pure bootmaking art, slow starvation"
        }
      ]
    },
    {
      "id": "eng10-b3",
      "label_hi": "3. Sun & Moon · Two Horizons · Love Defiled",
      "label_en": "3. Sun & Moon · Two Horizons · Love Defiled",
      "color": "#D97706",
      "children": [
        {
          "id": "eng10-b3-1",
          "label_hi": "Sun & Moon (मैन्सफील्ड): पार्टी की मेज़ व टूटा आइस-पुडिंग घर",
          "label_en": "Sun & Moon (Mansfield): Smashed ice-pudding house & child innocence"
        },
        {
          "id": "eng10-b3-2",
          "label_hi": "Two Horizons (मोहंती): माँ-बेटी के दो पत्र — आंतरिक संतोष",
          "label_en": "Two Horizons (Mohanty): Mother & daughter letters on inner fulfilment"
        },
        {
          "id": "eng10-b3-3",
          "label_hi": "Love Defiled (गिरिधर झा): 8 वर्ष का प्रेम, कथावाचक की कायरता व पश्चाताप",
          "label_en": "Love Defiled (Giridhar Jha): 8-year love, cowardice & dignified bride"
        }
      ]
    },
    {
      "id": "eng10-b4",
      "label_hi": "4. बोर्ड मैट्रिक 100% फोकस",
      "label_en": "4. Board Exam High-Yield Keys",
      "color": "#7C3AED",
      "children": [
        {
          "id": "eng10-b4-1",
          "label_hi": "हर वर्ष 10–14 MCQ सीधे इन 7 पूरक पाठों से आते हैं!",
          "label_en": "10–14 Matric MCQs every year come straight from these 7 lessons!"
        },
        {
          "id": "eng10-b4-2",
          "label_hi": "पात्र-लेखक मिलान: Halku, Jabra, Gessler, Banker, Sun-Moon, Giridhar Jha",
          "label_en": "Character-author locks: Halku, Jabra, Gessler, Banker, Sun-Moon"
        }
      ]
    }
  ]
}$json$::jsonb,
  $json$[
  {
    "id": "eng10-sec1-jannight-allergy",
    "order": 1,
    "heading_hi": "1. January Night (प्रेमचंद) एवं Allergy (डॉ. राणा एस.पी. सिंह)",
    "heading_en": "1. January Night (Premchand) & Allergy (Dr. Rana S.P. Singh)",
    "analogy_hi": "बिहार-यूपी के गाँवों में पूस (जनवरी) की कड़कड़ाती रात में खेत की रखवाली करते गरीब किसान का दर्द प्रेमचंद की \"पूस की रात\" में साकार है, जबकि \"Allergy\" हमें धूल-पराग से होने वाली छींक और अस्थमा का वैज्ञानिक उपचार सिखाता है।",
    "analogy_en": "Premchand \"January Night\" (Poos Ki Raat) captures the heartbreaking winter chill of a poor North Indian tenant farmer, while Dr. Rana S.P. Singh \"Allergy\" gives clear medical insight into everyday allergic reactions.",
    "visual_diagram": {
      "type": "FLOWCHART",
      "title_hi": "January Night (पूस की रात) — हल्कू की त्रासदी के 4 चरण",
      "title_en": "January Night — 4 Stages of Halku Winter Tragedy",
      "direction": "TB",
      "steps": [
        {
          "id": "jn-1",
          "label_hi": "1. कंबल के तीन रुपये और साहूकार सहना",
          "label_en": "1. Three Rupees Saved vs Landlord Sahna",
          "detail_hi": "हल्कू ने ठंड के कंबल के लिए ₹3 बचाए थे, पर मुन्नी ने कर्ज़ चुकाने के लिए वे पैसे सहना को दे दिए।",
          "detail_en": "Halku saved Rs 3 for a blanket, but Munni reluctantly handed it over to clear Sahna debt.",
          "accent": "indigo"
        },
        {
          "id": "jn-2",
          "label_hi": "2. पूस की सर्द रात व वफ़ादार कुत्ता जबरा",
          "label_en": "2. Freezing Night & Loyal Dog Jabra",
          "detail_hi": "बिना कंबल हल्कू और जबरा खेत में ठिठुरते हैं; हल्कू जबरा को गोद में लेकर गर्मी ढूँढता है।",
          "detail_en": "Without a blanket, Halku shivers in the fields hugging his faithful dog Jabra for warmth.",
          "accent": "amber"
        },
        {
          "id": "jn-3",
          "label_hi": "3. आम के बाग में सूखे पत्तों की अलाव",
          "label_en": "3. Bonfire of Dry Mango Leaves",
          "detail_hi": "ठंड असह्य होने पर हल्कू बाग से आम की सूखी पत्तियाँ बटोरकर आग जलाता है और गरमाहट में सो जाता है।",
          "detail_en": "Driven by bitter cold, Halku gathers dry mango leaves, lights a fire, and falls asleep warm.",
          "accent": "slate"
        },
        {
          "id": "jn-4",
          "label_hi": "4. नीलगायों द्वारा फसल नष्ट — कड़वी राहत",
          "label_en": "4. Nilgais Ruin Crop — Bitter Relief",
          "detail_hi": "जबरा भौंकता रहा, नीलगायों ने पूरी फसल चर ली; सुबह हल्कू बोला: अब ठंड में रात तो नहीं जागनी पड़ेगी!",
          "detail_en": "Nilgais destroy the whole crop; yet Halku sighs in relief that he will no longer freeze guarding fields.",
          "accent": "emerald"
        }
      ],
      "edges": [
        {
          "from": "jn-1",
          "to": "jn-2"
        },
        {
          "from": "jn-2",
          "to": "jn-3"
        },
        {
          "from": "jn-3",
          "to": "jn-4"
        }
      ]
    },
    "concept_md_hi": "### पाठ 1: January Night (पूस की रात) — मुंशी प्रेमचंद\n- **मुख्य पात्र:** गरीब बटाईदार किसान **हल्कू (Halku)**, उसकी पत्नी **मुन्नी (Munni)**, वफ़ादार कुत्ता **जबरा (Jabra)**, और कठोर महाजन/ज़मींदार **सहना (Sahna)**।\n- **मुख्य बिंदु:** कंबल के **तीन रुपये (three rupees)** कर्ज़ में चले जाते हैं। कड़कड़ाती रात में हल्कू आम के बाग में सूखी पत्तियों की आग जलाकर सो जाता है, और **नीलगायें (nilgais)** उसकी पूरी फसल नष्ट कर देती हैं। फिर भी हल्कू राहत महसूस करता है क्योंकि अब वह मज़दूरी कर सकेगा और ठंड में रातभर खेत में नहीं ठिठुरेगा!\n\n### पाठ 2: Allergy — डॉ. राणा एस.पी. सिंह\n- **परिभाषा:** एलर्जी मानव **प्रतिरक्षा तंत्र की खराबी (malfunction of the human immune system)** है, जिसमें शरीर सामान्य हानिरहित पदार्थों (**allergens** — परागकण/pollen, धूल के कण/dust mites, पालतू जानवरों के रोएँ, कुछ भोजन या दवाएँ) पर अत्यधिक प्रतिक्रिया देता है।\n- **Allergic March:** शिशु अवस्था में **एक्ज़िमा (eczema)** का धीरे-धीरे बड़े होने पर **दमा (asthma)** या **हे फ़ीवर (hay fever)** में बदल जाना।\n- **प्रमुख जैविक कारक व उपचार:** **IgE** एंटीबॉडी व **ECP (Eosinophil Cationic Protein)** प्रमुख भूमिका निभाते हैं। बचाव हेतु एलर्जन से दूरी, मास्क, धूल-रहित कमरा तथा **Antihistamines** व **Anti-inflammatory drugs** का उपयोग किया जाता है।",
    "concept_md_en": "### Lesson 1: January Night — Premchand\n- **Characters:** Poor tenant farmer **Halku**, his wife **Munni**, loyal dog **Jabra**, and creditor **Sahna**.\n- **Key Plot:** Halku gives up his **three rupees** saved for a blanket to pay Sahna. Freezing at night, he burns dry mango leaves in the orchard and sleeps while **nilgais** devour his entire crop—leaving him with bitter relief that he need not freeze in the fields again.\n\n### Lesson 2: Allergy — Dr. Rana S.P. Singh\n- **Definition:** Allergy is a **malfunction of the human immune system** reacting violently to harmless substances called **allergens** (pollen, dust mites, moulds, animal dander, specific foods/drugs).\n- **Allergic March:** Direct path from childhood **eczema** to later **asthma** or **hay fever**.\n- **Key Medical Terms:** **IgE** antibodies, **ECP** (Eosinophil Cationic Protein), treated by avoiding allergens and using **antihistamines** or **anti-inflammatory drugs**.",
    "exam_tip_hi": "पक्के MCQ: कंबल की रकम = **Three rupees** · फसल किसने खाई? -> **Nilgais** · Allergy क्या है? -> **Malfunction of human immune system** · दवा = **Antihistamines**!",
    "exam_tip_en": "Guaranteed MCQs: Saved money = **three rupees** · Crop ruined by **nilgais** · Allergy = **immune system malfunction** · Relief = **antihistamines**!",
    "glossary_terms": [
      {
        "term_hi": "Allergen (एलर्जन)",
        "term_en": "Allergen",
        "pronunciation_hi": "एलर्जन",
        "definition_hi": "एलर्जी उत्पन्न करने वाला बाहरी पदार्थ (जैसे धूल, परागकण)।",
        "definition_en": "A normally harmless substance like pollen or dust that triggers an allergy."
      },
      {
        "term_hi": "Tenant Farmer (टेनेंट फ़ार्मर)",
        "term_en": "Tenant Farmer",
        "pronunciation_hi": "टेनेंट फ़ार्मर",
        "definition_hi": "बटाईदार किसान जो दूसरों की ज़मीन किराये पर जोतता है।",
        "definition_en": "A poor farmer who rents and cultivates land owned by a landlord."
      }
    ],
    "quick_check": {
      "q_hi": "हल्कू के कुत्ते का क्या नाम था और उसकी फसल किस जानवर ने नष्ट की?",
      "q_en": "What was the name of Halku loyal dog, and which animals destroyed his crop?",
      "answer_hi": "कुत्ते का नाम **जबरा (Jabra)** था और फसल **नीलगायों (nilgais)** ने नष्ट की।",
      "answer_en": "His dog was **Jabra**, and **nilgais** destroyed his crop."
    }
  },
  {
    "id": "eng10-sec2-bet-quality",
    "order": 2,
    "heading_hi": "2. The Bet (एंटन चेखव) एवं Quality (जॉन गाल्सवर्दी)",
    "heading_en": "2. The Bet (Anton Chekhov) & Quality (John Galsworthy)",
    "analogy_hi": "\"The Bet\" दिखाती है कि सच्चा ज्ञान 20 लाख रूबल से भी बड़ा है, जबकि \"Quality\" दिखाती है कि सच्चा कलाकार मिस्टर गेस्लर बाज़ार के विज्ञापनों से समझौता करने के बजाय भूखा मरना स्वीकार करता है।",
    "analogy_en": "\"The Bet\" proves spiritual wisdom outweighs two million roubles, while \"Quality\" honours true craftsman Mr. Gessler who refused to sacrifice bootmaking perfection to flashy advertising.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "The Bet (चेखव) बनाम Quality (गाल्सवर्दी) — मुख्य परीक्षा तथ्य",
      "title_en": "The Bet (Chekhov) vs Quality (Galsworthy) — Core Exam Facts",
      "caption_hi": "दोनों विश्व-प्रसिद्ध कहानियों के मुख्य पात्र, संख्याएँ और चरम मोड़",
      "caption_en": "Key characters, numbers, and turning points in Lessons 3 and 4",
      "headers_hi": [
        "बिंदु",
        "The Bet (एंटन चेखव)",
        "Quality (जॉन गाल्सवर्दी)"
      ],
      "headers_en": [
        "Aspect",
        "The Bet (Anton Chekhov)",
        "Quality (John Galsworthy)"
      ],
      "rows": [
        {
          "cells_hi": [
            "मुख्य पात्र",
            "धनी बैंकर (Banker) और 25-वर्षीय युवा वकील (Lawyer)",
            "जर्मन मोची भाई — मिस्टर गेस्लर (Mr. Gessler) व बड़ा भाई"
          ],
          "cells_en": [
            "Main Characters",
            "Rich Banker and young 25-year-old Lawyer",
            "German bootmakers — Mr. Gessler and his elder brother"
          ]
        },
        {
          "cells_hi": [
            "केंद्रीय संघर्ष",
            "मृत्युदंड बनाम आजीवन कारावास: 15 साल एकांत कैद व 20 लाख रूबल की शर्त",
            "हस्तनिर्मित शुद्ध कला (\"It is an Ardt!\") बनाम बड़ी फ़र्मों के विज्ञापन"
          ],
          "cells_en": [
            "Core Conflict",
            "Capital punishment vs life imprisonment: 15 yrs for 2 million roubles",
            "Handmade perfection (\"It is an Ardt!\") vs big advertising firms"
          ]
        },
        {
          "cells_hi": [
            "चौंकाने वाला अंत",
            "वकील भौतिक धन त्यागकर समय से 5 घंटे पहले बाहर निकल गया; बैंकर शर्मिंदा हुआ",
            "मिस्टर गेस्लर सबसे बढ़िया जूते बनाते हुए धीमी भुखमरी (slow starvation) से मर गए"
          ],
          "cells_en": [
            "Climax / Ending",
            "Lawyer renounces 2 million roubles and leaves 5 hours early; Banker weeps",
            "Mr. Gessler dies of slow starvation despite making London finest boots"
          ]
        }
      ]
    },
    "concept_md_hi": "### पाठ 3: The Bet — एंटन चेखव (रूस)\n- **शर्त का आरंभ:** एक पार्टी में **बैंकर** कहता है कि **मृत्युदंड (capital punishment)** आजीवन कारावास से अधिक मानवीय है। **25-वर्षीय वकील** कहता है कि किसी भी हाल में जीवित रहना मरने से बेहतर है। दोनों **15 वर्ष** के एकांत कारावास और **दो मिलियन (20 लाख) रूबल** की शर्त लगाते हैं।\n- **15 वर्षों का रूपांतरण:** वकील अकेलेपन में पियानो बजाता है, पहले हल्के उपन्यास, फिर क्लासिक्स, **6 भाषाएँ**, दर्शन, इतिहास, धर्मग्रंथ (Gospels) और विज्ञान पढ़कर ज्ञानी बन जाता है।\n- **नाटकीय अंत:** 15वें वर्ष तक बैंकर सट्टेबाज़ी में कंगाल हो चुका था और रिहाई से एक रात पहले वकील की हत्या करने लॉज में घुसा। वहाँ उसे वकील का **पत्र** मिला — वकील ने सांसारिक धन से घृणा कर **20 लाख रूबल त्याग दिए** और शर्त पूरी होने से **5 घंटे पहले** लॉज छोड़कर चला गया! बैंकर ने आत्मग्लानि में रोकर वह पत्र तिजोरी (fireproof safe) में बंद कर दिया।\n\n### पाठ 4: Quality — जॉन गाल्सवर्दी (इंग्लैंड)\n- **दुकान व कला:** लंदन के वेस्ट एंड में **\"Gessler Brothers\"** की शांत दुकान थी। जर्मन मूल के **मिस्टर गेस्लर** और उनके बड़े भाई केवल ऑर्डर पर सर्वश्रेष्ठ चमड़े के टिकाऊ जूते बनाते थे। वे जूता बनाने को **'कला' (\"It is an Ardt!\")** मानते थे।\n- **मशीनी युग की त्रासदी:** वे कभी **विज्ञापन (advertisement)** नहीं करते थे। बड़ी कंपनियों ने विज्ञापनों से सारे ग्राहक छीन लिए। पहले बड़े भाई की मृत्यु हुई, फिर छोटे मिस्टर गेस्लर दिन-रात जूते सिलते हुए **धीमी भुखमरी (slow starvation)** से चल बसे।",
    "concept_md_en": "### Lesson 3: The Bet — Anton Chekhov\n- **The Wager:** Debating capital punishment vs life imprisonment, a rich **Banker** bets **two million roubles** that a **25-year-old Lawyer** cannot endure **15 years** of solitary confinement.\n- **15 Years of Study:** Through music, literature, **six languages**, philosophy, Gospels, and science, the lawyer outgrows worldly greed.\n- **Climax:** Now bankrupt, the Banker sneaks in to murder him the night before release, only to read the lawyer letter **renouncing the two million roubles** and walking out **five hours early**! Shamed, the Banker locks the letter in his fireproof safe.\n\n### Lesson 4: Quality — John Galsworthy\n- **The Craft:** Two German brothers running **Gessler Brothers** in London West End crafted incomparable handmade boots strictly to order, treating bootmaking as sacred art (**\"It is an Ardt!\"**).\n- **Tragic End:** Refusing flashy advertisements, they lost customers to mass-producing firms. After his elder brother died, Mr. Gessler kept stitching the finest boots in London until he died of **slow starvation**.",
    "exam_tip_hi": "पक्के MCQ: शर्त अवधि = **15 years** · इनाम = **Two million roubles** · वकील कितने घंटे पहले निकला? -> **5 hours** · गेस्लर की मृत्यु का कारण = **Slow starvation**!",
    "exam_tip_en": "Guaranteed MCQs: Bet period = **15 years** · Prize = **2 million roubles** · Left **5 hours early** · Mr. Gessler died of **slow starvation**!",
    "glossary_terms": [
      {
        "term_hi": "Solitary Confinement (सॉलिटरी कन्फ़ाइनमेंट)",
        "term_en": "Solitary Confinement",
        "pronunciation_hi": "सॉलिटरी कन्फ़ाइनमेंट",
        "definition_hi": "अन्य सभी लोगों से पूरी तरह अलग एकांत कारावास।",
        "definition_en": "Imprisonment completely isolated from all human contact."
      },
      {
        "term_hi": "Renounce (रिनाउंस)",
        "term_en": "Renounce",
        "pronunciation_hi": "रिनाउंस",
        "definition_hi": "स्वेच्छा से किसी अधिकार, धन या दावे का त्याग कर देना।",
        "definition_en": "To formally and willingly give up a claim or fortune."
      }
    ],
    "quick_check": {
      "q_hi": "वकील ने दो मिलियन रूबल की शर्त हारने के लिए निर्धारित समय से कितने घंटे पहले लॉज छोड़ दिया?",
      "q_en": "How many hours before the exact deadline did the lawyer walk out of the lodge to forfeit the two million roubles?",
      "answer_hi": "**पाँच घंटे (Five hours)** पहले।",
      "answer_en": "**Five hours** before the deadline."
    }
  },
  {
    "id": "eng10-sec3-final3",
    "order": 3,
    "heading_hi": "3. Sun and Moon · Two Horizons · Love Defiled (अंतिम 3 पाठ)",
    "heading_en": "3. Sun and Moon · Two Horizons · Love Defiled (Final 3 Stories)",
    "analogy_hi": "ये तीन आधुनिक कहानियाँ मानवीय संवेदना के तीन कोमल पहलू दिखाती हैं — बचपन की मासूमियत (Sun and Moon), माँ का जीवन-विवेक (Two Horizons), और सच्चे प्रेम के प्रति ईमानदारी का महत्व (Love Defiled)।",
    "analogy_en": "These final three modern stories explore three delicate realms of the human heart: childhood sensitivity, a mother inner wisdom, and moral honesty in love.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "अंतिम 3 पूरक कहानियाँ — पात्र, विषय और संदेश",
      "title_en": "Final 3 Reader Stories — Characters, Plot & Message",
      "caption_hi": "Sun and Moon, Two Horizons और Love Defiled का संपूर्ण सार",
      "caption_en": "Complete overview of Lessons 5, 6, and 7 in Panorama English Reader",
      "headers_hi": [
        "कहानी व लेखक",
        "मुख्य पात्र",
        "मुख्य घटना व संदेश"
      ],
      "headers_en": [
        "Story & Author",
        "Main Characters",
        "Core Event & Message"
      ],
      "rows": [
        {
          "cells_hi": [
            "Sun and Moon (Katherine Mansfield)",
            "सन (लड़का), मून (छोटी बहन), माता-पिता व मेहमान",
            "भव्य डिनर पार्टी के बाद मेज़ व छोटा आइस-पुडिंग घर टूटने पर सन फूट-फूटकर रोता है — बाल-मासूमियत बनाम बड़ों की असंवेदनशीलता।"
          ],
          "cells_en": [
            "Sun and Moon (Katherine Mansfield)",
            "Sun (boy), Moon (little sister), parents & guests",
            "Sun weeps seeing the exquisite dining table and ice-pudding house smashed after the party — childhood innocence vs adult insensitivity."
          ]
        },
        {
          "cells_hi": [
            "Two Horizons (Binapani Mohanty; अनु. Jayanta Mahapatra)",
            "विवाहित शिक्षित बेटी और उसकी समझदार माँ",
            "दो पत्रों में रचित कथा: सुखी घर के बावजूद थकी बेटी को माँ समझाती है कि सच्चा सुख बाहर से नहीं, भीतर के संतोष व आत्मसम्मान से मिलता है।"
          ],
          "cells_en": [
            "Two Horizons (Binapani Mohanty; tr. Jayanta Mahapatra)",
            "Weary married daughter and her wise mother",
            "Two letters: the mother teaches her tired daughter that true fulfilment grows from inner strength, not external possessions."
          ]
        },
        {
          "cells_hi": [
            "Love Defiled (Giridhar Jha — बिहार मूल के पत्रकार-लेखक)",
            "कथावाचक, उसकी 8-वर्षीय प्रेमिका व उसका IAS पति",
            "माता-पिता के डर से कथावाचक प्रेमिका से विवाह न कर सका; बाद में उसकी गरिमामयी शादी देखकर उसे अपनी कायरता व स्वार्थ का गहरा बोध होता है।"
          ],
          "cells_en": [
            "Love Defiled (Giridhar Jha)",
            "Narrator, his sincere girlfriend & her IAS husband",
            "Too cowardly to oppose his parents after an 8-year romance, the narrator later sees her dignity and realizes how deceit defiles love."
          ]
        }
      ]
    },
    "concept_md_hi": "### अंतिम 3 पूरक पाठों के मुख्य परीक्षा तथ्य\n1. **Sun and Moon (Katherine Mansfield, न्यूज़ीलैंड):**\n   - दो छोटे भाई-बहन **सन (Sun)** और **मून (Moon)** माता-पिता की बड़ी डिनर पार्टी की सजावट से मंत्रमुग्ध हो जाते हैं। सन को मेज़ पर रखा **नन्हा आइस-पुडिंग घर (little ice-pudding house with a nut handle)** सबसे सुंदर लगता है।\n   - पार्टी के बाद जब पिता उन्हें नीचे बुलाते हैं, तो टूटा हुआ आइस-घर व बिखरी मेज़ देखकर सन टूटकर रोने लगता है — जबकि बड़े इसे न समझकर हँसते हैं और उसे डाँटकर ऊपर भेज देते हैं।\n2. **Two Horizons (Binapani Mohanty, ओड़िया; अंग्रेज़ी अनुवाद: Jayanta Mahapatra):**\n   - यह कहानी **दो पत्रों (two letters)** के रूप में है। पहला पत्र **बेटी** अपनी माँ को लिखती है कि अच्छे पति, बच्चों और घर के बावजूद उसके भीतर एक अजीब थकान व खालीपन है।\n   - दूसरे पत्र में **माँ** अपने जीवन के अनकहे संघर्ष साझा करते हुए सिखाती है कि सच्चा सुख और शांति अपने भीतर (**inner fulfilment**) ही खिलती है।\n3. **Love Defiled (Giridhar Jha):**\n   - कथावाचक और उसकी प्रेमिका के बीच **8 वर्षों (eight years)** का गहरा प्रेम था। कथावाचक ने माता-पिता के विरोध के सामने झुककर किसी अन्य लड़की से शादी कर ली।\n   - वर्षों बाद प्रेमिका के **IAS अधिकारी** से विवाह समारोह में जाकर कथावाचक उसकी शालीनता और क्षमाशीलता देख शर्मिंदा हो जाता है — वह स्वीकारता है कि उसकी कायरता ने सच्चे प्रेम को मलिन (**defiled**) किया।",
    "concept_md_en": "### High-Yield Facts from the Final 3 Stories\n1. **Sun and Moon (Katherine Mansfield):**\n   - Little siblings **Sun** and **Moon** admire the gorgeous party table, especially a tiny **ice-pudding house** with a nut handle.\n   - Brought downstairs after guests leave, Sun bursts into tears at the smashed little house and messy table—contrasting childlike wonder with adult callousness.\n2. **Two Horizons (Binapani Mohanty; trans. Jayanta Mahapatra):**\n   - Structured as **two letters**: the married **daughter** confesses quiet exhaustion and emptiness despite material comfort; her **mother** replies with timeless wisdom that real happiness comes from **inner fulfilment** and self-dignity.\n3. **Love Defiled (Giridhar Jha):**\n   - After an **eight-year** romance, the cowardly narrator gives in to parental pressure and marries someone else. Attending his former girlfriend wedding to an **IAS officer**, he feels humbled by her grace and realizes how selfishness defiles pure love.",
    "exam_tip_hi": "पक्के MCQ: आइस-पुडिंग का छोटा घर = **Sun and Moon** · Two Horizons के अनुवादक = **Jayanta Mahapatra** · प्रेम संबंध की अवधि = **8 years** · प्रेमिका के पति की नौकरी = **IAS officer**!",
    "exam_tip_en": "Guaranteed MCQs: Ice-pudding house = **Sun and Moon** · Two Horizons translator = **Jayanta Mahapatra** · Romance duration = **8 years** · Husband = **IAS officer**!",
    "glossary_terms": [
      {
        "term_hi": "Defiled (डिफ़ाइल्ड)",
        "term_en": "Defiled",
        "pronunciation_hi": "डिफ़ाइल्ड",
        "definition_hi": "मलिन, दूषित या अपवित्र किया हुआ।",
        "definition_en": "Spoiled, tarnished, or stripped of purity."
      },
      {
        "term_hi": "Epistolary (एपिस्टोलरी)",
        "term_en": "Epistolary",
        "pronunciation_hi": "एपिस्टोलरी",
        "definition_hi": "पत्रों के रूप में लिखी गई साहित्यिक रचना (जैसे Two Horizons)।",
        "definition_en": "A literary work written in the form of letters (like Two Horizons)."
      }
    ],
    "quick_check": {
      "q_hi": "'Two Horizons' कहानी की लेखिका और उसके अंग्रेज़ी अनुवादक कौन हैं?",
      "q_en": "Who wrote 'Two Horizons' originally in Odia and who translated it into English?",
      "answer_hi": "मूल लेखिका **बीनापाणि मोहंती (Binapani Mohanty)** और अंग्रेज़ी अनुवादक **जयंत महापात्र (Jayanta Mahapatra)**।",
      "answer_en": "Original Odia author **Binapani Mohanty**, translated into English by **Jayanta Mahapatra**."
    }
  },
  {
    "id": "eng10-sec4-masterchart",
    "order": 4,
    "heading_hi": "4. संपूर्ण 7-पाठ मास्टर तालिका (Author · Characters · Exam Hook)",
    "heading_en": "4. Complete 7-Lesson Master Revision Matrix",
    "analogy_hi": "परीक्षा की सुबह केवल 60 सेकंड में इस एक तालिका को पढ़ लेने से Panorama English Reader के सभी 7 पाठों के लेखक, पात्र और मुख्य तथ्य 100% ताज़ा हो जाते हैं!",
    "analogy_en": "A single 60-second review of this master matrix refreshes every author, character, and exam hook from all seven supplementary chapters.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "Panorama English Reader — सभी 7 पाठों का संपूर्ण मास्टर चार्ट",
      "title_en": "Panorama English Reader — Complete 7-Story Master Table",
      "caption_hi": "बिहार बोर्ड मैट्रिक Objective व Subjective परीक्षा का अचूक रिवीजन चार्ट",
      "caption_en": "Complete Matric revision chart for all 7 supplementary lessons",
      "headers_hi": [
        "क्रम व पाठ",
        "लेखक",
        "प्रमुख पात्र / शब्द",
        "सबसे संभावित बोर्ड प्रश्न"
      ],
      "headers_en": [
        "Lesson",
        "Author",
        "Key Characters / Terms",
        "Most Probable Exam Focus"
      ],
      "rows": [
        {
          "cells_hi": [
            "1. January Night",
            "प्रेमचंद (Premchand)",
            "हल्कू, मुन्नी, जबरा, सहना",
            "₹3 कंबल के पैसे, आम के पत्तों की आग, नीलगाय द्वारा फसल नष्ट"
          ],
          "cells_en": [
            "1. January Night",
            "Premchand",
            "Halku, Munni, Jabra, Sahna",
            "Rs 3 blanket money, mango leaves fire, nilgais ruining crop"
          ]
        },
        {
          "cells_hi": [
            "2. Allergy",
            "डॉ. राणा एस.पी. सिंह",
            "Allergens, IgE, ECP, Asthma",
            "प्रतिरक्षा विकार, Allergic march, Antihistamines दवा"
          ],
          "cells_en": [
            "2. Allergy",
            "Dr. Rana S.P. Singh",
            "Allergens, IgE, ECP, Asthma",
            "Immune malfunction, Allergic march, antihistamines"
          ]
        },
        {
          "cells_hi": [
            "3. The Bet",
            "एंटन चेखव (Anton Chekhov)",
            "बैंकर व 25-वर्षीय वकील",
            "15 साल कैद, 20 लाख रूबल, 5 घंटे पहले त्यागपत्र"
          ],
          "cells_en": [
            "3. The Bet",
            "Anton Chekhov",
            "Banker & 25-yr-old Lawyer",
            "15 years solitary confinement, 2M roubles, leaving 5 hrs early"
          ]
        },
        {
          "cells_hi": [
            "4. Quality",
            "जॉन गाल्सवर्दी (John Galsworthy)",
            "मिस्टर गेस्लर व बड़ा भाई",
            "वेस्ट एंड लंदन की दुकान, \"It is an Ardt!\", धीमी भुखमरी"
          ],
          "cells_en": [
            "4. Quality",
            "John Galsworthy",
            "Mr. Gessler & elder brother",
            "West End shop, \"It is an Ardt!\", slow starvation"
          ]
        },
        {
          "cells_hi": [
            "5. Sun and Moon",
            "कैथरीन मैन्सफील्ड",
            "सन, मून, माता-पिता",
            "भव्य डिनर पार्टी, टूटा आइस-पुडिंग घर, सन का रोना"
          ],
          "cells_en": [
            "5. Sun and Moon",
            "Katherine Mansfield",
            "Sun, Moon, Parents",
            "Dinner party, smashed ice-pudding house, Sun tears"
          ]
        },
        {
          "cells_hi": [
            "6. Two Horizons",
            "बीनापाणि मोहंती (अनु. महापात्र)",
            "विवाहित बेटी और माँ",
            "दो पत्रों की कथा — बाहरी सुख बनाम आंतरिक संतोष"
          ],
          "cells_en": [
            "6. Two Horizons",
            "Binapani Mohanty",
            "Daughter & Mother",
            "Two letters — external wealth vs inner fulfilment"
          ]
        },
        {
          "cells_hi": [
            "7. Love Defiled",
            "गिरिधर झा (Giridhar Jha)",
            "कथावाचक, प्रेमिका, IAS पति",
            "8 वर्ष का प्रेम, कथावाचक की कायरता व प्रेमिका की गरिमा"
          ],
          "cells_en": [
            "7. Love Defiled",
            "Giridhar Jha",
            "Narrator, Girlfriend, IAS husband",
            "8-year romance, narrator cowardice vs her dignity"
          ]
        }
      ]
    },
    "concept_md_hi": "### 1-मिनट लेखक-पहचान ट्रिक\n- **P -> January Night (Premchand)**\n- **R -> Allergy (Dr. Rana S.P. Singh)**\n- **C -> The Bet (Anton Chekhov)**\n- **G -> Quality (John Galsworthy)**\n- **M -> Sun and Moon (Katherine Mansfield)**\n- **M -> Two Horizons (Binapani Mohanty)**\n- **J -> Love Defiled (Giridhar Jha)**",
    "concept_md_en": "### 1-Minute Author Lock Mnemonic\n- **Premchand** -> *January Night* (Halku & Jabra)\n- **Dr. Rana S.P. Singh** -> *Allergy* (Immune system)\n- **Anton Chekhov** -> *The Bet* (15 years, 2 million roubles)\n- **John Galsworthy** -> *Quality* (Mr. Gessler boots)\n- **Katherine Mansfield** -> *Sun and Moon* (Ice-pudding house)\n- **Binapani Mohanty** -> *Two Horizons* (Two letters)\n- **Giridhar Jha** -> *Love Defiled* (8-year love affair)",
    "exam_tip_hi": "बिहार बोर्ड की OMR शीट में हर साल कम से कम 3–4 प्रश्न सीधे इन 7 पूरक पाठों के लेखकों के नाम पूछते हैं — यह तालिका पक्के अंक दिलाएगी!",
    "exam_tip_en": "BSEB OMR papers consistently ask 3–4 direct author-name MCQs from these 7 supplementary stories!",
    "glossary_terms": [
      {
        "term_hi": "Starvation (स्टार्वेशन)",
        "term_en": "Starvation",
        "pronunciation_hi": "स्टार्वेशन",
        "definition_hi": "भोजन के अभाव में भूख से प्राण जाना (भुखमरी)।",
        "definition_en": "Suffering or death caused by extreme lack of food."
      },
      {
        "term_hi": "Insensitivity (इनसेंसिटिविटी)",
        "term_en": "Insensitivity",
        "pronunciation_hi": "इनसेंसिटिविटी",
        "definition_hi": "दूसरों की कोमल भावनाओं को न समझना (असंवेदनशीलता)।",
        "definition_en": "Lack of awareness or concern for others delicate feelings."
      }
    ],
    "quick_check": {
      "q_hi": "'Quality' कहानी के लेखक कौन हैं और इसमें किस व्यवसाय के कलाकार की कथा है?",
      "q_en": "Who wrote 'Quality' and what craft did its protagonist practise?",
      "answer_hi": "लेखक **जॉन गाल्सवर्दी (John Galsworthy)** हैं और नायक मिस्टर गेस्लर एक **हस्तनिर्मित जूता-निर्माता (bootmaker)** थे।",
      "answer_en": "**John Galsworthy** wrote it about master handmade **bootmaker** Mr. Gessler."
    }
  },
  {
    "id": "eng10-sec5-translation",
    "order": 5,
    "heading_hi": "5. पंक्ति-दर-पंक्ति प्रमुख उद्धरण व सरल हिंदी अनुवाद (Panorama Reader)",
    "heading_en": "5. Key Extracts Line-by-Line Translation & Decoding (Panorama Reader)",
    "analogy_hi": "इन सातों पूरक पाठों की सबसे प्रसिद्ध अंग्रेज़ी पंक्तियों का हिंदी अर्थ समझ लेने से हर पाठ की आत्मा याद हो जाती है।",
    "analogy_en": "Decoding one signature sentence from each of the seven supplementary stories captures the living soul of the entire Reader.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "Panorama English Reader — सातों पाठों की मुख्य पंक्तियाँ व अनुवाद",
      "title_en": "Panorama English Reader — Key Lines from All 7 Stories",
      "caption_hi": "हर पूरक पाठ की सर्वाधिक महत्वपूर्ण पंक्ति का सरल हिंदी भावार्थ",
      "caption_en": "Signature extract and clear meaning for every supplementary chapter",
      "headers_hi": [
        "पाठ",
        "मूल अंग्रेज़ी पंक्ति",
        "सरल हिंदी अनुवाद व प्रसंग"
      ],
      "headers_en": [
        "Story",
        "Original English Line",
        "Clear Meaning & Context"
      ],
      "rows": [
        {
          "cells_hi": [
            "January Night",
            "Now I will not have to sleep out here in the cold!",
            "अब मुझे इस कड़कड़ाती ठंड में बाहर खेत में नहीं सोना पड़ेगा! (फसल नष्ट होने पर हल्कू की कड़वी राहत)"
          ],
          "cells_en": [
            "January Night",
            "Now I will not have to sleep out here in the cold!",
            "Halku bitter, ironic sigh of relief after nilgais destroy his crop."
          ]
        },
        {
          "cells_hi": [
            "Allergy",
            "Allergy is a malfunction of the human immune system causing a violent reaction against normally harmless substances.",
            "एलर्जी मानव प्रतिरक्षा तंत्र की ऐसी खराबी है जो सामान्य हानिरहित पदार्थों के विरुद्ध तीव्र प्रतिक्रिया उत्पन्न करती है।"
          ],
          "cells_en": [
            "Allergy",
            "Allergy is a malfunction of the human immune system causing a violent reaction against normally harmless substances.",
            "Core medical definition of allergy by Dr. Rana S.P. Singh."
          ]
        },
        {
          "cells_hi": [
            "The Bet",
            "To prove to you in action how I despise all that you live by, I renounce the two million of which I once dreamed as of paradise.",
            "यह सिद्ध करने के लिए कि मैं तुम्हारे भौतिक जीवन से घृणा करता हूँ, मैं उन बीस लाख रूबल का त्याग करता हूँ।"
          ],
          "cells_en": [
            "The Bet",
            "To prove to you in action how I despise all that you live by, I renounce the two million of which I once dreamed as of paradise.",
            "Lawyer renunciation letter proving wisdom triumphs over money."
          ]
        },
        {
          "cells_hi": [
            "Quality",
            "It is an Ardt! — He made the best boots in London, yet he died of slow starvation.",
            "यह एक कला है! — वे लंदन में सर्वश्रेष्ठ जूते बनाते थे, फिर भी धीमी भुखमरी से मर गए।"
          ],
          "cells_en": [
            "Quality",
            "It is an Ardt! — He made the best boots in London, yet he died of slow starvation.",
            "Captures Mr. Gessler devotion to true craft and tragic death."
          ]
        },
        {
          "cells_hi": [
            "Sun and Moon",
            "And the little house — it is all smashed! — Sun wailed heartbreakingly.",
            "और वह छोटा घर — वह पूरा टूट गया! — मेज़ की बर्बादी देख सन फूट-फूटकर रो पड़ा।"
          ],
          "cells_en": [
            "Sun and Moon",
            "And the little house — it is all smashed! — Sun wailed heartbreakingly.",
            "Shows Sun heartbroken grief over the wrecked ice-pudding house."
          ]
        },
        {
          "cells_hi": [
            "Two Horizons",
            "Fulfilment does not arrive from outside; it blossoms quietly from within one own heart.",
            "पूर्णता और संतोष बाहर से नहीं आते; वे मनुष्य के अपने हृदय के भीतर से शांत भाव से खिलते हैं।"
          ],
          "cells_en": [
            "Two Horizons",
            "Fulfilment does not arrive from outside; it blossoms quietly from within one own heart.",
            "Mother enduring counsel to her weary married daughter."
          ]
        },
        {
          "cells_hi": [
            "Love Defiled",
            "She never uttered a word of reproach; her quiet dignity exposed my own cowardice.",
            "उसने कभी एक भी उलाहना नहीं दिया; उसकी शांत गरिमा ने मेरी ही कायरता को उजागर कर दिया।"
          ],
          "cells_en": [
            "Love Defiled",
            "She never uttered a word of reproach; her quiet dignity exposed my own cowardice.",
            "Narrator painful self-realization at his former girlfriend wedding."
          ]
        }
      ]
    },
    "concept_md_hi": "### सूक्ष्म संदर्भ नोट्स\n- **जर्मन उच्चारण ('It is an Ardt!'):** जॉन गाल्सवर्दी ने मिस्टर गेस्लर के जर्मन लहजे को दिखाने के लिए 'Art' को *'Ardt'* लिखा है — यह उनके प्रति सच्ची कलात्मक निष्ठा का प्रतीक है।\n- **जबरा की वफ़ादारी:** जबरा हल्कू के बिना बुलाए भी ठंड में उसके साथ खेत की रखवाली करता रहा और नीलगायों को भगाने के लिए अंतिम दम तक भौंकता रहा।",
    "concept_md_en": "### Subtle Contextual Notes\n- **German Accent ('It is an Ardt!'):** Galsworthy renders Mr. Gessler German accent to show his earnest, old-world devotion to shoemaking as pure art.\n- **Jabra Loyalty:** Even in biting winter wind, Jabra stayed faithfully beside Halku and barked furiously trying to chase the nilgais away.",
    "exam_tip_hi": "याद रखें: \"It is an Ardt!\" किस पात्र का प्रसिद्ध कथन है? -> **Mr. Gessler (Quality)**!",
    "exam_tip_en": "Iconic quote check: Who said \"It is an Ardt!\"? -> **Mr. Gessler** in *Quality*!",
    "glossary_terms": [
      {
        "term_hi": "Reproach (रिप्रोच)",
        "term_en": "Reproach",
        "pronunciation_hi": "रिप्रोच",
        "definition_hi": "उलाहना, शिकायत या दोषारोपण।",
        "definition_en": "Expression of blame, complaint, or disapproval."
      },
      {
        "term_hi": "Fulfilment (फ़ुलफ़िलमेंट)",
        "term_en": "Fulfilment",
        "pronunciation_hi": "फ़ुलफ़िलमेंट",
        "definition_hi": "आंतरिक संतोष और जीवन की सार्थकता का अनुभव।",
        "definition_en": "Deep inner satisfaction and sense of purpose."
      }
    ],
    "quick_check": {
      "q_hi": "'The Bet' में बैंकर ने वकील का त्यागपत्र पढ़ने के बाद उसे कहाँ रख दिया?",
      "q_en": "In 'The Bet', where did the Banker lock the lawyer renunciation letter after reading it?",
      "answer_hi": "अपनी **अग्निरोधी तिजोरी (fireproof safe)** में।",
      "answer_en": "Inside his **fireproof safe**."
    }
  },
  {
    "id": "eng10-sec6-exercises",
    "order": 6,
    "heading_hi": "6. संपूर्ण पाठ्यपुस्तक अभ्यास प्रश्नोत्तर एवं BSEB PYQs (Panorama Reader)",
    "heading_en": "6. Complete Supplementary Textbook Q&A & BSEB PYQs",
    "analogy_hi": "बिहार बोर्ड के Section B प्रश्न-4 (लघु उत्तरीय प्रश्न) में कम से कम 3–4 प्रश्न सीधे Panorama English Reader से पूछे जाते हैं — यहाँ सभी प्रमुख प्रश्नों के मॉडल उत्तर हैं।",
    "analogy_en": "Section B Question 4 of the Matric paper regularly draws 3–4 short questions straight from Panorama English Reader—master these exact answers!",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "Panorama English Reader — संपूर्ण 2-अंक PYQ उत्तर बैंक",
      "title_en": "Panorama English Reader — Complete 2-Mark PYQ Bank",
      "caption_hi": "सभी 7 पूरक पाठों के सर्वाधिक पूछे गए बिहार बोर्ड प्रश्न व मॉडल उत्तर",
      "caption_en": "Most frequently asked BSEB questions across all 7 Reader lessons",
      "headers_hi": [
        "पाठ",
        "बोर्ड प्रश्न (2 Marks)",
        "सटीक परीक्षा उत्तर"
      ],
      "headers_en": [
        "Story",
        "Board Question (2 Marks)",
        "Exam-Ready Solution"
      ],
      "rows": [
        {
          "cells_hi": [
            "January Night",
            "Why did Munni suggest Halku to give up tenant farming?",
            "क्योंकि बटाईदारी से सारी कमाई ज़मींदार के कर्ज़ में चली जाती थी और ठंड में कंबल तक नहीं मिल पाता था।"
          ],
          "cells_en": [
            "January Night",
            "Why did Munni suggest Halku to give up tenant farming?",
            "Because tenant farming left them in endless debt to the landlord without even a winter blanket."
          ]
        },
        {
          "cells_hi": [
            "Allergy",
            "What is Allergic March?",
            "बचपन के एक्ज़िमा (eczema) का आगे चलकर अस्थमा (asthma) या हे फ़ीवर में विकसित होना Allergic March कहलाता है।"
          ],
          "cells_en": [
            "Allergy",
            "What is Allergic March?",
            "The progression of childhood eczema into later asthma or hay fever is called Allergic March."
          ]
        },
        {
          "cells_hi": [
            "The Bet",
            "Why did the Banker weep after reading the lawyer letter?",
            "क्योंकि वह हत्या करने आया था, जबकि वकील ने ज्ञान पाकर 20 लाख रूबल त्याग दिए — बैंकर को स्वयं पर घृणा हुई।"
          ],
          "cells_en": [
            "The Bet",
            "Why did the Banker weep after reading the lawyer letter?",
            "He felt intense self-contempt because he planned murder while the lawyer nobly renounced two million roubles."
          ]
        },
        {
          "cells_hi": [
            "Quality",
            "Why did Mr. Gessler lose his business?",
            "बड़ी कंपनियों के चमकदार विज्ञापनों और सस्ते मशीनी जूतों के कारण, जबकि गेस्लर केवल उच्च गुणवत्ता व समय लेते थे।"
          ],
          "cells_en": [
            "Quality",
            "Why did Mr. Gessler lose his business?",
            "Big firms stole customers through flashy ads while Mr. Gessler refused advertising and spent long hours on quality."
          ]
        },
        {
          "cells_hi": [
            "Sun and Moon",
            "Why was Sun so upset after the party?",
            "क्योंकि सुंदर सजी मेज़ तहस-नहस हो चुकी थी और उसका प्रिय छोटा आइस-पुडिंग घर टूट गया था।"
          ],
          "cells_en": [
            "Sun and Moon",
            "Why was Sun so upset after the party?",
            "Because the beautiful dining table was wrecked and his favourite little ice-pudding house lay smashed."
          ]
        },
        {
          "cells_hi": [
            "Two Horizons",
            "What did the mother advise her daughter?",
            "माँ ने कहा कि बाहरी वस्तुएँ शांति नहीं देतीं; अपने भीतर संतोष, धैर्य और आत्मसम्मान जगाना ही सच्चा सुख है।"
          ],
          "cells_en": [
            "Two Horizons",
            "What did the mother advise her daughter?",
            "She advised that true happiness cannot be borrowed externally—it must be cultivated as inner fulfilment."
          ]
        },
        {
          "cells_hi": [
            "Love Defiled",
            "Why did the narrator fail to marry his girlfriend?",
            "क्योंकि उसमें अपने माता-पिता के विरोध के सामने खड़े होने का नैतिक साहस नहीं था।"
          ],
          "cells_en": [
            "Love Defiled",
            "Why did the narrator fail to marry his girlfriend?",
            "Because he lacked the moral courage to stand up against his parents opposition."
          ]
        }
      ]
    },
    "concept_md_hi": "### पाठ्यपुस्तक शब्द-भंडार व वर्तनी (Chapter 10)\n- **BSEB Spellings:** `allergy`, `asthma`, `eczema`, `antihistamine`, `confinement`, `starvation`, `advertisement`, `fulfilment`, `cowardice`.\n- **Important Antonyms:** `loyal × disloyal`, `harmless × harmful`, `humane × cruel`, `despise × admire`, `dignity × disgrace`.",
    "concept_md_en": "### Vocabulary & Spelling Drill (Chapter 10)\n- **BSEB Spellings:** `allergy`, `asthma`, `eczema`, `antihistamine`, `confinement`, `starvation`, `advertisement`, `fulfilment`.\n- **Antonyms:** `loyal × disloyal`, `harmless × harmful`, `humane × cruel`, `despise × admire`.",
    "exam_tip_hi": "ध्यान रखें: `asthma` (बीच में 'th' silent है!) और `fulfilment` की स्पेलिंग बोर्ड परीक्षा के लिए बेहद उपयोगी हैं।",
    "exam_tip_en": "Watch the spelling of `asthma` and `advertisement` in Matric OMR spelling items.",
    "glossary_terms": [
      {
        "term_hi": "Cowardice (कावर्डिस)",
        "term_en": "Cowardice",
        "pronunciation_hi": "कावर्डिस",
        "definition_hi": "साहस का अभाव या कायरता।",
        "definition_en": "Lack of moral or physical courage."
      },
      {
        "term_hi": "Immune System (इम्यून सिस्टम)",
        "term_en": "Immune System",
        "pronunciation_hi": "इम्यून सिस्टम",
        "definition_hi": "शरीर को रोगों से बचाने वाली प्राकृतिक प्रतिरक्षा प्रणाली।",
        "definition_en": "The body natural defence network against infection and disease."
      }
    ],
    "quick_check": {
      "q_hi": "'Allergy' पाठ के अनुसार एलर्जी के उपचार में मुख्यतः किन दो प्रकार की दवाओं का उल्लेख है?",
      "q_en": "According to 'Allergy', which two classes of medicines are commonly used to relieve allergic symptoms?",
      "answer_hi": "**Antihistamines** और **Anti-inflammatory drugs**।",
      "answer_en": "**Antihistamines** and **anti-inflammatory drugs**."
    }
  }
]$json$::jsonb,
  $json${
  "important_formulas": [],
  "key_dates_or_facts": [
    {
      "tag": "January Night",
      "fact_hi": "प्रेमचंद (पूस की रात) · हल्कू, मुन्नी, जबरा, सहना · ₹3 कंबल · नीलगाय",
      "fact_en": "Premchand · Halku, Munni, Jabra, Sahna · Rs 3 blanket · Nilgais"
    },
    {
      "tag": "Allergy",
      "fact_hi": "डॉ. राणा एस.पी. सिंह · प्रतिरक्षा विकार · Allergic March (eczema -> asthma) · ECP & IgE",
      "fact_en": "Dr. Rana S.P. Singh · Immune malfunction · Allergic March · ECP & IgE"
    },
    {
      "tag": "The Bet & Quality",
      "fact_hi": "चेखव (15 वर्ष, 20 लाख रूबल, 5 घंटे पूर्व त्याग) · गाल्सवर्दी (मिस्टर गेस्लर, धीमी भुखमरी)",
      "fact_en": "Chekhov (15 yrs, 2M roubles, 5 hrs early) · Galsworthy (Mr. Gessler, slow starvation)"
    },
    {
      "tag": "Final 3 Stories",
      "fact_hi": "Sun & Moon (मैन्सफील्ड, आइस-पुडिंग घर) · Two Horizons (मोहंती, 2 पत्र) · Love Defiled (गिरिधर झा, 8 वर्ष)",
      "fact_en": "Sun & Moon (Mansfield) · Two Horizons (Mohanty, 2 letters) · Love Defiled (Giridhar Jha, 8 yrs)"
    }
  ],
  "common_bseb_mistakes": [
    {
      "mistake_hi": "वकील की उम्र (25 वर्ष) और शर्त की अवधि (15 वर्ष) को आपस में मिला देना।",
      "mistake_en": "Mixing up the lawyer age (25) with the bet duration (15 years).",
      "fix_hi": "याद रखें: शर्त के समय वकील की उम्र **25 वर्ष** थी और कैद की अवधि **15 वर्ष** थी!",
      "fix_en": "Keep distinct: Lawyer age = **25 years**; confinement duration = **15 years**!"
    },
    {
      "mistake_hi": "हल्कू के कुत्ते (Jabra) और ज़मींदार (Sahna) के नाम उलट देना।",
      "mistake_en": "Confusing Halku dog Jabra with creditor Sahna.",
      "fix_hi": "स्पष्ट याद रखें: **Jabra = वफ़ादार कुत्ता**, **Sahna = महाजन/ज़मींदार**, **Munni = पत्नी**!",
      "fix_en": "Lock roles: **Jabra = dog**, **Sahna = landlord/creditor**, **Munni = wife**!"
    }
  ],
  "high_yield_pyq_topics": [
    {
      "topic_hi": "January Night — हल्कू की गरीबी व कंबल के ₹3",
      "topic_en": "January Night — Halku Poverty & Rs 3",
      "years": [
        "2021",
        "2023",
        "2024"
      ],
      "expected_marks": 2
    },
    {
      "topic_hi": "The Bet — 15 वर्ष की शर्त व वकील का त्यागपत्र",
      "topic_en": "The Bet — 15-Year Wager & Renunciation",
      "years": [
        "2022",
        "2023",
        "2024"
      ],
      "expected_marks": 5
    },
    {
      "topic_hi": "Quality — मिस्टर गेस्लर की कला व भुखमरी",
      "topic_en": "Quality — Mr. Gessler Craft & Starvation",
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
  'bseb-10-eng-ch10',
  3,
  'छात्र पैनोरमा इंग्लिश रीडर के सभी सातों पूरक पाठों के लेखक, प्रमुख पात्र, कथानक और नैतिक संदेश समझ सकेंगे तथा बिहार बोर्ड के Objective व 2-अंक प्रश्न हल कर सकेंगे।',
  'Students will recall authors, characters, plots, and themes across all 7 Panorama English Reader stories and solve BSEB MCQs and 2-mark questions accurately.',
  $json$[
  {
    "period_no": 1,
    "duration_mins": 40,
    "phase_hi": "पीरियड 1: January Night व Allergy — कहानी वाचन व स्वास्थ्य-जागरूकता",
    "phase_en": "Period 1: January Night & Allergy — Storytelling & Health Literacy",
    "teacher_action_hi": "पूस की रात के स्थानीय ग्रामीण संदर्भ से पाठ आरंभ करें (हल्कू-मुन्नी-जबरा-सहना)। फिर धूल व पराग से होने वाली एलर्जी, Allergic March और बचाव के उपाय बोर्ड पर लिखें।",
    "teacher_action_en": "Open with the familiar Bihar winter farm setting of January Night, then transition to Allergy causes, Allergic March, and prevention.",
    "student_check_hi": "पूछें: \"हल्कू ने कंबल के तीन रुपये किसे दिए और क्यों?\"",
    "student_check_en": "Ask: \"Whom did Halku give his three rupees to, and why?\""
  },
  {
    "period_no": 2,
    "duration_mins": 40,
    "phase_hi": "पीरियड 2: The Bet व Quality — नैतिक बहस और कला का सम्मान",
    "phase_en": "Period 2: The Bet & Quality — Value Debate & Respect for Craft",
    "teacher_action_hi": "बोर्ड पर 15 साल की शर्त और 20 लाख रूबल का चार्ट बनाएँ। चर्चा कराएँ कि वकील ने धन क्यों त्यागा। फिर मिस्टर गेस्लर के \"It is an Ardt!\" और भुखमरी का प्रसंग सुनाएँ।",
    "teacher_action_en": "Chart the 15-year bet on the board and discuss the lawyer renunciation; follow with Mr. Gessler dedication to quality boots.",
    "student_check_hi": "पूछें: \"वकील कितने घंटे पहले लॉज छोड़कर गया और मिस्टर गेस्लर की मृत्यु कैसे हुई?\"",
    "student_check_en": "Check: \"How early did the lawyer leave, and what caused Mr. Gessler death?\""
  },
  {
    "period_no": 3,
    "duration_mins": 40,
    "phase_hi": "पीरियड 3: Sun & Moon, Two Horizons, Love Defiled — रैपिड-फायर 7-पाठ क्विज़",
    "phase_en": "Period 3: Final 3 Stories & Full 7-Story Rapid-Fire Quiz",
    "teacher_action_hi": "तीनों आधुनिक कहानियों के मुख्य बिंदु संक्षेप में समझाएँ। फिर सभी 7 पाठों के लेखक-पात्र मिलान का मौखिक रैपिड-फायर टेस्ट लें।",
    "teacher_action_en": "Cover the final three stories concisely, then run a rapid-fire 7-story author and character drill.",
    "student_check_hi": "कमज़ोर छात्रों से सातों पाठों के लेखकों के नाम बारी-बारी बुलवाएँ।",
    "student_check_en": "Have students take turns reciting all 7 story-author pairs aloud."
  }
]$json$::jsonb,
  $json$[
  {
    "heading_hi": "ब्लैकबोर्ड 7-पाठ सुपर बॉक्स — Panorama English Reader",
    "heading_en": "Blackboard 7-Story Super Box — Panorama English Reader",
    "points_hi": [
      "1. January Night (Premchand): Halku, Munni, Jabra, Sahna, Rs 3, Nilgais",
      "2. Allergy (Dr. Rana S.P. Singh): Immune malfunction, Allergic March, ECP, Antihistamines",
      "3. The Bet (Anton Chekhov): Banker vs 25-yr Lawyer | 15 yrs | 2M roubles | 5 hrs early",
      "4. Quality (John Galsworthy): Mr. Gessler (\"It is an Ardt!\") | Slow starvation",
      "5. Sun & Moon (Mansfield): Ice-pudding house | 6. Two Horizons (Mohanty): 2 letters | 7. Love Defiled (Giridhar Jha): 8 yrs, IAS"
    ],
    "points_en": [
      "1. January Night (Premchand): Halku, Munni, Jabra, Sahna, Rs 3, Nilgais",
      "2. Allergy (Dr. Rana S.P. Singh): Immune malfunction, Allergic March, ECP, Antihistamines",
      "3. The Bet (Anton Chekhov): Banker vs 25-yr Lawyer | 15 yrs | 2M roubles | 5 hrs early",
      "4. Quality (John Galsworthy): Mr. Gessler (\"It is an Ardt!\") | Slow starvation",
      "5. Sun & Moon (Mansfield): Ice house | 6. Two Horizons (Mohanty): 2 letters | 7. Love Defiled (Giridhar Jha): 8 yrs, IAS"
    ]
  }
]$json$::jsonb,
  $json$[
  {
    "title_hi": "5-मिनट \"पात्र बोलो, पाठ पहचानो\" कक्षा खेल",
    "title_en": "5-Minute \"Name the Character, Spot the Story\" Game",
    "materials_hi": "ब्लैकबोर्ड पर लिखे 7 पात्र/शब्द: Jabra, ECP, Banker, Gessler, Ice House, Mother Letter, IAS",
    "materials_en": "7 cue words on chalkboard: Jabra, ECP, Banker, Gessler, Ice House, Mother Letter, IAS",
    "steps_hi": "शिक्षक किसी एक शब्द पर इशारा करें; छात्र तुरंत पाठ का नाम, लेखक का नाम और 1 मुख्य तथ्य बताएँ।",
    "steps_en": "Teacher points to any cue word; students name the story, author, and one key board fact."
  }
]$json$::jsonb,
  $json$[
  {
    "level": "FOUNDATION",
    "task_hi": "सातों पूरक पाठों के नाम, लेखक और मुख्य पात्र की तालिका अपनी कॉपी में सुंदर अक्षरों में बनाएँ।",
    "task_en": "Copy the complete 7-lesson table of titles, authors, and main characters neatly."
  },
  {
    "level": "BOARD",
    "task_hi": "हल्कू के फसल नष्ट होने पर भी राहत महसूस करने का कारण और मिस्टर गेस्लर की असफलता का कारण 2-2 अंकों में लिखें।",
    "task_en": "Write two 2-mark answers: why Halku felt relieved after losing his crop, and why Mr. Gessler business failed."
  },
  {
    "level": "CHALLENGE",
    "task_hi": "\"The Bet\" कहानी का 5-अंकीय सारांश लिखकर सिद्ध करें कि ज्ञान धन से श्रेष्ठ है।",
    "task_en": "Write a 5-mark summary of \"The Bet\" proving that wisdom is superior to material wealth."
  }
]$json$::jsonb,
  $json$[
  {
    "misconception_hi": "छात्र समझते हैं कि \"The Bet\" में वकील ने 20 लाख रूबल जीत लिए।",
    "misconception_en": "Students assume the lawyer won and took the two million roubles.",
    "correction_hi": "स्पष्ट बताएँ: वकील ने **स्वेच्छा से शर्त हारी** — वह 5 घंटे पहले लॉज छोड़कर चला गया ताकि भौतिक धन का त्याग सिद्ध कर सके!",
    "correction_en": "Clarify: The lawyer **deliberately forfeited** the two million roubles by walking out 5 hours early!"
  },
  {
    "misconception_hi": "छात्र \"Sun and Moon\" को सूर्य और चंद्रमा पर विज्ञान का पाठ मान लेते हैं।",
    "misconception_en": "Students mistake \"Sun and Moon\" for a science lesson on astronomy.",
    "correction_hi": "स्पष्ट बताएँ: **Sun (लड़का)** और **Moon (छोटी बहन)** कैथरीन मैन्सफील्ड की कहानी के दो छोटे बच्चों के नाम हैं!",
    "correction_en": "Clarify: **Sun** (boy) and **Moon** (little sister) are two young children in Katherine Mansfield story!"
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
    '10000018-0010-4000-8000-000000000001', 'bseb-10-eng', 'bseb-10-eng-ch10', 'Reader Authors Flashcard', 'PRACTICE', 'FLASHCARD', 'FOUNDATION', 'BSEB 2023',
    'Panorama English Reader के पहले 4 पाठों के लेखकों के नाम बताएँ।',
    'Name the authors of the first four lessons in Panorama English Reader.',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "FLASHCARD",
  "front_hi": "January Night, Allergy, The Bet और Quality के लेखकों के नाम बताएँ।",
  "front_en": "Name the authors of January Night, Allergy, The Bet, and Quality.",
  "back_hi": "1. January Night — Premchand · 2. Allergy — Dr. Rana S.P. Singh · 3. The Bet — Anton Chekhov · 4. Quality — John Galsworthy।",
  "back_en": "1. January Night — Premchand · 2. Allergy — Dr. Rana S.P. Singh · 3. The Bet — Anton Chekhov · 4. Quality — John Galsworthy.",
  "pronunciation_hi": "प्रेमचंद · डॉ. राणा एस.पी. सिंह · एंटन चेखव · जॉन गाल्सवर्दी",
  "mnemonic_hi": "ट्रिक: P (Premchand) · R (Rana) · C (Chekhov) · G (Galsworthy)!",
  "mnemonic_en": "Hook: P (Premchand) · R (Rana) · C (Chekhov) · G (Galsworthy)!"
}$json$::jsonb,
    true
  ),
  (
    '10000018-0010-4000-8000-000000000002', 'bseb-10-eng', 'bseb-10-eng-ch10', 'Final 3 Authors Flashcard', 'PRACTICE', 'FLASHCARD', 'FOUNDATION', 'BSEB 2024',
    'Sun and Moon, Two Horizons और Love Defiled के लेखकों के नाम बताएँ।',
    'Name the authors of Sun and Moon, Two Horizons, and Love Defiled.',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "FLASHCARD",
  "front_hi": "Sun and Moon, Two Horizons और Love Defiled के लेखकों के नाम बताएँ।",
  "front_en": "Give the authors of Sun and Moon, Two Horizons, and Love Defiled.",
  "back_hi": "5. Sun and Moon — Katherine Mansfield · 6. Two Horizons — Binapani Mohanty (अनुवाद: Jayanta Mahapatra) · 7. Love Defiled — Giridhar Jha।",
  "back_en": "5. Sun and Moon — Katherine Mansfield · 6. Two Horizons — Binapani Mohanty (tr. Jayanta Mahapatra) · 7. Love Defiled — Giridhar Jha.",
  "pronunciation_hi": "कैथरीन मैन्सफील्ड · बीनापाणि मोहंती · गिरिधर झा",
  "mnemonic_hi": "ट्रिक: M (Mansfield) · M (Mohanty) · J (Giridhar Jha)!",
  "mnemonic_en": "Hook: M (Mansfield) · M (Mohanty) · J (Giridhar Jha)!"
}$json$::jsonb,
    true
  ),
  (
    '10000018-0010-4000-8000-000000000003', 'bseb-10-eng', 'bseb-10-eng-ch10', 'Reader Characters Match', 'PRACTICE', 'MATCH_PAIRS', 'FOUNDATION', 'BSEB 2024',
    'स्तंभ A के पात्र/प्रतीक को स्तंभ B के सही पूरक पाठ से मिलाएँ:',
    'Match each character or symbol in Column A with the correct Reader story in Column B:',
    NULL, NULL,
    'हल्कू-जबरा, मिस्टर गेस्लर, 20 लाख रूबल, और दो पत्रों की कथा मिलाएँ।', 'Connect Halku-Jabra, Mr. Gessler, 2 million roubles, and mother-daughter letters.',
    'Halku & Jabra = January Night; Mr. Gessler = Quality; 15 years & 2M roubles = The Bet; Two Letters = Two Horizons; Ice-pudding house = Sun and Moon।', 'Halku & Jabra = January Night; Mr. Gessler = Quality; 2M roubles = The Bet; Two letters = Two Horizons; Ice-pudding house = Sun and Moon.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "MATCH_PAIRS",
  "instruction_hi": "सही जोड़े मिलाएँ",
  "instruction_en": "Match each supplementary character/motif with its story",
  "pairs": [
    {
      "id": "e10-m1",
      "left_hi": "Halku, Munni & Jabra",
      "left_en": "Halku, Munni & Jabra",
      "right_hi": "January Night (मुंशी प्रेमचंद)",
      "right_en": "January Night (Premchand)"
    },
    {
      "id": "e10-m2",
      "left_hi": "Mr. Gessler (\"It is an Ardt!\")",
      "left_en": "Mr. Gessler (\"It is an Ardt!\")",
      "right_hi": "Quality (जॉन गाल्सवर्दी)",
      "right_en": "Quality (John Galsworthy)"
    },
    {
      "id": "e10-m3",
      "left_hi": "15 Years & Two Million Roubles",
      "left_en": "15 Years & Two Million Roubles",
      "right_hi": "The Bet (एंटन चेखव)",
      "right_en": "The Bet (Anton Chekhov)"
    },
    {
      "id": "e10-m4",
      "left_hi": "Mother & Daughter Two Letters",
      "left_en": "Mother & Daughter Two Letters",
      "right_hi": "Two Horizons (बीनापाणि मोहंती)",
      "right_en": "Two Horizons (Binapani Mohanty)"
    },
    {
      "id": "e10-m5",
      "left_hi": "Smashed Little Ice-Pudding House",
      "left_en": "Smashed Little Ice-Pudding House",
      "right_hi": "Sun and Moon (कैथरीन मैन्सफील्ड)",
      "right_en": "Sun and Moon (Katherine Mansfield)"
    }
  ]
}$json$::jsonb,
    true
  ),
  (
    '10000018-0010-4000-8000-000000000004', 'bseb-10-eng', 'bseb-10-eng-ch10', 'Sentence Builder 1', 'PRACTICE', 'SENTENCE_BUILDER', 'FOUNDATION', NULL,
    'सही अंग्रेज़ी वाक्य बनाएँ: "हल्कू के पास कंबल के लिए तीन रुपये थे।"',
    'Build the sentence: "Halku had three rupees for a blanket"',
    NULL, NULL,
    'Past possession के लिए "had" और उद्देश्य के लिए "for a blanket" आता है।', 'Use past "had" followed by "three rupees for a blanket".',
    'सही वाक्य: "Halku had three rupees for a blanket"।', 'Correct sentence: "Halku had three rupees for a blanket".',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SENTENCE_BUILDER",
  "prompt_hi": "हल्कू के पास कंबल के लिए तीन रुपये थे।",
  "prompt_en": "Assemble this key fact from January Night",
  "grammar_formula": "Subject + had + Number + Plural Noun + for + a + Noun",
  "tokens": [
    "Halku",
    "had",
    "three",
    "rupees",
    "for",
    "a",
    "blanket"
  ],
  "distractors": [
    "have",
    "rupee"
  ],
  "correct_sentence": "Halku had three rupees for a blanket",
  "pronunciation_hi": "हल्कू हैड थ्री रूपीज़ फ़ॉर अ ब्लैंकेट"
}$json$::jsonb,
    true
  ),
  (
    '10000018-0010-4000-8000-000000000005', 'bseb-10-eng', 'bseb-10-eng-ch10', 'Sentence Builder 2', 'PRACTICE', 'SENTENCE_BUILDER', 'BOARD', NULL,
    'सही वाक्य सजाएँ: "मिस्टर गेस्लर लंदन में सर्वश्रेष्ठ जूते बनाते थे।"',
    'Build the sentence: "Mr Gessler made the best boots in London"',
    NULL, NULL,
    'Superlative "best" से पहले "the" और Past tense "made" आता है।', 'Use Past "made" + "the best boots" + "in London".',
    'सही वाक्य: "Mr Gessler made the best boots in London"।', 'Correct sentence: "Mr Gessler made the best boots in London".',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SENTENCE_BUILDER",
  "prompt_hi": "मिस्टर गेस्लर लंदन में सर्वश्रेष्ठ जूते बनाते थे।",
  "prompt_en": "Assemble the famous tribute from Quality",
  "grammar_formula": "Subject + V2 + the + Superlative + Plural Noun + in + Place",
  "tokens": [
    "Mr",
    "Gessler",
    "made",
    "the",
    "best",
    "boots",
    "in",
    "London"
  ],
  "distractors": [
    "makes",
    "better"
  ],
  "correct_sentence": "Mr Gessler made the best boots in London",
  "pronunciation_hi": "मिस्टर गेस्लर मेड द बेस्ट बूट्स इन लंदन"
}$json$::jsonb,
    true
  ),
  (
    '10000018-0010-4000-8000-000000000006', 'bseb-10-eng', 'bseb-10-eng-ch10', 'BSEB Reader Lab', 'PRACTICE', 'SCENARIO_LAB', 'BOARD', 'BSEB 2024',
    '"Why did the lawyer walk out of the lodge five hours early in The Bet?" का सर्वश्रेष्ठ 2-अंकीय उत्तर चुनें:',
    'Choose the best 2-mark BSEB answer to "Why did the lawyer leave the lodge five hours before the deadline in The Bet?":',
    NULL, NULL,
    '15 वर्षों के गहन अध्ययन से प्राप्त आत्मज्ञान और 20 लाख रूबल के स्वेच्छा-त्याग का उल्लेख करें।', 'Mention his spiritual awakening through 15 years of study and voluntary renunciation of two million roubles.',
    '15 वर्षों के गहन अध्ययन ने वकील को भौतिक संपत्ति की तुच्छता सिखा दी थी; अतः वह जानबूझकर 5 घंटे पहले निकल गया ताकि 20 लाख रूबल त्यागकर अपनी शर्त हार जाए।', 'Fifteen years of deep reading taught the lawyer to despise material greed, so he left 5 hours early to deliberately renounce the two million roubles.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SCENARIO_LAB",
  "variant": "WRITING_TEMPLATE",
  "scene_title_hi": "बोर्ड उत्तर जाँच: वकील द्वारा 20 लाख रूबल का त्याग",
  "scene_title_en": "Board Answer Check: Lawyer Renunciation in The Bet",
  "prompt_hi": "पूरे 2/2 अंक दिलाने वाला सटीक उत्तर चुनें:",
  "prompt_en": "Select the answer that strictly meets the BSEB 2-mark rubric:",
  "scene_diagram": null,
  "choices": [
    {
      "id": "c1",
      "icon": "FileText",
      "label_hi": "क्योंकि वकील समय की घड़ी देखना भूल गया था और गलती से पहले निकल गया।",
      "label_en": "Because the lawyer misread the clock and walked out by accident."
    },
    {
      "id": "c2",
      "icon": "PenTool",
      "label_hi": "15 वर्षों के गहन अध्ययन से वकील को ज्ञान हुआ कि भौतिक धन नश्वर व तुच्छ है; अतः उसने जानबूझकर 5 घंटे पहले बाहर निकलकर 20 लाख रूबल का त्याग कर दिया।",
      "label_en": "Fifteen years of intense study convinced the lawyer that earthly wealth is hollow; therefore he deliberately walked out five hours early to renounce the two million roubles."
    },
    {
      "id": "c3",
      "icon": "MessageSquare",
      "label_hi": "क्योंकि बैंकर ने उसे पहले ही 20 लाख रूबल नकद दे दिए थे।",
      "label_en": "Because the Banker had already paid him two million roubles in advance."
    },
    {
      "id": "c4",
      "icon": "List",
      "label_hi": "क्योंकि लॉज में अचानक आग लग गई थी।",
      "label_en": "Because the garden lodge suddenly caught fire."
    }
  ],
  "correct_choice_id": "c2"
}$json$::jsonb,
    true
  ),
  (
    '10000018-0010-4000-8000-000000000007', 'bseb-10-eng', 'bseb-10-eng-ch10', 'Halku Money MCQ', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB 2024',
    '"January Night" में हल्कू ने सर्दी का कंबल खरीदने के लिए कितने रुपये बचाकर रखे थे?',
    'In "January Night", how much money had Halku saved to buy a blanket for winter?',
    $json$[{"key":"A","text_hi":"तीन रुपये (Three rupees)","text_en":"Three rupees"},{"key":"B","text_hi":"दस रुपये","text_en":"Ten rupees"},{"key":"C","text_hi":"पचास रुपये","text_en":"Fifty rupees"},{"key":"D","text_hi":"सौ रुपये","text_en":"One hundred rupees"}]$json$::jsonb, 'A',
    'जिन्हें अंततः साहूकार सहना को कर्ज़ चुकाने के लिए देना पड़ा।', 'The exact tiny sum Munni handed over to landlord Sahna.',
    'हल्कू ने कंबल के लिए केवल तीन रुपये (three rupees) बचाए थे, जिन्हें सहना को देना पड़ा।', 'Halku had saved just three rupees to buy a blanket.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000018-0010-4000-8000-000000000008', 'bseb-10-eng', 'bseb-10-eng-ch10', 'Allergy System MCQ', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB 2023',
    'डॉ. राणा एस.पी. सिंह के अनुसार एलर्जी (Allergy) मानव शरीर की किस प्रणाली की खराबी (malfunction) है?',
    'According to Dr. Rana S.P. Singh, allergy is a malfunction of the human:',
    $json$[{"key":"A","text_hi":"पाचन तंत्र (Digestive system)","text_en":"Digestive system"},{"key":"B","text_hi":"प्रतिरक्षा तंत्र (Immune system)","text_en":"Immune system"},{"key":"C","text_hi":"कंकाल तंत्र (Skeletal system)","text_en":"Skeletal system"},{"key":"D","text_hi":"उत्सर्जन तंत्र (Excretory system)","text_en":"Excretory system"}]$json$::jsonb, 'B',
    'यह प्रणाली शरीर को रोगों से बचाती है।', 'The body natural defence system against disease.',
    'एलर्जी मानव प्रतिरक्षा तंत्र (human immune system) की खराबी है।', 'Allergy is defined as a malfunction of the human immune system.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000018-0010-4000-8000-000000000009', 'bseb-10-eng', 'bseb-10-eng-ch10', 'The Bet Duration MCQ', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB 2024',
    '"The Bet" में बैंकर और युवा वकील के बीच कितने वर्षों के एकांत कारावास की शर्त लगी थी?',
    'In Anton Chekhov "The Bet", for how many years did the lawyer agree to stay in solitary confinement?',
    $json$[{"key":"A","text_hi":"पाँच वर्ष","text_en":"Five years"},{"key":"B","text_hi":"दस वर्ष","text_en":"Ten years"},{"key":"C","text_hi":"पंद्रह वर्ष (Fifteen years)","text_en":"Fifteen years"},{"key":"D","text_hi":"पच्चीस वर्ष","text_en":"Twenty-five years"}]$json$::jsonb, 'C',
    'पहले 5 वर्ष की बात हुई थी, जिसे वकील ने बढ़ाकर 15 वर्ष कर दिया।', 'The lawyer raised the Banker offer of five years up to this period.',
    'बैंकर और वकील के बीच 15 वर्ष (fifteen years) के एकांत कारावास और दो मिलियन रूबल की शर्त लगी थी।', 'The lawyer agreed to fifteen years of solitary confinement for two million roubles.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000018-0010-4000-8000-000000000010', 'bseb-10-eng', 'bseb-10-eng-ch10', 'Mr Gessler Craft MCQ', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2023',
    '"Quality" कहानी में मिस्टर गेस्लर (Mr. Gessler) किस व्यवसाय के अद्वितीय कलाकार थे?',
    'In John Galsworthy "Quality", what was Mr. Gessler profession?',
    $json$[{"key":"A","text_hi":"दर्ज़ी (Tailor)","text_en":"Tailor"},{"key":"B","text_hi":"सुनार (Goldsmith)","text_en":"Goldsmith"},{"key":"C","text_hi":"बढ़ई (Carpenter)","text_en":"Carpenter"},{"key":"D","text_hi":"जूता-निर्माता / मोची (Bootmaker)","text_en":"Bootmaker (Shoemaker)"}]$json$::jsonb, 'D',
    'वे केवल ऑर्डर पर सर्वश्रेष्ठ चमड़े के जूते बनाते थे।', 'He crafted the finest handmade leather footwear in London.',
    'मिस्टर गेस्लर एक जर्मन जूता-निर्माता (bootmaker) थे जो जूते बनाने को कला मानते थे।', 'Mr. Gessler was a German master bootmaker in London West End.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000018-0010-4000-8000-000000000011', 'bseb-10-eng', 'bseb-10-eng-ch10', 'Sun and Moon Cry MCQ', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2022',
    '"Sun and Moon" में पार्टी के बाद किस चीज़ को टूटा देखकर सन फूट-फूटकर रोने लगा?',
    'In "Sun and Moon", seeing what smashed after the dinner party made Sun burst into tears?',
    $json$[{"key":"A","text_hi":"मेज़ पर रखा नन्हा आइस-पुडिंग घर (Little ice-pudding house)","text_en":"The little ice-pudding house on the table"},{"key":"B","text_hi":"उसका खिलौना घोड़ा","text_en":"His toy horse"},{"key":"C","text_hi":"खिड़की का शीशा","text_en":"The bedroom window glass"},{"key":"D","text_hi":"उसकी स्कूल की किताब","text_en":"His school picture book"}]$json$::jsonb, 'A',
    'वह सुंदर सजावट वाली मिठाई जिसे देखकर दोनों बच्चे मुग्ध हो गए थे।', 'The tiny decorative dessert house with a nut handle.',
    'पार्टी के बाद सुंदर मेज़ की बर्बादी और नन्हे आइस-पुडिंग घर (ice-pudding house) को टूटा देख सन रो पड़ा।', 'Sun wept heartbreakingly seeing the wrecked party table and the smashed little ice-pudding house.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000018-0010-4000-8000-000000000012', 'bseb-10-eng', 'bseb-10-eng-ch10', 'Two Horizons Format MCQ', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2024',
    'बीनापाणि मोहंती की कहानी "Two Horizons" किन दो पात्रों के बीच लिखे गए दो पत्रों पर आधारित है?',
    'Binapani Mohanty story "Two Horizons" consists of two letters exchanged between:',
    $json$[{"key":"A","text_hi":"पिता और पुत्र","text_en":"Father and son"},{"key":"B","text_hi":"माँ और विवाहित बेटी (Mother and daughter)","text_en":"Mother and married daughter"},{"key":"C","text_hi":"दो सहेलियाँ","text_en":"Two school friends"},{"key":"D","text_hi":"शिक्षक और छात्र","text_en":"Teacher and student"}]$json$::jsonb, 'B',
    'बेटी अपनी थकान लिखती है और माँ उसे आंतरिक संतोष का मार्ग दिखाती है।', 'A weary married daughter writes home and receives wise counsel from her mother.',
    '"Two Horizons" माँ और उसकी विवाहित बेटी (mother and daughter) के बीच लिखे गए दो मार्मिक पत्रों की कहानी है।', '"Two Horizons" is structured as two letters between a mother and her married daughter.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000018-0010-4000-8000-000000000013', 'bseb-10-eng', 'bseb-10-eng-ch10', 'Love Defiled Years MCQ', 'PRACTICE', 'MCQ', 'TOPPER', 'BSEB 2023',
    'गिरिधर झा की कहानी "Love Defiled" में कथावाचक और उसकी प्रेमिका का प्रेम संबंध कितने वर्षों तक चला था?',
    'In Giridhar Jha "Love Defiled", for how many years did the narrator love affair with his girlfriend last?',
    $json$[{"key":"A","text_hi":"दो वर्ष","text_en":"Two years"},{"key":"B","text_hi":"चार वर्ष","text_en":"Four years"},{"key":"C","text_hi":"आठ वर्ष (Eight years)","text_en":"Eight years"},{"key":"D","text_hi":"बारह वर्ष","text_en":"Twelve years"}]$json$::jsonb, 'C',
    'कथावाचक ने लगभग एक दशक के करीब (8 साल) के प्रेम के बाद कायरता दिखाई।', 'Recall the exact number of years mentioned in the narrator confession.',
    '"Love Defiled" में कथावाचक और उसकी प्रेमिका के बीच आठ वर्षों (eight years) का प्रेम संबंध था।', 'The narrator and his girlfriend shared an eight-year relationship.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000018-0010-4000-8000-000000000014', 'bseb-10-eng', 'bseb-10-eng-ch10', 'Crop Destroyed MCQ', 'PRACTICE', 'MCQ', 'TOPPER', 'BSEB 2024',
    '"January Night" में हल्कू के सो जाने पर किस जानवर ने उसकी पूरी फसल चरकर नष्ट कर दी?',
    'In "January Night", which wild animals entered Halku field and destroyed his crop while he slept?',
    $json$[{"key":"A","text_hi":"बंदर (Monkeys)","text_en":"Monkeys"},{"key":"B","text_hi":"हाथी (Elephants)","text_en":"Elephants"},{"key":"C","text_hi":"भेड़िये (Wolves)","text_en":"Wolves"},{"key":"D","text_hi":"नीलगायें (Nilgais)","text_en":"Nilgais (blue-bulls)"}]$json$::jsonb, 'D',
    'उत्तर भारत के खेतों में फसल चरने वाले बड़े जंगली हिरण-प्रजाति के पशु।', 'Wild blue-bulls common in North Indian farmlands.',
    'नीलगायों (nilgais) ने रात में हल्कू के खेत में घुसकर पूरी फसल नष्ट कर दी।', 'A herd of nilgais grazed and trampled Halku entire winter crop.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000018-0010-4000-8000-000000000015', 'bseb-10-eng', 'bseb-10-eng-ch10', 'Exam Pool: Gessler Death', 'EXAM_ONLY', 'MCQ', 'BOARD', 'BSEB 2024',
    '"Quality" कहानी के अंत में नए दुकान मालिक के अनुसार मिस्टर गेस्लर की मृत्यु किस कारण हुई?',
    'At the end of "Quality", what did the new English shop owner say caused Mr. Gessler death?',
    $json$[{"key":"A","text_hi":"धीमी भुखमरी (Slow starvation)","text_en":"Slow starvation"},{"key":"B","text_hi":"सड़क दुर्घटना","text_en":"A street accident"},{"key":"C","text_hi":"समुद्री तूफ़ान","text_en":"A sea storm"},{"key":"D","text_hi":"युद्ध में चोट","text_en":"A war injury"}]$json$::jsonb, 'A',
    'वे सारा पैसा किराये व बढ़िया चमड़े में लगा देते थे और खुद खाने का ध्यान नहीं रखते थे।', 'All his earnings went into rent and fine leather, leaving nothing for food.',
    'नए दुकानदार ने बताया कि मिस्टर गेस्लर की मृत्यु धीमी भुखमरी (slow starvation) से हुई।', 'The new owner revealed that Mr. Gessler died of slow starvation.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000018-0010-4000-8000-000000000016', 'bseb-10-eng', 'bseb-10-eng-ch10', 'Exam Pool: Bet Stake', 'EXAM_ONLY', 'MCQ', 'BOARD', 'BSEB 2023',
    '"The Bet" कहानी में बैंकर ने कितने रूबल की शर्त लगाई थी?',
    'What sum of money did the Banker stake in Anton Chekhov "The Bet"?',
    $json$[{"key":"A","text_hi":"एक लाख रूबल","text_en":"One hundred thousand roubles"},{"key":"B","text_hi":"दो मिलियन (20 लाख) रूबल (Two million roubles)","text_en":"Two million roubles"},{"key":"C","text_hi":"दस हज़ार रूबल","text_en":"Ten thousand roubles"},{"key":"D","text_hi":"पाँच मिलियन रूबल","text_en":"Five million roubles"}]$json$::jsonb, 'B',
    'अंग्रेज़ी में "two million roubles" की प्रसिद्ध रकम याद करें।', 'Recall the exact million-rouble figure renounced by the lawyer.',
    'बैंकर ने 15 वर्ष के एकांत कारावास के बदले दो मिलियन (20 लाख) रूबल की शर्त लगाई थी।', 'The Banker staked two million roubles against fifteen years of the lawyer freedom.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000018-0010-4000-8000-000000000017', 'bseb-10-eng', 'bseb-10-eng-ch10', 'Exam Pool: Love Defiled Husband', 'EXAM_ONLY', 'MCQ', 'TOPPER', 'BSEB 2024',
    '"Love Defiled" में कथावाचक की पूर्व प्रेमिका का विवाह किस पद पर कार्यरत अधिकारी से हुआ?',
    'In "Love Defiled", whom did the narrator former girlfriend marry?',
    $json$[{"key":"A","text_hi":"एक फ़िल्म निर्देशक","text_en":"A film director"},{"key":"B","text_hi":"एक बैंक मैनेजर","text_en":"A bank manager"},{"key":"C","text_hi":"एक आईएएस अधिकारी (An IAS officer)","text_en":"An IAS officer"},{"key":"D","text_hi":"एक पायलट","text_en":"A commercial pilot"}]$json$::jsonb, 'C',
    'भारत की सर्वोच्च सिविल सेवा (Indian Administrative Service) के अधिकारी।', 'An officer of India premier civil service.',
    'कथावाचक की पूर्व प्रेमिका का विवाह एक आईएएस अधिकारी (IAS officer) से हुआ था।', 'His former girlfriend married an IAS officer and treated the narrator with quiet grace.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000018-0010-4000-8000-000000000018', 'bseb-10-eng', 'bseb-10-eng-ch10', 'Exam Pool: Allergic March', 'EXAM_ONLY', 'MCQ', 'TOPPER', 'BSEB 2024',
    '"Allergy" पाठ के अनुसार बचपन का एक्ज़िमा (eczema) आगे चलकर अस्थमा (asthma) में बदलना क्या कहलाता है?',
    'According to "Allergy", the progression from childhood eczema to later asthma is termed:',
    $json$[{"key":"A","text_hi":"इम्यून स्लीप","text_en":"Immune sleep"},{"key":"B","text_hi":"पॉलेन साइकिल","text_en":"Pollen cycle"},{"key":"C","text_hi":"फ़ीवर वेव","text_en":"Fever wave"},{"key":"D","text_hi":"एलर्जिक मार्च (Allergic march)","text_en":"Allergic march"}]$json$::jsonb, 'D',
    'एलर्जी के क्रमिक विकास के लिए पाठ में "march" शब्द प्रयुक्त है।', 'Look for the medical phrase pairing "Allergic" with forward progression.',
    'बचपन के एक्ज़िमा का बाद में अस्थमा या हे फ़ीवर में बदलना "Allergic march" कहलाता है।', 'Dr. Rana S.P. Singh explains this clinical progression as the "allergic march".',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000018-0010-4000-8000-000000000019', 'bseb-10-eng', 'bseb-10-eng-ch10', 'Halku Relief 2M', 'PRACTICE', 'SHORT_2M', 'BOARD', 'BSEB 2024',
    'अपनी पूरी फसल नष्ट हो जाने के बाद भी हल्कू ने "January Night" के अंत में राहत की साँस क्यों ली?',
    'Why did Halku feel a strange sense of relief at the end of "January Night" even after his entire crop was destroyed?',
    NULL, NULL,
    'बिना कंबल पूस की कड़कड़ाती रातों में खेत की रखवाली की यातना से मुक्ति का उल्लेख करें।', 'Explain that losing the crop freed him from freezing every night in the fields without a blanket.',
    NULL, NULL,
    'यद्यपि नीलगायों ने हल्कू की पूरी फसल नष्ट कर दी थी, फिर भी वह भीतर से राहत महसूस करता है क्योंकि बटाईदारी की खेती से उसे कर्ज़ और कष्ट के सिवा कुछ नहीं मिलता था। अब उसे बिना कंबल **पूस की कड़कड़ाती सर्द रातों में खेत में ठिठुरते हुए नहीं सोना पड़ेगा।**', 'Although nilgais ruined his entire crop, Halku felt bitter relief because tenant farming brought only endless debt and misery. At least he would **no longer have to freeze outside in the bitter January cold** guarding fields without a blanket.',
    $json$[{"cue_hi":"बटाईदारी से केवल कर्ज़ व गरीबी","cue_en":"Tenant farming brought only debt and misery"},{"cue_hi":"अब कड़कड़ाती ठंड में बाहर नहीं सोना पड़ेगा","cue_en":"No longer forced to sleep out in freezing cold"}]$json$::jsonb,
    $json$[{"step_no":1,"marks":1,"criterion_hi":"नीलगायों द्वारा फसल नष्ट होने व बटाईदारी के कर्ज़ का संदर्भ","criterion_en":"Notes crop destruction by nilgais and hopeless tenant debt"},{"step_no":2,"marks":1,"criterion_hi":"बिना कंबल सर्द रातों में खेत की रखवाली से मुक्ति की राहत","criterion_en":"Explains relief from sleeping out in freezing winter nights"}]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000018-0010-4000-8000-000000000020', 'bseb-10-eng', 'bseb-10-eng-ch10', 'The Bet Summary 5M', 'PRACTICE', 'LONG_5M', 'TOPPER', 'BSEB 2023',
    'एंटन चेखव की कहानी "The Bet" का सारांश लिखें और स्पष्ट करें कि अंत में नैतिक विजय किसकी होती है।',
    'Summarize Anton Chekhov "The Bet" and explain who wins the true moral victory at the end.',
    NULL, NULL,
    'मृत्युदंड बनाम आजीवन कारावास बहस, 15 वर्ष व 20 लाख रूबल की शर्त, वकील का अध्ययन, बैंकर की हत्या योजना, और 5 घंटे पहले त्यागपत्र लिखें।', 'Trace the debate, 15-year/2M-rouble bet, lawyer transformation, Banker murder plan, and 5-hour-early renunciation.',
    NULL, NULL,
    'महान रूसी कथाकार **एंटन चेखव** की कहानी **"The Bet"** दिखाती है कि सच्चा आत्मज्ञान भौतिक धन से कहीं श्रेष्ठ है।

एक पार्टी में **मृत्युदंड बनाम आजीवन कारावास** पर बहस छिड़ जाती है। धनी **बैंकर** कहता है कि मृत्युदंड बेहतर है, जबकि **25-वर्षीय वकील** कहता है कि किसी भी तरह जीवित रहना श्रेष्ठ है। दोनों के बीच **15 वर्ष के एकांत कारावास** और **दो मिलियन (20 लाख) रूबल** की शर्त लग जाती है।

15 वर्षों तक बैंकर के बगीचे के लॉज में कैद रहकर वकील पियानो, साहित्य, छह भाषाएँ, दर्शन, धर्मग्रंथ और विज्ञान का गहन अध्ययन करता है। उधर 15वें वर्ष तक बैंकर सट्टे में कंगाल हो जाता है और रिहाई से एक रात पहले वकील की हत्या करने लॉज में जाता है। वहाँ उसे वकील का **पत्र** मिलता है जिसमें उसने भौतिक धन को तुच्छ बताकर **दो मिलियन रूबल का त्याग** कर दिया और समय से **पाँच घंटे पहले** लॉज छोड़कर चला गया। बैंकर आत्मग्लानि में रो पड़ता है — स्पष्ट है कि **नैतिक विजय वकील की होती है।**', 'Anton Chekhov masterpiece **"The Bet"** demonstrates that spiritual wisdom is infinitely greater than earthly wealth.

At a dinner party debating **capital punishment versus life imprisonment**, a rich **Banker** argues death is more humane, while a **25-year-old Lawyer** insists living anyhow is better than dying. They strike a reckless wager: **15 years** of solitary confinement in the Banker lodge for **two million roubles**.

Over fifteen years, the lawyer progresses from loneliness and piano music to mastering classics, **six languages**, philosophy, the Gospels, and sciences. Meanwhile, reckless stock speculation leaves the Banker nearly bankrupt. On the final night, he enters the lodge intending to murder the lawyer—only to find a letter in which the lawyer **despises material greed, renounces the two million roubles**, and walks out **five hours before the deadline**. Overwhelmed by self-contempt, the Banker weeps and locks the letter in his fireproof safe. Unquestionably, the **lawyer wins the true moral victory**.',
    $json$[{"cue_hi":"Anton Chekhov · Capital punishment vs life imprisonment","cue_en":"Anton Chekhov · Capital punishment vs life imprisonment"},{"cue_hi":"15 years solitary confinement for 2 million roubles","cue_en":"15 years solitary confinement for 2 million roubles"},{"cue_hi":"Lawyer masters books, languages, philosophy; Banker goes broke","cue_en":"Lawyer attains wisdom; Banker plans murder"},{"cue_hi":"Renounces 2M roubles & leaves 5 hours early -> moral victory","cue_en":"Renounces 2M roubles & leaves 5 hrs early -> moral victory"}]$json$::jsonb,
    $json$[{"step_no":1,"marks":1,"criterion_hi":"लेखक (Anton Chekhov) व मृत्युदंड बनाम कारावास की बहस का परिचय","criterion_en":"Introduces Anton Chekhov and the party debate"},{"step_no":2,"marks":1.5,"criterion_hi":"15 वर्ष की कैद, 20 लाख रूबल की शर्त व वकील के बौद्धिक विकास का वर्णन","criterion_en":"Covers 15-year/2M-rouble bet and lawyer scholarly growth"},{"step_no":3,"marks":1.5,"criterion_hi":"बैंकर की कंगाली, हत्या की योजना और वकील का 5 घंटे पूर्व त्यागपत्र","criterion_en":"Explains Banker ruin, murder plan, and 5-hour-early renunciation"},{"step_no":4,"marks":1,"criterion_hi":"वकील की नैतिक विजय और ज्ञान की श्रेष्ठता पर निष्कर्ष","criterion_en":"Concludes with lawyer moral victory over greed"}]$json$::jsonb,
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

-- =============================================================================
-- CHAPTER 11: bseb-10-eng-ch11 — Class 10 Board English Grammar Mastery — Tense, Voice, Narration & Translation
-- =============================================================================

INSERT INTO public.chapter_notes (
  chapter_id, mindmap_json, sections_json, board_capsule_json, quality_checks_json, status, version
) VALUES (
  'bseb-10-eng-ch11',
  $json${
  "title_hi": "30-सेकंड माइंडमैप: कक्षा 10 बोर्ड अंग्रेज़ी व्याकरण (30+ अंक)",
  "title_en": "30-Second Mindmap: Class 10 Board English Grammar (30+ Marks)",
  "read_time_seconds": 30,
  "central_node": {
    "id": "eng11-root",
    "label_hi": "BSEB Grammar Mastery",
    "label_en": "BSEB Grammar Mastery",
    "subtitle_hi": "OMR के ~55% प्रश्न सीधे व्याकरण से!",
    "subtitle_en": "~55% of Matric OMR MCQs come straight from Grammar!"
  },
  "branches": [
    {
      "id": "eng11-b1",
      "label_hi": "1. Tense & Subject-Verb Agreement",
      "label_en": "1. Tense & Subject-Verb Agreement",
      "color": "#1E3A8A",
      "children": [
        {
          "id": "eng11-b1-1",
          "label_hi": "Signal words: daily (V1/V5), yesterday (V2), since/for (has/have been + V4)",
          "label_en": "Signals: daily (V1/V5), yesterday (V2), since/for (has/have been + V4)"
        },
        {
          "id": "eng11-b1-2",
          "label_hi": "Each/Every/Neither -> Singular Verb · Bread and butter -> is",
          "label_en": "Each/Every/Neither -> Singular · Bread and butter -> is"
        }
      ]
    },
    {
      "id": "eng11-b2",
      "label_hi": "2. Active-Passive & Narration",
      "label_en": "2. Active-Passive & Narration",
      "color": "#059669",
      "children": [
        {
          "id": "eng11-b2-1",
          "label_hi": "Passive सूत्र: Object -> Subject + be-form + V3 + by + Agent",
          "label_en": "Passive rule: Object -> Subject + be-form + V3 + by + Agent"
        },
        {
          "id": "eng11-b2-2",
          "label_hi": "Narration SON-123: 1st->Subject, 2nd->Object, 3rd->No change",
          "label_en": "Narration SON-123: 1st->Subj, 2nd->Obj, 3rd->No change"
        }
      ]
    },
    {
      "id": "eng11-b3",
      "label_hi": "3. Prepositions & Modals",
      "label_en": "3. Prepositions & Modals",
      "color": "#D97706",
      "children": [
        {
          "id": "eng11-b3-1",
          "label_hi": "Fixed: fond of, afraid of, die of, junior to, good at, prefer to",
          "label_en": "Fixed: fond of, afraid of, die of, junior to, good at, prefer to"
        },
        {
          "id": "eng11-b3-2",
          "label_hi": "Modals: May (अनुमति/प्रार्थना), Must (अनिवार्य), Should/Ought to (कर्तव्य)",
          "label_en": "Modals: May (permission/wish), Must (obligation), Should (duty)"
        }
      ]
    },
    {
      "id": "eng11-b4",
      "label_hi": "4. Translation, Idioms & Spelling",
      "label_en": "4. Translation, Idioms & Spelling",
      "color": "#7C3AED",
      "children": [
        {
          "id": "eng11-b4-1",
          "label_hi": "Hindi -> English: तैरना एक कला है, सुबह से वर्षा, डॉक्टर-रोगी वाक्य",
          "label_en": "Top Translations: Swimming is an art, raining since morning, doctor-patient"
        },
        {
          "id": "eng11-b4-2",
          "label_hi": "Board Spellings: committee, receive, necessary, grammar, environment",
          "label_en": "Board Spellings: committee, receive, necessary, grammar, environment"
        }
      ]
    }
  ]
}$json$::jsonb,
  $json$[
  {
    "id": "eng11-sec1-tense",
    "order": 1,
    "heading_hi": "1. Tense & Time (काल व समय) — BSEB संकेत-शब्द ट्रिक",
    "heading_en": "1. Tense & Time — BSEB Signal-Word Master Shortcut",
    "analogy_hi": "जैसे ट्रेन का सिग्नल देखकर ड्राइवर तुरंत समझ जाता है कि रुकना है या बढ़ना है, वैसे ही वाक्य के समय-संकेत (yesterday, since morning, every day, already) देखकर आप 3 सेकंड में सही Tense चुन सकते हैं!",
    "analogy_en": "Just as railway signals guide a train instantly, time-marker words (yesterday, since morning, daily, already) reveal the exact correct verb tense in three seconds!",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "BSEB मैट्रिक Tense चार्ट — संकेत शब्द व अचूक क्रिया रूप",
      "title_en": "BSEB Matric Tense Table — Signal Words & Verb Structures",
      "caption_hi": "बिहार बोर्ड OMR के सर्वाधिक पूछे जाने वाले 8 Tense पैटर्न",
      "caption_en": "Eight highest-frequency Tense rules tested in Matric OMR papers",
      "headers_hi": [
        "Tense (काल)",
        "संकेत शब्द (Signal Words)",
        "क्रिया सूत्र व उदाहरण"
      ],
      "headers_en": [
        "Tense",
        "Signal Words",
        "Verb Formula & Example"
      ],
      "rows": [
        {
          "cells_hi": [
            "Simple Present",
            "daily, always, every day, universal truth",
            "V1 / V5 (s/es) -> The sun rises in the east."
          ],
          "cells_en": [
            "Simple Present",
            "daily, always, every day, universal truth",
            "V1 / V5 (s/es) -> The sun rises in the east."
          ]
        },
        {
          "cells_hi": [
            "Present Continuous",
            "now, at present, look!, listen!",
            "is/am/are + V-ing -> He is reading now."
          ],
          "cells_en": [
            "Present Continuous",
            "now, at present, look!, listen!",
            "is/am/are + V-ing -> He is reading now."
          ]
        },
        {
          "cells_hi": [
            "Present Perfect",
            "just, already, yet, recently, ever",
            "has/have + V3 -> She has just arrived."
          ],
          "cells_en": [
            "Present Perfect",
            "just, already, yet, recently, ever",
            "has/have + V3 -> She has just arrived."
          ]
        },
        {
          "cells_hi": [
            "Present Perfect Cont.",
            "since (निश्चित समय), for (अवधि)",
            "has/have been + V-ing -> It has been raining since morning."
          ],
          "cells_en": [
            "Present Perfect Cont.",
            "since (point of time), for (period)",
            "has/have been + V-ing -> It has been raining since morning."
          ]
        },
        {
          "cells_hi": [
            "Simple Past",
            "yesterday, ago, last night/year, in 1947",
            "V2 (did + V1) -> He came yesterday."
          ],
          "cells_en": [
            "Simple Past",
            "yesterday, ago, last night/year, in 1947",
            "V2 (did + V1) -> He came yesterday."
          ]
        },
        {
          "cells_hi": [
            "Past Perfect Pair",
            "before / after (दो भूतकाल कार्य)",
            "पहला कार्य had + V3, दूसरा V2 -> Patient had died before doctor came."
          ],
          "cells_en": [
            "Past Perfect Pair",
            "before / after (two past actions)",
            "Earlier had + V3, later V2 -> The patient had died before the doctor came."
          ]
        },
        {
          "cells_hi": [
            "Simple Future",
            "tomorrow, next week/month, soon",
            "shall/will + V1 -> We shall visit Patna tomorrow."
          ],
          "cells_en": [
            "Simple Future",
            "tomorrow, next week/month, soon",
            "shall/will + V1 -> We shall visit Patna tomorrow."
          ]
        },
        {
          "cells_hi": [
            "Conditional Type 1",
            "If + Simple Present, ...",
            "If you work hard, you will succeed."
          ],
          "cells_en": [
            "Conditional Type 1",
            "If + Simple Present, ...",
            "If you work hard, you will succeed."
          ]
        }
      ]
    },
    "concept_md_hi": "### बिहार बोर्ड के 3 सबसे लोकप्रिय Tense नियम\n1. **Since बनाम For:** निश्चित बिंदु (`since morning, since 2015, since Monday, since 4 o'clock`) के साथ **since** और अवधि (`for two hours, for five days, for three years`) के साथ **for** लगता है — और हमेशा **has/have been + V-ing** आता है!\n2. **दो भूतकाल घटनाएँ (Before / After):** जो कार्य पहले समाप्त हुआ उसमें **had + V3**, और जो बाद में हुआ उसमें **V2** आता है: *The train **had left** before I **reached** the station.*\n3. **Conditional Trap (`If`):** `If` वाले उपवाक्य में भविष्यकाल होने पर भी **will/shall नहीं** लगता, बल्कि **Simple Present** लगता है: *If it **rains**, we shall stay indoors.*",
    "concept_md_en": "### Top 3 BSEB Tense Traps to Master\n1. **Since vs For:** Use **since** for a starting point (*since morning, since 2018*) and **for** for duration (*for two hours, for five days*), paired with **has/have been + V-ing**.\n2. **Two Past Actions (Before / After):** Earlier action uses **had + V3**; later action uses **V2**: *The train **had left** before I **reached** the station.*\n3. **If-Clause Rule:** Never put `will` inside the `if`-clause: write *If he **comes**, I shall help him* (NOT *If he will come*).",
    "exam_tip_hi": "वाक्य में `yesterday`, `ago` या `last week` दिखते ही बिना सोचे **V2 (Simple Past)** चुनें — कभी `has/have + V3` न लगाएँ!",
    "exam_tip_en": "Whenever you spot `yesterday`, `ago`, or `last night`, pick **V2 (Simple Past)**—never Present Perfect!",
    "glossary_terms": [
      {
        "term_hi": "Past Participle (V3)",
        "term_en": "Past Participle (V3)",
        "pronunciation_hi": "पास्ट पार्टिसिपल",
        "definition_hi": "क्रिया का तीसरा रूप (जैसे go-went-gone, write-wrote-written) जो Perfect व Passive में लगता है।",
        "definition_en": "Third form of a verb (e.g., gone, written) used in Perfect tenses and Passive voice."
      },
      {
        "term_hi": "Conditional Clause (शर्तवाचक उपवाक्य)",
        "term_en": "Conditional Clause",
        "pronunciation_hi": "कंडीशनल क्लॉज़",
        "definition_hi": "If या Unless से शुरू होने वाला शर्त दर्शाने वाला उपवाक्य।",
        "definition_en": "A clause starting with If or Unless stating a condition."
      }
    ],
    "quick_check": {
      "q_hi": "सही क्रिया रूप भरें: 'The patient ______ (die) before the doctor came.'",
      "q_en": "Fill in the correct verb form: 'The patient ______ (die) before the doctor came.'",
      "answer_hi": "**had died** (क्योंकि पहले समाप्त कार्य में Past Perfect `had + V3` आता है)।",
      "answer_en": "**had died** (earlier of two past actions takes Past Perfect)."
    }
  },
  {
    "id": "eng11-sec2-voice-narration",
    "order": 2,
    "heading_hi": "2. Active & Passive Voice तथा Direct & Indirect Narration (अचूक सूत्र)",
    "heading_en": "2. Active/Passive Voice & Direct/Indirect Narration Mastery",
    "analogy_hi": "Passive Voice का एक ही स्वर्ण नियम है — हर Passive वाक्य में हमेशा क्रिया का तीसरा रूप (V3) रहता है! और Narration में SON-123 फ़ॉर्मूला याद रख लें तो Pronoun कभी गलत नहीं होता।",
    "analogy_en": "One golden rule unlocks Passive Voice—every passive sentence uses V3—and the SON-123 formula guarantees 100% accuracy in Narration pronouns!",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "Voice & Narration — बिहार बोर्ड त्वरित परिवर्तन तालिका",
      "title_en": "Voice & Narration — Quick Transformation Matrix",
      "caption_hi": "Active से Passive तथा Direct से Indirect के अचूक नियम व उदाहरण",
      "caption_en": "Core conversion rules for Active-Passive Voice and Direct-Indirect Speech",
      "headers_hi": [
        "नियम / प्रकार",
        "Active / Direct रूप",
        "Passive / Indirect रूप"
      ],
      "headers_en": [
        "Rule / Type",
        "Active / Direct Form",
        "Passive / Indirect Form"
      ],
      "rows": [
        {
          "cells_hi": [
            "Voice: Simple Present",
            "He writes a letter.",
            "A letter is written by him."
          ],
          "cells_en": [
            "Voice: Simple Present",
            "He writes a letter.",
            "A letter is written by him."
          ]
        },
        {
          "cells_hi": [
            "Voice: Continuous",
            "She is singing a song.",
            "A song is being sung by her."
          ],
          "cells_en": [
            "Voice: Continuous",
            "She is singing a song.",
            "A song is being sung by her."
          ]
        },
        {
          "cells_hi": [
            "Voice: Perfect",
            "They have won the match.",
            "The match has been won by them."
          ],
          "cells_en": [
            "Voice: Perfect",
            "They have won the match.",
            "The match has been won by them."
          ]
        },
        {
          "cells_hi": [
            "Voice: Modal / Imperative",
            "Open the door. / He can do it.",
            "Let the door be opened. / It can be done by him."
          ],
          "cells_en": [
            "Voice: Modal / Imperative",
            "Open the door. / He can do it.",
            "Let the door be opened. / It can be done by him."
          ]
        },
        {
          "cells_hi": [
            "Voice: Who-Question",
            "Who broke this glass?",
            "By whom was this glass broken?"
          ],
          "cells_en": [
            "Voice: Who-Question",
            "Who broke this glass?",
            "By whom was this glass broken?"
          ]
        },
        {
          "cells_hi": [
            "Narration: Assertive",
            "He said to me, \"I am busy.\"",
            "He told me that he was busy."
          ],
          "cells_en": [
            "Narration: Assertive",
            "He said to me, \"I am busy.\"",
            "He told me that he was busy."
          ]
        },
        {
          "cells_hi": [
            "Narration: Yes/No Q",
            "She said to him, \"Are you ready?\"",
            "She asked him if he was ready."
          ],
          "cells_en": [
            "Narration: Yes/No Q",
            "She said to him, \"Are you ready?\"",
            "She asked him if he was ready."
          ]
        },
        {
          "cells_hi": [
            "Narration: Universal Truth",
            "The teacher said, \"Honesty is the best policy.\"",
            "The teacher said that honesty is the best policy. (Tense अपरिवर्तित)"
          ],
          "cells_en": [
            "Narration: Universal Truth",
            "The teacher said, \"Honesty is the best policy.\"",
            "The teacher said that honesty is the best policy. (No backshift)"
          ]
        }
      ]
    },
    "concept_md_hi": "### Narration के 4 अचूक नियम (BSEB OMR के 6–8 अंक पक्के!)\n1. **SON-123 नियम (Pronoun Change):**\n   - **1st Person (I, we, my)** -> Reporting Verb के **Subject (S)** के अनुसार।\n   - **2nd Person (you, your)** -> Reporting Verb के **Object (O)** के अनुसार।\n   - **3rd Person (he, she, it, they)** -> **No Change (N)**।\n2. **समय-दूरी परिवर्तन:** `now -> then`, `today -> that day`, `tomorrow -> the next day`, `yesterday -> the previous day`, `here -> there`, `this -> that`।\n3. **प्रश्नात्मक वाक्य (Interrogative):** `said to -> asked`, Yes/No प्रश्न में **if / whether** लगाएँ (`that` नहीं!), और वाक्य को सीधा (`Subject + Verb`) कर दें। `Wh-` शब्द होने पर वही शब्द संयोजक बनता है।\n4. **आज्ञावाचक (Imperative):** `ordered / advised / requested + to + V1` (*He requested me **to help** him.*)। `Don't` बदलकर **not to** हो जाता है।",
    "concept_md_en": "### Four Golden Rules of Narration\n1. **SON-123 Pronoun Rule:** 1st Person changes per **Subject**, 2nd Person per **Object**, 3rd Person = **No change**.\n2. **Time-Place Shifts:** `now -> then`, `today -> that day`, `tomorrow -> the next day`, `yesterday -> the previous day`, `this -> that`.\n3. **Interrogatives:** Replace `said to` with `asked`; use `if/whether` for Yes/No questions (never `that`!) and convert to statement order (*asked me where I lived*, NOT *where did I live*).\n4. **Imperatives:** Use `ordered/advised/requested + to + V1` (and `not to + V1` for `Don't`).",
    "exam_tip_hi": "Passive Voice में `Continuous` देखते ही **being + V3**, `Perfect` देखते ही **been + V3**, और `Modal` देखते ही **be + V3** पकड़ें — 100% सही उत्तर मिलेगा!",
    "exam_tip_en": "Instant Passive check: Continuous = **being + V3**, Perfect = **been + V3**, Modal = **be + V3**!",
    "glossary_terms": [
      {
        "term_hi": "Reporting Verb (रिपोर्टिंग वर्ब)",
        "term_en": "Reporting Verb",
        "pronunciation_hi": "रिपोर्टिंग वर्ब",
        "definition_hi": "उद्धरण चिह्न के बाहर की क्रिया (जैसे said, told, asked) जो वक्ता का कथन बताती है।",
        "definition_en": "The verb outside quotation marks (e.g., said, asked) introducing reported speech."
      },
      {
        "term_hi": "Imperative Sentence (आज्ञावाचक वाक्य)",
        "term_en": "Imperative Sentence",
        "pronunciation_hi": "इम्पैरेटिव सेंटेंस",
        "definition_hi": "आदेश, सलाह या निवेदन व्यक्त करने वाला वाक्य जो V1 से शुरू होता है।",
        "definition_en": "A sentence expressing an order, advice, or request starting with V1."
      }
    ],
    "quick_check": {
      "q_hi": "'Who taught you English?' का सही Passive Voice क्या होगा?",
      "q_en": "What is the correct Passive Voice of 'Who taught you English?'",
      "answer_hi": "**By whom were you taught English?**",
      "answer_en": "**By whom were you taught English?**"
    }
  },
  {
    "id": "eng11-sec3-prep-modals-sva",
    "order": 3,
    "heading_hi": "3. Prepositions, Modals एवं Subject-Verb Agreement (उच्च-अंक नियम)",
    "heading_en": "3. Prepositions, Modals & Subject-Verb Agreement",
    "analogy_hi": "Preposition और Subject-Verb Agreement बिहार बोर्ड के सबसे अधिक पूछे जाने वाले क्षेत्र हैं — बस 20 Fixed Prepositions और 6 SVA नियम याद कर लें, तो 12–15 OMR प्रश्न सेकंडों में हल हो जाते हैं!",
    "analogy_en": "Prepositions, Modals, and Subject-Verb Agreement account for 12–15 OMR questions every year—mastering these crisp rules turns them into effortless marks!",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "Fixed Prepositions, Modals & Subject-Verb Agreement चार्ट",
      "title_en": "Fixed Prepositions, Modals & SVA Master Chart",
      "caption_hi": "मैट्रिक परीक्षा में हर वर्ष दोहराए जाने वाले अचूक व्याकरण नियम",
      "caption_en": "Most repeatedly tested prepositions, modals, and agreement rules in BSEB",
      "headers_hi": [
        "व्याकरण वर्ग",
        "अचूक नियम / जोड़ा",
        "सही बोर्ड उदाहरण"
      ],
      "headers_en": [
        "Grammar Topic",
        "Exact Rule / Pair",
        "Board Exam Example"
      ],
      "rows": [
        {
          "cells_hi": [
            "Fixed Preposition (रोग)",
            "die of (बीमारी से), die from (चोट/भूख)",
            "He died of cholera. / He died from hunger."
          ],
          "cells_en": [
            "Fixed Preposition (Death)",
            "die of (disease), die from (cause)",
            "He died of cholera. / He died from hunger."
          ]
        },
        {
          "cells_hi": [
            "Fixed Preposition (-ior)",
            "senior/junior/superior/inferior/prefer + to",
            "He is senior to me. / I prefer tea to coffee."
          ],
          "cells_en": [
            "Fixed Preposition (-ior)",
            "senior/junior/superior/prefer + to",
            "He is senior to me. / I prefer tea to coffee."
          ]
        },
        {
          "cells_hi": [
            "Fixed Preposition (भाव)",
            "fond of, afraid of, proud of, good at, beware of",
            "She is fond of music. / He is good at Maths."
          ],
          "cells_en": [
            "Fixed Preposition (Traits)",
            "fond of, afraid of, proud of, good at, beware of",
            "She is fond of music. / He is good at Maths."
          ]
        },
        {
          "cells_hi": [
            "Between vs Among",
            "Between: 2 के बीच · Among: 2 से अधिक",
            "Divide sweets between Ram and Shyam / among boys."
          ],
          "cells_en": [
            "Between vs Among",
            "Between: two · Among: more than two",
            "Divide sweets between two boys / among all students."
          ]
        },
        {
          "cells_hi": [
            "Modals (May/Must/Should)",
            "May = अनुमति/प्रार्थना · Must = अनिवार्य · Should = सलाह",
            "May God bless you! / We must obey traffic rules."
          ],
          "cells_en": [
            "Modals (May/Must/Should)",
            "May = wish/permission · Must = necessity · Should = advice",
            "May God bless you! / We must obey traffic rules."
          ]
        },
        {
          "cells_hi": [
            "SVA: Each / Every / One of",
            "Each/Every/Either/Neither + Singular Verb",
            "Each of the boys has a pen. / Neither road is safe."
          ],
          "cells_en": [
            "SVA: Each / Every / One of",
            "Each/Every/Either/Neither + Singular Verb",
            "Each of the boys has a pen. / Neither road is safe."
          ]
        },
        {
          "cells_hi": [
            "SVA: Paired Nouns / As well as",
            "Bread & butter = is · Ram as well as his friends = is",
            "Slow and steady wins the race. / Bread and butter is wholesome."
          ],
          "cells_en": [
            "SVA: Paired Nouns / As well as",
            "Single idea = Singular · First subject with as well as",
            "Slow and steady wins the race. / Ram as well as his friends is here."
          ]
        }
      ]
    },
    "concept_md_hi": "### बिहार बोर्ड के 4 गोल्डन शॉर्टकट\n1. **`In / On / At` (समय व स्थान):** बड़े शहर/महीने/वर्ष = **in** (*in Patna, in July*), दिन/तारीख = **on** (*on Monday, on 15 August*), सटीक समय/छोटा स्थान = **at** (*at 6 a.m., at the station*)।\n2. **`By` बनाम `With`:** करने वाले व्यक्ति के लिए **by**, औज़ार/हथियार के लिए **with** (*The snake was killed **by** him **with** a stick.*)।\n3. **`A number of` बनाम `The number of`:** `A number of students **are** present` (Plural), लेकिन `The number of students **is** fifty` (Singular)!\n4. **`Neither...nor` / `Either...or`:** क्रिया हमेशा **सबसे नज़दीकी कर्ता (nearest subject)** के अनुसार लगती है: *Neither he nor his friends **were** present.*",
    "concept_md_en": "### Four Golden Shortcuts for OMR Accuracy\n1. **`In / On / At`:** Months/years/cities -> **in** (*in Bihar, in March*); days/dates -> **on** (*on Sunday*); exact time/points -> **at** (*at 7 p.m., at the gate*).\n2. **`By` vs `With`:** Agent = **by**, instrument/tool = **with** (*The letter was written **by** her **with** a pen.*).\n3. **`A number of` vs `The number of`:** `A number of boys **are** playing` (Plural), whereas `The number of boys **is** forty` (Singular)!\n4. **Proximity Rule (`Neither...nor`):** Verb agrees with the **nearest subject**: *Neither the teacher nor the students **were** late.*",
    "exam_tip_hi": "BSEB का सबसे प्रसिद्ध ट्रैप: `prefer`, `senior`, `junior`, `superior` के बाद कभी `than` नहीं लगता — हमेशा **`to`** लगता है!",
    "exam_tip_en": "Top BSEB trap: `prefer`, `senior`, `junior`, `inferior`, and `superior` ALWAYS take **`to`**—never `than`!",
    "glossary_terms": [
      {
        "term_hi": "Auxiliary Modal (सहायक मॉडल क्रिया)",
        "term_en": "Modal Auxiliary",
        "pronunciation_hi": "मॉडल ऑक्ज़िलरी",
        "definition_hi": "can, could, may, might, must, should, ought to आदि जो क्षमता, अनुमति या कर्तव्य दर्शाते हैं (इनके बाद हमेशा V1 आता है)।",
        "definition_en": "Helping verbs like can, may, must, should expressing ability, permission, or duty (always followed by V1)."
      },
      {
        "term_hi": "Concord (कर्ता-क्रिया मेल)",
        "term_en": "Subject-Verb Concord",
        "pronunciation_hi": "सब्जेक्ट-वर्ब कॉनकॉर्ड",
        "definition_hi": "वाक्य में कर्ता के वचन (Singular/Plural) के अनुसार सही क्रिया रूप का मेल।",
        "definition_en": "Grammatical agreement in number between subject and verb."
      }
    ],
    "quick_check": {
      "q_hi": "सही Preposition भरें: 'I prefer milk ______ tea.' और 'He died ______ malaria.'",
      "q_en": "Fill the blanks: 'I prefer milk ______ tea.' and 'He died ______ malaria.'",
      "answer_hi": "**to** (prefer milk **to** tea) तथा **of** (died **of** malaria)।",
      "answer_en": "**to** (prefer milk **to** tea) and **of** (died **of** malaria)."
    }
  },
  {
    "id": "eng11-sec4-idioms-spelling",
    "order": 4,
    "heading_hi": "4. Idioms & Phrases, Antonyms/Synonyms तथा 100% BSEB Spelling Bank",
    "heading_en": "4. Idioms & Phrases, Vocabulary & High-Yield BSEB Spelling Bank",
    "analogy_hi": "बिहार बोर्ड के OMR में 4–5 प्रश्न सीधे \"Choose the correctly spelt word\" और 3–4 प्रश्न Idioms व Antonyms से आते हैं — इन्हें एक बार ध्यान से देख लेने पर पूरे अंक मुफ्त जैसे मिल जाते हैं!",
    "analogy_en": "Matric OMR papers reliably include 4–5 Spelling items plus 3–4 Idioms and Antonyms—drilling this curated bank locks in quick, guaranteed marks!",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "BSEB मैट्रिक के शीर्ष Idioms, Phrases एवं Spelling ट्रैप",
      "title_en": "Top BSEB Matric Idioms, Phrases & Spelling Traps",
      "caption_hi": "विगत बिहार बोर्ड परीक्षाओं में बार-बार पूछे गए मुहावरे व स्पेलिंग",
      "caption_en": "High-frequency idioms and spelling traps from past BSEB papers",
      "headers_hi": [
        "Idiom / Spelling समूह",
        "सटीक अर्थ / सही वर्तनी",
        "अभ्यास संकेत (Exam Tip)"
      ],
      "headers_en": [
        "Idiom / Spelling",
        "Exact Meaning / Correct Spelling",
        "Exam Memory Cue"
      ],
      "rows": [
        {
          "cells_hi": [
            "A bed of roses",
            "बहुत आसान व सुखद स्थिति (An easy and comfortable state)",
            "Life is not a bed of roses."
          ],
          "cells_en": [
            "A bed of roses",
            "An easy and comfortable situation",
            "Life is not a bed of roses."
          ]
        },
        {
          "cells_hi": [
            "At the eleventh hour",
            "अंतिम क्षण में (At the very last moment)",
            "He arrived at the eleventh hour."
          ],
          "cells_en": [
            "At the eleventh hour",
            "At the very last moment",
            "He submitted it at the eleventh hour."
          ]
        },
        {
          "cells_hi": [
            "Cats and dogs",
            "मूसलाधार वर्षा (Raining heavily)",
            "It is raining cats and dogs."
          ],
          "cells_en": [
            "Cats and dogs",
            "Raining very heavily",
            "It is raining cats and dogs."
          ]
        },
        {
          "cells_hi": [
            "Once in a blue moon",
            "बहुत दुर्लभ / कभी-कभार (Very rarely)",
            "He visits his village once in a blue moon."
          ],
          "cells_en": [
            "Once in a blue moon",
            "Very rarely",
            "He comes once in a blue moon."
          ]
        },
        {
          "cells_hi": [
            "Break the ice",
            "चुप्पी तोड़ना / बातचीत शुरू करना",
            "She told a joke to break the ice."
          ],
          "cells_en": [
            "Break the ice",
            "To start conversation / end awkward silence",
            "She told a joke to break the ice."
          ]
        },
        {
          "cells_hi": [
            "Spelling Set A",
            "Committee, Receive, Grammar, Necessary, Separate",
            "Com-mit-tee (2m, 2t, 2e); Re-cei-ve (c के बाद ei)"
          ],
          "cells_en": [
            "Spelling Set A",
            "Committee, Receive, Grammar, Necessary, Separate",
            "Double m-t-e in committee; e-i after c in receive"
          ]
        },
        {
          "cells_hi": [
            "Spelling Set B",
            "Environment, Lieutenant, Tomorrow, Beginning, Knowledge",
            "Envi-ron-ment (n न छोड़ें); To-mor-row (1m, 2r)"
          ],
          "cells_en": [
            "Spelling Set B",
            "Environment, Lieutenant, Tomorrow, Beginning, Knowledge",
            "Keep silent n in environment; single m, double r in tomorrow"
          ]
        }
      ]
    },
    "concept_md_hi": "### बिहार बोर्ड के प्रमुख Antonyms & Synonyms (PYQ Bank)\n- **Antonyms (विलोम):** `ancient × modern`, `brave × timid/coward`, `virtue × vice`, `optimist × pessimist`, `create × destroy`, `literate × illiterate`, `natural × artificial`, `victory × defeat`.\n- **Synonyms (पर्यायवाची):** `begin = commence`, `huge = enormous`, `annual = yearly`, `frank = candid`, `error = mistake`, `brave = courageous`, `sufficient = enough`.\n- **Spelling Golden Rule (`i before e except after c`):** `believe`, `achieve`, `friend` (ie) बनाम `receive`, `deceive`, `ceiling` (c के बाद ei)!",
    "concept_md_en": "### High-Yield BSEB Antonyms, Synonyms & Spelling Rule\n- **Antonyms:** `ancient × modern`, `brave × cowardly`, `virtue × vice`, `optimist × pessimist`, `literate × illiterate`, `natural × artificial`.\n- **Synonyms:** `begin = commence`, `huge = enormous`, `annual = yearly`, `error = mistake`, `sufficient = enough`.\n- **Spelling Rule:** `i before e except after c` -> `believe, achieve` vs `receive, deceive, ceiling`!",
    "exam_tip_hi": "3 सबसे खतरनाक Spelling traps: `grammar` (अंत में **-ar**, -er नहीं!), `separate` (बीच में **-par-**, -per- नहीं!), `necessary` (1 c, 2 s)!",
    "exam_tip_en": "3 classic spelling traps: `grammar` (-ar, NOT -er), `separate` (-par-, NOT -per-), `necessary` (one c, two s)!",
    "glossary_terms": [
      {
        "term_hi": "Idiom (मुहावरा)",
        "term_en": "Idiom",
        "pronunciation_hi": "इडियम",
        "definition_hi": "शब्दों का ऐसा समूह जिसका विशेष लाक्षणिक अर्थ शाब्दिक अर्थ से भिन्न होता है।",
        "definition_en": "A fixed phrase whose figurative meaning differs from its literal words."
      },
      {
        "term_hi": "Antonym (विलोम शब्द)",
        "term_en": "Antonym",
        "pronunciation_hi": "ऐंटोनिम",
        "definition_hi": "किसी शब्द का ठीक विपरीत अर्थ देने वाला शब्द।",
        "definition_en": "A word having the exact opposite meaning to another word."
      }
    ],
    "quick_check": {
      "q_hi": "'At the eleventh hour' मुहावरे का सही अर्थ क्या है?",
      "q_en": "What is the exact meaning of the idiom 'at the eleventh hour'?",
      "answer_hi": "**अंतिम क्षण में (At the very last moment)**।",
      "answer_en": "**At the very last moment**."
    }
  },
  {
    "id": "eng11-sec5-translation",
    "order": 5,
    "heading_hi": "5. हिंदी से अंग्रेज़ी अनुवाद (Hindi -> English Translation — BSEB PYQ Master)",
    "heading_en": "5. Line-by-Line Hindi-to-English Translation Master Bank",
    "analogy_hi": "बिहार बोर्ड के Objective में 3–5 प्रश्न सीधे हिंदी वाक्यों का सटीक अंग्रेज़ी अनुवाद चुनने के आते हैं — नीचे दिए गए 10 क्लासिक बोर्ड वाक्य हर साल किसी न किसी रूप में दोहराए जाते हैं!",
    "analogy_en": "BSEB OMR papers consistently include 3–5 Hindi-to-English translation items—these ten iconic board sentences appear year after year!",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "बिहार बोर्ड मैट्रिक — शीर्ष 10 हिंदी से अंग्रेज़ी अनुवाद (PYQ)",
      "title_en": "BSEB Matric — Top 10 Hindi-to-English Translations (PYQ)",
      "caption_hi": "प्रत्येक वाक्य का सटीक अनुवाद और उसके पीछे का व्याकरण नियम",
      "caption_en": "Exact English translation and grammar rule for ten classic BSEB sentences",
      "headers_hi": [
        "हिंदी वाक्य (BSEB PYQ)",
        "सही अंग्रेज़ी अनुवाद",
        "व्याकरण नियम"
      ],
      "headers_en": [
        "Hindi Sentence (BSEB PYQ)",
        "Correct English Translation",
        "Grammar Rule"
      ],
      "rows": [
        {
          "cells_hi": [
            "ईमानदारी सबसे अच्छी नीति है।",
            "Honesty is the best policy.",
            "Abstract Noun (no article) + Superlative (the best)"
          ],
          "cells_en": [
            "ईमानदारी सबसे अच्छी नीति है।",
            "Honesty is the best policy.",
            "No article before Honesty; \"the\" before superlative best"
          ]
        },
        {
          "cells_hi": [
            "सुबह से वर्षा हो रही है।",
            "It has been raining since morning.",
            "Weather subject \"It\" + Present Perfect Cont. + since"
          ],
          "cells_en": [
            "सुबह से वर्षा हो रही है।",
            "It has been raining since morning.",
            "Introductory \"It\" + has been + V-ing + since"
          ]
        },
        {
          "cells_hi": [
            "तैरना एक अच्छी कला / व्यायाम है।",
            "Swimming is a good art / exercise.",
            "Gerund (V-ing as Subject) + Singular verb \"is\""
          ],
          "cells_en": [
            "तैरना एक अच्छी कला / व्यायाम है।",
            "Swimming is a good art / exercise.",
            "Gerund subject takes singular verb \"is\""
          ]
        },
        {
          "cells_hi": [
            "सूर्य पूरब में उगता है।",
            "The sun rises in the east.",
            "Universal truth = Simple Present (V5) + \"the\""
          ],
          "cells_en": [
            "सूर्य पूरब में उगता है।",
            "The sun rises in the east.",
            "Universal truth takes Simple Present + \"the\""
          ]
        },
        {
          "cells_hi": [
            "डॉक्टर के आने से पहले रोगी मर चुका था।",
            "The patient had died before the doctor came.",
            "Earlier action = had + V3; later action = V2"
          ],
          "cells_en": [
            "डॉक्टर के आने से पहले रोगी मर चुका था।",
            "The patient had died before the doctor came.",
            "Past Perfect + before + Simple Past"
          ]
        },
        {
          "cells_hi": [
            "मैं तैरना जानता हूँ।",
            "I know how to swim.",
            "जानना (कौशल) = know + how to + V1"
          ],
          "cells_en": [
            "मैं तैरना जानता हूँ।",
            "I know how to swim.",
            "Skill verbs use \"know + how to + V1\""
          ]
        },
        {
          "cells_hi": [
            "हमें अपने बड़ों का आदर करना चाहिए।",
            "We should respect our elders.",
            "Moral duty = Modal \"should\" + V1"
          ],
          "cells_en": [
            "हमें अपने बड़ों का आदर करना चाहिए।",
            "We should respect our elders.",
            "Moral advice uses modal \"should + V1\""
          ]
        },
        {
          "cells_hi": [
            "पटना गंगा नदी के किनारे बसा है।",
            "Patna is situated on the bank of the Ganga.",
            "River name takes \"the\"; किनारे = on the bank of"
          ],
          "cells_en": [
            "पटना गंगा नदी के किनारे बसा है।",
            "Patna is situated on the bank of the Ganga.",
            "\"on the bank of\" + \"the\" before river names"
          ]
        },
        {
          "cells_hi": [
            "वह दो घंटे से पढ़ रहा है।",
            "He has been reading for two hours.",
            "Period of time (two hours) -> \"for\""
          ],
          "cells_en": [
            "वह दो घंटे से पढ़ रहा है।",
            "He has been reading for two hours.",
            "Duration uses \"for\" + Present Perfect Continuous"
          ]
        },
        {
          "cells_hi": [
            "कभी झूठ मत बोलो।",
            "Never tell a lie.",
            "झूठ बोलना = tell a lie (सत्य बोलना = speak the truth)"
          ],
          "cells_en": [
            "कभी झूठ मत बोलो।",
            "Never tell a lie.",
            "Fixed collocation: tell a lie vs speak the truth"
          ]
        }
      ]
    },
    "concept_md_hi": "### अनुवाद में 3 सबसे सामान्य गलतियाँ जिनसे बचें\n1. **'जानना' (Skill):** *मैं तैरना जानता हूँ* का अनुवाद `I know to swim` **गलत** है — सही अनुवाद हमेशा **`I know how to swim`** होता है!\n2. **सत्य बनाम झूठ:** हमेशा **`speak the truth`** और **`tell a lie`** लिखें (कभी `tell the truth` की जगह `speak a lie` न लिखें)।\n3. **ऋतु / समय / वर्षा:** वाक्य का कर्ता न होने पर **`It`** से शुरू करें — जैसे *आज बहुत ठंड है* = `It is very cold today.`, *साढ़े पाँच बजे हैं* = `It is half past five.`",
    "concept_md_en": "### Three Classic Hindi-to-English Translation Traps\n1. **Skill Verbs:** Always write **`I know how to swim`** (never *I know to swim*).\n2. **Truth vs Lie:** Pair **`speak the truth`** and **`tell a lie`** accurately.\n3. **Introductory `It`:** Use `It` for weather, time, and day (*It is raining*, *It is Monday today*).",
    "exam_tip_hi": "अनुवाद प्रश्न में पहले हिंदी वाक्य का **Tense** पहचानें (है/था/रहा है/चुका था), फिर विकल्पों में गलत सहायक क्रिया वाले विकल्प तुरंत काट दें!",
    "exam_tip_en": "Spot the Hindi tense marker first, then eliminate wrong auxiliary verbs in the OMR options immediately!",
    "glossary_terms": [
      {
        "term_hi": "Gerund (जेरंड)",
        "term_en": "Gerund",
        "pronunciation_hi": "जेरंड",
        "definition_hi": "क्रिया का -ing रूप जब संज्ञा (Noun) की तरह कर्ता या कर्म बने (जैसे Swimming is healthy)।",
        "definition_en": "A verb + ing form acting as a noun (e.g., Swimming, Walking)."
      },
      {
        "term_hi": "Collocation (शब्द-संयोजन)",
        "term_en": "Collocation",
        "pronunciation_hi": "कॉलकेशन",
        "definition_hi": "स्वाभाविक रूप से साथ प्रयुक्त होने वाले शब्द (जैसे tell a lie, make a noise)।",
        "definition_en": "Natural fixed pairing of words (e.g., tell a lie, speak the truth)."
      }
    ],
    "quick_check": {
      "q_hi": "'वह कार चलाना जानता है' का शुद्ध अंग्रेज़ी अनुवाद क्या होगा?",
      "q_en": "What is the exact English translation of 'वह कार चलाना जानता है'?",
      "answer_hi": "**He knows how to drive a car.**",
      "answer_en": "**He knows how to drive a car.**"
    }
  },
  {
    "id": "eng11-sec6-exercises",
    "order": 6,
    "heading_hi": "6. संपूर्ण BSEB व्याकरण अभ्यास प्रश्नोत्तर एवं PYQ समाधान बैंक",
    "heading_en": "6. Complete BSEB Grammar Practice Exercises & Solved PYQs",
    "analogy_hi": "व्याकरण नियम पढ़ना आधा काम है; पिछले बिहार बोर्ड के असली प्रश्नों को कारण सहित हल कर लेना आपको 100% अजेय बनाता है!",
    "analogy_en": "Reading grammar rules is half the battle; solving authentic past BSEB items with exact reasoning makes your score unstoppable!",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "BSEB Class 10 Grammar — हल किए गए विगत वर्ष प्रश्न (Solved PYQs)",
      "title_en": "BSEB Class 10 Grammar — Solved Past Year Questions",
      "caption_hi": "Tense, Voice, Narration, Preposition, Modal और SVA के 8 वास्तविक बोर्ड अभ्यास",
      "caption_en": "Eight authentic BSEB Matric grammar drills with concise explanations",
      "headers_hi": [
        "श्रेणी",
        "बिहार बोर्ड प्रश्न (PYQ)",
        "सटीक उत्तर व कारण"
      ],
      "headers_en": [
        "Topic",
        "BSEB Question (PYQ)",
        "Exact Answer & Rule"
      ],
      "rows": [
        {
          "cells_hi": [
            "Tense",
            "He ______ (leave) for Delhi yesterday.",
            "left — \"yesterday\" के साथ हमेशा Simple Past (V2)"
          ],
          "cells_en": [
            "Tense",
            "He ______ (leave) for Delhi yesterday.",
            "left — \"yesterday\" requires Simple Past (V2)"
          ]
        },
        {
          "cells_hi": [
            "Passive Voice",
            "Active: People speak Hindi in Bihar.",
            "Hindi is spoken in Bihar. (vague agent \"by people\" dropped)"
          ],
          "cells_en": [
            "Passive Voice",
            "Active: People speak Hindi in Bihar.",
            "Hindi is spoken in Bihar. (unimportant agent omitted)"
          ]
        },
        {
          "cells_hi": [
            "Narration",
            "She said to me, \"Please help me.\"",
            "She requested me to help her. (Please -> requested + to + V1)"
          ],
          "cells_en": [
            "Narration",
            "She said to me, \"Please help me.\"",
            "She requested me to help her. (Please -> requested + to + V1)"
          ]
        },
        {
          "cells_hi": [
            "Preposition",
            "Beware ______ pickpockets.",
            "of — Fixed pair: beware of"
          ],
          "cells_en": [
            "Preposition",
            "Beware ______ pickpockets.",
            "of — Fixed pair: beware of"
          ]
        },
        {
          "cells_hi": [
            "Modal",
            "______ you live long!",
            "May — आशीर्वाद / शुभकामना के लिए Optative \"May\""
          ],
          "cells_en": [
            "Modal",
            "______ you live long!",
            "May — Optative wishes and blessings take \"May\""
          ]
        },
        {
          "cells_hi": [
            "SVA",
            "Neither of the two boys ______ guilty.",
            "is / was — \"Neither of\" हमेशा Singular verb लेता है"
          ],
          "cells_en": [
            "SVA",
            "Neither of the two boys ______ guilty.",
            "is / was — \"Neither of\" always takes a singular verb"
          ]
        },
        {
          "cells_hi": [
            "Translation",
            "हल्ला मत करो।",
            "Do not make a noise. (Fixed phrase: make a noise)"
          ],
          "cells_en": [
            "Translation",
            "हल्ला मत करो।",
            "Do not make a noise. (Fixed phrase: make a noise)"
          ]
        },
        {
          "cells_hi": [
            "Spelling",
            "Correctly spelt: comitee / committee / commitee",
            "committee (डबल m, डबल t, डबल e)"
          ],
          "cells_en": [
            "Spelling",
            "Correctly spelt: comitee / committee / commitee",
            "committee (double m, double t, double e)"
          ]
        }
      ]
    },
    "concept_md_hi": "### परीक्षा हॉल में Grammar OMR हल करने की 3-स्टेप रणनीति\n1. **वाक्य पूरा पढ़ें:** केवल रिक्त स्थान न देखें — वाक्य के अंत में `yesterday`, `since`, `?`, या `!` छिपा होता है जो उत्तर तय करता है।\n2. **Elimination (गलत विकल्प काटें):** Voice में बिना `V3` वाले विकल्प और Narration में गलत Tense/Pronoun वाले विकल्प तुरंत काट दें।\n3. **अंतिम जाँच (Read Aloud in Mind):** चुने गए उत्तर को वाक्य में रखकर मन में पढ़ें — शुद्ध अंग्रेज़ी स्वतः स्वाभाविक सुनाई देती है।",
    "concept_md_en": "### 3-Step Exam Hall Strategy for Grammar OMR\n1. **Read Full Sentence:** Check end markers (`yesterday`, `since`, `?`, `!`) before choosing.\n2. **Eliminate Rapidly:** Cut any Passive option lacking `V3` and any Narration option keeping direct question inversion.\n3. **Verify Flow:** Plug your chosen option back in and confirm subject-verb concord and fixed prepositions.",
    "exam_tip_hi": "याद रखें: Section A में आपको 100 में से कोई भी **50 प्रश्न** चुनने हैं — जिन Grammar प्रश्नों पर 100% भरोसा हो, उन्हें सबसे पहले OMR में भरें!",
    "exam_tip_en": "Remember: Section A lets you pick your best **50 out of 100 MCQs**—bubble your 100% certain Grammar items first!",
    "glossary_terms": [
      {
        "term_hi": "Optative Sentence (इच्छावाचक वाक्य)",
        "term_en": "Optative Sentence",
        "pronunciation_hi": "ऑप्टेटिव सेंटेंस",
        "definition_hi": "प्रार्थना, आशीर्वाद या शुभकामना व्यक्त करने वाला वाक्य जो प्रायः May से शुरू होता है।",
        "definition_en": "A sentence expressing a wish, prayer, or blessing, usually starting with May."
      },
      {
        "term_hi": "Transitive Verb (सकर्मक क्रिया)",
        "term_en": "Transitive Verb",
        "pronunciation_hi": "ट्रांज़िटिव वर्ब",
        "definition_hi": "वह क्रिया जिसके साथ कर्म (Object) होता है और जिसका Passive Voice बन सकता है।",
        "definition_en": "A verb taking an object, enabling conversion into Passive Voice."
      }
    ],
    "quick_check": {
      "q_hi": "'People speak English all over the world' का सही Passive Voice क्या है?",
      "q_en": "What is the correct Passive Voice of 'People speak English all over the world'?",
      "answer_hi": "**English is spoken all over the world.**",
      "answer_en": "**English is spoken all over the world.**"
    }
  }
]$json$::jsonb,
  $json${
  "important_formulas": [],
  "key_dates_or_facts": [
    {
      "tag": "Voice Key",
      "fact_hi": "हर Passive में V3 अनिवार्य · Continuous = being + V3 · Perfect = been + V3 · Modal = be + V3",
      "fact_en": "Every Passive needs V3 · Cont = being + V3 · Perf = been + V3 · Modal = be + V3"
    },
    {
      "tag": "Narration SON",
      "fact_hi": "1st Person -> Subject · 2nd -> Object · 3rd -> No change · Universal Truth का Tense नहीं बदलता",
      "fact_en": "1st->Subj, 2nd->Obj, 3rd->No change · Universal truths keep Present Tense"
    },
    {
      "tag": "Fixed Preps",
      "fact_hi": "senior/junior/prefer + to · die/fond/afraid/beware + of · good + at · listen + to",
      "fact_en": "senior/junior/prefer + to · die/fond/afraid/beware + of · good + at"
    },
    {
      "tag": "Top Spellings",
      "fact_hi": "committee, receive, grammar, separate, necessary, environment, beginning, tomorrow",
      "fact_en": "committee, receive, grammar, separate, necessary, environment, beginning, tomorrow"
    }
  ],
  "common_bseb_mistakes": [
    {
      "mistake_hi": "Since और For में भ्रम — \"since two hours\" या \"for morning\" लिख देना।",
      "mistake_en": "Mixing up since and for (\"since two hours\").",
      "fix_hi": "पक्का नियम: **since** = निश्चित प्रारंभ बिंदु (`since morning, since 2020`); **for** = कुल अवधि (`for two hours, for five days`)!",
      "fix_en": "Lock it: **since** = starting point (*since morning*); **for** = duration (*for two hours*)!"
    },
    {
      "mistake_hi": "Interrogative Narration में \"asked me that if\" या \"asked where did I live\" लिख देना।",
      "mistake_en": "Using \"that if\" or inverted verb order in Indirect questions.",
      "fix_hi": "कभी `that` और `if` साथ न लगाएँ; सीधा क्रम रखें: *He asked me **if I was ready** / **where I lived***!",
      "fix_en": "Never combine `that + if`; use statement word order: *He asked me **where I lived***!"
    }
  ],
  "high_yield_pyq_topics": [
    {
      "topic_hi": "Tense & Time (Yesterday, Since/For, Before/After)",
      "topic_en": "Tense & Time Signal Words",
      "years": [
        "2021",
        "2022",
        "2023",
        "2024"
      ],
      "expected_marks": 10
    },
    {
      "topic_hi": "Active/Passive Voice & Direct/Indirect Narration",
      "topic_en": "Voice & Narration Transformations",
      "years": [
        "2021",
        "2022",
        "2023",
        "2024"
      ],
      "expected_marks": 12
    },
    {
      "topic_hi": "Prepositions, Modals, Translation & Spelling",
      "topic_en": "Prepositions, Modals, Translation & Spelling",
      "years": [
        "2022",
        "2023",
        "2024"
      ],
      "expected_marks": 12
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
  'bseb-10-eng-ch11',
  3,
  'छात्र मैट्रिक बोर्ड के सभी प्रमुख व्याकरण खंडों (Tense, Voice, Narration, Prepositions, Modals, SVA, Translation व Spelling) के अचूक नियम लागू कर 90%+ OMR सटीकता प्राप्त कर सकेंगे।',
  'Students will apply core rules of Tense, Voice, Narration, Prepositions, Modals, SVA, Translation, and Spelling to score 90%+ in BSEB Grammar OMR items.',
  $json$[
  {
    "period_no": 1,
    "duration_mins": 40,
    "phase_hi": "पीरियड 1: Tense Signal Words व Subject-Verb Agreement अभ्यास",
    "phase_en": "Period 1: Tense Signal Words & Subject-Verb Agreement Drill",
    "teacher_action_hi": "ब्लैकबोर्ड पर 4 सिग्नल-वर्ड बॉक्स बनाएँ (daily, yesterday, since/for, before/after)। प्रत्येक से 2-2 वाक्य छात्रों से बनवाएँ और Each/Neither/Bread & butter के नियम समझाएँ।",
    "teacher_action_en": "Draw four signal-word boxes on the board (daily, yesterday, since/for, before/after), drill 2 sentences each, and reinforce SVA rules.",
    "student_check_hi": "पूछें: \"He has been living here ___ 2019 — since या for?\"",
    "student_check_en": "Cold-call: \"He has been living here ___ 2019 — since or for?\""
  },
  {
    "period_no": 2,
    "duration_mins": 40,
    "phase_hi": "पीरियड 2: Active-Passive (V3 मंत्र) व Narration (SON-123 सूत्र)",
    "phase_en": "Period 2: Active-Passive (V3 Rule) & Narration (SON-123 Formula)",
    "teacher_action_hi": "बोर्ड पर बाईं ओर Active/Direct और दाईं ओर Passive/Indirect लिखकर 6 परिवर्तन कदम-दर-कदम समझाएँ। Universal Truth अपवाद पर विशेष ज़ोर दें।",
    "teacher_action_en": "Demonstrate 6 step-by-step Voice and Narration conversions side by side on the board, highlighting the Universal Truth exception.",
    "student_check_hi": "छात्रों से बदलवाएँ: \"Who broke the chair?\" (Passive) व \"He said, Earth is round\" (Indirect)।",
    "student_check_en": "Have students convert \"Who broke the chair?\" and \"He said, The earth is round.\""
  },
  {
    "period_no": 3,
    "duration_mins": 40,
    "phase_hi": "पीरियड 3: Fixed Prepositions, Modals, अनुवाद व Spelling बोर्ड टेस्ट",
    "phase_en": "Period 3: Prepositions, Modals, Translation & Spelling Board Quiz",
    "teacher_action_hi": "10 Fixed Prepositions (die of, prefer to, fond of, good at), 5 क्लासिक हिंदी अनुवाद और 8 Spelling traps का त्वरित बोर्ड टेस्ट लें।",
    "teacher_action_en": "Drill 10 fixed prepositions, 5 classic Hindi-English translations, and 8 BSEB spelling traps in a brisk board quiz.",
    "student_check_hi": "कमज़ोर छात्रों से बोर्ड पर `committee`, `grammar`, `necessary` की स्पेलिंग लिखवाएँ।",
    "student_check_en": "Invite students to write `committee`, `grammar`, and `necessary` on the board."
  }
]$json$::jsonb,
  $json$[
  {
    "heading_hi": "ब्लैकबोर्ड मैट्रिक व्याकरण मास्टर बॉक्स",
    "heading_en": "Blackboard Matric Grammar Master Box",
    "points_hi": [
      "Tense: daily=V1/V5 | yesterday=V2 | since/for=has/have been+V4 | before=had+V3 ... V2",
      "Passive: Always V3! Cont.=being+V3 | Perf.=been+V3 | Modal=be+V3 | Who -> By whom",
      "Narration SON-123: 1st->S, 2nd->O, 3rd->No change | Universal Truth = Tense unchanged",
      "Fixed Preps: senior/junior/prefer + to | die/fond/afraid/beware + of | good + at"
    ],
    "points_en": [
      "Tense: daily=V1/V5 | yesterday=V2 | since/for=has/have been+V4 | before=had+V3 ... V2",
      "Passive: Always V3! Cont.=being+V3 | Perf.=been+V3 | Modal=be+V3 | Who -> By whom",
      "Narration SON-123: 1st->S, 2nd->O, 3rd->No change | Universal Truth = Tense unchanged",
      "Fixed Preps: senior/junior/prefer + to | die/fond/afraid/beware + of | good + at"
    ]
  }
]$json$::jsonb,
  $json$[
  {
    "title_hi": "5-मिनट \"गलती पकड़ो\" (Spot the Grammar Error) टीम गेम",
    "title_en": "5-Minute \"Spot the Grammar Error\" Team Challenge",
    "materials_hi": "चॉक से बोर्ड पर लिखे 5 अशुद्ध वाक्य (जैसे I prefer tea than coffee, I know to swim)",
    "materials_en": "5 deliberately flawed sentences written on the chalkboard",
    "steps_hi": "दो टीमें बारी-बारी एक वाक्य की त्रुटि सुधारकर कारण बताएँ; सही सुधार पर पूरी कक्षा एक साथ शुद्ध वाक्य बोले।",
    "steps_en": "Two teams fix one flawed sentence at a time and state the rule; the whole class choruses the corrected sentence."
  }
]$json$::jsonb,
  $json$[
  {
    "level": "FOUNDATION",
    "task_hi": "10 Fixed Prepositions और 10 बोर्ड Spellings कॉपी में 2 बार लिखकर याद करें।",
    "task_en": "Write and memorize 10 fixed prepositions and 10 high-frequency BSEB spellings twice."
  },
  {
    "level": "BOARD",
    "task_hi": "5 वाक्यों का Passive Voice, 5 का Indirect Narration और 5 हिंदी वाक्यों का अंग्रेज़ी अनुवाद हल करें।",
    "task_en": "Solve 5 Passive Voice conversions, 5 Indirect Narration conversions, and 5 Hindi-to-English translations."
  },
  {
    "level": "CHALLENGE",
    "task_hi": "पिछले वर्ष के BSEB मैट्रिक पेपर के 20 Grammar OMR प्रश्न बिना देखे हल कर स्व-मूल्यांकन करें।",
    "task_en": "Attempt 20 past-year BSEB Grammar MCQs under a 10-minute timer and self-grade."
  }
]$json$::jsonb,
  $json$[
  {
    "misconception_hi": "छात्र \"I prefer tea than coffee\" और \"He is senior than me\" सही मान लेते हैं।",
    "misconception_en": "Students use \"than\" after prefer, senior, and junior.",
    "correction_hi": "स्पष्ट नियम: Latin adjectives (`senior, junior, superior, inferior`) तथा `prefer` के साथ हमेशा **`to`** लगता है!",
    "correction_en": "Drill firmly: `senior, junior, superior, inferior` and `prefer` ALWAYS take **`to`**!"
  },
  {
    "misconception_hi": "छात्र Universal Truth वाले Indirect वाक्य का Tense भी Past कर देते हैं (जैसे \"said that honesty was the best policy\")।",
    "misconception_en": "Students backshift universal truths into past tense in Indirect Speech.",
    "correction_hi": "बताएँ कि सार्वभौम सत्य (Universal Truth) व कहावतें कभी Past नहीं होतीं — हमेशा Present में रहती हैं!",
    "correction_en": "Clarify: Universal truths and proverbs NEVER change tense in Indirect Speech!"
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
    '10000018-0011-4000-8000-000000000001', 'bseb-10-eng', 'bseb-10-eng-ch11', 'Voice & Narration Card', 'PRACTICE', 'FLASHCARD', 'FOUNDATION', 'BSEB 2024',
    'Passive Voice के 3 अचूक सूत्र और Narration का SON-123 नियम क्या है?',
    'State the 3 Passive Voice helper formulas and the SON-123 Narration rule.',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "FLASHCARD",
  "front_hi": "Passive Voice (Continuous, Perfect, Modal) और Narration का SON-123 नियम बताएँ।",
  "front_en": "Recall the Passive helpers (Cont/Perf/Modal) and the SON-123 Narration rule.",
  "back_hi": "Passive (हमेशा V3): Cont. = being + V3 · Perf. = been + V3 · Modal = be + V3 | SON-123: 1st->Subject, 2nd->Object, 3rd->No change।",
  "back_en": "Passive (always V3): Cont = being + V3 · Perf = been + V3 · Modal = be + V3 | SON-123: 1st->Subj, 2nd->Obj, 3rd->No change.",
  "pronunciation_hi": "बीइंग + वी3 · बीन + वी3 · बी + वी3",
  "mnemonic_hi": "ट्रिक: Passive बिना V3 के कभी नहीं बनता! SON = 1-S, 2-O, 3-N!",
  "mnemonic_en": "Hook: No Passive without V3! SON = 1-S, 2-O, 3-N!"
}$json$::jsonb,
    true
  ),
  (
    '10000018-0011-4000-8000-000000000002', 'bseb-10-eng', 'bseb-10-eng-ch11', 'Fixed Prepositions Card', 'PRACTICE', 'FLASHCARD', 'FOUNDATION', 'BSEB 2023',
    'बिहार बोर्ड के 6 सबसे महत्वपूर्ण Fixed Prepositions कौन-से हैं?',
    'Recall the 6 highest-frequency Fixed Prepositions in BSEB Matric exams.',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "FLASHCARD",
  "front_hi": "Die, Prefer, Senior, Fond, Beware और Good के साथ लगने वाले सटीक Prepositions बताएँ।",
  "front_en": "Give the fixed prepositions for Die (disease), Prefer, Senior, Fond, Beware, and Good (skill).",
  "back_hi": "die OF (रोग) · prefer TO · senior TO · fond OF · beware OF · good AT (विषय/कला में)।",
  "back_en": "die OF (disease) · prefer TO · senior TO · fond OF · beware OF · good AT (skill/subject).",
  "pronunciation_hi": "डाई ऑफ़ · प्रिफ़र टु · सीनियर टु · फ़ॉन्ड ऑफ़ · बिवेयर ऑफ़ · गुड ऐट",
  "mnemonic_hi": "-ior शब्दों (senior, junior, superior) व prefer के साथ हमेशा TO!",
  "mnemonic_en": "Always TO after -ior adjectives (senior/junior) and prefer!"
}$json$::jsonb,
    true
  ),
  (
    '10000018-0011-4000-8000-000000000003', 'bseb-10-eng', 'bseb-10-eng-ch11', 'Grammar Rules Match', 'PRACTICE', 'MATCH_PAIRS', 'FOUNDATION', 'BSEB 2024',
    'स्तंभ A के व्याकरण संकेत को स्तंभ B के सही नियम से मिलाएँ:',
    'Match each grammar cue in Column A with its correct rule in Column B:',
    NULL, NULL,
    'Yesterday, Since morning, Prefer और At the eleventh hour को सही नियम/अर्थ से मिलाएँ।', 'Link Yesterday, Since morning, Prefer, and At the eleventh hour cleanly.',
    'Yesterday = Simple Past (V2); Since morning = Present Perfect Continuous; Prefer = to; At the eleventh hour = अंतिम क्षण में।', 'Yesterday -> V2; Since morning -> has/have been + V-ing; Prefer -> to; At the eleventh hour -> at the last moment.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "MATCH_PAIRS",
  "instruction_hi": "सही व्याकरण जोड़े मिलाएँ",
  "instruction_en": "Match each grammar trigger with its rule",
  "pairs": [
    {
      "id": "e11-m1",
      "left_hi": "Yesterday / Ago",
      "left_en": "Yesterday / Ago",
      "right_hi": "Simple Past Tense (V2)",
      "right_en": "Simple Past Tense (V2)"
    },
    {
      "id": "e11-m2",
      "left_hi": "Since morning / For two hours",
      "left_en": "Since morning / For two hours",
      "right_hi": "has/have been + V-ing",
      "right_en": "Present Perfect Continuous (has/have been + V-ing)"
    },
    {
      "id": "e11-m3",
      "left_hi": "Senior / Junior / Prefer",
      "left_en": "Senior / Junior / Prefer",
      "right_hi": "हमेशा Preposition \"to\" लेते हैं",
      "right_en": "Always take preposition \"to\""
    },
    {
      "id": "e11-m4",
      "left_hi": "At the eleventh hour",
      "left_en": "At the eleventh hour",
      "right_hi": "अंतिम क्षण में (At the very last moment)",
      "right_en": "Idiom meaning at the very last moment"
    }
  ]
}$json$::jsonb,
    true
  ),
  (
    '10000018-0011-4000-8000-000000000004', 'bseb-10-eng', 'bseb-10-eng-ch11', 'Translation Builder 1', 'PRACTICE', 'SENTENCE_BUILDER', 'FOUNDATION', 'BSEB 2023',
    'शुद्ध अंग्रेज़ी अनुवाद बनाएँ: "सुबह से वर्षा हो रही है।"',
    'Build the exact translation: "It has been raining since morning"',
    NULL, NULL,
    'वर्षा के लिए "It", निश्चित समय "morning" के लिए "since", और "has been + V-ing" लगाएँ।', 'Use introductory "It" + "has been raining" + "since morning".',
    'सही वाक्य: "It has been raining since morning"।', 'Correct sentence: "It has been raining since morning".',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SENTENCE_BUILDER",
  "prompt_hi": "सुबह से वर्षा हो रही है।",
  "prompt_en": "Assemble the classic BSEB translation sentence",
  "grammar_formula": "It + has + been + V-ing + since + Point of Time",
  "tokens": [
    "It",
    "has",
    "been",
    "raining",
    "since",
    "morning"
  ],
  "distractors": [
    "is",
    "for"
  ],
  "correct_sentence": "It has been raining since morning",
  "pronunciation_hi": "इट हैज़ बीन रेनिंग सिंस मॉर्निंग"
}$json$::jsonb,
    true
  ),
  (
    '10000018-0011-4000-8000-000000000005', 'bseb-10-eng', 'bseb-10-eng-ch11', 'Passive Voice Builder', 'PRACTICE', 'SENTENCE_BUILDER', 'BOARD', 'BSEB 2024',
    'सही Passive Voice सजाएँ: "Who broke this glass?"',
    'Build the Passive Voice: "By whom was this glass broken"',
    NULL, NULL,
    '"Who" बदलकर "By whom" बनता है और Simple Past (broke) के साथ "was + V3 (broken)" आता है।', 'Convert "Who" to "By whom" + Past Passive "was + Subject + broken".',
    'सही Passive वाक्य: "By whom was this glass broken" (प्रश्नचिह्न सहित)।', 'Correct Passive structure: "By whom was this glass broken".',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SENTENCE_BUILDER",
  "prompt_hi": "\"Who broke this glass?\" का सही Passive Voice क्रम सजाएँ",
  "prompt_en": "Arrange the Passive Voice tokens for \"Who broke this glass?\"",
  "grammar_formula": "By whom + was + Singular Subject + V3",
  "tokens": [
    "By",
    "whom",
    "was",
    "this",
    "glass",
    "broken"
  ],
  "distractors": [
    "were",
    "broke"
  ],
  "correct_sentence": "By whom was this glass broken",
  "pronunciation_hi": "बाई हूम वॉज़ दिस ग्लास ब्रोकन"
}$json$::jsonb,
    true
  ),
  (
    '10000018-0011-4000-8000-000000000006', 'bseb-10-eng', 'bseb-10-eng-ch11', 'Grammar Error Lab', 'PRACTICE', 'SCENARIO_LAB', 'BOARD', 'BSEB 2024',
    'Direct Speech: He said to me, "Where do you live?" — इसका 100% शुद्ध Indirect Speech चुनें:',
    'Direct Speech: He said to me, "Where do you live?" — Pick the 100% accurate Indirect Speech:',
    NULL, NULL,
    'Wh-प्रश्न में "that" नहीं लगता, "said to -> asked", "you -> I", और वाक्य सीधा (Subject + V2) हो जाता है।', 'No "that" before Wh-word; use statement word order (Subject + Past verb).',
    '"He asked me where I lived." बिल्कुल शुद्ध है क्योंकि Wh-शब्द के बाद Subject + V2 (I lived) का सीधा क्रम आता है और "that" नहीं लगता।', '"He asked me where I lived." is exact: Wh-word connects directly without "that", and clause follows statement order (I lived).',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SCENARIO_LAB",
  "variant": "PICTURE_GRAMMAR",
  "scene_title_hi": "व्याकरण जाँच लैब: Interrogative Narration",
  "scene_title_en": "Grammar Detective: Interrogative Narration",
  "prompt_hi": "He said to me, \"Where do you live?\" का शुद्ध Indirect रूप चुनें:",
  "prompt_en": "Select the only grammatically accurate Indirect Speech form:",
  "scene_diagram": null,
  "choices": [
    {
      "id": "c1",
      "icon": "FileText",
      "label_hi": "He asked me that where did I live.",
      "label_en": "He asked me that where did I live."
    },
    {
      "id": "c2",
      "icon": "PenTool",
      "label_hi": "He told me where do I live.",
      "label_en": "He told me where do I live."
    },
    {
      "id": "c3",
      "icon": "MessageSquare",
      "label_hi": "He asked me where I lived.",
      "label_en": "He asked me where I lived."
    },
    {
      "id": "c4",
      "icon": "List",
      "label_hi": "He asked me where did I lived.",
      "label_en": "He asked me where did I lived."
    }
  ],
  "correct_choice_id": "c3"
}$json$::jsonb,
    true
  ),
  (
    '10000018-0011-4000-8000-000000000007', 'bseb-10-eng', 'bseb-10-eng-ch11', 'Past Perfect Tense', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB 2024',
    'सही क्रिया रूप चुनें: The train ______ before I reached the station.',
    'Choose the correct tense form: The train ______ before I reached the station.',
    $json$[{"key":"A","text_hi":"had left","text_en":"had left"},{"key":"B","text_hi":"has left","text_en":"has left"},{"key":"C","text_hi":"leaves","text_en":"leaves"},{"key":"D","text_hi":"is leaving","text_en":"is leaving"}]$json$::jsonb, 'A',
    'भूतकाल के दो कार्यों में पहले समाप्त हुए कार्य के लिए Past Perfect आता है।', 'The earlier of two past actions takes Past Perfect (had + V3).',
    'स्टेशन पहुँचने (reached = V2) से पहले ट्रेन छूट चुकी थी, अतः "had left" शुद्ध उत्तर है।', 'Since the train departed before I reached (V2), Past Perfect "had left" is required.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000018-0011-4000-8000-000000000008', 'bseb-10-eng', 'bseb-10-eng-ch11', 'Fixed Preposition MCQ', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB 2023',
    'सही Preposition चुनें: He is senior ______ me by two years.',
    'Choose the correct preposition: He is senior ______ me by two years.',
    $json$[{"key":"A","text_hi":"than","text_en":"than"},{"key":"B","text_hi":"to","text_en":"to"},{"key":"C","text_hi":"from","text_en":"from"},{"key":"D","text_hi":"with","text_en":"with"}]$json$::jsonb, 'B',
    'senior, junior, superior और prefer के बाद हमेशा एक ही निश्चित preposition आता है।', 'Latin comparative adjectives ending in -ior never take "than".',
    'senior, junior, superior और prefer के साथ सदैव "to" का प्रयोग होता है।', 'Senior always takes the fixed preposition "to", never "than".',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000018-0011-4000-8000-000000000009', 'bseb-10-eng', 'bseb-10-eng-ch11', 'Spelling PYQ MCQ', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB 2024',
    'सही वर्तनी वाला शब्द (Correctly spelt word) चुनें:',
    'Choose the correctly spelt word:',
    $json$[{"key":"A","text_hi":"Comitee","text_en":"Comitee"},{"key":"B","text_hi":"Commitee","text_en":"Commitee"},{"key":"C","text_hi":"Committee","text_en":"Committee"},{"key":"D","text_hi":"Comittee","text_en":"Comittee"}]$json$::jsonb, 'C',
    'इसमें m, t और e तीनों अक्षर दो-दो बार (double) आते हैं!', 'This classic board word has double m, double t, and double e.',
    'शुद्ध स्पेलिंग "Committee" (c-o-m-m-i-t-t-e-e) है।', 'The exact spelling is "Committee" (double m, double t, double e).',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000018-0011-4000-8000-000000000010', 'bseb-10-eng', 'bseb-10-eng-ch11', 'Passive Voice MCQ', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2023',
    'सही Passive Voice चुनें: "She is writing a letter."',
    'Choose the correct Passive Voice of: "She is writing a letter."',
    $json$[{"key":"A","text_hi":"A letter is written by her.","text_en":"A letter is written by her."},{"key":"B","text_hi":"A letter was being written by her.","text_en":"A letter was being written by her."},{"key":"C","text_hi":"A letter has been written by her.","text_en":"A letter has been written by her."},{"key":"D","text_hi":"A letter is being written by her.","text_en":"A letter is being written by her."}]$json$::jsonb, 'D',
    'Present Continuous (is writing) का Passive हमेशा "is/am/are + being + V3" होता है।', 'Present Continuous converts to "is/are + being + V3".',
    '"She is writing a letter" का शुद्ध Passive Voice "A letter is being written by her." है।', 'Present Continuous "is writing" becomes "is being written" in Passive Voice.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000018-0011-4000-8000-000000000011', 'bseb-10-eng', 'bseb-10-eng-ch11', 'SVA Concord MCQ', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2024',
    'सही क्रिया चुनें: Each of the students ______ given a prize.',
    'Choose the correct verb: Each of the students ______ given a prize.',
    $json$[{"key":"A","text_hi":"was","text_en":"was"},{"key":"B","text_hi":"were","text_en":"were"},{"key":"C","text_hi":"are","text_en":"are"},{"key":"D","text_hi":"have","text_en":"have"}]$json$::jsonb, 'A',
    '"Each of + Plural Noun" के साथ क्रिया सदैव एकवचन (Singular) होती है!', '"Each of + plural noun" always takes a singular verb.',
    '"Each of the students" का मुख्य कर्ता "Each" (एकवचन) है, अतः "was" शुद्ध उत्तर है।', 'The head subject "Each" is singular, so singular verb "was" is correct.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000018-0011-4000-8000-000000000012', 'bseb-10-eng', 'bseb-10-eng-ch11', 'Modal Verb MCQ', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2022',
    'सही Modal चुनें: ______ God bless you with success!',
    'Choose the suitable modal auxiliary: ______ God bless you with success!',
    $json$[{"key":"A","text_hi":"Must","text_en":"Must"},{"key":"B","text_hi":"May","text_en":"May"},{"key":"C","text_hi":"Could","text_en":"Could"},{"key":"D","text_hi":"Ought","text_en":"Ought"}]$json$::jsonb, 'B',
    'आशीर्वाद व प्रार्थना वाले इच्छावाचक (Optative) वाक्य किस Modal से शुरू होते हैं?', 'Optative sentences expressing blessings begin with this modal.',
    'प्रार्थना या आशीर्वाद के लिए सदैव "May" का प्रयोग होता है — "May God bless you!"।', 'Blessings and prayers always use "May" — "May God bless you with success!".',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000018-0011-4000-8000-000000000013', 'bseb-10-eng', 'bseb-10-eng-ch11', 'Universal Truth Narration', 'PRACTICE', 'MCQ', 'TOPPER', 'BSEB 2024',
    'शुद्ध Indirect Speech चुनें: The teacher said, "The earth moves round the sun."',
    'Choose the correct Indirect Speech: The teacher said, "The earth moves round the sun."',
    $json$[{"key":"A","text_hi":"The teacher said that the earth moved round the sun.","text_en":"The teacher said that the earth moved round the sun."},{"key":"B","text_hi":"The teacher asked that the earth moves round the sun.","text_en":"The teacher asked that the earth moves round the sun."},{"key":"C","text_hi":"The teacher said that the earth moves round the sun.","text_en":"The teacher said that the earth moves round the sun."},{"key":"D","text_hi":"The teacher said that the earth had moved round the sun.","text_en":"The teacher said that the earth had moved round the sun."}]$json$::jsonb, 'C',
    'सार्वभौम वैज्ञानिक सत्य (Universal Truth) का काल कभी Past में नहीं बदलता!', 'Universal scientific truths never shift into Past Tense.',
    'पृथ्वी का सूर्य के चारों ओर घूमना सार्वभौम सत्य है, इसलिए "moves" अपरिवर्तित रहता है।', 'Because the earth revolving round the sun is a universal truth, "moves" stays in Simple Present.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000018-0011-4000-8000-000000000014', 'bseb-10-eng', 'bseb-10-eng-ch11', 'Translation PYQ MCQ', 'PRACTICE', 'MCQ', 'TOPPER', 'BSEB 2023',
    '"मैं तैरना जानता हूँ" का 100% शुद्ध अंग्रेज़ी अनुवाद चुनें:',
    'Choose the accurate English translation of "मैं तैरना जानता हूँ":',
    $json$[{"key":"A","text_hi":"I know to swim.","text_en":"I know to swim."},{"key":"B","text_hi":"I knowing how to swim.","text_en":"I knowing how to swim."},{"key":"C","text_hi":"I am know swimming.","text_en":"I am know swimming."},{"key":"D","text_hi":"I know how to swim.","text_en":"I know how to swim."}]$json$::jsonb, 'D',
    'कौशल जानने के लिए "know + how to + V1" संरचना का प्रयोग होता है।', 'Skill expressions require the structure "know + how to + V1".',
    'किसी कला या कौशल को जानने के लिए हमेशा "know how to + V1" आता है — "I know how to swim."।', 'The correct idiomatic structure is "I know how to swim."',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000018-0011-4000-8000-000000000015', 'bseb-10-eng', 'bseb-10-eng-ch11', 'Exam Pool: Conditional', 'EXAM_ONLY', 'MCQ', 'BOARD', 'BSEB 2024',
    'सही क्रिया रूप चुनें: If it ______, we shall stay at home.',
    'Choose the correct verb form: If it ______, we shall stay at home.',
    $json$[{"key":"A","text_hi":"rains","text_en":"rains"},{"key":"B","text_hi":"will rain","text_en":"will rain"},{"key":"C","text_hi":"rained","text_en":"rained"},{"key":"D","text_hi":"had rained","text_en":"had rained"}]$json$::jsonb, 'A',
    'भविष्य की शर्त वाले If-clause में Simple Present Tense लगता है।', 'Type-1 conditional uses Simple Present inside the If-clause.',
    'मुख्य उपवाक्य Future (shall stay) होने पर If-clause में Simple Present ("rains") आता है।', 'With Future in the main clause, the If-clause takes Simple Present "rains".',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000018-0011-4000-8000-000000000016', 'bseb-10-eng', 'bseb-10-eng-ch11', 'Exam Pool: Die Preposition', 'EXAM_ONLY', 'MCQ', 'BOARD', 'BSEB 2023',
    'सही Preposition चुनें: The old man died ______ cholera.',
    'Choose the exact preposition: The old man died ______ cholera.',
    $json$[{"key":"A","text_hi":"from","text_en":"from"},{"key":"B","text_hi":"of","text_en":"of"},{"key":"C","text_hi":"by","text_en":"by"},{"key":"D","text_hi":"with","text_en":"with"}]$json$::jsonb, 'B',
    'किसी बीमारी (disease) से मृत्यु होने पर कौन-सा Preposition लगता है?', 'Death caused directly by a named disease takes this fixed preposition.',
    'किसी बीमारी से मृत्यु के लिए सदैव "die of" लगता है — "died of cholera"।', 'Death from a disease always takes "of" — "died of cholera".',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000018-0011-4000-8000-000000000017', 'bseb-10-eng', 'bseb-10-eng-ch11', 'Exam Pool: Idiom Meaning', 'EXAM_ONLY', 'MCQ', 'TOPPER', 'BSEB 2024',
    '"Once in a blue moon" मुहावरे का सही अर्थ क्या है?',
    'What does the idiom "once in a blue moon" mean?',
    $json$[{"key":"A","text_hi":"प्रतिदिन (Every single day)","text_en":"Every single day"},{"key":"B","text_hi":"अत्यंत क्रोधित होना","text_en":"To become furious"},{"key":"C","text_hi":"बहुत दुर्लभ / कभी-कभार (Very rarely)","text_en":"Very rarely"},{"key":"D","text_hi":"पूर्णतः असफल होना","text_en":"To fail completely"}]$json$::jsonb, 'C',
    'नीला चाँद बहुत कम अवसरों पर दिखाई देता है!', 'A blue moon happens on rare occasions only.',
    '"Once in a blue moon" का अर्थ होता है — बहुत कम / कभी-कभार (very rarely)।', '"Once in a blue moon" means something happening very rarely.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000018-0011-4000-8000-000000000018', 'bseb-10-eng', 'bseb-10-eng-ch11', 'Exam Pool: The Number Of', 'EXAM_ONLY', 'MCQ', 'TOPPER', 'BSEB 2024',
    'सही क्रिया चुनें: The number of girls in this school ______ increasing every year.',
    'Choose the right verb: The number of girls in this school ______ increasing every year.',
    $json$[{"key":"A","text_hi":"are","text_en":"are"},{"key":"B","text_hi":"were","text_en":"were"},{"key":"C","text_hi":"have","text_en":"have"},{"key":"D","text_hi":"is","text_en":"is"}]$json$::jsonb, 'D',
    '"A number of" बहुवचन लेता है, पर "The number of" एक संख्या बताता है — अतः एकवचन!', '"The number of" refers to a single count, taking a singular verb.',
    '"The number of + Plural Noun" हमेशा Singular verb ("is") लेता है।', '"The number of" takes a singular verb, so "is" is strictly correct.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000018-0011-4000-8000-000000000019', 'bseb-10-eng', 'bseb-10-eng-ch11', 'Voice & Narration 2M', 'PRACTICE', 'SHORT_2M', 'BOARD', 'BSEB 2023',
    'निर्देशानुसार बदलें: (1) Passive Voice: "They have completed the work." (2) Indirect Speech: He said to her, "Are you going to school?"',
    'Transform as directed: (1) Passive Voice: "They have completed the work." (2) Indirect Speech: He said to her, "Are you going to school?"',
    NULL, NULL,
    '(1) Present Perfect Passive = has been + V3; (2) Yes/No question = asked + if + Subject + Past Continuous।', '(1) Use "has been + V3"; (2) Use "asked her if she was going to school".',
    NULL, NULL,
    '1. **Passive Voice:** **The work has been completed by them.** (Present Perfect में singular object "the work" के साथ `has been + V3`)
2. **Indirect Speech:** **He asked her if she was going to school.** (`said to -> asked`, Yes/No के लिए `if`, 2nd person `you -> she`, तथा Present Continuous -> Past Continuous)', '1. **Passive Voice:** **The work has been completed by them.** (Singular subject "the work" + `has been + V3`)
2. **Indirect Speech:** **He asked her if she was going to school.** (`said to -> asked`, `if` for Yes/No, `you -> she`, statement order in Past Continuous)',
    $json$[{"cue_hi":"Present Perfect Passive = has/have + been + V3","cue_en":"Present Perfect Passive = has/have + been + V3"},{"cue_hi":"Yes/No Narration = asked + if + Subject + Verb","cue_en":"Yes/No Narration = asked + if + Subject + Verb"}]$json$::jsonb,
    $json$[{"step_no":1,"marks":1,"criterion_hi":"शुद्ध Passive Voice (\"The work has been completed by them.\")","criterion_en":"Correct Passive Voice (\"The work has been completed by them.\")"},{"step_no":2,"marks":1,"criterion_hi":"शुद्ध Indirect Speech (\"He asked her if she was going to school.\")","criterion_en":"Correct Indirect Speech (\"He asked her if she was going to school.\")"}]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000018-0011-4000-8000-000000000020', 'bseb-10-eng', 'bseb-10-eng-ch11', 'Grammar Master Drill 5M', 'PRACTICE', 'LONG_5M', 'TOPPER', 'BSEB 2024',
    'निम्नलिखित पाँच हिंदी वाक्यों का शुद्ध अंग्रेज़ी में अनुवाद करें: (1) ईमानदारी सबसे अच्छी नीति है। (2) सुबह से वर्षा हो रही है। (3) डॉक्टर के आने से पहले रोगी मर चुका था। (4) तैरना एक अच्छा व्यायाम है। (5) पटना गंगा नदी के किनारे बसा है।',
    'Translate all five classic BSEB sentences into accurate English: (1) Honesty is the best policy, (2) Raining since morning, (3) Patient had died before doctor came, (4) Swimming is a good exercise, (5) Patna is situated on the bank of the Ganga.',
    NULL, NULL,
    'प्रत्येक वाक्य में सही Article, Tense (since / had+V3), Gerund (Swimming) और Preposition (on the bank of) का ध्यान रखें।', 'Check articles ("the Ganga", "the best"), tense ("has been raining", "had died"), and gerund ("Swimming").',
    NULL, NULL,
    '1. **Honesty is the best policy.** (Abstract noun से पहले article नहीं; superlative से पहले `the`)
2. **It has been raining since morning.** (वर्षा के लिए `It`, निश्चित समय के लिए `since`)
3. **The patient had died before the doctor came.** (पहले समाप्त कार्य `had + V3`, बाद वाला `V2`)
4. **Swimming is a good exercise.** (Gerund कर्ता + एकवचन क्रिया `is`)
5. **Patna is situated on the bank of the Ganga.** (नदी के नाम से पहले `the` व किनारे के लिए `on the bank of`)', '1. **Honesty is the best policy.** (No article before abstract noun; `the` before superlative)
2. **It has been raining since morning.** (Introductory `It` + Present Perfect Continuous + `since`)
3. **The patient had died before the doctor came.** (Past Perfect for earlier event + Simple Past for later event)
4. **Swimming is a good exercise.** (Gerund subject + singular verb `is`)
5. **Patna is situated on the bank of the Ganga.** (`the` before river name + `on the bank of`)',
    $json$[{"cue_hi":"Honesty is the best policy","cue_en":"Honesty is the best policy"},{"cue_hi":"It has been raining since morning","cue_en":"It has been raining since morning"},{"cue_hi":"The patient had died before the doctor came","cue_en":"The patient had died before the doctor came"},{"cue_hi":"Swimming is a good exercise + on the bank of the Ganga","cue_en":"Swimming is a good exercise + on the bank of the Ganga"}]$json$::jsonb,
    $json$[{"step_no":1,"marks":1,"criterion_hi":"वाक्य 1 का शुद्ध अनुवाद (Honesty is the best policy.)","criterion_en":"Accurate Sentence 1"},{"step_no":2,"marks":1,"criterion_hi":"वाक्य 2 का शुद्ध अनुवाद (It has been raining since morning.)","criterion_en":"Accurate Sentence 2"},{"step_no":3,"marks":1.5,"criterion_hi":"वाक्य 3 व 4 का शुद्ध काल व जेरंड प्रयोग","criterion_en":"Accurate Sentences 3 & 4 (Past Perfect + Gerund)"},{"step_no":4,"marks":1.5,"criterion_hi":"वाक्य 5 का शुद्ध अनुवाद व विराम चिह्न (the Ganga)","criterion_en":"Accurate Sentence 5 with proper punctuation and articles"}]$json$::jsonb,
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

-- =============================================================================
-- CHAPTER 12: bseb-10-eng-ch12 — Class 10 English Reading, Writing & BSEB 100-Mark Blueprint
-- =============================================================================

INSERT INTO public.chapter_notes (
  chapter_id, mindmap_json, sections_json, board_capsule_json, quality_checks_json, status, version
) VALUES (
  'bseb-10-eng-ch12',
  $json${
  "title_hi": "30-सेकंड माइंडमैप: Reading, Writing व BSEB 100-अंक ब्लूप्रिंट",
  "title_en": "30-Second Mindmap: Reading, Writing & BSEB 100-Mark Blueprint",
  "read_time_seconds": 30,
  "central_node": {
    "id": "eng12-root",
    "label_hi": "BSEB 100-Mark Mastery",
    "label_en": "BSEB 100-Mark Mastery",
    "subtitle_hi": "Section A (50 OMR) + Section B (50 Subjective)",
    "subtitle_en": "Section A (50 OMR) + Section B (50 Subjective)"
  },
  "branches": [
    {
      "id": "eng12-b1",
      "label_hi": "1. 100-Mark Paper Blueprint",
      "label_en": "1. 100-Mark Paper Blueprint",
      "color": "#1E3A8A",
      "children": [
        {
          "id": "eng12-b1-1",
          "label_hi": "Section A (50M): 100 में से कोई 50 MCQ (OMR)",
          "label_en": "Section A (50M): Answer any 50 of 100 MCQs"
        },
        {
          "id": "eng12-b1-2",
          "label_hi": "Section B (50M): Passages 20M + Book Q&A 10M + Para 5M + Writing 15M",
          "label_en": "Section B (50M): Passages 20M + Book 10M + Para 5M + Writing 15M"
        }
      ]
    },
    {
      "id": "eng12-b2",
      "label_hi": "2. Unseen Passages (20 Marks)",
      "label_en": "2. Unseen Passages (20 Marks)",
      "color": "#059669",
      "children": [
        {
          "id": "eng12-b2-1",
          "label_hi": "Q1 & Q2: दो अपठित गद्यांश (7 + 7 = 14 अंक)",
          "label_en": "Q1 & Q2: Two unseen prose passages (7 + 7 = 14M)"
        },
        {
          "id": "eng12-b2-2",
          "label_hi": "Q3: एक अपठित कविता (6 अंक) — पहले प्रश्न पढ़ें, फिर गद्यांश!",
          "label_en": "Q3: One unseen poem (6M) — Read questions first!"
        }
      ]
    },
    {
      "id": "eng12-b3",
      "label_hi": "3. Applications & Letters (5M)",
      "label_en": "3. Applications & Letters (5M)",
      "color": "#D97706",
      "children": [
        {
          "id": "eng12-b3-1",
          "label_hi": "Application: To, The Headmaster + Subject + Sir + Body + Yours obediently",
          "label_en": "Application: To, The Headmaster + Subject + Sir + Yours obediently"
        },
        {
          "id": "eng12-b3-2",
          "label_hi": "Informal Letter: पता व तिथि (ऊपर दाएँ) + Dear Father/Friend + Yours affectionately",
          "label_en": "Informal Letter: Address/Date + Dear Father/Friend + Yours affectionately"
        }
      ]
    },
    {
      "id": "eng12-b4",
      "label_hi": "4. Paragraph, Notice, Message, Speech",
      "label_en": "4. Paragraph, Notice, Message, Speech",
      "color": "#7C3AED",
      "children": [
        {
          "id": "eng12-b4-1",
          "label_hi": "Notice & Message हमेशा एक साफ़ बॉक्स (Box) में लिखें!",
          "label_en": "Always enclose Notice and Message inside a neat Box!"
        },
        {
          "id": "eng12-b4-2",
          "label_hi": "Q6–Q11 में 6 में से कोई भी 3 आसान प्रारूप (3 x 5 = 15 अंक) चुनें",
          "label_en": "Pick your cleanest 3 of 6 writing tasks (3 x 5 = 15M)"
        }
      ]
    }
  ]
}$json$::jsonb,
  $json$[
  {
    "id": "eng12-sec1-blueprint",
    "order": 1,
    "heading_hi": "1. BSEB कक्षा 10 अंग्रेज़ी (कोड 113) — 100-अंक आधिकारिक ब्लूप्रिंट व समय-प्रबंधन",
    "heading_en": "1. Official BSEB Class 10 English (Code 113) 100-Mark Blueprint",
    "analogy_hi": "जैसे किसी मैच में उतरने से पहले पिच और स्कोरबोर्ड का पूरा नक्शा जानने वाली टीम हमेशा जीतती है, वैसे ही 100-अंक ब्लूप्रिंट समझकर आप 3 घंटे 15 मिनट में बिना घबराए 90+ अंक ला सकते हैं!",
    "analogy_en": "Knowing the exact 100-mark paper map before entering the exam hall turns 3 hours 15 minutes into a calm, high-scoring victory plan!",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "BSEB मैट्रिक अंग्रेज़ी (कोड 113) — संपूर्ण 100-अंक पेपर ब्लूप्रिंट",
      "title_en": "BSEB Matric English (Code 113) — Complete 100-Mark Blueprint",
      "caption_hi": "अंक विभाजन, विकल्प और आदर्श समय-प्रबंधन (कुल समय: 3 घंटे 15 मिनट)",
      "caption_en": "Exact mark allocation, internal choices, and recommended time plan",
      "headers_hi": [
        "खंड व प्रश्न",
        "विषय-वस्तु (Topic)",
        "विकल्प व अंक",
        "आदर्श समय"
      ],
      "headers_en": [
        "Section & Q",
        "Topic Coverage",
        "Choices & Marks",
        "Ideal Time"
      ],
      "rows": [
        {
          "cells_hi": [
            "Section A (OMR)",
            "100 MCQs (~42 पाठ्यपुस्तक + ~58 व्याकरण)",
            "कोई 50 हल करें = 50 अंक",
            "60 मिनट"
          ],
          "cells_en": [
            "Section A (OMR)",
            "100 MCQs (~42 Literature + ~58 Grammar)",
            "Attempt any 50 = 50 Marks",
            "60 mins"
          ]
        },
        {
          "cells_hi": [
            "Section B: Q1 & Q2",
            "दो अपठित गद्यांश (Unseen Prose Passages)",
            "7 + 7 = 14 अंक",
            "25 मिनट"
          ],
          "cells_en": [
            "Section B: Q1 & Q2",
            "Two Unseen Prose Passages",
            "7 + 7 = 14 Marks",
            "25 mins"
          ]
        },
        {
          "cells_hi": [
            "Section B: Q3",
            "एक अपठित कविता (Unseen Poem)",
            "3 प्रश्न x 2 = 6 अंक",
            "12 मिनट"
          ],
          "cells_en": [
            "Section B: Q3",
            "One Unseen Poem Comprehension",
            "3 Qs x 2 = 6 Marks",
            "12 mins"
          ]
        },
        {
          "cells_hi": [
            "Section B: Q4",
            "Panorama Part-2 व Reader लघु उत्तरीय प्रश्न",
            "10 में से 5 x 2 = 10 अंक",
            "25 मिनट"
          ],
          "cells_en": [
            "Section B: Q4",
            "Panorama Part-2 & Reader Short Answers",
            "Any 5 of 10 x 2 = 10 Marks",
            "25 mins"
          ]
        },
        {
          "cells_hi": [
            "Section B: Q5",
            "अनुच्छेद लेखन (Paragraph, 60–70 शब्द)",
            "5 में से 1 = 5 अंक",
            "15 मिनट"
          ],
          "cells_en": [
            "Section B: Q5",
            "Paragraph Writing (60–70 words)",
            "Any 1 of 5 = 5 Marks",
            "15 mins"
          ]
        },
        {
          "cells_hi": [
            "Section B: Q6–Q11",
            "Notice, Report, Application, Letter, Speech, Message",
            "6 में से 3 x 5 = 15 अंक",
            "43 मिनट + 15 मिनट जाँच"
          ],
          "cells_en": [
            "Section B: Q6–Q11",
            "Notice, Report, Application, Letter, Speech, Message",
            "Any 3 of 6 x 5 = 15 Marks",
            "43 mins + 15 mins review"
          ]
        }
      ]
    },
    "concept_md_hi": "### टॉपर बनने की 3 स्मार्ट बोर्ड रणनीतियाँ\n1. **शुरुआती 15 मिनट (Cool-off Time):** पेपर मिलते ही सबसे पहले Section B के दोनों Unseen Passages के प्रश्न और Q6–Q11 में से अपने 3 सबसे मज़बूत Writing टॉपिक चुन लें।\n2. **OMR 50/50 लक्ष्य:** Section A में पहले अपने 100% पक्के **Literature Authors/Characters** और **Fixed Preposition / Spelling / Tense** चुनकर 50 पूरे करें — अनावश्यक अनुमान न लगाएँ।\n3. **Section B में 20 अंक मुफ़्त जैसे (Unseen Passages):** अपठित गद्यांश और कविता के उत्तर स्वयं प्रश्न-पत्र के भीतर छिपे होते हैं — केवल सही पंक्ति खोजकर शुद्ध Tense में लिखें!",
    "concept_md_en": "### Three Topper Strategies for 90+ in BSEB English\n1. **Use 15-Min Reading Time Wisely:** Scan Q1–Q3 comprehension questions and pick your cleanest 3 tasks from Q6–Q11 right away.\n2. **Target 50/50 in Section A:** Answer your 100% certain author/character MCQs and signal-word Grammar MCQs first—remember only the first 50 bubbled answers are evaluated!\n3. **Secure 20/20 in Unseen Passages:** All answers live inside the passage—match keywords carefully and frame answers in the exact tense of the question.",
    "exam_tip_hi": "चेतावनी: OMR शीट में 50 से अधिक गोले न भरें — बिहार बोर्ड केवल **प्रथम 50 उत्तरों** का ही मूल्यांकन करता है!",
    "exam_tip_en": "Warning: Never bubble more than 50 OMR circles—BSEB evaluates ONLY your **first 50 attempted answers**!",
    "glossary_terms": [
      {
        "term_hi": "Comprehension (गद्यांश-बोध)",
        "term_en": "Comprehension",
        "pronunciation_hi": "कॉम्प्रिहेंशन",
        "definition_hi": "अपठित गद्यांश या कविता को पढ़कर उसके अर्थ व प्रश्नों का उत्तर देने की कला।",
        "definition_en": "Ability to read, understand, and answer questions from an unseen text."
      },
      {
        "term_hi": "Blueprint (ब्लूप्रिंट)",
        "term_en": "Blueprint",
        "pronunciation_hi": "ब्लूप्रिंट",
        "definition_hi": "परीक्षा के खंडों, प्रश्न-संख्या और अंक विभाजन का आधिकारिक ढाँचा।",
        "definition_en": "Official structural plan showing exam sections, question counts, and mark distribution."
      }
    ],
    "quick_check": {
      "q_hi": "BSEB कक्षा 10 अंग्रेज़ी के Section B में Q6–Q11 के अंतर्गत कितने प्रश्न हल करने होते हैं और उनके कुल कितने अंक हैं?",
      "q_en": "In Section B (Q6–Q11) of BSEB Class 10 English, how many questions must be answered and for how many total marks?",
      "answer_hi": "6 में से कोई भी **3 प्रश्न** × 5 अंक = **15 अंक**।",
      "answer_en": "Any **3 out of 6 questions** × 5 marks = **15 marks**."
    }
  },
  {
    "id": "eng12-sec2-unseen-passages",
    "order": 2,
    "heading_hi": "2. Unseen Prose & Poem Passages (20 अंक) — 4-कदम अचूक विधि",
    "heading_en": "2. Unseen Prose & Poem Passages (20 Marks) — 4-Step Method",
    "analogy_hi": "अधिकांश छात्र पहले पूरा गद्यांश पढ़ते हैं और फिर प्रश्न पढ़कर भूल जाते हैं! स्मार्ट तरीका ठीक उल्टा है — पहले 4 छोटे प्रश्न पढ़ें, उनके कीवर्ड पेंसिल से रेखांकित करें, फिर गद्यांश में सीधे उत्तर खोजें!",
    "analogy_en": "Smart toppers flip the habit: read the four short questions FIRST, spot their anchor keywords, and then scan the passage like a laser to lift exact answers!",
    "visual_diagram": {
      "type": "FLOWCHART",
      "title_hi": "अपठित गद्यांश / कविता (20 अंक) हल करने के 4 सटीक चरण",
      "title_en": "4-Step Unseen Passage & Poem Solving Workflow",
      "direction": "LR",
      "steps": [
        {
          "id": "up-1",
          "label_hi": "1. पहले प्रश्न पढ़ें",
          "label_en": "1. Read Questions First",
          "detail_hi": "Who, What, Where, Why, When कीवर्ड पहचानें।",
          "detail_en": "Spot Who, What, Where, Why, When keywords.",
          "accent": "indigo"
        },
        {
          "id": "up-2",
          "label_hi": "2. गद्यांश स्कैन करें",
          "label_en": "2. Scan the Passage",
          "detail_hi": "कीवर्ड से मेल खाती पंक्तियाँ खोजें।",
          "detail_en": "Locate matching lines rapidly in the text.",
          "accent": "emerald"
        },
        {
          "id": "up-3",
          "label_hi": "3. सही Tense में लिखें",
          "label_en": "3. Match Question Tense",
          "detail_hi": "Did वाले प्रश्न का उत्तर V2 में लिखें; हुबहू कॉपी न करें।",
          "detail_en": "Answer \"Did\" questions in Past (V2); avoid blind copying.",
          "accent": "amber"
        },
        {
          "id": "up-4",
          "label_hi": "4. शीर्षक व शब्दार्थ जाँच",
          "label_en": "4. Title & Vocab Check",
          "detail_hi": "Title छोटा (2-4 शब्द) व मुख्य विषय पर हो।",
          "detail_en": "Keep Title brief (2-4 words) matching central theme.",
          "accent": "slate"
        }
      ],
      "edges": [
        {
          "from": "up-1",
          "to": "up-2"
        },
        {
          "from": "up-2",
          "to": "up-3"
        },
        {
          "from": "up-3",
          "to": "up-4"
        }
      ]
    },
    "concept_md_hi": "### हल किया गया मॉडल अपठित गद्यांश (Solved Example)\n> *Trees are our best friends. They give us oxygen, shade, fruits, and rain. Cutting trees causes soil erosion and global warming. Every student should plant at least two saplings every year to keep our earth green and healthy.*\n\n- **Q1. Why are trees called our best friends?**\n  - **Ans:** Trees are called our best friends because they give us oxygen, shade, fruits, and rain.\n- **Q2. What are two harmful effects of cutting trees?**\n  - **Ans:** Cutting trees causes soil erosion and global warming.\n- **Q3. What should every student do every year?**\n  - **Ans:** Every student should plant at least two saplings every year to keep our earth green and healthy.\n- **Q4. Give a suitable title to the passage.**\n  - **Ans:** *Importance of Trees* (या *Trees: Our Best Friends*).",
    "concept_md_en": "### Solved Model Unseen Passage\n> *Trees are our best friends. They give us oxygen, shade, fruits, and rain. Cutting trees causes soil erosion and global warming. Every student should plant at least two saplings every year to keep our earth green and healthy.*\n\n- **Q1. Why are trees called our best friends?**\n  - **Ans:** Trees are called our best friends because they give us oxygen, shade, fruits, and rain.\n- **Q2. What are two harmful effects of cutting trees?**\n  - **Ans:** Cutting trees causes soil erosion and global warming.\n- **Q3. What should every student do every year?**\n  - **Ans:** Every student should plant at least two saplings every year to keep the earth green and healthy.\n- **Q4. Suggest a suitable title.**\n  - **Ans:** *Trees: Our Best Friends*.",
    "exam_tip_hi": "ध्यान दें: यदि प्रश्न में **Did** हो (जैसे *What did Gandhiji say?*), तो उत्तर में क्रिया का **V2 रूप** (*Gandhiji **said**...*) अवश्य लिखें — इस एक सुधार से पूरे 2/2 अंक मिलते हैं!",
    "exam_tip_en": "Golden Rule: When a question uses **Did** (*Where did he go?*), answer with **V2** (*He **went**...*)—never copy *did go*!",
    "glossary_terms": [
      {
        "term_hi": "Skimming (स्किमिंग)",
        "term_en": "Skimming",
        "pronunciation_hi": "स्किमिंग",
        "definition_hi": "मुख्य भाव जानने के लिए गद्यांश पर तेज़ी से नज़र दौड़ाना।",
        "definition_en": "Reading quickly to grasp the overall theme or main idea."
      },
      {
        "term_hi": "Scanning (स्कैनिंग)",
        "term_en": "Scanning",
        "pronunciation_hi": "स्कैनिंग",
        "definition_hi": "किसी विशेष नाम, तारीख या तथ्य को खोजने के लिए गद्यांश देखना।",
        "definition_en": "Searching a passage swiftly for a specific keyword, date, or fact."
      }
    ],
    "quick_check": {
      "q_hi": "यदि अपठित गद्यांश के प्रश्न में 'Why did the boy run away?' पूछा जाए, तो उत्तर किस Tense में लिखना चाहिए?",
      "q_en": "If an unseen passage asks 'Why did the boy run away?', which tense should your answer use?",
      "answer_hi": "**Simple Past Tense (V2)** — *The boy **ran** away because...*",
      "answer_en": "**Simple Past Tense (V2)** — *The boy **ran** away because...*"
    }
  },
  {
    "id": "eng12-sec3-letters-applications",
    "order": 3,
    "heading_hi": "3. Formal Application (प्रधानाध्यापक को आवेदन) एवं Informal Letter (व्यक्तिगत पत्र) — 5/5 प्रारूप",
    "heading_en": "3. Formal Applications & Informal Letters — Full 5/5 Format Mastery",
    "analogy_hi": "पत्र और आवेदन-पत्र में 5 में से 2 अंक केवल सही Format (प्रारूप) के होते हैं! यदि आपका पता, तिथि, Subject, Salutation और Subscription बिल्कुल साफ़ व सही स्थान पर हों, तो 5/5 अंक पाना सबसे आसान है।",
    "analogy_en": "In BSEB Writing, 2 out of 5 marks are awarded strictly for clean Format—getting Heading, Date, Subject, Salutation, and Sign-off right makes 5/5 effortless!",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "Application (औपचारिक आवेदन) बनाम Informal Letter (अनौपचारिक पत्र) — 5-अंक प्रारूप तुलना",
      "title_en": "Formal Application vs Informal Letter — 5-Mark Format Comparison",
      "caption_hi": "दोनों पत्र शैलियों के अनिवार्य भाग व सटीक समापन शब्दावली",
      "caption_en": "Essential format blocks and exact sign-off rules for both letter types",
      "headers_hi": [
        "प्रारूप का भाग",
        "Formal Application (प्रधानाध्यापक को)",
        "Informal Letter (पिता / मित्र को)"
      ],
      "headers_en": [
        "Format Block",
        "Formal Application (to Headmaster)",
        "Informal Letter (to Father / Friend)"
      ],
      "rows": [
        {
          "cells_hi": [
            "1. आरंभ / पता",
            "To, The Headmaster, + विद्यालय का नाम व जिला",
            "ऊपर दाएँ कोने में: Examination Hall / पता + Date"
          ],
          "cells_en": [
            "1. Opening / Address",
            "To, The Headmaster, + School Name & District",
            "Top right: Examination Hall / Address + Date"
          ]
        },
        {
          "cells_hi": [
            "2. विषय (Subject)",
            "अनिवार्य! (जैसे Subject: Application for sick leave)",
            "अनौपचारिक पत्र में Subject नहीं लिखा जाता!"
          ],
          "cells_en": [
            "2. Subject Line",
            "Mandatory! (e.g., Subject: Application for sick leave)",
            "NO Subject line in Informal Letters!"
          ]
        },
        {
          "cells_hi": [
            "3. संबोधन (Salutation)",
            "Sir / Respected Sir,",
            "My dear Father, / Dear Friend Amit,"
          ],
          "cells_en": [
            "3. Salutation",
            "Sir / Respected Sir,",
            "My dear Father, / Dear Friend Amit,"
          ]
        },
        {
          "cells_hi": [
            "4. मुख्य विषय-वस्तु",
            "Most humbly and respectfully I beg to state that...",
            "I am fine here and hope the same for you. I am writing to tell you..."
          ],
          "cells_en": [
            "4. Body Opening",
            "Most humbly and respectfully I beg to state that...",
            "I am well here and hope this finds you in good health..."
          ]
        },
        {
          "cells_hi": [
            "5. समापन (Sign-off)",
            "Yours obediently (कमा सहित; Your में apostrophe नहीं!) + नाम, कक्षा, रोल नं.",
            "Yours affectionately (पिता/माँ) / Yours sincerely (मित्र) + नाम"
          ],
          "cells_en": [
            "5. Subscription",
            "Yours obediently, (no apostrophe in Yours!) + Name, Class, Roll No.",
            "Yours affectionately (parents) / Yours sincerely (friend) + Name"
          ]
        }
      ]
    },
    "concept_md_hi": "### 5/5 मॉडल आवेदन-पत्र (Application for Sick Leave — BSEB PYQ)\n```\nTo,\nThe Headmaster,\nGovernment High School, Patna.\nDate: 15 February 2026\n\nSubject: Application for three days' sick leave.\n\nSir,\nMost humbly and respectfully I beg to state that I am a student of Class X in your school. I have been suffering from high fever since last night. The doctor has advised me complete rest for three days.\n\nTherefore, I kindly request you to grant me leave from 15th to 17th February 2026. I shall be highly obliged to you for this act of kindness.\n\nYours obediently,\nRavi Kumar\nClass: X, Roll No.: 12\n```\n\n### 5/5 मॉडल अनौपचारिक पत्र (Letter to Father for Money to Buy Books)\n- **Address & Date:** `Examination Hall, Patna` / `15 February 2026`\n- **Salutation:** `My dear Father,`\n- **Body:** कुशलक्षेम पूछें, बताएँ कि मैट्रिक बोर्ड परीक्षा की तैयारी बहुत अच्छी चल रही है और विज्ञान व अंग्रेज़ी की नई पुस्तकें व मॉडल सेट खरीदने के लिए **₹1,000** की आवश्यकता है। माँ को प्रणाम व छोटे भाई को स्नेह लिखें।\n- **Sign-off:** `Your loving son / Yours affectionately, Ravi`",
    "concept_md_en": "### 5/5 Model Application (Sick Leave — BSEB PYQ)\n```\nTo,\nThe Headmaster,\nGovernment High School, Patna.\nDate: 15 February 2026\n\nSubject: Application for three days' sick leave.\n\nSir,\nMost humbly and respectfully I beg to state that I am a student of Class X in your school. I have been suffering from high fever since last night, and the doctor has advised me three days of complete rest.\n\nTherefore, I kindly request you to grant me leave from 15th to 17th February 2026. I shall remain highly obliged to you for this kindness.\n\nYours obediently,\nRavi Kumar\nClass: X, Roll No.: 12\n```",
    "exam_tip_hi": "सबसे बड़ी गलती से बचें: कभी `Your's` (apostrophe के साथ) न लिखें — शुद्ध शब्द हमेशा **`Yours`** (`Yours obediently` / `Yours affectionately`) होता है!",
    "exam_tip_en": "Critical error to avoid: NEVER write `Your's` with an apostrophe—always write **`Yours`** cleanly!",
    "glossary_terms": [
      {
        "term_hi": "Salutation (संबोधन)",
        "term_en": "Salutation",
        "pronunciation_hi": "सैल्यूटेशन",
        "definition_hi": "पत्र या आवेदन के आरंभ में प्रयुक्त आदरसूचक संबोधन (जैसे Sir, Dear Father)।",
        "definition_en": "The opening greeting of a letter or application (e.g., Sir, Dear Father)."
      },
      {
        "term_hi": "Subscription (समापन अभिवादन)",
        "term_en": "Subscription",
        "pronunciation_hi": "सब्सक्रिप्शन",
        "definition_hi": "पत्र के अंत में हस्ताक्षर से पहले लिखा जाने वाला समापन (जैसे Yours obediently)।",
        "definition_en": "The polite closing phrase above the writer signature (e.g., Yours obediently)."
      }
    ],
    "quick_check": {
      "q_hi": "प्रधानाध्यापक को लिखे जाने वाले आवेदन-पत्र में 'Yours affectionately' सही है या 'Yours obediently'?",
      "q_en": "Which sign-off is correct in an application to the Headmaster: 'Yours affectionately' or 'Yours obediently'?",
      "answer_hi": "**Yours obediently** (या *Your obedient student*) — जबकि 'Yours affectionately' माता-पिता/परिजनों के लिए होता है।",
      "answer_en": "**Yours obediently** ('Yours affectionately' is for parents/relatives)."
    }
  },
  {
    "id": "eng12-sec4-paragraphs-notice-speech",
    "order": 4,
    "heading_hi": "4. Paragraph (5M), Notice, Message, Report एवं Speech Writing — 5/5 प्रारूप",
    "heading_en": "4. Paragraph (5M), Notice, Message, Report & Speech — Full 5/5 Formats",
    "analogy_hi": "Notice और Message बिहार बोर्ड के \"जैकपॉट प्रश्न\" हैं — केवल 50 शब्दों में एक साफ़ बॉक्स के अंदर सही प्रारूप लिखकर आप 6 मिनट में पूरे 5/5 अंक अर्जित कर सकते हैं!",
    "analogy_en": "Notice and Message are BSEB jackpot tasks—a crisp 50-word entry inside a neat box earns a full 5/5 in under six minutes!",
    "visual_diagram": {
      "type": "SVG_DIAGRAM",
      "title_hi": "आदर्श Notice Writing (सूचना लेखन) — 5/5 बॉक्स लेआउट",
      "title_en": "Ideal Notice Writing — 5/5 Box Layout Blueprint",
      "caption_hi": "बिहार बोर्ड के अनुसार Notice के सभी 6 अनिवार्य तत्व एक बॉक्स में",
      "caption_en": "All 6 mandatory elements of a 5-mark BSEB Notice inside a clean box",
      "viewBox": "0 0 640 240",
      "elements": [
        {
          "kind": "rect",
          "x": 40,
          "y": 12,
          "width": 560,
          "height": 216,
          "rx": 8,
          "fill": "#F8FAFC",
          "stroke": "#1E3A8A",
          "strokeWidth": 2.5
        },
        {
          "kind": "label",
          "x": 320,
          "y": 38,
          "text_hi": "1. विद्यालय / संस्था का नाम (CAPITAL LETTERS में)",
          "text_en": "1. NAME OF SCHOOL / ORGANIZATION (CAPITALS)",
          "fill": "#1E3A8A",
          "fontSize": 13,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 320,
          "y": 62,
          "text_hi": "2. NOTICE (बीच में मोटे अक्षरों में)",
          "text_en": "2. NOTICE (Centered in Bold Capitals)",
          "fill": "#B45309",
          "fontSize": 13,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 64,
          "y": 86,
          "text_hi": "3. Date: 15 Feb 2026 (बाईं ओर)",
          "text_en": "3. Date: 15 Feb 2026 (Left)",
          "fill": "#059669",
          "fontSize": 11,
          "anchor": "start",
          "bold": true
        },
        {
          "kind": "label",
          "x": 320,
          "y": 110,
          "text_hi": "4. शीर्षक (Heading: जैसे Annual Sports Day / Quiz Competition)",
          "text_en": "4. Catchy Heading (e.g., Annual Sports Day)",
          "fill": "#7C3AED",
          "fontSize": 12,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "rect",
          "x": 64,
          "y": 122,
          "width": 512,
          "height": 50,
          "rx": 6,
          "fill": "#EEF2FF",
          "stroke": "#6366F1",
          "strokeWidth": 1.5
        },
        {
          "kind": "label",
          "x": 320,
          "y": 143,
          "text_hi": "5. मुख्य सूचना (40–50 शब्द): क्या, कब (Date/Time), कहाँ (Venue), किसे संपर्क करें",
          "text_en": "5. Body (40–50 words): What, Date, Time, Venue & Contact details",
          "fill": "#1E293B",
          "fontSize": 11,
          "anchor": "middle"
        },
        {
          "kind": "label",
          "x": 320,
          "y": 162,
          "text_hi": "(\"All students are hereby informed that...\")",
          "text_en": "(\"All students are hereby informed that...\")",
          "fill": "#475569",
          "fontSize": 11,
          "anchor": "middle"
        },
        {
          "kind": "label",
          "x": 64,
          "y": 196,
          "text_hi": "6. हस्ताक्षर + नाम + पद (जैसे Rahul, Cultural Secretary)",
          "text_en": "6. Signature + Name + Designation (e.g., Cultural Secretary)",
          "fill": "#0F172A",
          "fontSize": 11,
          "anchor": "start",
          "bold": true
        }
      ]
    },
    "concept_md_hi": "### चारों लेखन विधाओं के त्वरित 5/5 नियम\n1. **Paragraph Writing (Q5 — 60–70 शब्द, 5 अंक):**\n   - केवल **एक ही अनुच्छेद** लिखें (3 भाग में सोचें: परिभाषा/परिचय -> 3 मुख्य लाभ/तथ्य -> सुंदर निष्कर्ष)।\n   - शीर्ष BSEB विषय: *Discipline, Importance of Trees, Television / Mobile Phone, My Aim in Life, Pollution, Season I Like Most, COVID-19 / Health is Wealth*।\n2. **Message Writing (5 अंक — बॉक्स में):** शीर्ष पर **MESSAGE**, बाईं ओर **Date व Time**, फिर **Dear [Name]**, मुख्य संदेश (किसने फ़ोन किया और क्या कहा — 40 शब्द), अंत में लेखक का नाम।\n3. **Report Writing (5 अंक):** आकर्षक **शीर्षक**, नीचे *By [Name], Student Reporter*, स्थान व तिथि (*Patna, 16 August 2026*), और पूरी घटना **Past Tense** में लिखें (जैसे Independence Day / Science Exhibition)।\n4. **Speech Writing (5 अंक):** संबोधन से शुरू करें (*Respected Principal, worthy teachers, and my dear friends, Good morning! Today I am going to speak on...*) -> 3 मुख्य विचार -> अंत में *Thank you!*।",
    "concept_md_en": "### Quick 5/5 Blueprints for Four Key Writing Formats\n1. **Paragraph Writing (Q5 — 60–70 words, 5M):** Single cohesive paragraph: Topic sentence -> 3 supporting points -> Concluding line. High-frequency topics: *Discipline, Importance of Trees, My Aim in Life, Pollution, Season I Like Most*.\n2. **Message Writing (5M — Boxed):** `MESSAGE` at top -> Date & Time -> Salutation (`Dear Father`) -> crisp 40-word phone message -> Writer Name.\n3. **Report Writing (5M):** Headline -> By-line -> Place & Date -> objective factual account strictly in **Past Tense**.\n4. **Speech Writing (5M):** Formal greeting (*Respected Principal, teachers, and dear friends*) -> Topic announcement -> 3 key points -> *Thank you!*.",
    "exam_tip_hi": "Notice और Message के चारों ओर पेंसिल/पेन से **साफ़ आयताकार बॉक्स (Box)** बनाना कभी न भूलें — इससे Format का पूरा अंक सुरक्षित होता है!",
    "exam_tip_en": "Never forget to draw a **clean rectangular Box** around every Notice and Message—it protects your full format mark!",
    "glossary_terms": [
      {
        "term_hi": "Designation (पदनाम)",
        "term_en": "Designation",
        "pronunciation_hi": "डेज़िग्नेशन",
        "definition_hi": "Notice जारी करने वाले व्यक्ति का पद (जैसे Head Boy, Cultural Secretary)।",
        "definition_en": "Official title or post of the person issuing a notice (e.g., School Captain)."
      },
      {
        "term_hi": "By-line (बाय-लाइन)",
        "term_en": "By-line",
        "pronunciation_hi": "बाय-लाइन",
        "definition_hi": "Report के शीर्षक के ठीक नीचे लिखा जाने वाला रिपोर्टर का नाम।",
        "definition_en": "Line right below a report headline naming the student reporter."
      }
    ],
    "quick_check": {
      "q_hi": "Report Writing (जैसे Independence Day Celebration) किस Tense में लिखी जाती है?",
      "q_en": "Which tense is strictly used while writing a Report of a school event?",
      "answer_hi": "**Past Tense** में (क्योंकि घटना पहले ही घटित हो चुकी होती है)।",
      "answer_en": "**Past Tense** (since the event has already taken place)."
    }
  },
  {
    "id": "eng12-sec5-translation",
    "order": 5,
    "heading_hi": "5. लेखन के लिए स्वर्णिम अंग्रेज़ी-हिंदी वाक्य-कोश (Golden Writing Phrase Bank)",
    "heading_en": "5. Golden Bilingual Writing Phrase Bank for Instant 5/5 Fluency",
    "analogy_hi": "अधिकांश छात्र विचार तो हिंदी में जानते हैं, पर अंग्रेज़ी वाक्य शुरू करने में अटक जाते हैं! ये 8 रेडीमेड वाक्य-प्रारंभ हर Application, Letter, Notice, Speech और Paragraph को प्रभावशाली बना देते हैं।",
    "analogy_en": "Most students know the ideas in Hindi but hesitate on the opening English sentence—these 8 ready-to-use starters make every writing task flow effortlessly!",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "BSEB Writing Kit — हर विधा के लिए स्वर्णिम अंग्रेज़ी वाक्य व हिंदी अर्थ",
      "title_en": "BSEB Writing Kit — Golden Starters with Hindi Translations",
      "caption_hi": "Application, Letter, Notice, Speech, Report और Paragraph के मानक वाक्य",
      "caption_en": "Ready-to-use formal and informal sentence frames for full marks",
      "headers_hi": [
        "लेखन विधा",
        "अचूक अंग्रेज़ी वाक्य (Ready Frame)",
        "सरल हिंदी अर्थ"
      ],
      "headers_en": [
        "Writing Format",
        "Ready English Frame",
        "Clear Hindi Meaning"
      ],
      "rows": [
        {
          "cells_hi": [
            "Application (आरंभ)",
            "Most humbly and respectfully I beg to state that...",
            "अत्यंत विनम्रता और आदरपूर्वक निवेदन है कि..."
          ],
          "cells_en": [
            "Application (Opening)",
            "Most humbly and respectfully I beg to state that...",
            "Polite formal opening for Headmaster applications."
          ]
        },
        {
          "cells_hi": [
            "Application (समापन)",
            "I shall be highly obliged to you for this act of kindness.",
            "इस कृपा के लिए मैं आपका अत्यंत आभारी रहूँगा।"
          ],
          "cells_en": [
            "Application (Closing)",
            "I shall be highly obliged to you for this act of kindness.",
            "Standard formal closing sentence."
          ]
        },
        {
          "cells_hi": [
            "Informal Letter (आरंभ)",
            "I am quite well here and hope the same for you.",
            "मैं यहाँ बिल्कुल कुशल हूँ और आपके लिए भी यही आशा करता हूँ।"
          ],
          "cells_en": [
            "Informal Letter (Open)",
            "I am quite well here and hope the same for you.",
            "Warm opening for letters to parents or friends."
          ]
        },
        {
          "cells_hi": [
            "Informal Letter (अंत)",
            "Convey my best regards to elders and love to youngers.",
            "बड़ों को सादर प्रणाम और छोटों को स्नेह कहिएगा।"
          ],
          "cells_en": [
            "Informal Letter (Close)",
            "Convey my best regards to elders and love to youngers.",
            "Classic warm Indian family letter closing."
          ]
        },
        {
          "cells_hi": [
            "Notice (आरंभ)",
            "All the students are hereby informed that our school is going to organize...",
            "सभी छात्रों को एतद्द्वारा सूचित किया जाता है कि हमारा विद्यालय आयोजित करने जा रहा है..."
          ],
          "cells_en": [
            "Notice (Opening)",
            "All the students are hereby informed that our school is going to organize...",
            "Exact official passive opening for school notices."
          ]
        },
        {
          "cells_hi": [
            "Speech (आरंभ)",
            "Respected Principal, worthy teachers, and my dear friends, good morning to all.",
            "आदरणीय प्राचार्य, सुयोग्य शिक्षकगण एवं मेरे प्रिय मित्रों, आप सभी को सुप्रभात।"
          ],
          "cells_en": [
            "Speech (Opening)",
            "Respected Principal, worthy teachers, and my dear friends, good morning to all.",
            "Confident formal greeting for speeches."
          ]
        },
        {
          "cells_hi": [
            "Report (आरंभ)",
            "Our school celebrated Independence Day with great enthusiasm on 15th August.",
            "हमारे विद्यालय ने 15 अगस्त को बड़े उत्साह के साथ स्वतंत्रता दिवस मनाया।"
          ],
          "cells_en": [
            "Report (Opening)",
            "Our school celebrated Independence Day with great enthusiasm on 15th August.",
            "Crisp Past Tense opening for school event reports."
          ]
        },
        {
          "cells_hi": [
            "Paragraph (निष्कर्ष)",
            "Therefore, we must understand its true value in our daily life.",
            "अतः हमें अपने दैनिक जीवन में इसके सच्चे महत्व को समझना चाहिए।"
          ],
          "cells_en": [
            "Paragraph (Ending)",
            "Therefore, we must understand its true value in our daily life.",
            "Clean concluding sentence for any board paragraph."
          ]
        }
      ]
    },
    "concept_md_hi": "### बिहार के छात्रों के लिए सरल लेखन टिप्स\n- **छोटे, शुद्ध वाक्य लिखें:** लंबे जटिल वाक्यों के बजाय 8–12 शब्दों के छोटे व व्याकरण-सम्मत वाक्य लिखने से गलतियाँ शून्य हो जाती हैं।\n- **शब्द-सीमा का सम्मान:** Notice/Message = 40–50 शब्द; Paragraph = 60–70 शब्द; Application/Letter/Speech = 70–90 शब्द।",
    "concept_md_en": "### Clean Writing Habits for Full Marks\n- **Short, Accurate Sentences:** Clear 8–12 word sentences minimize grammar errors and impress examiners.\n- **Respect Word Limits:** Notice/Message = 40–50 words; Paragraph = 60–70 words; Letter/Speech/Report = 70–90 words.",
    "exam_tip_hi": "Notice में हमेशा **Third Person** (*All students are informed...*, *Interested students may contact...*) का प्रयोग करें — 'I/We' से बचें!",
    "exam_tip_en": "Use **Third Person** in Notices (*All students are informed...*) rather than informal 'I/We'!",
    "glossary_terms": [
      {
        "term_hi": "Enthusiasm (एंथूज़ियाज़्म)",
        "term_en": "Enthusiasm",
        "pronunciation_hi": "एंथूज़ियाज़्म",
        "definition_hi": "गहरा उत्साह और उमंग।",
        "definition_en": "Great excitement, joy, and eager participation."
      },
      {
        "term_hi": "Obliged (ऑब्लाइज्ड)",
        "term_en": "Obliged",
        "pronunciation_hi": "ऑब्लाइज्ड",
        "definition_hi": "आभारी या कृतज्ञ।",
        "definition_en": "Deeply grateful for someone kindness or help."
      }
    ],
    "quick_check": {
      "q_hi": "Notice लेखन में किस Person (First / Third) की भाषा सर्वाधिक औपचारिक और उपयुक्त मानी जाती है?",
      "q_en": "Which grammatical person (First or Third) is most formal and appropriate in a school Notice?",
      "answer_hi": "**Third Person** (जैसे *All the students are hereby informed...*)।",
      "answer_en": "**Third Person** (e.g., *All the students are hereby informed...*)."
    }
  },
  {
    "id": "eng12-sec6-exercises",
    "order": 6,
    "heading_hi": "6. संपूर्ण हल किए गए मॉडल लेखन उत्तर एवं BSEB PYQ Master Bank",
    "heading_en": "6. Complete Solved Model Writing Answers & BSEB PYQ Master Bank",
    "analogy_hi": "यहाँ बिहार बोर्ड के पिछले 5 वर्षों में सर्वाधिक पूछे गए Paragraph, Notice, Message और Speech के पूर्णतः हल मॉडल उत्तर दिए गए हैं — इन्हें अभ्यास कर आप Section B में 45+/50 पक्के कर सकते हैं!",
    "analogy_en": "Here are model solutions to the most repeated BSEB Paragraph, Notice, Message, and Speech prompts from the last five years!",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "BSEB Section B — शीर्ष मॉडल लेखन उत्तरों की त्वरित चेकलिस्ट",
      "title_en": "BSEB Section B — Top Model Writing Tasks & Rubric Checklist",
      "caption_hi": "प्रत्येक 5-अंकीय लेखन प्रश्न के अंक विभाजन (Format + Content + Accuracy)",
      "caption_en": "Exact BSEB marking breakdown (Format + Content + Expression) for 5-mark tasks",
      "headers_hi": [
        "लेखन प्रश्न (5 Marks)",
        "प्रारूप (Format — 2M)",
        "विषय-वस्तु व भाषा (Content & Expression — 3M)"
      ],
      "headers_en": [
        "Writing Task (5 Marks)",
        "Format (2 Marks)",
        "Content & Accuracy (3 Marks)"
      ],
      "rows": [
        {
          "cells_hi": [
            "Paragraph: Discipline",
            "एक अनुच्छेद + शीर्षक (Discipline)",
            "परिभाषा + छात्र जीवन में लाभ + प्रकृति का उदाहरण + निष्कर्ष"
          ],
          "cells_en": [
            "Paragraph: Discipline",
            "Single paragraph + Heading",
            "Meaning + student life value + nature example + conclusion"
          ]
        },
        {
          "cells_hi": [
            "Notice: Quiz Competition",
            "बॉक्स + स्कूल नाम + NOTICE + Date + Heading + Signature",
            "दिनांक, समय, स्थान (School Hall) और नाम पंजीकरण की अंतिम तिथि"
          ],
          "cells_en": [
            "Notice: Quiz Competition",
            "Box + School Name + NOTICE + Date + Heading + Sign",
            "Date, time, venue (School Hall), and registration deadline"
          ]
        },
        {
          "cells_hi": [
            "Message: Doctor Call",
            "बॉक्स + MESSAGE + Date/Time + Salutation + Name",
            "किसका फ़ोन आया, मूल संदेश और आवश्यक निर्देश (40–50 शब्द)"
          ],
          "cells_en": [
            "Message: Phone Call",
            "Box + MESSAGE + Date/Time + Salutation + Writer",
            "Caller name, exact message, and action needed (40–50 words)"
          ]
        },
        {
          "cells_hi": [
            "Application: Fee Concession",
            "To, The Headmaster + Subject + Sir + Yours obediently",
            "पिता की आर्थिक स्थिति, छात्र की नियमितता व अंक, पूर्ण शुल्क माफ़ी निवेदन"
          ],
          "cells_en": [
            "Application: Fee Concession",
            "To, The Headmaster + Subject + Sir + Yours obediently",
            "Family financial hardship, good academic record, polite request"
          ]
        },
        {
          "cells_hi": [
            "Speech: Importance of Trees",
            "औपचारिक संबोधन + विषय परिचय + Thank you",
            "ऑक्सीजन, वर्षा, छाया, प्रदूषण नियंत्रण व वृक्षारोपण का आह्वान"
          ],
          "cells_en": [
            "Speech: Importance of Trees",
            "Formal greeting + topic intro + Thank you",
            "Oxygen, rainfall, shade, pollution control & planting appeal"
          ]
        }
      ]
    },
    "concept_md_hi": "### हल किया गया मॉडल Paragraph: Discipline (65 शब्द — 5/5 अंक)\n**Discipline** means obeying rules and living an orderly life. It is the foundation of all success in society. Even nature follows strict discipline—the sun rises on time and seasons change in order. For students, discipline builds regular study habits, punctuality, and respect for teachers. Without discipline, a school or nation falls into chaos. Therefore, every student must practise discipline daily to achieve greatness.\n\n### हल किया गया मॉडल Message (Boxed — 5/5 अंक)\n```\nMESSAGE\n15 February 2026 | 4:30 p.m.\nDear Father,\nYour friend Mr. Verma called while you were out. He informed that tomorrow morning meeting at the bank has been postponed to 11:00 a.m. Please call him back when you return.\nAmit\n```",
    "concept_md_en": "### Solved Model Paragraph: Discipline (65 Words — 5/5 Marks)\n**Discipline** means obeying rules and leading an orderly life. It is the true foundation of success in every field. Even nature follows strict discipline—the sun rises on time and seasons change in order. For students, discipline builds regular study habits, punctuality, and respect for elders. Without discipline, life turns chaotic. Therefore, every student must practise discipline daily to build a bright future.\n\n### Solved Model Message (Boxed — 5/5 Marks)\n```\nMESSAGE\n15 February 2026 | 4:30 p.m.\nDear Father,\nYour friend Mr. Verma called while you were away. He informed that tomorrow morning meeting at the bank has been rescheduled to 11:00 a.m. Kindly call him back when you return.\nAmit\n```",
    "exam_tip_hi": "Q6–Q11 में 6 विकल्प मिलते हैं — यदि आप **Notice + Application + Letter (या Message)** चुनें, तो साफ़ प्रारूप के दम पर सबसे कम समय में 15/15 अंक पा सकते हैं!",
    "exam_tip_en": "Among Q6–Q11, choosing **Notice + Application + Letter/Message** is the fastest, cleanest way to score 15/15!",
    "glossary_terms": [
      {
        "term_hi": "Punctuality (समय की पाबंदी)",
        "term_en": "Punctuality",
        "pronunciation_hi": "पंक्चुऐलिटी",
        "definition_hi": "प्रत्येक कार्य ठीक निर्धारित समय पर करने का गुण।",
        "definition_en": "The habit of doing every task strictly on time."
      },
      {
        "term_hi": "Fee Concession (शुल्क मुक्ति)",
        "term_en": "Fee Concession",
        "pronunciation_hi": "फ़ी कन्सेशन",
        "definition_hi": "आर्थिक रूप से कमजोर मेधावी छात्र को विद्यालय शुल्क में छूट।",
        "definition_en": "Partial or full waiver of school fees for a deserving needy student."
      }
    ],
    "quick_check": {
      "q_hi": "BSEB परीक्षा में Paragraph Writing (Q5) की आदर्श शब्द-सीमा कितनी होती है?",
      "q_en": "What is the standard BSEB word limit for Paragraph Writing (Q5)?",
      "answer_hi": "**60 से 70 शब्द (60–70 words)**।",
      "answer_en": "**60 to 70 words**."
    }
  }
]$json$::jsonb,
  $json${
  "important_formulas": [],
  "key_dates_or_facts": [
    {
      "tag": "100-Mark Split",
      "fact_hi": "Section A = 50 अंक (100 में से 50 MCQ) · Section B = 50 अंक (20 Passages + 10 Book + 5 Para + 15 Writing)",
      "fact_en": "Section A = 50M (50 of 100 MCQs) · Section B = 50M (20 Passages + 10 Book + 5 Para + 15 Writing)"
    },
    {
      "tag": "Box Rule",
      "fact_hi": "Notice और Message हमेशा आयताकार बॉक्स (Box) के अंदर लिखे जाते हैं",
      "fact_en": "Notice and Message MUST always be enclosed inside a neat rectangular Box"
    },
    {
      "tag": "Sign-off Rule",
      "fact_hi": "Application -> Yours obediently · Father/Mother -> Yours affectionately · Friend -> Yours sincerely (कभी Your's नहीं!)",
      "fact_en": "Application -> Yours obediently · Parents -> Yours affectionately · Friend -> Yours sincerely"
    },
    {
      "tag": "Tense Check",
      "fact_hi": "Report Writing हमेशा Past Tense में · Unseen Passage में Did प्रश्न का उत्तर V2 में",
      "fact_en": "Reports always in Past Tense · Answer \"Did\" comprehension questions in V2"
    }
  ],
  "common_bseb_mistakes": [
    {
      "mistake_hi": "Notice या Message के चारों ओर बॉक्स न बनाना और Letter में \"Your's\" लिख देना।",
      "mistake_en": "Omitting the box around Notice/Message or writing \"Your's\".",
      "fix_hi": "हमेशा Notice/Message को साफ़ **Box** में बंद करें और बिना apostrophe के **`Yours`** लिखें!",
      "fix_en": "Always draw a clean **Box** for Notice/Message and write **`Yours`** without an apostrophe!"
    },
    {
      "mistake_hi": "अनौपचारिक पत्र (Father/Friend) में भी \"Subject:\" लिख देना या Application में Subject भूल जाना।",
      "mistake_en": "Adding Subject to informal letters or forgetting Subject in formal applications.",
      "fix_hi": "नियम पक्का करें: **Formal Application = Subject अनिवार्य**; **Informal Letter = Subject नहीं**!",
      "fix_en": "Rule locked: **Formal Application = Subject required**; **Informal Letter = NO Subject**!"
    }
  ],
  "high_yield_pyq_topics": [
    {
      "topic_hi": "Unseen Prose & Poem Passages (20 Marks)",
      "topic_en": "Unseen Prose & Poem Comprehension (20M)",
      "years": [
        "2021",
        "2022",
        "2023",
        "2024"
      ],
      "expected_marks": 20
    },
    {
      "topic_hi": "Application to Headmaster (Sick Leave / Fee Concession / Library)",
      "topic_en": "Formal Application to Headmaster (5M)",
      "years": [
        "2021",
        "2022",
        "2023",
        "2024"
      ],
      "expected_marks": 5
    },
    {
      "topic_hi": "Notice, Message & Paragraph Writing (Discipline / Trees / Aim)",
      "topic_en": "Notice, Message & Paragraph Writing (10M)",
      "years": [
        "2021",
        "2022",
        "2023",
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
  'bseb-10-eng-ch12',
  3,
  'छात्र BSEB 100-अंक अंग्रेज़ी पेपर के संपूर्ण ब्लूप्रिंट, अपठित गद्यांश की 4-कदम तकनीक तथा Application, Letter, Notice, Message, Report, Speech व Paragraph के 5/5 प्रारूप में दक्ष हो सकेंगे।',
  'Students will master the 100-mark BSEB English blueprint, 4-step unseen passage strategy, and 5/5 formats for Applications, Letters, Notices, Messages, Reports, Speeches, and Paragraphs.',
  $json$[
  {
    "period_no": 1,
    "duration_mins": 40,
    "phase_hi": "पीरियड 1: 100-अंक ब्लूप्रिंट व Unseen Passage लाइव अभ्यास",
    "phase_en": "Period 1: 100-Mark Blueprint & Live Unseen Passage Workshop",
    "teacher_action_hi": "ब्लैकबोर्ड पर Section A (50M) व Section B (50M) का चार्ट बनाएँ। एक 6-पंक्ति का अपठित गद्यांश लिखकर पहले प्रश्न पढ़वाने व Did->V2 सुधार का प्रत्यक्ष अभ्यास कराएँ।",
    "teacher_action_en": "Map Section A (50M) and Section B (50M) on the board. Run a live 6-line unseen passage drill practicing read-questions-first and Did->V2 answers.",
    "student_check_hi": "पूछें: \"Section B में Unseen Prose और Unseen Poem कुल कितने अंकों के आते हैं?\"",
    "student_check_en": "Check: \"How many combined marks do Unseen Prose and Poem carry in Section B?\""
  },
  {
    "period_no": 2,
    "duration_mins": 40,
    "phase_hi": "पीरियड 2: Formal Application बनाम Informal Letter लेआउट अभ्यास",
    "phase_en": "Period 2: Formal Application vs Informal Letter Layout Drill",
    "teacher_action_hi": "बोर्ड को दो हिस्सों में बाँटें — बाईं ओर Sick Leave Application और दाईं ओर Letter to Father का ढाँचा लिखें। Subject और Yours (बिना apostrophe) का अंतर समझाएँ।",
    "teacher_action_en": "Split the chalkboard into Formal Application (left) and Informal Letter (right), contrasting Subject line and sign-off conventions.",
    "student_check_hi": "पूछें: \"क्या मित्र को लिखे पत्र में Subject लिखा जाता है? समापन क्या होगा?\"",
    "student_check_en": "Ask: \"Do we write a Subject line in a letter to a friend? What is the sign-off?\""
  },
  {
    "period_no": 3,
    "duration_mins": 40,
    "phase_hi": "पीरियड 3: Notice/Message बॉक्स लेखन, Paragraph व अंतिम परीक्षा रणनीति",
    "phase_en": "Period 3: Boxed Notice/Message, Paragraph & Full Paper Strategy",
    "teacher_action_hi": "बोर्ड पर एक साफ़ बॉक्स बनाकर Quiz Competition का Notice और एक Phone Message तैयार कराएँ। 65 शब्दों का Discipline Paragraph पढ़वाएँ और 3 घंटे 15 मिनट का समय-योजना चार्ट समझाएँ।",
    "teacher_action_en": "Draft a boxed Quiz Notice and Phone Message together on the board, review the 65-word Discipline paragraph, and finalize the exam time-plan.",
    "student_check_hi": "कमज़ोर छात्रों से Notice के 6 अनिवार्य भाग गिनवाएँ।",
    "student_check_en": "Have students count off all 6 mandatory parts of a Notice."
  }
]$json$::jsonb,
  $json$[
  {
    "heading_hi": "ब्लैकबोर्ड 100-अंक ब्लूप्रिंट व लेखन बॉक्स",
    "heading_en": "Blackboard 100-Mark Blueprint & Writing Box",
    "points_hi": [
      "Section A = 50/100 MCQs (50M) | Section B = Prose (7+7) + Poem (6) + Book Q&A (10) + Para (5) + Writing 3/6 (15)",
      "Notice & Message = ALWAYS inside a neat Box (40–50 words) | Report = Past Tense",
      "Application = Subject अनिवार्य + Yours obediently | Informal Letter = No Subject + Yours affectionately/sincerely",
      "Golden Rule: Never write Your's -> ALWAYS \"Yours\"!"
    ],
    "points_en": [
      "Section A = 50/100 MCQs (50M) | Section B = Prose (7+7) + Poem (6) + Book Q&A (10) + Para (5) + Writing 3/6 (15)",
      "Notice & Message = ALWAYS inside a neat Box (40–50 words) | Report = Past Tense",
      "Application = Subject required + Yours obediently | Informal Letter = No Subject + Yours affectionately/sincerely",
      "Golden Rule: Never write Your's -> ALWAYS \"Yours\"!"
    ]
  }
]$json$::jsonb,
  $json$[
  {
    "title_hi": "5-मिनट \"Notice प्रारूप जाँच\" पीयर-चेक गतिविधि",
    "title_en": "5-Minute \"Notice Format Check\" Peer Review",
    "materials_hi": "नोटबुक व स्केल/पेन",
    "materials_en": "Notebooks and pens only",
    "steps_hi": "प्रत्येक छात्र 3 मिनट में स्कूल स्पोर्ट्स डे का खाली Notice बॉक्स ढाँचा बनाए; बगल का साथी 6-बिंदु चेकलिस्ट (Box, School, NOTICE, Date, Heading, Sign) से 5 अंकों में मूल्यांकन करे।",
    "steps_en": "Each student sketches a Sports Day Notice skeleton in 3 minutes; their bench partner scores it out of 5 using the 6-point checklist."
  }
]$json$::jsonb,
  $json$[
  {
    "level": "FOUNDATION",
    "task_hi": "बीमारी की छुट्टी (Sick Leave) का आवेदन-पत्र और एक बॉक्स-युक्त Notice का प्रारूप साफ़ अक्षरों में लिखें।",
    "task_en": "Write a neat Sick Leave Application and a boxed Notice format in your notebook."
  },
  {
    "level": "BOARD",
    "task_hi": "\"Importance of Trees\" पर 60–70 शब्दों का Paragraph तथा किताबें खरीदने हेतु पिताजी को ₹1,000 के लिए पत्र लिखें।",
    "task_en": "Write a 60–70 word paragraph on \"Importance of Trees\" and a letter to your father requesting Rs 1,000 for books."
  },
  {
    "level": "CHALLENGE",
    "task_hi": "एक संपूर्ण 50-अंकीय Section B अभ्यास-पत्र 120 मिनट की समय-सीमा में हल करें।",
    "task_en": "Complete one full 50-mark Section B practice paper under a 120-minute timer."
  }
]$json$::jsonb,
  $json$[
  {
    "misconception_hi": "छात्र सोचते हैं कि Unseen Passage के उत्तर के लिए पूरा का पूरा पैराग्राफ हूबहू उतार देना चाहिए।",
    "misconception_en": "Students copy entire paragraphs blindly for 2-mark comprehension questions.",
    "correction_hi": "बताएँ कि परीक्षक **सटीक 1–2 वाक्य** और प्रश्न के अनुसार सही Tense की अपेक्षा करते हैं — अनावश्यक कॉपी से अंक कटते हैं।",
    "correction_en": "Explain that examiners reward crisp 1–2 sentence answers matching the question tense, not blind copying."
  },
  {
    "misconception_hi": "छात्र OMR में 60–70 गोले भर देते हैं यह सोचकर कि सही वाले गिने जाएँगे।",
    "misconception_en": "Students fill 60–70 OMR circles assuming the best 50 are counted.",
    "correction_hi": "स्पष्ट चेतावनी दें: BSEB मशीन केवल **शुरुआती 50 भरे हुए उत्तरों** की ही जाँच करती है!",
    "correction_en": "Warn clearly: BSEB evaluates ONLY the **first 50 attempted OMR answers**!"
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
    '10000018-0012-4000-8000-000000000001', 'bseb-10-eng', 'bseb-10-eng-ch12', '100-Mark Blueprint Card', 'PRACTICE', 'FLASHCARD', 'FOUNDATION', 'BSEB 2024',
    'BSEB कक्षा 10 अंग्रेज़ी (कोड 113) के Section B (50 अंक) का पूरा अंक-विभाजन बताएँ।',
    'State the complete 50-mark breakdown of Section B in BSEB Class 10 English (Code 113).',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "FLASHCARD",
  "front_hi": "Section B (50 अंक) में Passages, Book Q&A, Paragraph और Writing को कितने-कितने अंक मिलते हैं?",
  "front_en": "Give the exact mark split for Passages, Book Q&A, Paragraph, and Writing in Section B (50M).",
  "back_hi": "2 Unseen Prose (7+7=14M) + 1 Unseen Poem (6M) + 5 Book Short Qs (10M) + 1 Paragraph (5M) + 3 Long Writing Tasks (3x5=15M) = 50 Marks!",
  "back_en": "2 Unseen Prose (7+7=14M) + 1 Unseen Poem (6M) + 5 Book Qs (10M) + 1 Paragraph (5M) + 3 Writing Tasks (15M) = 50 Marks!",
  "pronunciation_hi": "14 + 6 + 10 + 5 + 15 = 50 अंक",
  "mnemonic_hi": "याद रखें: 20 (Passages) + 10 (Book) + 20 (Writing: 5+15) = 50!",
  "mnemonic_en": "Hook: 20 (Reading) + 10 (Textbook) + 20 (Writing: 5+15) = 50!"
}$json$::jsonb,
    true
  ),
  (
    '10000018-0012-4000-8000-000000000002', 'bseb-10-eng', 'bseb-10-eng-ch12', 'Writing Formats Card', 'PRACTICE', 'FLASHCARD', 'FOUNDATION', 'BSEB 2023',
    'Notice, Message, Application और Report के सबसे महत्वपूर्ण प्रारूप नियम कौन-से हैं?',
    'Recall the signature format rules for Notice, Message, Application, and Report.',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "FLASHCARD",
  "front_hi": "Notice, Message, Formal Application और Report Writing के 4 अनिवार्य प्रारूप नियम बताएँ।",
  "front_en": "State the 4 mandatory format rules for Notice, Message, Application, and Report.",
  "back_hi": "Notice व Message = बॉक्स में (40–50 शब्द) · Application = Subject अनिवार्य + Yours obediently · Report = Past Tense + By-line।",
  "back_en": "Notice & Message = inside a Box (40–50 words) · Application = Subject + Yours obediently · Report = Past Tense + By-line.",
  "pronunciation_hi": "बॉक्स · सब्जेक्ट · पास्ट टेंस",
  "mnemonic_hi": "ट्रिक: Box में Notice/Message, Past में Report, बिना apostrophe के Yours!",
  "mnemonic_en": "Hook: Boxed Notice/Message, Past Tense Report, apostrophe-free Yours!"
}$json$::jsonb,
    true
  ),
  (
    '10000018-0012-4000-8000-000000000003', 'bseb-10-eng', 'bseb-10-eng-ch12', 'Writing Formats Match', 'PRACTICE', 'MATCH_PAIRS', 'FOUNDATION', 'BSEB 2024',
    'स्तंभ A की लेखन विधा को स्तंभ B के सही प्रारूप नियम से मिलाएँ:',
    'Match each writing format in Column A with its exact rule in Column B:',
    NULL, NULL,
    'Notice, Application, Informal Letter और Report को उनके प्रमुख लक्षण से मिलाएँ।', 'Connect Notice, Formal Application, Informal Letter, and Report cleanly.',
    'Notice = Box + Third Person; Application = Subject + Yours obediently; Informal Letter = No Subject + Yours affectionately; Report = Past Tense।', 'Notice -> Boxed Third Person; Application -> Subject + Yours obediently; Informal Letter -> No Subject; Report -> Past Tense.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "MATCH_PAIRS",
  "instruction_hi": "सही लेखन नियम मिलाएँ",
  "instruction_en": "Match each BSEB writing format with its key requirement",
  "pairs": [
    {
      "id": "e12-m1",
      "left_hi": "Notice Writing",
      "left_en": "Notice Writing",
      "right_hi": "बॉक्स के अंदर स्कूल नाम, NOTICE, तिथि व Third Person",
      "right_en": "Boxed format with School Name, NOTICE, Date & Third Person"
    },
    {
      "id": "e12-m2",
      "left_hi": "Formal Application",
      "left_en": "Formal Application",
      "right_hi": "Subject पंक्ति अनिवार्य तथा अंत में Yours obediently",
      "right_en": "Mandatory Subject line ending with Yours obediently"
    },
    {
      "id": "e12-m3",
      "left_hi": "Informal Letter (Father)",
      "left_en": "Informal Letter (to Father)",
      "right_hi": "Subject नहीं; अंत में Yours affectionately",
      "right_en": "No Subject line; closes with Yours affectionately"
    },
    {
      "id": "e12-m4",
      "left_hi": "Event Report Writing",
      "left_en": "Event Report Writing",
      "right_hi": "शीर्षक, By-line और संपूर्ण वर्णन Past Tense में",
      "right_en": "Headline, by-line, and full narration in Past Tense"
    }
  ]
}$json$::jsonb,
    true
  ),
  (
    '10000018-0012-4000-8000-000000000004', 'bseb-10-eng', 'bseb-10-eng-ch12', 'Notice Frame Builder', 'PRACTICE', 'SENTENCE_BUILDER', 'FOUNDATION', NULL,
    'Notice लेखन का शुद्ध औपचारिक वाक्य सजाएँ: "All the students are hereby informed"',
    'Build the classic Notice opener: "All the students are hereby informed"',
    NULL, NULL,
    'बहुवचन "All the students" के साथ Passive Voice "are hereby informed" लगता है।', 'Plural subject takes Passive "are hereby informed".',
    'सही वाक्य-प्रारंभ: "All the students are hereby informed"।', 'Correct opening: "All the students are hereby informed".',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SENTENCE_BUILDER",
  "prompt_hi": "सभी छात्रों को एतद्द्वारा सूचित किया जाता है",
  "prompt_en": "Assemble the standard official Notice opening",
  "grammar_formula": "All + the + Plural Noun + are + hereby + V3",
  "tokens": [
    "All",
    "the",
    "students",
    "are",
    "hereby",
    "informed"
  ],
  "distractors": [
    "is",
    "inform"
  ],
  "correct_sentence": "All the students are hereby informed",
  "pronunciation_hi": "ऑल द स्टूडेंट्स आर हियरबाई इन्फ़ॉर्म्ड"
}$json$::jsonb,
    true
  ),
  (
    '10000018-0012-4000-8000-000000000005', 'bseb-10-eng', 'bseb-10-eng-ch12', 'Application Frame Builder', 'PRACTICE', 'SENTENCE_BUILDER', 'BOARD', NULL,
    'आवेदन-पत्र का शुद्ध विनम्र समापन वाक्य सजाएँ: "I shall be highly obliged to you"',
    'Build the polite application closing: "I shall be highly obliged to you"',
    NULL, NULL,
    '"obliged" के साथ हमेशा preposition "to" लगता है और "I" के साथ "shall be" आता है।', '"I" takes "shall be" + "highly obliged to you".',
    'सही वाक्य: "I shall be highly obliged to you"।', 'Correct closing: "I shall be highly obliged to you".',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SENTENCE_BUILDER",
  "prompt_hi": "मैं आपका अत्यंत आभारी रहूँगा।",
  "prompt_en": "Assemble the formal application closing line",
  "grammar_formula": "I + shall + be + Adverb + V3 + to + Object",
  "tokens": [
    "I",
    "shall",
    "be",
    "highly",
    "obliged",
    "to",
    "you"
  ],
  "distractors": [
    "for",
    "oblige"
  ],
  "correct_sentence": "I shall be highly obliged to you",
  "pronunciation_hi": "आई शैल बी हाइली ऑब्लाइज्ड टु यू"
}$json$::jsonb,
    true
  ),
  (
    '10000018-0012-4000-8000-000000000006', 'bseb-10-eng', 'bseb-10-eng-ch12', 'BSEB Notice Lab', 'PRACTICE', 'SCENARIO_LAB', 'BOARD', 'BSEB 2024',
    'स्कूल के Annual Sports Day के लिए Notice लिखते समय इनमें से कौन-सा प्रारूप पूरे 5/5 अंक दिलाएगा?',
    'Which Notice structure will earn a full 5/5 in BSEB Matric English for an Annual Sports Day Notice?',
    NULL, NULL,
    'आयताकार बॉक्स, स्कूल का नाम, NOTICE, Date, Heading, 40–50 शब्दों में तिथि-समय-स्थान और हस्ताक्षर/पद देखें।', 'Check for Box, School Name, NOTICE, Date, Heading, date/time/venue in Third Person, and Signature/Designation.',
    'एक आदर्श Notice हमेशा बॉक्स में होता है जिसमें स्कूल नाम, NOTICE, तिथि, शीर्षक, Third Person में तिथि/समय/स्थान और नीचे हस्ताक्षर व पदनाम स्पष्ट होते हैं।', 'A full-marks Notice sits inside a box with School Name, NOTICE, Date, Heading, crisp Third-Person details (date, time, venue), and Sign/Designation.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SCENARIO_LAB",
  "variant": "WRITING_TEMPLATE",
  "scene_title_hi": "बोर्ड लेखन जाँच: 5/5 Notice Writing प्रारूप",
  "scene_title_en": "Board Writing Audit: 5/5 Notice Format",
  "prompt_hi": "बिहार बोर्ड के अनुसार पूर्णतः शुद्ध Notice प्रारूप चुनें:",
  "prompt_en": "Select the Notice format that strictly fulfills all BSEB marking criteria:",
  "scene_diagram": null,
  "choices": [
    {
      "id": "c1",
      "icon": "FileText",
      "label_hi": "बिना बॉक्स के \"Dear Friends\" से शुरू कर 200 शब्दों का लंबा निबंध लिख देना।",
      "label_en": "Writing a 200-word unboxed essay starting with \"Dear Friends\"."
    },
    {
      "id": "c2",
      "icon": "PenTool",
      "label_hi": "केवल \"Sports Day Tomorrow\" लिखकर बिना तारीख व हस्ताक्षर छोड़ देना।",
      "label_en": "Writing only \"Sports Day Tomorrow\" without date, venue, or signature."
    },
    {
      "id": "c3",
      "icon": "MessageSquare",
      "label_hi": "प्रधानाध्यापक को \"To, The Headmaster\" लिखकर \"Yours obediently\" से समाप्त करना।",
      "label_en": "Using \"To, The Headmaster\" and closing with \"Yours obediently\"."
    },
    {
      "id": "c4",
      "icon": "List",
      "label_hi": "साफ़ बॉक्स के अंदर: स्कूल नाम -> NOTICE -> Date -> Heading -> Third Person में दिनांक, समय, स्थान (45 शब्द) -> हस्ताक्षर, नाम व पदनाम।",
      "label_en": "Inside a clean Box: School Name -> NOTICE -> Date -> Heading -> Third-Person body (45 words with date, time, venue) -> Signature, Name & Designation."
    }
  ],
  "correct_choice_id": "c4"
}$json$::jsonb,
    true
  ),
  (
    '10000018-0012-4000-8000-000000000007', 'bseb-10-eng', 'bseb-10-eng-ch12', 'OMR Count MCQ', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB 2024',
    'BSEB कक्षा 10 अंग्रेज़ी (कोड 113) के Section A में दिए गए 100 प्रश्नों में से छात्र को कितने MCQ हल करने होते हैं?',
    'In Section A of BSEB Class 10 English (Code 113), how many MCQs out of 100 must a student answer?',
    $json$[{"key":"A","text_hi":"50 प्रश्न (50 अंक)","text_en":"50 questions (50 marks)"},{"key":"B","text_hi":"40 प्रश्न (40 अंक)","text_en":"40 questions (40 marks)"},{"key":"C","text_hi":"60 प्रश्न (60 अंक)","text_en":"60 questions (60 marks)"},{"key":"D","text_hi":"80 प्रश्न (80 अंक)","text_en":"80 questions (80 marks)"}]$json$::jsonb, 'A',
    'Section A और Section B दोनों बराबर 50–50 अंकों के होते हैं।', 'Both Section A and Section B carry equal half weightage of the 100-mark paper.',
    'Section A में 100 वस्तुनिष्ठ प्रश्नों में से कोई भी 50 प्रश्न हल करने होते हैं (कुल 50 अंक)।', 'Students answer any 50 out of 100 objective questions in Section A for 50 marks.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000018-0012-4000-8000-000000000008', 'bseb-10-eng', 'bseb-10-eng-ch12', 'Unseen Passages Marks', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB 2024',
    'Section B में दो अपठित गद्यांश (Q1, Q2) और एक अपठित कविता (Q3) मिलकर कुल कितने अंकों के होते हैं?',
    'In Section B, how many total marks do the two Unseen Prose Passages (Q1, Q2) and one Unseen Poem (Q3) carry together?',
    $json$[{"key":"A","text_hi":"10 अंक","text_en":"10 marks"},{"key":"B","text_hi":"20 अंक (7 + 7 + 6)","text_en":"20 marks (7 + 7 + 6)"},{"key":"C","text_hi":"30 अंक","text_en":"30 marks"},{"key":"D","text_hi":"15 अंक","text_en":"15 marks"}]$json$::jsonb, 'B',
    'दो गद्यांश 7+7=14 अंक के और एक कविता 6 अंक की होती है।', 'Add 7 + 7 for prose passages plus 6 for the unseen poem.',
    'Q1 (7M) + Q2 (7M) + Q3 (6M) = कुल 20 अंक अपठित पठन-बोध के होते हैं।', '7 + 7 + 6 = 20 marks are allotted to Unseen Reading Comprehension.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000018-0012-4000-8000-000000000009', 'bseb-10-eng', 'bseb-10-eng-ch12', 'Application Sign-off', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB 2023',
    'प्रधानाध्यापक को लिखे जाने वाले आवेदन-पत्र (Formal Application) के अंत में कौन-सा समापन शब्द 100% शुद्ध है?',
    'Which closing subscription is 100% accurate at the end of a Formal Application to the Headmaster?',
    $json$[{"key":"A","text_hi":"Your's obediently","text_en":"Your's obediently"},{"key":"B","text_hi":"Yours lovingly","text_en":"Yours lovingly"},{"key":"C","text_hi":"Yours obediently","text_en":"Yours obediently"},{"key":"D","text_hi":"Yours affectionately","text_en":"Yours affectionately"}]$json$::jsonb, 'C',
    'ध्यान दें: "Yours" में apostrophe (संबोधन चिह्न) कभी नहीं लगता!', 'Never put an apostrophe in "Yours", and use the respectful student sign-off.',
    'प्रधानाध्यापक के आवेदन के अंत में बिना apostrophe के "Yours obediently" शुद्ध होता है।', '"Yours obediently" (without any apostrophe) is the exact formal closing.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000018-0012-4000-8000-000000000010', 'bseb-10-eng', 'bseb-10-eng-ch12', 'Boxed Formats MCQ', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2024',
    'निम्नलिखित में से किन दो लेखन विधाओं को परीक्षा में सदैव एक साफ़ आयताकार बॉक्स (Box) के अंदर लिखा जाता है?',
    'Which pair of writing tasks should ALWAYS be enclosed inside a neat rectangular box in the exam?',
    $json$[{"key":"A","text_hi":"Paragraph और Speech","text_en":"Paragraph and Speech"},{"key":"B","text_hi":"Application और Letter","text_en":"Application and Letter"},{"key":"C","text_hi":"Essay और Report","text_en":"Essay and Report"},{"key":"D","text_hi":"Notice और Message","text_en":"Notice and Message"}]$json$::jsonb, 'D',
    'ये दोनों 40–50 शब्दों के संक्षिप्त, त्वरित सूचना प्रारूप हैं।', 'Both are crisp 40–50 word short-composition formats.',
    'Notice और Message दोनों को सदैव आयताकार बॉक्स के भीतर लिखा जाता है।', 'Both Notice Writing and Message Writing must always be framed inside a neat box.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000018-0012-4000-8000-000000000011', 'bseb-10-eng', 'bseb-10-eng-ch12', 'Report Tense MCQ', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2023',
    'विद्यालय में मनाए गए स्वतंत्रता दिवस या विज्ञान प्रदर्शनी की Report मुख्यतः किस काल (Tense) में लिखी जाती है?',
    'A Report on a school Independence Day celebration or Science Exhibition is written primarily in:',
    $json$[{"key":"A","text_hi":"Past Tense (भूतकाल)","text_en":"Past Tense"},{"key":"B","text_hi":"Future Tense (भविष्यकाल)","text_en":"Future Tense"},{"key":"C","text_hi":"Imperative Mood","text_en":"Imperative Mood"},{"key":"D","text_hi":"Future Continuous Tense","text_en":"Future Continuous Tense"}]$json$::jsonb, 'A',
    'रिपोर्ट हमेशा किसी बीत चुकी घटना का तथ्यात्मक विवरण होती है।', 'A report narrates an event that has already taken place.',
    'रिपोर्ट बीत चुकी घटना का वर्णन है, अतः इसे सदैव Past Tense में लिखा जाता है।', 'Event reports describe completed events and therefore use Past Tense.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000018-0012-4000-8000-000000000012', 'bseb-10-eng', 'bseb-10-eng-ch12', 'Informal Letter Rule', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2022',
    'पिताजी या मित्र को लिखे जाने वाले अनौपचारिक पत्र (Informal Letter) में इनमें से क्या नहीं लिखा जाता?',
    'Which element is NOT written in an Informal Letter to one father or friend?',
    $json$[{"key":"A","text_hi":"तिथि (Date)","text_en":"Date"},{"key":"B","text_hi":"विषय पंक्ति (Subject line)","text_en":"Subject line"},{"key":"C","text_hi":"संबोधन (Dear Father/Friend)","text_en":"Salutation (Dear Father/Friend)"},{"key":"D","text_hi":"समापन (Yours affectionately)","text_en":"Closing subscription"}]$json$::jsonb, 'B',
    'यह भाग केवल कार्यालयी या प्रधानाध्यापक के औपचारिक आवेदन में अनिवार्य होता है।', 'This formal element belongs strictly to official letters and applications.',
    'Informal Letter (व्यक्तिगत पत्र) में Subject पंक्ति नहीं लिखी जाती; यह केवल Formal Application/Letter में होती है।', 'Informal personal letters never include a Subject line.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000018-0012-4000-8000-000000000013', 'bseb-10-eng', 'bseb-10-eng-ch12', 'Paragraph Word Limit', 'PRACTICE', 'MCQ', 'TOPPER', 'BSEB 2024',
    'BSEB कक्षा 10 अंग्रेज़ी में प्रश्न 5 (Paragraph Writing — 5 अंक) की मानक शब्द-सीमा कितनी होती है?',
    'What is the prescribed word limit for Question 5 (Paragraph Writing — 5 marks) in BSEB Class 10 English?',
    $json$[{"key":"A","text_hi":"10–15 शब्द","text_en":"10–15 words"},{"key":"B","text_hi":"25–30 शब्द","text_en":"25–30 words"},{"key":"C","text_hi":"60–70 शब्द (60–70 words)","text_en":"60–70 words"},{"key":"D","text_hi":"250–300 शब्द","text_en":"250–300 words"}]$json$::jsonb, 'C',
    'प्रश्न-पत्र में स्पष्ट छपा रहता है: "Write a paragraph on any one of the following in about ___ words."', 'Recall the exact word count printed on the Matric question paper for Q5.',
    'बिहार बोर्ड प्रश्न-पत्र में Paragraph Writing (Q5) की मानक शब्द-सीमा 60–70 शब्द होती है।', 'BSEB explicitly specifies about 60–70 words for the 5-mark Paragraph.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000018-0012-4000-8000-000000000014', 'bseb-10-eng', 'bseb-10-eng-ch12', 'Book Short Qs Count', 'PRACTICE', 'MCQ', 'TOPPER', 'BSEB 2024',
    'Section B के प्रश्न 4 में पाठ्यपुस्तक (Panorama Part-2 व Reader) के 10 लघु उत्तरीय प्रश्नों में से कितने हल करने होते हैं?',
    'In Section B Question 4, how many textbook short-answer questions out of 10 must be answered?',
    $json$[{"key":"A","text_hi":"3 प्रश्न (6 अंक)","text_en":"3 questions (6 marks)"},{"key":"B","text_hi":"4 प्रश्न (8 अंक)","text_en":"4 questions (8 marks)"},{"key":"C","text_hi":"8 प्रश्न (16 अंक)","text_en":"8 questions (16 marks)"},{"key":"D","text_hi":"5 प्रश्न x 2 = 10 अंक","text_en":"5 questions x 2 = 10 marks"}]$json$::jsonb, 'D',
    'हर प्रश्न 2 अंक का होता है और कुल 10 अंक मिलते हैं।', 'Each question carries 2 marks for a total of 10 marks.',
    'प्रश्न 4 में दिए गए 10 पाठ्यपुस्तक प्रश्नों में से कोई भी 5 प्रश्न (5 x 2 = 10 अंक) हल करने होते हैं।', 'Students answer any 5 out of 10 textbook short questions for 10 marks.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000018-0012-4000-8000-000000000015', 'bseb-10-eng', 'bseb-10-eng-ch12', 'Exam Pool: Notice Person', 'EXAM_ONLY', 'MCQ', 'BOARD', 'BSEB 2023',
    'औपचारिक Notice Writing में किस Grammatical Person का प्रयोग सर्वोत्तम माना जाता है?',
    'Which grammatical person is considered best practice for writing a formal school Notice?',
    $json$[{"key":"A","text_hi":"Third Person (\"All students are informed...\")","text_en":"Third Person (\"All students are informed...\")"},{"key":"B","text_hi":"केवल First Person (\"I tell you...\")","text_en":"Only First Person (\"I tell you...\")"},{"key":"C","text_hi":"अनौपचारिक बोलचाल (\"Hey guys...\")","text_en":"Casual slang (\"Hey guys...\")"},{"key":"D","text_hi":"विस्मयादिबोधक संवाद","text_en":"Exclamatory dialogue"}]$json$::jsonb, 'A',
    'औपचारिक सूचना हमेशा तटस्थ और वस्तुनिष्ठ भाषा में लिखी जाती है।', 'Official notices use objective, impersonal language.',
    'Notice लेखन में Third Person ("All the students are hereby informed...") का प्रयोग सर्वोत्तम होता है।', 'Formal notices should always be drafted in objective Third Person.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000018-0012-4000-8000-000000000016', 'bseb-10-eng', 'bseb-10-eng-ch12', 'Exam Pool: Speech Greeting', 'EXAM_ONLY', 'MCQ', 'BOARD', 'BSEB 2024',
    'विद्यालय सभा में Speech Writing की सबसे उपयुक्त शुरुआत क्या होनी चाहिए?',
    'What is the most appropriate opening for a Speech delivered at a school assembly?',
    $json$[{"key":"A","text_hi":"To, The Headmaster","text_en":"To, The Headmaster"},{"key":"B","text_hi":"Respected Principal, worthy teachers, and my dear friends, good morning!","text_en":"Respected Principal, worthy teachers, and my dear friends, good morning!"},{"key":"C","text_hi":"Subject: Speech on Trees","text_en":"Subject: Speech on Trees"},{"key":"D","text_hi":"Yours obediently","text_en":"Yours obediently"}]$json$::jsonb, 'B',
    'भाषण की शुरुआत श्रोताओं के आदरपूर्वक अभिवादन से होती है।', 'A speech opens by greeting the audience present in the assembly.',
    'भाषण की शुरुआत प्राचार्य, शिक्षकों व मित्रों के औपचारिक अभिवादन से की जाती है।', 'A well-structured speech begins by addressing the Principal, teachers, and fellow students.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000018-0012-4000-8000-000000000017', 'bseb-10-eng', 'bseb-10-eng-ch12', 'Exam Pool: Long Writing Choices', 'EXAM_ONLY', 'MCQ', 'TOPPER', 'BSEB 2024',
    'BSEB Section B में Q6 से Q11 (Notice, Report, Application, Letter, Speech, Message) में से कितने प्रश्न हल करने होते हैं?',
    'In BSEB Section B (Q6 to Q11: Notice, Report, Application, Letter, Speech, Message), how many questions must be answered?',
    $json$[{"key":"A","text_hi":"सभी 6 प्रश्न","text_en":"All 6 questions"},{"key":"B","text_hi":"केवल 1 प्रश्न (5 अंक)","text_en":"Only 1 question (5 marks)"},{"key":"C","text_hi":"कोई 3 प्रश्न x 5 = 15 अंक","text_en":"Any 3 questions x 5 = 15 marks"},{"key":"D","text_hi":"कोई 5 प्रश्न (25 अंक)","text_en":"Any 5 questions (25 marks)"}]$json$::jsonb, 'C',
    'प्रत्येक प्रश्न 5 अंक का होता है और कुल 15 अंक निर्धारित हैं।', 'Each long writing task carries 5 marks out of 15 total marks.',
    'Q6–Q11 में 6 विकल्पों में से अपनी पसंद के कोई भी 3 प्रश्न (3 x 5 = 15 अंक) हल करने होते हैं।', 'Students choose any 3 out of 6 writing formats (3 x 5 = 15 marks).',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000018-0012-4000-8000-000000000018', 'bseb-10-eng', 'bseb-10-eng-ch12', 'Exam Pool: Passage Tense', 'EXAM_ONLY', 'MCQ', 'TOPPER', 'BSEB 2024',
    'यदि अपठित गद्यांश का प्रश्न है — "Where did the traveller rest at night?" — तो सबसे शुद्ध उत्तर वाक्य क्या होगा?',
    'If an unseen passage asks "Where did the traveller rest at night?", which answer sentence is grammatically purest?',
    $json$[{"key":"A","text_hi":"The traveller did rest under a banyan tree.","text_en":"The traveller did rest under a banyan tree."},{"key":"B","text_hi":"The traveller rests under a banyan tree.","text_en":"The traveller rests under a banyan tree."},{"key":"C","text_hi":"The traveller resting under a banyan tree.","text_en":"The traveller resting under a banyan tree."},{"key":"D","text_hi":"The traveller rested under a banyan tree at night.","text_en":"The traveller rested under a banyan tree at night."}]$json$::jsonb, 'D',
    'Did वाले प्रश्न का उत्तर हमेशा सीधे V2 (rested) में लिखा जाता है।', 'Questions with "did + V1" are answered directly using Past Tense V2.',
    '"did... rest" का शुद्ध Simple Past उत्तर "The traveller rested under a banyan tree at night." है।', 'Simple Past "did rest" transforms cleanly into V2 "rested" in the answer statement.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000018-0012-4000-8000-000000000019', 'bseb-10-eng', 'bseb-10-eng-ch12', 'Passage Strategy 2M', 'PRACTICE', 'SHORT_2M', 'BOARD', 'BSEB 2023',
    'अपठित गद्यांश (Unseen Passage) में पूरे अंक पाने के दो प्रमुख नियम और औपचारिक बनाम अनौपचारिक पत्र के दो प्रमुख अंतर लिखें।',
    'State two key rules for scoring full marks in Unseen Passages and two format differences between Formal Applications and Informal Letters.',
    NULL, NULL,
    'Passages: पहले प्रश्न पढ़ना व सही Tense में संक्षिप्त उत्तर; Letters: Subject पंक्ति व समापन (Yours obediently बनाम Yours affectionately)।', 'Passages: read questions first & match tense; Letters: Subject line & closing subscription.',
    NULL, NULL,
    '1. **अपठित गद्यांश के दो नियम:** (क) पहले प्रश्न पढ़कर कीवर्ड पहचानें, फिर गद्यांश में उत्तर खोजें; (ख) उत्तर संक्षिप्त व प्रश्न के **सही Tense** (जैसे Did -> V2) में लिखें।
2. **औपचारिक बनाम अनौपचारिक पत्र के दो अंतर:** (क) Formal Application में **Subject पंक्ति अनिवार्य** होती है जबकि Informal Letter में Subject नहीं लिखा जाता; (ख) Application का समापन **Yours obediently** से और माता-पिता को पत्र का समापन **Yours affectionately** से होता है।', '1. **Two Unseen Passage Rules:** (a) Read questions first to locate keywords before scanning the passage; (b) Write crisp answers in the **exact tense** of the question (e.g., Did -> V2).
2. **Two Letter Format Differences:** (a) Formal Applications require a **Subject line**, whereas Informal Letters omit it; (b) Formal Applications close with **Yours obediently**, while Informal Letters to parents close with **Yours affectionately**.',
    $json$[{"cue_hi":"Passage: Questions first + Match question tense","cue_en":"Passage: Questions first + Match question tense"},{"cue_hi":"Letters: Subject line + Yours obediently vs affectionately","cue_en":"Letters: Subject line + Yours obediently vs affectionately"}]$json$::jsonb,
    $json$[{"step_no":1,"marks":1,"criterion_hi":"अपठित गद्यांश के दो सटीक नियम (कीवर्ड स्कैनिंग व Tense मिलान)","criterion_en":"States two valid unseen passage rules"},{"step_no":2,"marks":1,"criterion_hi":"Formal बनाम Informal Letter के दो प्रारूप अंतर (Subject व Sign-off)","criterion_en":"States two clear format differences (Subject & Subscription)"}]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000018-0012-4000-8000-000000000020', 'bseb-10-eng', 'bseb-10-eng-ch12', 'Notice & Application 5M', 'PRACTICE', 'LONG_5M', 'TOPPER', 'BSEB 2024',
    'आप अपने विद्यालय (Govt. High School, Patna) के Cultural Secretary हैं। विद्यालय में आयोजित होने वाली Inter-Class Quiz Competition की सूचना (Notice) 50 शब्दों में आदर्श बॉक्स प्रारूप में लिखें।',
    'You are the Cultural Secretary of Govt. High School, Patna. Draft a formal Notice in about 50 words informing students about an upcoming Inter-Class Quiz Competition.',
    NULL, NULL,
    'बॉक्स के अंदर: विद्यालय का नाम, NOTICE, Date, शीर्षक, Third Person में दिनांक-समय-स्थान-पंजीकरण विवरण, तथा नीचे नाम व पदनाम।', 'Include Box, School Name, NOTICE, Date, Heading, date/time/venue/registration in Third Person, and Name/Designation.',
    NULL, NULL,
    '**[साफ़ आयताकार बॉक्स के अंदर लिखें]**

**GOVERNMENT HIGH SCHOOL, PATNA**
**NOTICE**
Date: 15 February 2026
**INTER-CLASS QUIZ COMPETITION**

All the students of Classes IX and X are hereby informed that our school is going to organize an **Inter-Class Quiz Competition** on **25 February 2026** from **10:30 a.m.** in the **School Auditorium**. Interested students may submit their names to the undersigned by **20 February 2026**.

**Rahul Kumar**
Cultural Secretary', '**[Enclose inside a neat rectangular Box]**

**GOVERNMENT HIGH SCHOOL, PATNA**
**NOTICE**
Date: 15 February 2026
**INTER-CLASS QUIZ COMPETITION**

All the students of Classes IX and X are hereby informed that our school is going to organize an **Inter-Class Quiz Competition** on **25 February 2026** from **10:30 a.m.** in the **School Auditorium**. Interested students may submit their names to the undersigned by **20 February 2026**.

**Rahul Kumar**
Cultural Secretary',
    $json$[{"cue_hi":"Neat Box + School Name (CAPITALS) + NOTICE","cue_en":"Neat Box + School Name (CAPITALS) + NOTICE"},{"cue_hi":"Date (left) + Heading (center)","cue_en":"Date (left) + Heading (center)"},{"cue_hi":"Body in Third Person: What, Date, Time, Venue, Last date","cue_en":"Third-Person body: What, Date, Time, Venue, Deadline"},{"cue_hi":"Name + Designation (Cultural Secretary)","cue_en":"Name + Designation (Cultural Secretary)"}]$json$::jsonb,
    $json$[{"step_no":1,"marks":1,"criterion_hi":"बॉक्स, विद्यालय नाम (CAPITALS) व NOTICE शीर्षक","criterion_en":"Neat box, School Name in capitals, and NOTICE title"},{"step_no":2,"marks":1,"criterion_hi":"सही तिथि (Date) और स्पष्ट विषय-शीर्षक (Heading)","criterion_en":"Accurate Date and clear centered Heading"},{"step_no":3,"marks":2,"criterion_hi":"Third Person में दिनांक, समय, स्थान व पंजीकरण अंतिम तिथि (45–50 शब्द)","criterion_en":"Third-Person body with event date, time, venue & deadline"},{"step_no":4,"marks":1,"criterion_hi":"जारीकर्ता का नाम, पदनाम व व्याकरण शुद्धता","criterion_en":"Name, Designation, and error-free formal English"}]$json$::jsonb,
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

