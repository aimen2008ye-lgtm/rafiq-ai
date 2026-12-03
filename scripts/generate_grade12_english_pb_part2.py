# -*- coding: utf-8 -*-
"""
Generate Grade 12 English - Pupil's Book (Part 2: Units 4 to 6 - 27 Lessons)
Directly from official Yemeni textbook 'pupils_book_12.pdf' (Crescent English Course 6)
"""

import os

def generate():
    content = '''# -*- coding: utf-8 -*-
"""
Official Curriculum Data for Grade 12 English - Pupil's Book (Part 2)
Directly extracted from Yemeni Ministry of Education Textbook 'pupils_book_12.pdf'
Units:
4. Unit 4: Tables, flow charts and diagrams (9 lessons)
5. Unit 5: Working things out (9 lessons)
6. Unit 6: Looking back (9 lessons)
Total: 27 lessons with complete grammar rules, vocabulary, exam examples, and ministerial exercises.
"""

ENGLISH_12_PB_PART2_UNITS = [
    {
        "unit_order": 4,
        "title": "Unit 4: Tables, flow charts and diagrams (الجداول والمخططات والرسوم البيانية)",
        "description": "Vocabulary for nutrition and cooking; agricultural traditions and cash crops in Yemen; passive voice in technical processes; word formation (prefixes and suffixes); interpreting charts and graphs; expressing cause and effect; and industrial flowcharts.",
        "lessons": [
            {
                "sort_order": 1,
                "title": "Lesson 4.1: Food and nutrition (الغذاء والتغذية الصحية المتوازنة)",
                "objectives": "To identify the major nutritional categories (proteins, carbohydrates, fats, vitamins, minerals, water, and fibre) and explain balanced dietary needs.",
                "content": """# Unit 4: Tables, Flow Charts and Diagrams - Lesson 4.1: Food and Nutrition

## 1. Major Nutritional Groups (المجموعات الغذائية الأساسية):
- **Carbohydrates (الكربوهيدرات / النشويات والسكريات):**
  - Found in bread, rice, pasta, potatoes, and sugar.
  - *Function:* Provide the body with its primary source of **energy**.
- **Proteins (البروتينات):**
  - Found in meat, fish, eggs, poultry, beans, and lentils.
  - *Function:* Essential for **growth** and **tissue repair**.
- **Fats and Oils (الدهون والزيوت):**
  - Found in butter, cooking oil, nuts, and cheese.
  - *Function:* Provide concentrated energy and thermal insulation.
- **Vitamins and Minerals (الفيتامينات والأملاح المعدنية):**
  - **Vitamin C:** in citrus fruits (oranges, lemons); prevents scurvy and boosts immune health.
  - **Vitamin D:** made in skin via sunlight; essential with **Calcium** (in milk) for strong bones and teeth.
  - **Iron (الحديد):** in red meat and dark green vegetables (spinach); prevents anaemia by forming haemoglobin.
- **Fibre / Roughage (الألياف الغذائية):**
  - In vegetables, fruits, and whole-wheat cereals; ensures healthy digestion and prevents constipation.
- **Water (الماء):**
  - Essential for all cellular functions, transport, and waste removal.

## 2. A Balanced Diet (الغذاء المتوازن):
A healthy diet contains the correct proportions of all seven essential food components without excessive fat or sugar.""",
                "sections": [
                    {"type": "vocabulary", "title": "Nutrient Classification Lexicon", "content": "carbohydrates, proteins, fats, vitamins, minerals, fibre, balanced diet.", "order": 1},
                    {"type": "science", "title": "Biological Roles of Nutrients", "content": "Energy provision, cellular regeneration, enzyme cofactors, and skeletal fortification.", "order": 2}
                ],
                "examples": [
                    {"title": "Identifying Mineral Functions", "problem": "Which mineral found in dairy products works with Vitamin D to build strong bones and teeth?", "solution": "Calcium (الكالسيوم).", "explanation": "Calcium is the mineral responsible for bone density and dental structure.", "difficulty": "easy", "order": 1}
                ],
                "exercises": [
                    {"type": "multiple_choice", "question": "Which food group is primarily responsible for the growth of new cells and the repair of damaged body tissues?", "choices": ["Proteins", "Carbohydrates", "Fibre", "Sugars"], "correct_answer": "Proteins", "explanation": "Proteins are the essential structural building blocks required for bodily growth and repair.", "difficulty": "easy", "order": 1}
                ],
                "rag_keywords": "Food, nutrition, proteins, carbohydrates, vitamins, minerals, balanced diet, calcium, iron"
            },
            {
                "sort_order": 2,
                "title": "Lesson 4.2: Learning to cook (تعلم الطهي وصيغ التعليمات والأوامر)",
                "objectives": "To use imperative verbs and chronological sequence connectors (first, then, next, after that, finally) in cooking recipes and procedural instructions.",
                "content": """# Unit 4 - Lesson 4.2: Learning to Cook

## 1. Culinary Action Verbs (أفعال الطهي):
- **chop** (يفرّم / يقطع قطعاً صغيرة): e.g., chop the onions finely.
- **slice** (يقطع شرائح): e.g., slice the tomatoes and cucumbers.
- **boil** (يغلي): cook in boiling water at 100 °C.
- **fry** (يقلي): cook in hot oil or fat in a frying pan.
- **bake** (يخبز): cook in an oven with dry heat (bread, cakes).
- **stir** (يحرّك بالملعقة): mix ingredients continuously with a spoon.
- **grate** (يبشر): shred into small pieces using a grater (cheese, carrots).
- **pour** (يسكب): transfer liquids into a container.

## 2. Sequence Markers (أدوات الترتيب الزمني):
When writing recipes or operational instructions, order the steps clearly:
1. *First, wash and peel the potatoes.*
2. *Next, chop them into small cubes.*
3. *Then, heat the oil in a pan and add the onions.*
4. *After that, stir in the spices and tomato paste.*
5. *Finally, simmer over low heat for twenty minutes.*

## 3. Grammar Note:
- Instructions use the **Imperative Mood** (base verb without subject): *Wash, Stir, Do not boil*.""",
                "sections": [
                    {"type": "vocabulary", "title": "Kitchen & Food Preparation Verbs", "content": "chop, slice, peel, boil, fry, bake, stir, pour, simmer.", "order": 1},
                    {"type": "grammar", "title": "Instructional Imperatives and Sequence Linkers", "content": "First, next, then, after that, finally with zero-subject imperative verbs.", "order": 2}
                ],
                "examples": [
                    {"title": "Using Sequence Connectors", "problem": "Arrange the steps: 'Then add salt. First boil the water. Finally serve the soup.'", "solution": "First, boil the water. Then, add salt. Finally, serve the soup.", "explanation": "Chronological order: First -> Then -> Finally.", "difficulty": "easy", "order": 1}
                ],
                "exercises": [
                    {"type": "multiple_choice", "question": "To cut vegetables like onions or parsley into very small pieces with a sharp knife is to _______ them.", "choices": ["chop", "boil", "pour", "bake"], "correct_answer": "chop", "explanation": "'Chop' (يفرّم) means cutting into small pieces.", "difficulty": "easy", "order": 1}
                ],
                "rag_keywords": "Learning to cook, sequence connectors, first, then, after that, finally, imperative verbs, chop, boil"
            },
            {
                "sort_order": 3,
                "title": "Lesson 4.3: Agriculture in Yemen (الزراعة في اليمن والمدرجات الجبلية)",
                "objectives": "To read and understand an informative text on Yemeni agricultural history, mountain terraces, spate irrigation, cash crops, and water management.",
                "content": """# Unit 4 - Lesson 4.3: Agriculture in Yemen

## 1. Historical Agricultural Mastery:
- Yemen has been famous for agriculture for millennia, known historically as *Arabia Felix* (العربية السعيدة / الخضراء) due to its fertile valleys and rainfall.
- **Mountain Terraces (المدرجات الجبلية):**
  - Carved into steep mountainsides over thousands of years.
  - Prevent soil erosion caused by torrential seasonal rains.
  - Trap moisture and allow cultivation on steep terrain (e.g., Haraz, Ibb, Raymah).
- **Spate Irrigation (الري بالسيول):**
  - Capturing and diverting flood waters rushing down seasonal wadis (e.g., Wadi Zabid, Wadi Tuban, Wadi Siham) to irrigate alluvial coastal plains (Tihama).

## 2. Key Yemeni Crops:
- **Cereals:** Sorghum (الذرة الرفيعة), wheat, barley, millet.
- **Cash Crops (المحاصيل النقدية):**
  - **Mocha Coffee (القهوة اليمنية / البن):** Grown on mountain terraces, internationally renowned through the historic port of Mocha (Al-Makha).
  - **Cotton:** Grown in the coastal plains of Abyan and Tihama.
- **Fruits and Vegetables:** Grapes (Al-Rawda, Sana'a), pomegranates (Sa'adah), mangoes, bananas, tomatoes.

## 3. Modern Challenges:
- Ground-water depletion through excessive well drilling.
- Competition from qat farming at the expense of vital food grains.""",
                "sections": [
                    {"type": "reading", "title": "Agrarian Heritage of Yemen", "content": "Analysis of mountain terracing engineering, ancient dams, and traditional spate irrigation networks.", "order": 1},
                    {"type": "vocabulary", "title": "Agricultural and Economic Terminology", "content": "terraces, spate irrigation, soil erosion, cash crop, Mocha coffee, sorghum.", "order": 2}
                ],
                "examples": [
                    {"title": "Understanding the Function of Terraces", "problem": "What is the primary ecological purpose of building stone terraces on Yemeni mountains?", "solution": "To prevent soil erosion from seasonal monsoon rains and trap moisture for farming.", "explanation": "Terraces retain precious topsoil and rainwater on steep slopes.", "difficulty": "medium", "order": 1}
                ],
                "exercises": [
                    {"type": "multiple_choice", "question": "Historically, world-famous Yemeni coffee was exported to Europe and the world through the port of:", "choices": ["Mocha", "Aden", "Hodeidah", "Mukalla"], "correct_answer": "Mocha", "explanation": "Yemeni coffee was exported through the historic port of Mocha (Al-Makha).", "difficulty": "easy", "order": 1}
                ],
                "rag_keywords": "Agriculture in Yemen, mountain terraces, spate irrigation, Mocha coffee, cash crops, soil erosion"
            },
            {
                "sort_order": 4,
                "title": "Lesson 4.4: Language review 7: Passive voice in processes (المبني للمجهول في العمليات والتعليمات)",
                "objectives": "To master the construction of the passive voice across present and modal structures to describe industrial, scientific, and agricultural processes.",
                "content": """# Unit 4 - Lesson 4.4: Language Review 7 - Passive Voice in Processes

## 1. Why Use the Passive in Technical Descriptions?
In technical descriptions and manufacturing flow charts:
- The **process / action** is significant, while the human agent is irrelevant, obvious, or unknown.
- *Active:* Workers pick the coffee cherries by hand.
- *Passive:* The coffee cherries **are picked** by hand.

## 2. Formation of Present Passive:
$$\\text{Subject (Object of active)} + \\mathbf{am / is / are} + \\mathbf{Past Participle (V3)}$$
- *Singular:* Cotton **is grown** in Abyan.
- *Plural:* Coffee beans **are dried** in the sun for two weeks.

## 3. Modal Passive in Procedures:
$$\\text{Modal (must, should, can, will)} + \\mathbf{be} + \\mathbf{Past Participle (V3)}$$
- *Perishable foods **must be kept** in a refrigerator.*
- *The tea leaves **should be harvested** early in the morning.*
- *The seeds **can be stored** for up to two years in dry conditions.*

## 4. Full Process Chain Example (Coffee Production):
1. Ripe red berries **are picked**.
2. The outer pulp **is removed** by machines.
3. The beans **are washed** and fermented in water tanks.
4. The beans **are spread** out on flat roofs to dry in the sun.
5. The dried coffee beans **are roasted** and ground into powder.""",
                "sections": [
                    {"type": "grammar", "title": "Present Simple Passive Mechanics", "content": "am/is/are + V3 with singular and plural subjects in non-personal scientific registers.", "order": 1},
                    {"type": "grammar", "title": "Modal Auxiliary Passive Formations", "content": "must be done, should be checked, can be preserved.", "order": 2}
                ],
                "examples": [
                    {"title": "Converting Active Process into Passive", "problem": "Change to passive: 'Farmers irrigate the crops twice a week.'", "solution": "The crops are irrigated twice a week.", "explanation": "Plural subject 'The crops' + 'are' + regular past participle 'irrigated'.", "difficulty": "easy", "order": 1}
                ],
                "exercises": [
                    {"type": "multiple_choice", "question": "In Yemen, sorghum seeds _______ in fertile soil at the onset of the rainy season.", "choices": ["are planted", "is planted", "plants", "were planting"], "correct_answer": "are planted", "explanation": "Plural subject 'sorghum seeds' in general present passive takes 'are planted'.", "difficulty": "easy", "order": 1}
                ],
                "rag_keywords": "Language review 7, passive voice, processes, is grown, are harvested, modal passive, must be kept"
            },
            {
                "sort_order": 5,
                "title": "Lesson 4.5: Words and more words: Word formation (اشتقاق الكلمات: السوابق واللواحق)",
                "objectives": "To understand morphological processes: forming antonyms using negative prefixes (un-, dis-, im-, in-) and deriving nouns/adjectives via suffixes (-tion, -ment, -able).",
                "content": """# Unit 4 - Lesson 4.5: Words and More Words - Word Formation

## 1. Negative Prefixes (سوابق النفي والعكس):
A prefix is a group of letters added to the **beginning** of a root word to reverse its meaning:
- **un-:** *happy $\\to$ unhappy, usual $\\to$ unusual, certain $\\to$ uncertain, lucky $\\to$ unlucky*
- **dis-:** *agree $\\to$ disagree, appear $\\to$ disappear, like $\\to$ dislike, obey $\\to$ disobey*
- **im-** (usually before words starting with m or p): *patient $\\to$ impatient, possible $\\to$ impossible, polite $\\to$ impolite*
- **in-:** *accurate $\\to$ inaccurate, direct $\\to$ indirect, complete $\\to$ incomplete*
- **il-** (before l): *legal $\\to$ illegal, literate $\\to$ illiterate*
- **ir-** (before r): *regular $\\to$ irregular, responsible $\\to$ irresponsible*

## 2. Derivational Suffixes (لواحق الاشتقاق لتكوين الأسماء والصفات):
A suffix is added to the **end** of a word to alter its grammatical part of speech:

### A. Noun-forming Suffixes:
- **-tion / -ation:** *pollute $\\to$ pollution, educate $\\to$ education, irrigate $\\to$ irrigation*
- **-ment:** *develop $\\to$ development, govern $\\to$ government, arrange $\\to$ arrangement*
- **-ness:** *dark $\\to$ darkness, illness, kindness, weakness*
- **-er / -or (Agent nouns):** *farm $\\to$ farmer, inspect $\\to$ inspector, conduct $\\to$ conductor*

### B. Adjective-forming Suffixes:
- **-able / -ible (capable of being):** *wash $\\to$ washable, accept $\\to$ acceptable, digest $\\to$ digestible*
- **-ful (full of):** *care $\\to$ careful, help $\\to$ helpful, beauty $\\to$ beautiful*
- **-less (without):** *care $\\to$ careless, home $\\to$ homeless, cloud $\\to$ cloudless*

## 3. Ministerial Exam Table:
| Verb | Noun | Adjective |
| :--- | :--- | :--- |
| decide | decision | decisive |
| rely | reliance | reliable |
| pollute | pollution | polluted |""",
                "sections": [
                    {"type": "vocabulary", "title": "Prefix Morphology Matrix", "content": "Rules for un-, dis-, im-, in-, il-, and ir- with phonetic harmony constraints.", "order": 1},
                    {"type": "vocabulary", "title": "Suffix Derivations for Nominalization", "content": "Conversion of verbs and adjectives to abstract and agent nouns (-tion, -ment, -ness, -er).", "order": 2}
                ],
                "examples": [
                    {"title": "Forming Opposites with Prefixes", "problem": "What is the correct negative prefix for the adjective 'polite'?", "solution": "impolite (unpolite is incorrect).", "explanation": "Words starting with 'p' generally take the prefix 'im-'.", "difficulty": "easy", "order": 1}
                ],
                "exercises": [
                    {"type": "multiple_choice", "question": "The noun form derived from the verb 'pollute' is:", "choices": ["pollution", "pollutement", "pollutness", "pollutable"], "correct_answer": "pollution", "explanation": "The suffix '-tion' attaches to 'pollute' to form the noun 'pollution'.", "difficulty": "easy", "order": 1}
                ],
                "rag_keywords": "Word formation, prefixes, suffixes, negative prefixes, un-, dis-, im-, -tion, -ment, -able"
            },
            {
                "sort_order": 6,
                "title": "Lesson 4.6: Investigating the world around us: Charts and diagrams (قراءة الجداول والرسوم البيانية)",
                "objectives": "To interpret statistical data from line graphs, bar charts, and pie charts, using trend vocabulary (increase, drop, peak, fluctuate, steady).",
                "content": """# Unit 4 - Lesson 4.6: Investigating the World Around Us

## 1. Types of Visual Data Representations:
- **Bar chart (مخطط الأعمدة البيانية):** displays categorical data with rectangular bars proportional to the values they represent.
- **Line graph (الرسم البياني الخطي):** shows continuous changes and trends over a period of time.
- **Pie chart (المخطط الدائري):** circular chart divided into slices illustrating numerical proportions (percentages summing to 100%).
- **Table (جدول بياني):** rows and columns displaying raw numeric figures.

## 2. Vocabulary for Describing Trends (مفردات وصف الاتجاهات والبيانات):
### A. Upward Movement (الارتفاع):
- Verbs: *increase, rise, go up, climb, grow, rocket*.
- Peak: *reach a peak of / peak at*.

### B. Downward Movement (الانخفاض):
- Verbs: *decrease, fall, drop, decline, plunge*.
- Lowest point: *reach a low of / bottom out at*.

### C. Stability (الاستقرار):
- *remain constant / stay steady / plateau*.

### D. Adverbs of Degree and Speed:
- *sharply / dramatically* (بشكل حاد وسريع)
- *steadily / gradually* (بشكل تدريجي وثابت)
- *slightly* (بشكل طفيف)

## 3. Sample Sentence Patterns:
- *The production of coffee rose steadily between 2010 and 2020.*
- *There was a sharp decline in groundwater levels last decade.*""",
                "sections": [
                    {"type": "reading", "title": "Data Graphic Typology", "content": "Comparative characteristics of bar charts, line graphs, and proportional pie charts.", "order": 1},
                    {"type": "vocabulary", "title": "Trend Description Verbs and Adverbs", "content": "increase, drop, peak, sharp, gradual, steady.", "order": 2}
                ],
                "examples": [
                    {"title": "Describing a Rapid Rise", "problem": "Write a sentence describing an oil price jump from $40 to $120 in two months.", "solution": "Oil prices rose dramatically in two months.", "explanation": "'Rose dramatically' expresses an intense, rapid increase.", "difficulty": "easy", "order": 1}
                ],
                "exercises": [
                    {"type": "multiple_choice", "question": "When a curve on a line graph reaches its highest point before beginning to fall, it has reached its:", "choices": ["peak", "bottom", "plateau", "baseline"], "correct_answer": "peak", "explanation": "A 'peak' (قمة / ذروة) is the maximum statistical value reached.", "difficulty": "easy", "order": 1}
                ],
                "rag_keywords": "Charts and diagrams, bar chart, line graph, pie chart, increase, decrease, peak, trend"
            },
            {
                "sort_order": 7,
                "title": "Lesson 4.7: Language review 8: Cause, reason and effect (التعبير عن السبب والنتيجة)",
                "objectives": "To master cause and effect connectors: 'because / since / as' (+ clause) vs 'because of / due to / owing to' (+ noun phrase) vs 'therefore / consequently'.",
                "content": """# Unit 4 - Lesson 4.7: Language Review 8 - Cause and Effect

## 1. Connectors of Cause and Reason (أدوات التعبير عن السبب):

### A. Followed by a Full Clause (Subject + Verb):
- **because / since / as:**
  - *He failed the examination **because he did not study**.*
  - *As it was raining heavily, the football match was postponed.*
  - *Since everyone is here, let us begin the meeting.*

### B. Followed by a Noun Phrase or Gerund (V-ing):
- **because of / due to / owing to / as a result of:**
  - *The flight was delayed **because of the dense fog**.*
  - *Due to **heavy rain**, the mountain road was closed.*
  - *Owing to **his carelessness**, the experiment failed.*

## 2. Connectors of Result and Effect (أدوات التعبير عن النتيجة):
- Placed at the beginning of the result sentence, preceded by a full stop or semicolon and followed by a comma:
  - **therefore (لذلك):** *He did not study; **therefore**, he failed.*
  - **consequently / as a result (ونتيجة لذلك):** *Water was scarce. **Consequently**, crops withered.*
  - **so (لذا - وسط الجملة مسبوقة بفاصلة):** *It was cold, **so** I put on a woolen sweater.*

## 3. Ministerial Exam Conversion Rule:
- *Because + clause* $\\longrightarrow$ *Because of + Noun Phrase*:
  - *Because the weather was bad $\\to$ Because of the bad weather.*
  - *Because he was ill $\\to$ Because of his illness.*""",
                "sections": [
                    {"type": "grammar", "title": "Causal Conjunctions: Clause versus Nominal Complements", "content": "Distinction between because/as/since (finite clauses) and because of/due to (noun phrases).", "order": 1},
                    {"type": "grammar", "title": "Consecutive Adverbs of Result", "content": "Syntactic positioning of therefore, consequently, as a result, and so.", "order": 2}
                ],
                "examples": [
                    {"title": "Converting 'because' to 'because of'", "problem": "Rewrite using 'due to': 'The ferry could not sail because the sea was rough.'", "solution": "The ferry could not sail due to the rough sea.", "explanation": "'the sea was rough' (clause) converts to 'the rough sea' (noun phrase) after 'due to'.", "difficulty": "medium", "order": 1}
                ],
                "exercises": [
                    {"type": "multiple_choice", "question": "The national highway was completely blocked _______ a massive rockslide.", "choices": ["because of", "because", "since", "as"], "correct_answer": "because of", "explanation": "'a massive rockslide' is a noun phrase, requiring 'because of' (not 'because').", "difficulty": "easy", "order": 1}
                ],
                "rag_keywords": "Language review 8, cause and effect, because, because of, due to, therefore, consequently"
            },
            {
                "sort_order": 8,
                "title": "Lesson 4.8: Frozen peas: An industrial flowchart (البازلاء المجمدة: مخطط تدفق صناعي)",
                "objectives": "To analyze a multi-stage industrial food preservation flowchart, trace each step from harvesting to cryogenic freezing, and write passive descriptions.",
                "content": """# Unit 4 - Lesson 4.8: Frozen Peas - An Industrial Flowchart

## 1. The Preservation Challenge:
Fresh green peas lose their sweetness and vitamins very rapidly after picking as natural sugars convert to starch. To preserve sweetness and nutrients, peas must be processed and frozen within **two to three hours** of harvesting!

## 2. Step-by-Step Flowchart Process:
1. **Harvesting (الحصاد):** Special mechanized pea viners harvest the pea plants in the fields and shell the peas from their pods immediately.
2. **Transport (النقل):** Peas are loaded into trucks and rushed to the processing factory.
3. **Washing and Cleaning (الغسيل والتنظيف):** Cold water washes away dirt, stones, and stray leaves.
4. **Blanching (السلق بالبخار / التبييض):** Peas are immersed in boiling water or steam for 60 to 90 seconds.
   - *Crucial Purpose:* Blanching **destroys enzymes** that cause food decay, bad flavours, and vitamin loss.
5. **Rapid Cooling (التبريد السريع):** Peas are plunged into ice-cold water to halt the cooking process.
6. **Flash Freezing (التجميد السريع بالفريزر الهوائي):**
   - Peas pass along a vibrating mesh belt through an **Individual Quick Freezing (IQF)** tunnel at **-30 °C**.
   - Blast of freezing air ensures peas freeze individually rather than forming a solid frozen block.
7. **Quality Inspection (فحص الجودة):** Electronic optical sorters discard discoloured or damaged peas.
8. **Packaging and Cold Storage (التعبئة والتخزين):** Sealed into plastic bags, boxed, and stored at **-18 °C** ready for distribution to supermarkets worldwide.""",
                "sections": [
                    {"type": "reading", "title": "Cryogenic Food Technology", "content": "Analytical breakdown of the IQF industrial freezing process within strict 2-3 hour preservation deadlines.", "order": 1},
                    {"type": "science", "title": "Enzymatic Inactivation via Blanching", "content": "Biochemical role of steam blanching in neutralizing degradative plant enzymes.", "order": 2}
                ],
                "examples": [
                    {"title": "Explaining the Blanching Stage", "problem": "Why are freshly shelled peas blanched in boiling water before freezing?", "solution": "To destroy enzymes that would otherwise cause decay, loss of flavor, and nutrient deterioration.", "explanation": "Blanching inactivates cellular enzymes without cooking the vegetable fully.", "difficulty": "medium", "order": 1}
                ],
                "exercises": [
                    {"type": "multiple_choice", "question": "In the frozen pea industry, fresh peas must be processed and frozen within _______ of harvesting to retain their natural sugar.", "choices": ["2 to 3 hours", "2 to 3 days", "24 hours", "a week"], "correct_answer": "2 to 3 hours", "explanation": "The text states that peas must be frozen within 2 to 3 hours of picking.", "difficulty": "easy", "order": 1}
                ],
                "rag_keywords": "Frozen peas, industrial flowchart, blanching, IQF, flash freezing, destroy enzymes, harvesting"
            },
            {
                "sort_order": 9,
                "title": "Lesson 4.9: Arts & Science Reader 4: Calligraphy and the internal combustion engine (القراءات الإثرائية: الخط العربي ومحرك الاحتراق)",
                "objectives": "To appreciate Islamic Arabic calligraphy as a revered artistic tradition, alongside the mechanical operation of the four-stroke internal combustion engine.",
                "content": """# Unit 4 - Lesson 4.9: Arts and Science Reader 4

## 1. Arts Reader: Arabic Calligraphy (فن الخط العربي):
- Calligraphy (from Greek *kallos* 'beauty' + *graphein* 'to write') is regarded as the highest visual art in the Islamic world because of its role in copying the Holy Qur'an.
- **Traditional Instruments:**
  - **Qalam (قلم القصب):** reed pen dried and trimmed with a slanted nib.
  - **Ink (حبر):** carbon soot mixed with gum arabic.
- **Classic Calligraphic Scripts (أشهر الخطوط):**
  - **Kufic (الخط الكوفي):** ancient, geometric, angular script used on monuments and early Qur'anic manuscripts.
  - **Naskh (خط النسخ):** clear, balanced, readable script used for printing books and the Qur'an today.
  - **Thuluth (خط الثلث):** majestic, sweeping, monumental script used on mosque domes and titles.
  - **Ruq'ah (خط الرقعة):** swift, simplified script used for daily handwriting.

## 2. Science Reader: The Internal Combustion Engine (محرك الاحتراق الداخلي):
Most cars operate on a **four-stroke petrol engine (دورة الأشواط الأربعة)**:
1. **Intake Stroke (شوط السحب):** Piston moves down; intake valve opens; air-fuel mixture is sucked into the cylinder.
2. **Compression Stroke (شوط الضغط):** Both valves close; piston moves up; mixture is compressed into small combustion chamber.
3. **Power Stroke (شوط القدرة / الاشتعال):** Spark plug fires; spark ignites fuel; explosive burning forces piston violently down; generates car's driving power.
4. **Exhaust Stroke (شوط العادم):** Exhaust valve opens; piston moves up; expelled burned exhaust gases leave cylinder through tailpipe.""",
                "sections": [
                    {"type": "art", "title": "History of Islamic Calligraphy", "content": "Kufic, Naskh, Thuluth, and Ruq'ah scripts, reed qalam crafting, and architectural ornamentation.", "order": 1},
                    {"type": "science", "title": "Thermodynamics of Four-Stroke Cycle", "content": "Intake, compression, power, and exhaust strokes in four-cylinder automotive engines.", "order": 2}
                ],
                "examples": [
                    {"title": "Identifying the Power Stroke", "problem": "During which of the four strokes does the spark plug ignite the compressed air-fuel mixture?", "solution": "During the Power Stroke (شوط القدرة).", "explanation": "The spark ignites the mixture, creating the explosion that drives the piston down.", "difficulty": "easy", "order": 1}
                ],
                "exercises": [
                    {"type": "multiple_choice", "question": "The elegant, geometric Arabic calligraphic script historically used for early Qur'anic manuscripts and architectural carvings is:", "choices": ["Kufic", "Naskh", "Ruq'ah", "Diwani"], "correct_answer": "Kufic", "explanation": "Kufic (الخط الكوفي) is the oldest angular geometric Arabic script.", "difficulty": "easy", "order": 1}
                ],
                "rag_keywords": "Arts reader, Arabic calligraphy, Kufic, Naskh, Thuluth, Science reader, internal combustion engine, four-stroke cycle, spark plug"
            }
        ]
    },
    {
        "unit_order": 5,
        "title": "Unit 5: Working things out (الاستنتاج وحل المشكلات والألغاز)",
        "description": "Semantic word sets and classifications; modal verbs of deduction in present and past (must be, can't be, might have been, must have been); logical riddles; the mystery of the Mary Celeste; Third Conditional; and forensic deductive reasoning.",
        "lessons": [
            {
                "sort_order": 1,
                "title": "Lesson 5.1: Word sets and semantic classification (مجموعات الكلمات والتصنيف الدلالي)",
                "objectives": "To organize vocabulary into conceptual semantic fields, identify superordinate categories, and perform odd-one-out lexical analyses.",
                "content": """# Unit 5: Working Things Out - Lesson 5.1: Word Sets

## 1. What is a Word Set?
A word set is a group of words sharing a common thematic or categorical feature:
- **Hyponyms (ألفاظ نوعية):** specific members of a group (e.g., *apple, orange, banana, grape*).
- **Superordinate (اللفظ الشامل / التصنيف الرئيسي):** the overarching category name (e.g., *Fruit*).

## 2. Examples of Categorical Sets:
- **Vehicles:** car, lorry, bicycle, bus, motorcycle, train.
- **Precious Metals / Gems:** gold, silver, platinum, diamond, emerald, ruby.
- **Fabrics / Textiles:** cotton, silk, wool, linen, nylon, polyester.
- **Containers:** bottle, jar, box, tin, carton, basket, vase.

## 3. 'Odd-One-Out' Analytical Thinking:
In secondary exams, students identify the word that does NOT belong to the set:
- *Example:* `camel, sheep, goat, eagle` $\\to$ **eagle** (bird, whereas others are four-legged mammals).
- *Example:* `square, triangle, red, circle` $\\to$ **red** (colour, whereas others are geometric shapes).""",
                "sections": [
                    {"type": "vocabulary", "title": "Semantic Network Taxonomies", "content": "Hierarchical classification of English vocabulary through superordinate and hyponymic relations.", "order": 1},
                    {"type": "reading", "title": "Analytical Odd-One-Out Exercises", "content": "Categorization puzzles testing categorical boundaries and shared semantic properties.", "order": 2}
                ],
                "examples": [
                    {"title": "Identifying the Odd Word Out", "problem": "Which word is the odd one out: 'copper, wood, iron, aluminium'?", "solution": "Wood.", "explanation": "Wood is an organic plant material, while copper, iron, and aluminium are metals.", "difficulty": "easy", "order": 1}
                ],
                "exercises": [
                    {"type": "multiple_choice", "question": "Identify the word that does NOT belong to the category of 'Natural Disasters':", "choices": ["traffic jam", "earthquake", "hurricane", "flood"], "correct_answer": "traffic jam", "explanation": "A traffic jam is a human transport issue, not a natural disaster.", "difficulty": "easy", "order": 1}
                ],
                "rag_keywords": "Word sets, semantic fields, superordinate, odd one out, categorization, vehicles, metals"
            },
            {
                "sort_order": 2,
                "title": "Lesson 5.2: Possibilities and deduction in the present (الاحتمال والاستنتاج في الحاضر)",
                "objectives": "To use modal verbs of deduction (must, can't, might, could) to express varying degrees of certainty about present situations.",
                "content": """# Unit 5 - Lesson 5.2: Possibilities and Deduction

## 1. Modals of Deduction in the Present (أفعال الاستنتاج في المضارع):
$$\\mathbf{must / can't / might / could} + \\mathbf{Infinitive (base verb)}$$

### A. 100% Certain Positive: 'must be':
- You are virtually certain that something is true based on clear evidence:
  - *He has been running for two hours in the sun; he **must be** exhausted.*
  - *Her lights are on and her car is outside; she **must be** at home.*

### B. 100% Certain Negative: 'can't be' (NEVER 'mustn't be'!):
- You are virtually certain that something is impossible based on clear facts:
  - *Ali is in London today; that **can't be** him walking down the street in Sana'a!*
  - *This jacket **can't be** leather; it only cost three dollars.*

### C. 50% Uncertain / Possible: 'might / could / may':
- Something is possible, but you are not sure:
  - *Where is Mona? - She **might be** in the library, or she **could be** having lunch.*

## 2. Ministerial Exam Golden Rule:
- Certain positive $\\to$ **must**
- Certain negative $\\to$ **can't** (NEVER choose *mustn't* for deduction!)
- Possibility $\\to$ **might / could**""",
                "sections": [
                    {"type": "grammar", "title": "Spectrum of Epistemic Modality", "content": "Certainty (must / can't) versus possibility (might / could) in present deductions.", "order": 1},
                    {"type": "examples", "title": "Contextual Deduction Scenarios", "content": "Deriving necessary conclusions from observational empirical clues.", "order": 2}
                ],
                "examples": [
                    {"title": "Deduction from Physical Clues", "problem": "Tariq has not eaten since yesterday morning. Choose 'must' or 'can't': 'He _______ be very hungry.'", "solution": "He **must** be very hungry.", "explanation": "Not eating for over 24 hours provides logical certainty that he is hungry.", "difficulty": "easy", "order": 1}
                ],
                "exercises": [
                    {"type": "multiple_choice", "question": "Look at that car driving at 180 km/h! The driver _______ be crazy to drive so fast on this winding road.", "choices": ["must", "can't", "mightn't", "shouldn't"], "correct_answer": "must", "explanation": "'Must' expresses a logical conclusion based on evident reckless behavior.", "difficulty": "easy", "order": 1}
                ],
                "rag_keywords": "Possibilities, modals of deduction, must be, can't be, might be, certainty, logical deduction"
            },
            {
                "sort_order": 3,
                "title": "Lesson 5.3: Puzzles and riddles (الألغاز وحل المشكلات الذهنية)",
                "objectives": "To solve logical riddles and deductive problems in English by combining clues, eliminating impossibilities, and drawing valid conclusions.",
                "content": """# Unit 5 - Lesson 5.3: Puzzles and Riddles

## 1. The Art of Deduction:
Solving puzzles requires reading clues carefully, identifying constraints, and ruling out what is impossible until only the truth remains:
- *«When you have eliminated the impossible, whatever remains, however improbable, must be the truth.»* - Sherlock Holmes.

## 2. Sample Classic Riddle:
- **Riddle:** *«A father and son were in a car accident. The father died instantly. The boy was rushed to hospital. In the operating room, the surgeon looked at the boy and gasped: 'I can't operate on him; he is my son!' How is this possible?»*
- **Solution:** The surgeon is the boy's **mother**! (Or his second father).
- **Deductive Lesson:** Overcoming stereotyping assumptions.

## 3. Grid Logic Puzzles:
- Three friends (Ahmed, Bilal, Fuad) live in different cities (Sana'a, Taiz, Aden) and drive different colored cars (red, blue, white):
  - Clue 1: Ahmed does not live in Sana'a and his car is not white.
  - Clue 2: The person in Taiz drives a blue car.
  - Clue 3: Bilal drives a red car.
  - *Deduction:* Bilal drives the red car, so he cannot be in Taiz (blue). Therefore, Bilal must live in Sana'a!""",
                "sections": [
                    {"type": "reading", "title": "Logic Puzzle Methodology", "content": "Deductive matrices, elimination tables, and hypothesis testing in English problem solving.", "order": 1},
                    {"type": "vocabulary", "title": "Reasoning Connectors", "content": "since, therefore, implies, rule out, deduce, evidence.", "order": 2}
                ],
                "examples": [
                    {"title": "Solving a Logic Clue", "problem": "If John is taller than Peter, and Peter is taller than Sam, who is the shortest?", "solution": "Sam is the shortest.", "explanation": "John > Peter > Sam.", "difficulty": "easy", "order": 1}
                ],
                "exercises": [
                    {"type": "multiple_choice", "question": "What has hands and a face, but cannot hold anything or smile?", "choices": ["A clock", "A mirror", "A painting", "A statue"], "correct_answer": "A clock", "explanation": "A traditional clock has 'hands' (عقارب) and a 'face' (ميناء الساعة).", "difficulty": "easy", "order": 1}
                ],
                "rag_keywords": "Puzzles and riddles, logic deduction, elimination, clues, problem solving"
            },
            {
                "sort_order": 4,
                "title": "Lesson 5.4: Language review 9: Modals of deduction in present and past (الاستنتاج في الماضي والحاضر)",
                "objectives": "To master modals of deduction in the past: 'must have + V3', 'can't have + V3', 'might have + V3', comparing them with present forms.",
                "content": """# Unit 5 - Lesson 5.4: Language Review 9

## 1. Modals of Deduction in the Past (الاستنتاج عن أحداث في الماضي):
$$\\mathbf{must / can't / might / could} + \\mathbf{have} + \\mathbf{Past Participle (V3)}$$

### A. 100% Certain Positive in the Past: 'must have + V3':
- Logical certainty that something happened:
  - *The ground is soaking wet everywhere; it **must have rained** during the night.*
  - *Ali passed his driving test with zero faults; he **must have practiced** very hard.*

### B. 100% Certain Negative in the Past: 'can't have + V3' / 'couldn't have + V3':
- Logical certainty that something was impossible:
  - *The thief **can't have entered** through the window; it was bolted from the inside.*
  - *He **couldn't have stolen** the money because he was in hospital under sedation.*

### C. Possibility in the Past: 'might have + V3' / 'could have + V3':
- An event was possible, but you are not sure:
  - *Where is my passport? - You **might have left** it on the check-in desk at the airport.*

## 2. Summary Table of Deductions:
| Time Frame | Certain Positive | Certain Negative | Possibility |
| :--- | :--- | :--- | :--- |
| **Present** | must + Inf | can't + Inf | might / could + Inf |
| **Past** | must have + V3 | can't have + V3 | might have + V3 |""",
                "sections": [
                    {"type": "grammar", "title": "Aspectual Shifts in Epistemic Modality", "content": "Comparing modal + base infinitive (present) with modal + perfect infinitive have + V3 (past).", "order": 1},
                    {"type": "examples", "title": "Investigative Past Clues", "content": "Reconstructing past historical or criminal occurrences based on remaining physical traces.", "order": 2}
                ],
                "examples": [
                    {"title": "Deduction from Past Evidence", "problem": "Choose: 'The ancient castle walls collapsed completely. There (must have been / can't have been) a violent earthquake.'", "solution": "There **must have been** a violent earthquake.", "explanation": "The total collapse of fortified walls provides compelling historical evidence.", "difficulty": "medium", "order": 1}
                ],
                "exercises": [
                    {"type": "multiple_choice", "question": "Fatima's coat is still hanging in the hall. She _______ left the house yet.", "choices": ["can't have", "must have", "should have", "might have"], "correct_answer": "can't have", "explanation": "Her coat is still in the hall in cold weather, so she logically cannot have departed.", "difficulty": "hard", "order": 1}
                ],
                "rag_keywords": "Language review 9, must have V3, can't have V3, might have V3, past deduction, epistemic modality"
            },
            {
                "sort_order": 5,
                "title": "Lesson 5.5: The mystery of the Mary Celeste (لغز السفينة ماري سيلست)",
                "objectives": "To read an authentic maritime mystery text, examine factual evidence found on the abandoned ship Mary Celeste, and analyze historical theories.",
                "content": """# Unit 5 - Lesson 5.5: The Mystery of the Mary Celeste

## 1. Historical Background:
- **Date:** December 4, 1872.
- **Location:** Atlantic Ocean, between the Azores and Portugal.
- **Discovery:** The British merchant ship *Dei Gratia*, captained by David Morehouse, spotted a two-masted brigantine sailing erratically.
- It was the **Mary Celeste**, an American merchant ship that had sailed from New York to Genoa on November 7, captained by Benjamin Briggs, accompanied by his wife, his two-year-old daughter Sophia, and a crew of seven experienced sailors.

## 2. What the Boarding Crew Discovered:
- The ship was completely **deserted**; not a living soul was aboard.
- The ship was fully seaworthy and in excellent condition, with some water in the hold but not sinking.
- Plenty of food and fresh water supplies remained untouched (enough for six months).
- The cargo of **1,701 barrels of industrial alcohol** was intact, though nine barrels were empty.
- Personal belongings, valuables, and sailors' dry clothes were untouched in their cabins.
- **Missing Items:** The ship's single lifeboat, the chronometer, the sextant, and the navigation papers (except the logbook).
- The last logbook entry was dated November 25, nine days earlier and 370 miles away!

## 3. Why Did They Abandon Ship?
- No sign of violence or piracy.
- What caused an experienced sea captain to abandon a perfectly sound ship with his family?""",
                "sections": [
                    {"type": "reading", "title": "The Ghost Ship of the Atlantic", "content": "Factual documentary narrative detailing the December 1872 discovery of the Mary Celeste by Dei Gratia.", "order": 1},
                    {"type": "vocabulary", "title": "Maritime & Nautical Terminology", "content": "brigantine, seaworthy, hold, cargo, alcohol barrels, abandoned, sextant, logbook.", "order": 2}
                ],
                "examples": [
                    {"title": "Evaluating Maritime Clues", "problem": "State two pieces of evidence showing that pirates did NOT attack the Mary Celeste.", "solution": "1. Valuable personal belongings were untouched. 2. There were no signs of fighting or bloodshed aboard.", "explanation": "Pirates would have looted the valuables and cargo.", "difficulty": "medium", "order": 1}
                ],
                "exercises": [
                    {"type": "multiple_choice", "question": "What was the cargo being transported by the Mary Celeste from New York to Genoa?", "choices": ["1,701 barrels of industrial alcohol", "cases of gold coins", "wheat and cotton", "tea and spices"], "correct_answer": "1,701 barrels of industrial alcohol", "explanation": "The ship carried 1,701 barrels of commercial denatured alcohol.", "difficulty": "easy", "order": 1}
                ],
                "rag_keywords": "Mary Celeste, ghost ship, 1872, Dei Gratia, industrial alcohol, deserted ship, Atlantic Ocean"
            },
            {
                "sort_order": 6,
                "title": "Lesson 5.6: What could have happened? (ماذا يمكن أن يكون قد حدث؟)",
                "objectives": "To formulate hypotheses about the Mary Celeste mystery using past modals of deduction (must have, could have, can't have).",
                "content": """# Unit 5 - Lesson 5.6: What Could Have Happened?

## 1. Scientific and Historical Hypotheses:

### Theory A: Alcohol Fumes Explosion:
- **Hypothesis:** Some alcohol barrels leaked. Volatile alcoholic fumes built up in the warm hold. A spark caused a loud rumble or minor explosion that blew the hatch covers off without causing a fire.
- **Deduction:** *Captain Briggs **must have feared** a catastrophic fire. He **must have ordered** everyone into the lifeboat temporarily, tethering it to the ship with a rope.*
- *A sudden squall or sea swell **could have snapped** the towline, and the Mary Celeste sailed away while the lifeboat was lost in the open ocean.*

### Theory B: Seaquake / Sudden Water Leakage:
- **Hypothesis:** An undersea earthquake caused violent shaking and water to rush into the pumps.
- **Deduction:** *The captain **might have believed** the ship was sinking rapidly.*

### Disproven Theories:
- *Pirates **can't have attacked** them because no cargo was taken.*
- *Mutiny **couldn't have taken place** because Captain Briggs was respected and known as a fair, religious man.*""",
                "sections": [
                    {"type": "analysis", "title": "Evaluating Competing Hypotheses", "content": "Weighing evidence for the alcohol vapor explosion theory versus mutiny and piracy.", "order": 1},
                    {"type": "grammar", "title": "Expressing Degrees of Historical Plausibility", "content": "Synthesizing must have, could have, and couldn't have in explanatory essays.", "order": 2}
                ],
                "examples": [
                    {"title": "Formulating a Past Deduction", "problem": "Write a sentence with 'must have' explaining why the captain left the ship in a hurry.", "solution": "The captain must have believed that the alcohol cargo was about to explode.", "explanation": "Explains the urgent abandonment of a seaworthy vessel.", "difficulty": "medium", "order": 1}
                ],
                "exercises": [
                    {"type": "multiple_choice", "question": "The most widely accepted scientific theory suggests the crew of the Mary Celeste abandoned ship because they _______ an alcohol vapor explosion.", "choices": ["must have feared", "can't have feared", "would never fear", "should fear"], "correct_answer": "must have feared", "explanation": "Leaking alcohol fumes provide the most plausible physical explanation for their sudden panic.", "difficulty": "easy", "order": 1}
                ],
                "rag_keywords": "What could have happened, Mary Celeste theories, alcohol explosion, must have feared, snapped towline"
            },
            {
                "sort_order": 7,
                "title": "Lesson 5.7: Language review 10: Third conditional (النوع الشرطي الثالث والندم على الماضي)",
                "objectives": "To master the Third Conditional structure (`If + Past Perfect, ... would have + V3`) to discuss past counterfactuals, regrets, and hypothetical outcomes.",
                "content": """# Unit 5 - Lesson 5.7: Language Review 10 - Third Conditional

## 1. Function of the Third Conditional:
- Used to imagine a **different past**: an event that **did NOT happen**, and its imagined outcome.
- Frequently expresses **regret, relief, or historical counterfactual speculation**.

## 2. Structure:
$$\\text{If} + \\mathbf{Past Perfect (had + V3)}, \\dots \\mathbf{would / could / might + have + Past Participle (V3)}$$

### Examples:
- *If Captain Briggs **had not panicked**, he **would have stayed** safely on the Mary Celeste.*
  - (Reality: He panicked, and he abandoned the ship).
- *If they **had checked** the weather forecast, they **would not have set** sail in the storm.*
  - (Reality: They didn't check it, and they set sail).
- *If the towline **had not broken**, the lifeboat **might have returned** to the ship.*

## 3. Comparison of All Three Conditionals:
| Type | If-Clause | Main Clause | Time & Reality |
| :--- | :--- | :--- | :--- |
| **First** | Present Simple | will + Inf | Future / Real possibility |
| **Second** | Past Simple | would + Inf | Present or Future / Unreal hypothesis |
| **Third** | Past Perfect (had + V3) | would have + V3 | Past / Completely impossible to alter |""",
                "sections": [
                    {"type": "grammar", "title": "Third Conditional Mechanics", "content": "If + had + V3 paired with would/could/might have + V3 in counterfactual contexts.", "order": 1},
                    {"type": "examples", "title": "Expressing Past Regret & Counterfactuals", "content": "Reflecting on missed opportunities and historical turning points.", "order": 2}
                ],
                "examples": [
                    {"title": "Forming the Third Conditional", "problem": "Complete: 'If Salim (study) harder last month, he (pass) his exams.'", "solution": "If Salim **had studied** harder last month, he **would have passed** his exams.", "explanation": "Past time clue 'last month' requires Third Conditional had studied $\\to$ would have passed.", "difficulty": "medium", "order": 1}
                ],
                "exercises": [
                    {"type": "multiple_choice", "question": "If the rescue team _______ thirty minutes earlier, they would have saved all the passengers.", "choices": ["had arrived", "arrived", "have arrived", "would arrive"], "correct_answer": "had arrived", "explanation": "The main clause has 'would have saved' (Third Conditional), requiring 'had arrived' in the if-clause.", "difficulty": "hard", "order": 1}
                ],
                "rag_keywords": "Language review 10, Third conditional, had + V3, would have + V3, unreal past, regrets"
            },
            {
                "sort_order": 8,
                "title": "Lesson 5.8: Tracks in the sand: Forensic reasoning (آثار الأقدام في الرمال والاستدلال الجنائي)",
                "objectives": "To examine physical track prints (footprints, tyre treads, animal marks) and construct logical deductions about what took place.",
                "content": """# Unit 5 - Lesson 5.8: Tracks in the Sand

## 1. Principles of Forensic Tracking:
By observing tracks left in soft sand, mud, or snow, forensic detectives deduce:
- **Who made the tracks:** Human shoes, bare feet, bicycle tyres, horse hooves, animal paws.
- **Direction of travel:** Heel strikes first, toe points in direction of motion.
- **Speed of movement:**
  - *Walking:* Footprints are evenly spaced and shallow.
  - *Running:* Footprints are further apart, deeper at the toes, with kicked-up sand behind them.
- **Weight and Burden:** Deep impressions indicate a heavy person or someone carrying a heavy load.

## 2. Forensic Story Analysis:
- Clue: A set of walking footprints beside bicycle tracks.
  - *Deduction: Someone was pushing a bicycle along the sandy path.*
- Clue: Suddenly, the footsteps became deep toe prints far apart, and the bicycle fell on its side.
  - *Deduction: The person **must have seen** something frightening and started running in panic.*""",
                "sections": [
                    {"type": "reading", "title": "Forensic Track Print Interpretation", "content": "Analytical breakdown of stride length, print depth, and tyre tread marks.", "order": 1},
                    {"type": "grammar", "title": "Deductive Reconstruction in Narrative", "content": "Using past modals to explain physical trace anomalies.", "order": 2}
                ],
                "examples": [
                    {"title": "Deducing Movement from Footprints", "problem": "What does a long stride with deep toe indentations indicate about a person's gait?", "solution": "It indicates that the person was running fast.", "explanation": "Running shifts weight forward onto the toes and widens the stride length.", "difficulty": "easy", "order": 1}
                ],
                "exercises": [
                    {"type": "multiple_choice", "question": "Deep footprint impressions in sand with wide gaps between steps prove that the person was:", "choices": ["running fast", "crawling slowly", "standing still", "sleeping"], "correct_answer": "running fast", "explanation": "Wide gaps (long stride) and deep toe prints are characteristic of sprinting.", "difficulty": "easy", "order": 1}
                ],
                "rag_keywords": "Tracks in the sand, forensic reasoning, footprints, bicycle tracks, stride length, deduction"
            },
            {
                "sort_order": 9,
                "title": "Lesson 5.9: Arts & Science Reader 5: Literature, the Moon and radioactivity (القراءات الإثرائية: الأدب والقمر والنشاط الإشعاعي)",
                "objectives": "To analyze poetic imagery in English verse, alongside astronomical features of the Moon and the physics of radioactivity and nuclear decay.",
                "content": """# Unit 5 - Lesson 5.9: Arts and Science Reader 5

## 1. Arts Reader: Poetic Analysis and Symbolism:
- **Poetry** uses rhythm, meter, rhyme, and imagery (metaphors, similes, personification) to evoke emotional resonance.
- *Rhyme scheme:* Patterns like AABB or ABAB.
- *Personification:* Giving human qualities to non-human objects (e.g., *«The wind whispered through the trees»*).

## 2. Science Reader: The Moon and Radioactivity:
### A. The Moon (القمر):
- Earth's only natural satellite, orbiting at an average distance of 384,400 km.
- **Gravity:** Surface gravity is only **one-sixth (1/6)** of Earth's gravity.
- **No Atmosphere:** Because of weak gravity, the Moon cannot hold an atmosphere. Consequently:
  - No weather, no wind, no liquid water, and no sound (silence in vacuum).
  - Extreme temperature swings: +120 °C during lunar day to -130 °C during lunar night.
  - Footprints left by Apollo astronauts will remain intact for millions of years.
- **Tides:** The gravitational pull of the Moon causes oceanic tides on Earth.

### B. Radioactivity (النشاط الإشعاعي):
- Discovered by Henri Becquerel (1896) and investigated by Marie and Pierre Curie.
- Spontaneous disintegration of unstable atomic nuclei, emitting three types of radiation:
  1. **Alpha ($\\alpha$) particles:** Helium nuclei; stopped by a sheet of paper.
  2. **Beta ($\\beta$) particles:** High-speed electrons; stopped by aluminium foil.
  3. **Gamma ($\\gamma$) rays:** High-energy electromagnetic waves; require thick lead or concrete to block.""",
                "sections": [
                    {"type": "literature", "title": "Poetic Stanzaic Structures", "content": "Rhyme schemes, metaphorical imagery, and personification in modern English verse.", "order": 1},
                    {"type": "science", "title": "Lunar Physics and Nuclear Radiation", "content": "Atmospheric absence, gravitational coefficient 1/6, and alpha, beta, gamma decay.", "order": 2}
                ],
                "examples": [
                    {"title": "Calculating Weight on the Moon", "problem": "If an astronaut weighs 600 N on Earth, what is his weight on the Moon?", "solution": "Weight on Moon = 600 / 6 = 100 N.", "explanation": "Lunar gravity is one-sixth of terrestrial gravity.", "difficulty": "easy", "order": 1}
                ],
                "exercises": [
                    {"type": "multiple_choice", "question": "Why will footprints left by astronauts on the surface of the Moon remain preserved for millions of years?", "choices": [
                        "Because the Moon has no atmosphere, wind, or rain to erode them",
                        "Because lunar rocks are made of diamond",
                        "Because the surface is permanently frozen",
                        "Because astronauts covered them with cement"
                    ], "correct_answer": "Because the Moon has no atmosphere, wind, or rain to erode them", "explanation": "Without atmosphere or water cycle, zero physical erosion occurs on the Moon.", "difficulty": "easy", "order": 1}
                ],
                "rag_keywords": "Arts reader, poetry, personification, Science reader, the Moon, 1/6 gravity, radioactivity, alpha beta gamma"
            }
        ]
    },
    {
        "unit_order": 6,
        "title": "Unit 6: Looking back (مراجعة واستذكار - الطوارئ والسياحة واليمن)",
        "description": "Emergency services and rescue missions; narrative past tenses; first aid and hospital operations; civil service careers; public health development; historical exploration of Yemen; and eco-tourism.",
        "lessons": [
            {
                "sort_order": 1,
                "title": "Lesson 6.1: Emergencies in the news (أخبار الطوارئ وخدمات الإنقاذ)",
                "objectives": "To learn the protocols of emergency services (police, ambulance, fire service, coastguard) and communicate critical information during crises.",
                "content": """# Unit 6: Looking Back - Lesson 6.1: Emergencies in the News

## 1. Emergency Services (خدمات الطوارئ):
- **Police (الشرطة):** Maintain public order, protect citizens, investigate crimes.
- **Fire and Rescue Service (الدفاع المدني والإطفاء):** Extinguish blazes, rescue victims trapped in vehicle crashes or collapsed buildings.
- **Ambulance / Paramedics (الإسعاف):** Provide emergency medical care and transport critically injured persons to hospitals.
- **Coastguard (خفر السواحل):** Monitor coastal waters and rescue distressed vessels and swimmers at sea.

## 2. Emergency Call Protocol:
When dialling emergency helplines:
1. State which service you require (Police, Fire, or Ambulance).
2. Give your **exact location** (street name, landmarks, building number).
3. Describe clearly **what happened** and how many casualties require treatment.
4. Stay calm and stay on the line until the operator confirms dispatch.""",
                "sections": [
                    {"type": "vocabulary", "title": "Emergency Dispatch Terminology", "content": "paramedic, ambulance, fire engine, coastguard, critical condition, hotline.", "order": 1},
                    {"type": "dialogue", "title": "Simulated Emergency Telephone Dispatch", "content": "Standardized operator-caller communication scripts during urgent accident reports.", "order": 2}
                ],
                "examples": [
                    {"title": "Essential Emergency Call Information", "problem": "What are the three most vital pieces of information an emergency caller must provide?", "solution": "1. Exact location of the incident. 2. Nature of the emergency. 3. Number of injured victims.", "explanation": "Ensures appropriate emergency vehicles and medical resources are dispatched.", "difficulty": "easy", "order": 1}
                ],
                "exercises": [
                    {"type": "multiple_choice", "question": "Healthcare professionals who administer life-saving medical treatment in ambulances before arriving at the hospital are called:", "choices": ["paramedics", "receptionists", "pharmacists", "opticians"], "correct_answer": "paramedics", "explanation": "Paramedics (المسعفون) provide emergency pre-hospital medical care.", "difficulty": "easy", "order": 1}
                ],
                "rag_keywords": "Emergencies in the news, emergency services, paramedic, ambulance, police, fire brigade"
            },
            {
                "sort_order": 2,
                "title": "Lesson 6.2: A lucky escape (النجاة بأعجوبة وسرد الأحداث)",
                "objectives": "To integrate narrative past tenses (Past Simple, Past Continuous, Past Perfect) in constructing dramatic personal survival stories.",
                "content": """# Unit 6 - Lesson 6.2: A Lucky Escape

## 1. Narrative Tenses in Storytelling:
When narrating an exciting survival adventure:
1. **Past Continuous (was/were + -ing):** Sets the atmospheric background scene:
   - *The sun **was setting** behind the mountains, and a bitter wind **was blowing**.*
2. **Past Simple (V2):** Advances the chronological chain of events:
   - *Suddenly, my foot **slipped**, and I **fell** into the rocky crevasse.*
3. **Past Perfect (had + V3):** Explains crucial events that had occurred beforehand:
   - *Fortunately, I **had packed** a flashlight and emergency whistle in my backpack.*

## 2. Expressions for Heightening Suspense:
- *Suddenly / All of a sudden...*
- *Without warning...*
- *To my horror / To my relief...*
- *Just in the nick of time...* (في اللحظة الأخيرة تماماً).""",
                "sections": [
                    {"type": "grammar", "title": "Tripartite Narrative Tense Integration", "content": "Synthesizing scene setting (past continuous), plot points (past simple), and backstory (past perfect).", "order": 1},
                    {"type": "writing", "title": "Suspense and Pacing Devices", "content": "Dramatic adverbs and transition phrases in dramatic prose.", "order": 2}
                ],
                "examples": [
                    {"title": "Sequencing Narrative Tenses", "problem": "Fill in the correct past forms: 'While I (walk) along the cliff, I realized that I (lose) my compass.'", "solution": "While I **was walking** along the cliff, I realized that I **had lost** my compass.", "explanation": "Background: was walking; main action: realized; prior event: had lost.", "difficulty": "medium", "order": 1}
                ],
                "exercises": [
                    {"type": "multiple_choice", "question": "The climber was saved 'in the nick of time', which means he was rescued:", "choices": ["at the very last possible moment", "too late", "hours ahead of time", "with no effort"], "correct_answer": "at the very last possible moment", "explanation": "'In the nick of time' is an idiom meaning just before it is too late.", "difficulty": "easy", "order": 1}
                ],
                "rag_keywords": "A lucky escape, narrative tenses, past continuous, past perfect, suspense, in the nick of time"
            },
            {
                "sort_order": 3,
                "title": "Lesson 6.3: Accident at Jebel Kebir (حادث في جبل كبير وعملية الإنقاذ)",
                "objectives": "To read a dramatic mountain rescue text, identify mountaineering safety hazards, and follow the sequence of a mountain rescue operation.",
                "content": """# Unit 6 - Lesson 6.3: Accident at Jebel Kebir

## 1. The Incident:
- Two teenage hikers, Hisham and Fuad, set out to climb the steep summit of Jebel Kebir.
- Despite sunny weather at the base, thick mountain fog rolled in rapidly during their descent.
- Fuad lost his footing on loose gravel, slipped over a ledge, and fractured his leg on a rocky outcrop below.
- Trapped on a narrow cliff face as night fell and temperatures plummeted, Hisham used his mobile phone to call mountain rescue.

## 2. Mountain Rescue Operation:
- Volunteer mountain rescue team members mobilized with stretchers, climbing ropes, and emergency medical kits.
- A search and rescue helicopter located the hikers using thermal imaging cameras.
- A paramedic was winched down from the helicopter, immobilized Fuad's fractured leg with a splint, and winched both hikers safely up into the aircraft.""",
                "sections": [
                    {"type": "reading", "title": "Alpine Search and Rescue Case Study", "content": "Detailed chronicle of the Jebel Kebir rescue mission under adverse meteorological conditions.", "order": 1},
                    {"type": "vocabulary", "title": "Mountaineering and Trauma Lexicon", "content": "fracture, winch, stretcher, splint, thermal imaging, descent, summit.", "order": 2}
                ],
                "examples": [
                    {"title": "Explaining the Helicopter Winch", "problem": "Why did the helicopter winch the paramedic down instead of landing on Jebel Kebir?", "solution": "Because the terrain was too steep, rocky, and narrow for a helicopter to land safely.", "explanation": "Winching is the standard helicopter protocol on sheer cliffs.", "difficulty": "medium", "order": 1}
                ],
                "exercises": [
                    {"type": "multiple_choice", "question": "To prevent further bone damage, the paramedic immobilized Fuad's fractured leg with a:", "choices": ["splint", "whistle", "rope", "compass"], "correct_answer": "splint", "explanation": "A splint (جبيرة) is used to immobilize broken bones.", "difficulty": "easy", "order": 1}
                ],
                "rag_keywords": "Accident at Jebel Kebir, mountain rescue, helicopter winch, splint, fracture, search and rescue"
            },
            {
                "sort_order": 4,
                "title": "Lesson 6.4: Saving Anwar: First aid in action (إنقاذ أنور: الإسعافات الأولية)",
                "objectives": "To learn life-saving first aid procedures (recovery position, treating burns, stopping severe bleeding, and CPR basics).",
                "content": """# Unit 6 - Lesson 6.4: Saving Anwar - First Aid in Action

## 1. Vital First Aid Protocols (بروتوكولات الإسعافات الأولية الأساسية):
- **DR ABC Rule (قاعدة فحص المصاب):**
  - **D - Danger:** Ensure the scene is safe for you and the victim.
  - **R - Response:** Check if the casualty is conscious (gently shake shoulders and speak loudly).
  - **A - Airway:** Open the airway by tilting the head back and lifting the chin.
  - **B - Breathing:** Look, listen, and feel for normal breathing for 10 seconds.
  - **C - Circulation:** Check for severe bleeding and pulse.

## 2. The Recovery Position (وضعية الإفاقة):
- If the casualty is **unconscious but breathing normally**:
  - Place them on their side with the top leg bent at a right angle to keep them stable.
  - Tilt the head back to keep the airway open and prevent choking on vomit or the tongue.

## 3. Treating Severe Bleeding:
- Apply firm, direct pressure over the wound using a clean pad or sterile bandage.
- Elevate the injured limb above heart level to reduce blood flow.""",
                "sections": [
                    {"type": "vocabulary", "title": "Medical First Aid Terminology", "content": "recovery position, sterile dressing, unconscious, elevate, tilt head, airway.", "order": 1},
                    {"type": "practical", "title": "Step-by-Step Recovery Position Procedure", "content": "Instructional protocol for securing an unconscious breathing patient safely.", "order": 2}
                ],
                "examples": [
                    {"title": "Action for Unconscious Breathing Patient", "problem": "What should you do immediately if an injured person is unconscious but breathing normally?", "solution": "Place them in the recovery position on their side and keep their airway open.", "explanation": "Prevents airway obstruction and asphyxiation.", "difficulty": "easy", "order": 1}
                ],
                "exercises": [
                    {"type": "multiple_choice", "question": "When treating severe bleeding from an arm wound, you should apply direct pressure and _______ the arm above the level of the heart.", "choices": ["elevate", "lower", "shake", "cool"], "correct_answer": "elevate", "explanation": "Elevating (رفع) the bleeding limb reduces blood pressure at the wound site.", "difficulty": "easy", "order": 1}
                ],
                "rag_keywords": "Saving Anwar, first aid, recovery position, DR ABC, unconscious, bleeding, elevate"
            },
            {
                "sort_order": 5,
                "title": "Lesson 6.5: How a hospital works (كيف يعمل المستشفى وأقسامه)",
                "objectives": "To understand hospital organizational architecture, medical departments, and specialized staff roles (consultants, nurses, radiographers, pharmacists).",
                "content": """# Unit 6 - Lesson 6.5: How a Hospital Works

## 1. Key Hospital Departments (أقسام المستشفى الرئيسية):
- **A&E (Accident and Emergency / قسم الطوارئ):** Treats acute illnesses and severe trauma 24 hours a day. Uses **triage** to prioritize the most critical patients first.
- **Outpatient Clinic (العيادات الخارجية):** Patients visit for specialized consultations, tests, and minor treatments without staying overnight.
- **Inpatient Wards (أقسام الترقيد الداخلي):** Patients admitted for overnight care, medical observation, or post-surgery recovery.
- **Operating Theatres (غرف العمليات الجراحية):** Sterile facilities where surgeons perform surgical operations.
- **ICU (Intensive Care Unit / العناية المركزة):** Constant, high-tech monitoring for critically ill patients whose vital organs need support.
- **Radiology / X-ray Department (قسم الأشعة):** Performs X-rays, CT scans, and MRIs to diagnose internal injuries.
- **Pharmacy (الصيدلية):** Dispenses prescribed medicines and advises patients on dosage.

## 2. Hospital Personnel:
- **Consultant:** Senior medical specialist.
- **Surgeon:** Specialist performing operations.
- **Radiographer:** Technician operating X-ray and scan machinery.""",
                "sections": [
                    {"type": "vocabulary", "title": "Hospital Nomenclature Matrix", "content": "inpatient, outpatient, A&E, ICU, triage, radiology, pharmacy, consultant.", "order": 1},
                    {"type": "reading", "title": "Hospital Patient Flow Logistics", "content": "Tracer analysis of emergency admission, diagnostic radiography, surgical intervention, and post-operative ward care.", "order": 2}
                ],
                "examples": [
                    {"title": "Differentiating Inpatient and Outpatient", "problem": "What is the difference between an 'inpatient' and an 'outpatient'?", "solution": "An inpatient stays overnight in a hospital bed, whereas an outpatient visits for treatment and returns home the same day.", "explanation": "Overnight admission distinguishes inpatients.", "difficulty": "easy", "order": 1}
                ],
                "exercises": [
                    {"type": "multiple_choice", "question": "The hospital department responsible for continuous, intensive monitoring of critically ill patients is the:", "choices": ["ICU", "Outpatient clinic", "Catering", "Waiting room"], "correct_answer": "ICU", "explanation": "ICU stands for Intensive Care Unit (وحدة العناية المركزة).", "difficulty": "easy", "order": 1}
                ],
                "rag_keywords": "How a hospital works, A&E, ICU, inpatient, outpatient, triage, radiology, consultant"
            },
            {
                "sort_order": 6,
                "title": "Lesson 6.6: Working in public service (العمل في الخدمة العامة والمجتمعية)",
                "objectives": "To explore public sector professions, civic duties, and motivations for pursuing public interest careers over private sector profit.",
                "content": """# Unit 6 - Lesson 6.6: Working in Public Service

## 1. What is Public Service?
- **Public service (الخدمة العامة):** Services provided by government agencies or municipal bodies for the benefit of all citizens:
  - Healthcare, education, waste sanitation, public transport, social welfare, law enforcement.
- **Key Public Servants:**
  - Teachers, police officers, doctors, nurses, civil defense personnel, postal workers, municipal cleaners.

## 2. Motivations and Challenges:
- **Core Motivations:**
  - A sense of civic duty and community contribution.
  - Making a real difference in people's daily lives.
  - Job stability and pension security.
- **Challenges:**
  - Often lower salaries than the private corporate sector.
  - High stress, long hours, and demanding workloads.

## 3. Collocations:
- *serve the community* (يخدم المجتمع)
- *public welfare* (المصلحة العامة)
- *civil servant* (موظف حكومي / مدني)""",
                "sections": [
                    {"type": "reading", "title": "Civic Responsibility and Public Sector Careers", "content": "Comparative analysis of private corporate profits versus public welfare ethos.", "order": 1},
                    {"type": "vocabulary", "title": "Public Administration Vocabulary", "content": "civil servant, public sector, municipal, welfare, civic duty, sanitation.", "order": 2}
                ],
                "examples": [
                    {"title": "Identifying Public Sector Occupations", "problem": "Give two examples of vital public service jobs.", "solution": "1. Municipal sanitation workers. 2. Public hospital nurses.", "explanation": "Both directly maintain public health and safety for all citizens.", "difficulty": "easy", "order": 1}
                ],
                "exercises": [
                    {"type": "multiple_choice", "question": "A person employed in the government administration to serve the public is called a:", "choices": ["civil servant", "freelancer", "shareholder", "commercial trader"], "correct_answer": "civil servant", "explanation": "A civil servant (موظف مدني) works in the public sector.", "difficulty": "easy", "order": 1}
                ],
                "rag_keywords": "Working in public service, civil servant, public sector, civic duty, welfare, community"
            },
            {
                "sort_order": 7,
                "title": "Lesson 6.7: Huge changes in Libyan health care (تطور الرعاية الصحية في ليبيا)",
                "objectives": "To read a comparative historical development text, analyze health statistical improvements, and practice expressing historical contrasts.",
                "content": """# Unit 6 - Lesson 6.7: Huge Changes in Libyan Health Care

## 1. Historical Contrast:
- **In the early 1950s:**
  - Libya was one of the poorest nations on earth with very primitive health facilities.
  - Infant mortality was extremely high, and life expectancy was under 45 years.
  - Infectious diseases such as tuberculosis, trachoma, and malaria were widespread due to malnutrition and lack of clean water.
- **Following the discovery of oil (1960s onward):**
  - Massive state investment was poured into healthcare infrastructure.
  - Modern general hospitals, polyclinics, and rural medical centres were constructed across the country.
  - Free medical care and compulsory vaccination programs were introduced for all citizens.
  - Life expectancy rose dramatically to over 72 years, and infant mortality plunged by over 80%.

## 2. Language of Historical Transformation:
- *Before the discovery of oil, there were very few qualified doctors, **whereas** today there are tens of thousands.*
- *Health care has improved **dramatically** over the past five decades.*""",
                "sections": [
                    {"type": "reading", "title": "Health Infrastructure Evolution", "content": "Longitudinal analysis of Libyan healthcare indices from 1950 to modern times.", "order": 1},
                    {"type": "vocabulary", "title": "Demographic & Health Metrics", "content": "life expectancy, infant mortality, compulsory vaccination, eradicate, infectious disease.", "order": 2}
                ],
                "examples": [
                    {"title": "Analyzing Life Expectancy Trends", "problem": "What happened to life expectancy in Libya after major healthcare investments?", "solution": "It increased dramatically from under 45 years to over 72 years.", "explanation": "Attributable to clean water, vaccinations, and modern hospitals.", "difficulty": "medium", "order": 1}
                ],
                "exercises": [
                    {"type": "multiple_choice", "question": "The average number of years a person is expected to live based on statistical health data is termed:", "choices": ["life expectancy", "infant mortality", "population census", "birth rate"], "correct_answer": "life expectancy", "explanation": "Life expectancy (متوسط العمر المتوقع) measures average human lifespan.", "difficulty": "easy", "order": 1}
                ],
                "rag_keywords": "Libyan health care, life expectancy, infant mortality, vaccination, historical contrast"
            },
            {
                "sort_order": 8,
                "title": "Lesson 6.8: Discovering Yemen (استكشاف اليمن وحضاراته العريقة)",
                "objectives": "To explore the glorious archaeological history of ancient Yemen (Saba, Hadramawt, Qataban), the Great Dam of Marib, and Old Sana'a architecture.",
                "content": """# Unit 6 - Lesson 6.8: Discovering Yemen

## 1. Ancient Yemeni Civilizations:
- Yemen is an ancient cradle of human civilization, renowned for wealthy kingdoms along the historic **Incense Route (طريق اللبان والبخور)**:
  - **The Kingdom of Saba (سبأ):** Celebrated for Queen Bilqis and the magnificent **Great Dam of Marib (سد مأرب العظيم)** built in the 8th century BCE to irrigate 25,000 acres of fertile farmland.
  - **Hadramawt and Qataban:** Masters of the frankincense trade connecting Arabia with Egypt, Greece, and Rome.

## 2. World Heritage Architecture:
- **Old City of Sana'a (صنعاء القديمة):**
  - Inhabited for more than 2,500 years.
  - Multi-storey tower houses built from burnt brick and stone, decorated with geometric white gypsum friezes and stained alabaster windows (**qamariyah - القمريات**).
- **Shibam Hadramawt (شبام حضرموت):**
  - The «Manhattan of the Desert» - ancient mud-brick skyscrapers rising up to eight stories, dating back over 500 years.
- **Socotra Island (جزيرة سقطرى):**
  - UNESCO World Natural Heritage site famous for the iconic **Dragon's Blood Tree (شجرة دم الأخوين)** and unique flora and fauna found nowhere else on earth.""",
                "sections": [
                    {"type": "history", "title": "Chronicles of Ancient South Arabia", "content": "The Sabaean Kingdom, Marib Dam engineering, and the incense trade monopoly.", "order": 1},
                    {"type": "architecture", "title": "Yemeni Architectural Masterpieces", "content": "Multi-storey tower houses of Old Sana'a, Shibam mud skyscrapers, and Socotra biodiversity.", "order": 2}
                ],
                "examples": [
                    {"title": "The Purpose of the Great Marib Dam", "problem": "What was the historical function of the Great Dam of Marib in the Kingdom of Saba?", "solution": "To capture and store torrential seasonal monsoon rains to irrigate vast agricultural lands in the desert.", "explanation": "It transformed Marib into an oasis supporting a prosperous civilization.", "difficulty": "medium", "order": 1}
                ],
                "exercises": [
                    {"type": "multiple_choice", "question": "The ancient walled city in Yemen famous worldwide as the 'Manhattan of the Desert' due to its mud-brick high-rise towers is:", "choices": ["Shibam", "Taiz", "Zabid", "Aden"], "correct_answer": "Shibam", "explanation": "Shibam in Hadramawt is world-renowned as the Manhattan of the Desert.", "difficulty": "easy", "order": 1}
                ],
                "rag_keywords": "Discovering Yemen, Saba, Marib Dam, Old Sana'a, Shibam Hadramawt, Socotra, Dragon's Blood Tree"
            },
            {
                "sort_order": 9,
                "title": "Lesson 6.9: Tourism and the future (السياحة البيئية ومستقبل اليمن)",
                "objectives": "To discuss sustainable eco-tourism, cultural preservation, environmental protection, and economic diversification in Yemen's future.",
                "content": """# Unit 6 - Lesson 6.9: Tourism and the Future

## 1. What is Eco-Tourism (السياحة البيئية المستدامة)?:
- Responsible travel to natural areas that conserves the environment, respects local cultural traditions, and sustains the well-being of local residents.
- **Key Principles:**
  1. Minimizing physical and environmental impact (zero littering, protecting coral reefs and rare trees).
  2. Employing local guides and supporting local handicraft artisans.
  3. Fostering intercultural respect and historical understanding.

## 2. Yemen's Unique Tourism Assets:
- UNESCO World Heritage cultural sites: Sana'a, Shibam, Zabid.
- Breathtaking mountain landscapes: Haraz, Jebel Saber, Shaharah's historic stone arch bridge.
- Pristine Red Sea and Arabian Sea coastlines with vibrant coral reefs.
- Socotra: World capital of botanical and ornithological endemism.

## 3. Developing Future Tourism:
- Investment in transport infrastructure, comfortable eco-lodges, clean energy, and multilingual tourist services.""",
                "sections": [
                    {"type": "reading", "title": "Sustainable Eco-Tourism Paradigms", "content": "Balancing foreign currency earnings with environmental and cultural heritage conservation.", "order": 1},
                    {"type": "vocabulary", "title": "Eco-Tourism & Conservation Lexicon", "content": "eco-tourism, sustainable, heritage, artisan, coral reef, endemic species.", "order": 2}
                ],
                "examples": [
                    {"title": "Defining Eco-Tourism", "problem": "How does eco-tourism differ from ordinary mass commercial tourism?", "solution": "Eco-tourism focuses on conserving the environment and benefiting local communities without harming nature or culture.", "explanation": "Sustainability and environmental preservation are core tenets of eco-tourism.", "difficulty": "easy", "order": 1}
                ],
                "exercises": [
                    {"type": "multiple_choice", "question": "Tourism that respects the natural environment, avoids pollution, and supports local inhabitants is termed:", "choices": ["eco-tourism", "mass tourism", "space tourism", "package tourism"], "correct_answer": "eco-tourism", "explanation": "Eco-tourism (السياحة البيئية) is responsible, sustainable travel.", "difficulty": "easy", "order": 1}
                ],
                "rag_keywords": "Tourism and the future, eco-tourism, sustainable, Socotra, cultural heritage, Old Sana'a, conservation"
            }
        ]
    }
]
'''
    with open("scripts/grade12_english_pb_part2_data.py", "w", encoding="utf-8") as f:
        f.write(content)
    print("Created scripts/grade12_english_pb_part2_data.py successfully.")

if __name__ == "__main__":
    generate()
