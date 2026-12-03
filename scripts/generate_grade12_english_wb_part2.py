# -*- coding: utf-8 -*-
"""
Generate Grade 12 English - Workbook (Part 2: Units 4 to 6 - 27 Lessons)
Directly from official Yemeni textbook 'work_book_12.pdf' (Crescent English Course 6 Workbook)
"""

import os

def generate():
    content = '''# -*- coding: utf-8 -*-
"""
Official Curriculum Data for Grade 12 English - Workbook (Units 4 to 6)
Directly extracted from Yemeni Ministry of Education Textbook 'work_book_12.pdf'
Units:
4. Unit 4: Workbook - Tables, flow charts and diagrams (9 lessons)
5. Unit 5: Workbook - Working things out (9 lessons)
6. Unit 6: Workbook - Looking back and Revision (9 lessons)
Total: 27 lessons with practical exercises, grammar worksheets, vocabulary drills, and ministerial questions.
"""

ENGLISH_12_WB_PART2_UNITS = [
    {
        "unit_order": 4,
        "title": "Unit 4: Workbook - Tables, flow charts and diagrams (أنشطة الجداول والمخططات والاشتقاق)",
        "description": "Workbook exercises for food nutrients and balanced meals; recipe imperatives and sequencing; Yemeni agricultural case studies; technical process passive voice drills; word-formation morphology worksheets; graph and chart analysis tasks; cause and effect linkers; industrial flowchart exercises; and reader activities.",
        "lessons": [
            {
                "sort_order": 1,
                "title": "WB Lesson 4.1: Food and nutrition worksheets (تمارين تصنيف الأغذية والمجموعات الغذائية)",
                "objectives": "To solve Workbook tasks categorizing nutrients, matching foods with primary dietary components, and identifying vitamin deficiency disorders.",
                "content": """# Workbook Unit 4 - Lesson 4.1: Food and Nutrition Worksheets

## 1. Categorizing Foods into Nutrient Groups:
Classify the items into the correct nutritional category:
- *cheese, rice, lentils, butter, oranges, spinach, bread, beef, olive oil, lemons*
  - **Carbohydrates:** *rice, bread* (primary source of bodily energy).
  - **Proteins:** *lentils, beef* (tissue growth and repair).
  - **Fats and Oils:** *cheese, butter, olive oil* (concentrated energy and insulation).
  - **Vitamins and Minerals:** *oranges, lemons* (Vitamin C), *spinach* (Iron).

## 2. Vitamin Deficiency Matching Exercises:
Match the vitamin/mineral deficiency with its medical symptom:
1. **Lack of Vitamin C:** causes *scurvy* (bleeding gums, skin spots, poor wound healing).
2. **Lack of Vitamin D / Calcium:** causes *rickets* (soft, weak, curved bones in children).
3. **Lack of Iron:** causes *anaemia* (pale skin, extreme fatigue, lack of red blood cells).
4. **Lack of Fibre:** causes *constipation* and poor digestive regularity.

## 3. Dietary Assessment Table:
- A balanced diet requires daily intake from all 5 food groups in appropriate proportions.""",
                "sections": [
                    {"type": "exercise", "title": "Nutrient Classification Table", "content": "Matching carbohydrate, protein, fat, vitamin, and mineral foods.", "order": 1},
                    {"type": "science", "title": "Deficiency Disease Diagnostic Matrix", "content": "Scurvy (Vit C), rickets (Vit D/Calcium), and anaemia (Iron).", "order": 2}
                ],
                "examples": [
                    {"title": "Identifying Vitamin Deficiency", "problem": "Which disease is caused by an acute lack of Vitamin C in the diet?", "solution": "Scurvy (مرض الإسقربوط).", "explanation": "Vitamin C is essential for collagen synthesis and tissue integrity.", "difficulty": "easy", "order": 1}
                ],
                "exercises": [
                    {"type": "multiple_choice", "question": "A severe deficiency of iron in the human diet leads to:", "choices": ["anaemia", "scurvy", "rickets", "malaria"], "correct_answer": "anaemia", "explanation": "Iron deficiency results in anaemia (فقر الدم).", "difficulty": "easy", "order": 1}
                ],
                "rag_keywords": "Workbook 4.1, food and nutrition, carbohydrates, proteins, vitamins, scurvy, anaemia, rickets"
            },
            {
                "sort_order": 2,
                "title": "WB Lesson 4.2: Cooking instructions and imperative drills (تمارين صياغة وصفات الطهي والأوامر)",
                "objectives": "To practice writing culinary recipes using zero-subject imperative verbs and chronological sequence linkers (first, next, then, finally).",
                "content": """# Workbook Unit 4 - Lesson 4.2: Cooking Instructions Worksheets

## 1. Sequence Connector Ordering Drills:
Put the steps for making fresh tomato soup into chronological order using: *First, Then, Next, After that, Finally*.
1. * **First**, wash the fresh tomatoes and peel the onions.*
2. * **Next**, chop the tomatoes, onions, and garlic finely with a sharp knife.*
3. * **Then**, melt butter in a saucepan and fry the onions until golden brown.*
4. * **After that**, add the chopped tomatoes, pour in two cups of vegetable stock, and simmer for fifteen minutes.*
5. * **Finally**, blend the soup until smooth, stir in a pinch of salt, and serve hot.*

## 2. Culinary Verb Collocations:
- *chop* $\\to$ onions, parsley, carrots
- *peel* $\\to$ potatoes, oranges, bananas
- *boil* $\\to$ water, eggs, pasta
- *fry* $\\to$ fish, potatoes in hot oil
- *bake* $\\to$ bread, cake in the oven
- *stir* $\\to$ tea, soup with a spoon""",
                "sections": [
                    {"type": "exercise", "title": "Chronological Recipe Formatting", "content": "Step-by-step sequencing of procedural food preparation tasks.", "order": 1},
                    {"type": "vocabulary", "title": "Culinary Action Collocations", "content": "chop, slice, peel, grate, simmer, blend, serve.", "order": 2}
                ],
                "examples": [
                    {"title": "Using the Imperative Mood", "problem": "Rewrite as an imperative cooking instruction: 'You must slice the cucumbers thinly.'", "solution": "Slice the cucumbers thinly.", "explanation": "Imperatives start directly with the base verb without 'You must'.", "difficulty": "easy", "order": 1}
                ],
                "exercises": [
                    {"type": "multiple_choice", "question": "In writing cooking recipes, which word correctly signals the very last operational step?", "choices": ["Finally", "First", "Next", "Secondly"], "correct_answer": "Finally", "explanation": "'Finally' signals the concluding step of a chronological sequence.", "difficulty": "easy", "order": 1}
                ],
                "rag_keywords": "Workbook 4.2, cooking instructions, imperatives, first then finally, chop, boil, recipe"
            },
            {
                "sort_order": 3,
                "title": "WB Lesson 4.3: Agriculture in Yemen reading tasks (أنشطة قراءة الزراعة والمدرجات في اليمن)",
                "objectives": "To solve reading comprehension, true/false, and vocabulary worksheets on traditional Yemeni mountain terraces, spate irrigation, and Mocha coffee.",
                "content": """# Workbook Unit 4 - Lesson 4.3: Agriculture in Yemen Worksheets

## 1. Comprehension Questions:
1. *Why was ancient Yemen known to the Romans as 'Arabia Felix'?*
   - Because its fertile soil and monsoon rainfall allowed thriving agriculture, unlike the arid deserts of inner Arabia.
2. *How do mountain terraces prevent soil erosion?*
   - Their stone retaining walls hold soil in place during heavy rain and prevent rushing water from washing away fertile topsoil.
3. *What is spate irrigation?*
   - It is the diversion of seasonal floodwaters from mountain wadis onto alluvial coastal agricultural plains.
4. *Why did Yemeni coffee become world-famous under the name 'Mocha'?*
   - Because it was historically traded and shipped from the ancient Yemeni port city of Al-Makha (Mocha).

## 2. True or False Tasks:
1. *Mountain terraces are a modern invention in Yemen.* $\\to$ **FALSE** (They date back thousands of years).
2. *Cotton is grown on steep mountain summits.* $\\to$ **FALSE** (Cotton is cultivated on the warm coastal plains of Abyan and Tihama).
3. *Excessive well-drilling is depleting groundwater tables.* $\\to$ **TRUE**.""",
                "sections": [
                    {"type": "reading", "title": "Agrarian Heritage Comprehension", "content": "Detailed factual responses regarding traditional terracing, spate diversion, and crop geography.", "order": 1},
                    {"type": "exercise", "title": "True/False Environmental Audit", "content": "Analyzing sustainable versus unsustainable water management practices in Yemen.", "order": 2}
                ],
                "examples": [
                    {"title": "Explaining Historical Coffee Trade", "problem": "From which historical port was authentic Yemeni coffee exported to the world?", "solution": "The port of Mocha (Al-Makha).", "explanation": "Gave rise to the global term 'Mocha coffee'.", "difficulty": "easy", "order": 1}
                ],
                "exercises": [
                    {"type": "multiple_choice", "question": "Stone retaining walls built along steep mountain slopes to trap water and stop soil erosion are called:", "choices": ["terraces", "trenches", "dams", "canals"], "correct_answer": "terraces", "explanation": "Terraces (المدرجات الجبلية) prevent mountain soil erosion.", "difficulty": "easy", "order": 1}
                ],
                "rag_keywords": "Workbook 4.3, Agriculture in Yemen, mountain terraces, spate irrigation, Mocha coffee, soil erosion"
            },
            {
                "sort_order": 4,
                "title": "WB Lesson 4.4: Passive voice in processes drills (تمارين المبني للمجهول في العمليات)",
                "objectives": "To solve Workbook drills transforming active procedural descriptions into the passive voice (is/are + V3) across industrial and agricultural workflows.",
                "content": """# Workbook Unit 4 - Lesson 4.4: Passive Voice in Processes Drills

## 1. Transforming Active Sentences into Present Passive:
Rewrite the sentences in the passive voice:
1. *Farmers pick the ripe coffee berries by hand.*
   - $\\to$ *The ripe coffee berries **are picked** by hand.*
2. *Machines sort the olives according to size.*
   - $\\to$ *The olives **are sorted** according to size.*
3. *Workers wash the fresh tea leaves in cold water.*
   - $\\to$ *The fresh tea leaves **are washed** in cold water.*
4. *Technicians inspect every car engine before delivery.*
   - $\\to$ *Every car engine **is inspected** before delivery.*
5. *They pack the dates into airtight cardboard boxes.*
   - $\\to$ *The dates **are packed** into airtight cardboard boxes.*

## 2. Modal Passive Drills:
Complete using *must be / should be / can be + Past Participle*:
1. *The fresh milk (pasteurize) before bottling.*
   - $\\to$ *The fresh milk **must be pasteurized** before bottling.*
2. *The chemical waste (not / dump) into the river.*
   - $\\to$ *The chemical waste **must not be dumped** into the river.*
3. *Glass bottles (recycle) to save energy.*
   - $\\to$ *Glass bottles **can be recycled** to save energy.*""",
                "sections": [
                    {"type": "grammar", "title": "Present Simple Passive Drills", "content": "Conversions from active to passive in manufacturing, harvesting, and packaging.", "order": 1},
                    {"type": "grammar", "title": "Modal Passive Operational Rules", "content": "must be done, should be checked, can be stored.", "order": 2}
                ],
                "examples": [
                    {"title": "Converting Active Process", "problem": "Change to passive: 'They harvest the wheat in early summer.'", "solution": "The wheat is harvested in early summer.", "explanation": "Singular uncountable subject 'The wheat' takes 'is' + past participle 'harvested'.", "difficulty": "easy", "order": 1}
                ],
                "exercises": [
                    {"type": "multiple_choice", "question": "In modern factories, the empty bottles _______ by automated laser sensors before filling.", "choices": ["are inspected", "is inspected", "inspect", "inspected"], "correct_answer": "are inspected", "explanation": "Plural subject 'the empty bottles' requires 'are inspected' in the present passive.", "difficulty": "easy", "order": 1}
                ],
                "rag_keywords": "Workbook Language review 7, passive voice drills, is harvested, are washed, must be pasteurized"
            },
            {
                "sort_order": 5,
                "title": "WB Lesson 4.5: Word formation worksheets (أوراق عمل اشتقاق الكلمات والسوابق واللواحق)",
                "objectives": "To solve Workbook tasks adding negative prefixes (un-, dis-, im-, in-) and nominal/adjectival suffixes (-tion, -ment, -able, -ful) to root words.",
                "content": """# Workbook Unit 4 - Lesson 4.5: Word Formation Worksheets

## 1. Prefix Gap-Filling Exercises:
Add the correct negative prefix (*un-, dis-, im-, in-, il-, ir-*) to form antonyms:
1. *patient* $\\to$ **impatient** (غير صبور)
2. *polite* $\\to$ **impolite** (غير مهذب)
3. *possible* $\\to$ **impossible** (مستحيل)
4. *tidy* $\\to$ **untidy** (غير مرتب)
5. *certain* $\\to$ **uncertain** (غير مؤكد)
6. *agree* $\\to$ **disagree** (يعترض / لا يوافق)
7. *appear* $\\to$ **disappear** (يختفي)
8. *legal* $\\to$ **illegal** (غير قانوني)
9. *regular* $\\to$ **irregular** (غير منتظم)
10. *accurate* $\\to$ **inaccurate** (غير دقيق)

## 2. Suffix Transformation Drills:
Complete the table by forming nouns from verbs:
| Verb | Suffix | Derived Noun |
| :--- | :--- | :--- |
| educate | -tion | **education** |
| pollute | -tion | **pollution** |
| develop | -ment | **development** |
| arrange | -ment | **arrangement** |
| govern | -ment | **government** |
| dark (adj) | -ness | **darkness** |
| wash | -able | **washable** (adj) |""",
                "sections": [
                    {"type": "vocabulary", "title": "Negative Prefix Application Drills", "content": "Pairing root words with un-, dis-, im-, in-, il-, and ir-.", "order": 1},
                    {"type": "vocabulary", "title": "Derivational Suffix Synthesis", "content": "Constructing nouns and adjectives using -tion, -ment, -ness, and -able.", "order": 2}
                ],
                "examples": [
                    {"title": "Forming Opposites with Prefixes", "problem": "What is the opposite of 'responsible' using a negative prefix?", "solution": "irresponsible (غير مسؤول).", "explanation": "Words beginning with 'r' take the prefix 'ir-'.", "difficulty": "easy", "order": 1}
                ],
                "exercises": [
                    {"type": "multiple_choice", "question": "The correct negative form of the adjective 'patient' is:", "choices": ["impatient", "unpatient", "dispatient", "inpatient"], "correct_answer": "impatient", "explanation": "Words starting with 'p' generally take the prefix 'im-'.", "difficulty": "easy", "order": 1}
                ],
                "rag_keywords": "Workbook 4.5, word formation, prefixes, suffixes, impatient, pollution, development, irregular"
            },
            {
                "sort_order": 6,
                "title": "WB Lesson 4.6: Charts and diagrams analysis worksheets (تمارين تحليل الرسوم البيانية والجداول)",
                "objectives": "To practice writing statistical descriptions of graphs and charts, using trend vocabulary (rose, dropped, fluctuated, reached a peak).",
                "content": """# Workbook Unit 4 - Lesson 4.6: Charts and Diagrams Analysis Worksheets

## 1. Graph Description Vocabulary Drill:
Match the graph trend line with its descriptive sentence:
1. **Line going steeply upwards:** *Oil production **rose sharply** between May and August.*
2. **Line going steeply downwards:** *The price of cotton **dropped dramatically**.*
3. **Line reaching highest mountain shape:** *The temperature **reached a peak of 42 °C** in July.*
4. **Horizontal flat line:** *Sales **remained steady / leveled off** for six months.*
5. **Zigzag wave line:** *Groundwater levels **fluctuated** depending on rainfall.*

## 2. Reading a Table of Agricultural Exports:
Analyze the data table and answer the queries:
- *In which year was coffee export the highest?* $\\to$ 2024.
- *What happened to cotton production between 2020 and 2022?* $\\to$ It fell steadily from 50,000 tons to 32,000 tons.
- *Which crop generated the most revenue?* $\\to$ Mocha coffee.""",
                "sections": [
                    {"type": "exercise", "title": "Trend Vocabulary Matching", "content": "rose sharply, dropped dramatically, peaked, stayed steady, fluctuated.", "order": 1},
                    {"type": "reading", "title": "Table Data Extraction", "content": "Answering statistical questions based on agricultural export figures.", "order": 2}
                ],
                "examples": [
                    {"title": "Describing a Sharp Drop", "problem": "Write a sentence describing rainfall falling from 600 mm to 100 mm in one year.", "solution": "Annual rainfall dropped sharply from 600 mm to 100 mm.", "explanation": "'Dropped sharply' reflects a dramatic downward trend.", "difficulty": "easy", "order": 1}
                ],
                "exercises": [
                    {"type": "multiple_choice", "question": "When statistical figures on a chart remain flat without rising or falling, they are said to:", "choices": ["remain steady", "peak", "plunge", "rocket"], "correct_answer": "remain steady", "explanation": "'Remain steady' means staying unchanged over time.", "difficulty": "easy", "order": 1}
                ],
                "rag_keywords": "Workbook 4.6, charts and diagrams, rose sharply, dropped, peak, remain steady, trend vocabulary"
            },
            {
                "sort_order": 7,
                "title": "WB Lesson 4.7: Cause and effect sentence combining drills (تمارين ربط جمل السبب والنتيجة)",
                "objectives": "To solve Workbook sentence combination drills converting between 'because' (clause) and 'because of / due to' (noun phrase), and using 'therefore'.",
                "content": """# Workbook Unit 4 - Lesson 4.7: Cause and Effect Combining Drills

## 1. Converting 'because' to 'because of / due to':
Rewrite the sentence using *because of* or *due to*:
1. *The match was cancelled because it rained heavily.*
   - $\\to$ *The match was cancelled **because of heavy rain**.*
2. *He failed his driving test because he was nervous.*
   - $\\to$ *He failed his driving test **due to his nervousness**.*
3. *The road was blocked because a boulder fell.*
   - $\\to$ *The road was blocked **owing to a fallen boulder**.*
4. *They arrived late because the traffic was congested.*
   - $\\to$ *They arrived late **because of traffic congestion**.*

## 2. Using 'therefore' and 'consequently':
Join the sentences using *therefore*:
1. *Tariq trained diligently every day. He won the national running medal.*
   - $\\to$ *Tariq trained diligently every day; **therefore**, he won the national running medal.*
2. *Water was extremely scarce in the village. Farmers had to reduce their crop acreage.*
   - $\\to$ *Water was extremely scarce in the village. **Consequently**, farmers had to reduce their crop acreage.*""",
                "sections": [
                    {"type": "grammar", "title": "Nominalization Transformation Drills", "content": "Converting subordinate because-clauses into noun phrases after because of and due to.", "order": 1},
                    {"type": "exercise", "title": "Consecutive Result Linking", "content": "Practice connecting independent clauses with therefore, consequently, and as a result.", "order": 2}
                ],
                "examples": [
                    {"title": "Transforming Causal Clauses", "problem": "Rewrite using 'due to': 'The airport was closed because the weather was stormy.'", "solution": "The airport was closed due to the stormy weather.", "explanation": "'the weather was stormy' converts to the noun phrase 'the stormy weather'.", "difficulty": "medium", "order": 1}
                ],
                "exercises": [
                    {"type": "multiple_choice", "question": "The mountain pass was closed for three days _______ the severe snowstorm.", "choices": ["due to", "because", "since", "as"], "correct_answer": "due to", "explanation": "'the severe snowstorm' is a noun phrase, requiring 'due to' (not 'because').", "difficulty": "easy", "order": 1}
                ],
                "rag_keywords": "Workbook Language review 8, cause and effect drills, due to, because of, therefore, nominalization"
            },
            {
                "sort_order": 8,
                "title": "WB Lesson 4.8: Frozen peas flowchart worksheets (أنشطة مخطط تجميد البازلاء صناعياً)",
                "objectives": "To analyze the multi-stage industrial food freezing flowchart, sequence the manufacturing stages, and answer technical comprehension questions.",
                "content": """# Workbook Unit 4 - Lesson 4.8: Frozen Peas Flowchart Worksheets

## 1. Flowchart Step-by-Step Sequencing:
Order the stages of commercial pea processing from 1 to 7:
1. *Peas are harvested and shelled in the fields by viners.*
2. *Peas are rushed by refrigerated trucks to the factory within 2 hours.*
3. *Peas are washed thoroughly with cold water jets to remove dirt.*
4. *Peas are blanched in boiling steam at 100 °C for 90 seconds to kill decay enzymes.*
5. *Peas are rapidly cooled in ice-water baths.*
6. *Peas are flash-frozen individually in an IQF tunnel at -30 °C.*
7. *Peas are inspected by optical sorters, bagged, and stored in cold storage at -18 °C.*

## 2. Technical Comprehension Questions:
- *Why is rapid transport essential?*
  - Because peas lose their sweet sugar content and turn starchy very quickly after being picked.
- *What would happen if peas were frozen without blanching?*
  - Natural plant enzymes would remain active, causing discoloration, sour taste, and nutritional breakdown.""",
                "sections": [
                    {"type": "exercise", "title": "Flowchart Procedural Sequencing", "content": "Arranging the 7 discrete manufacturing and freezing stages in logical chronological order.", "order": 1},
                    {"type": "science", "title": "Biochemical Food Preservation Mechanics", "content": "Enzyme denaturation, thermal shock, and IQF crystallization dynamics.", "order": 2}
                ],
                "examples": [
                    {"title": "Identifying Freezing Temperature", "problem": "At what temperature are individual peas flash-frozen in the IQF blast tunnel?", "solution": "At -30 °C.", "explanation": "Cryogenic air at -30 °C freezes individual peas within minutes.", "difficulty": "easy", "order": 1}
                ],
                "exercises": [
                    {"type": "multiple_choice", "question": "What is the biological reason for blanching green peas in steam before freezing?", "choices": [
                        "To destroy enzymes that spoil flavor and color",
                        "To make them grow bigger",
                        "To add sugar to the peas",
                        "To turn them blue"
                    ], "correct_answer": "To destroy enzymes that spoil flavor and color", "explanation": "Blanching inactivates spoilage enzymes.", "difficulty": "easy", "order": 1}
                ],
                "rag_keywords": "Workbook 4.8, frozen peas, flowchart, blanching, IQF, -30 C, destroy enzymes"
            },
            {
                "sort_order": 9,
                "title": "WB Lesson 4.9: Reader 4 practice worksheets: Calligraphy & Combustion (أنشطة القراءة الإثرائية: الخط العربي ومحرك السيارة)",
                "objectives": "To solve Workbook tasks classifying Islamic calligraphic scripts and identifying the four strokes of the internal combustion engine.",
                "content": """# Workbook Unit 4 - Lesson 4.9: Reader 4 Practice Worksheets

## 1. Calligraphic Scripts Matching Drills:
Match the script with its historical aesthetic characteristics:
1. **Kufic:** *ancient, geometric, angular script with straight horizontal and vertical lines.*
2. **Naskh:** *rounded, elegant, highly legible script standard for the Holy Qur'an and modern printing.*
3. **Thuluth:** *monumental, flowing script with large proportions, used for mosque inscriptions.*
4. **Ruq'ah:** *concise, rapid cursive script designed for everyday personal correspondence.*

## 2. Four-Stroke Engine Cycle Matching:
Match the stroke name with the piston action:
1. **Intake Stroke:** *piston moves down; intake valve opens; air-fuel vapor enters cylinder.*
2. **Compression Stroke:** *both valves close; piston moves up; compresses air-fuel mixture.*
3. **Power Stroke:** *spark plug fires; burning gas expands violently; forces piston down.*
4. **Exhaust Stroke:** *exhaust valve opens; piston moves up; expels burned exhaust fumes.*""",
                "sections": [
                    {"type": "art", "title": "Calligraphic Script Taxonomy", "content": "Matching aesthetic features of Kufic, Naskh, Thuluth, and Ruq'ah.", "order": 1},
                    {"type": "science", "title": "Thermodynamic Stroke Sequencing", "content": "Mechanical actions of pistons, valves, and spark plugs across the 4-stroke cycle.", "order": 2}
                ],
                "examples": [
                    {"title": "Valve Positions during Compression", "problem": "Are the intake and exhaust valves open or closed during the compression stroke?", "solution": "Both valves are tightly closed.", "explanation": "Both valves must be sealed so the piston can compress the fuel mixture.", "difficulty": "medium", "order": 1}
                ],
                "exercises": [
                    {"type": "multiple_choice", "question": "In a four-stroke internal combustion engine, the explosive power that drives the vehicle forward is generated during the:", "choices": ["Power stroke", "Intake stroke", "Compression stroke", "Exhaust stroke"], "correct_answer": "Power stroke", "explanation": "The power stroke (شوط القدرة) provides the driving energy.", "difficulty": "easy", "order": 1}
                ],
                "rag_keywords": "Workbook Reader 4, Arabic calligraphy, Kufic, Naskh, internal combustion engine, power stroke, compression stroke"
            }
        ]
    },
    {
        "unit_order": 5,
        "title": "Unit 5: Workbook - Working things out (أنشطة وتمارين الاستنتاج وحل الألغاز)",
        "description": "Workbook exercises for semantic sets and odd-one-out categorization; present deduction modals (must, can't, might); logic puzzle worksheets; past deduction drills (must have, can't have); Mary Celeste mystery worksheets; Third Conditional practice; and forensic tracking exercises.",
        "lessons": [
            {
                "sort_order": 1,
                "title": "WB Lesson 5.1: Word sets and odd-one-out drills (تمارين مجموعات الكلمات والكلمة الشاذة)",
                "objectives": "To solve Workbook tasks categorizing words into semantic families and identifying the odd word out with logical justifications.",
                "content": """# Workbook Unit 5 - Lesson 5.1: Word Sets and Odd-One-Out Drills

## 1. Odd-One-Out Identification Drills:
Identify the word that does NOT belong to the group and state the reason:
1. *camel, goat, sheep, shark*
   - **Odd word:** **shark** (marine creature, whereas others are land mammals).
2. *copper, iron, wood, gold*
   - **Odd word:** **wood** (organic plant material, whereas others are metallic elements).
3. *triangle, square, heavy, circle*
   - **Odd word:** **heavy** (weight attribute, whereas others are two-dimensional geometric shapes).
4. *whisper, shout, scream, listen*
   - **Odd word:** **listen** (receiving sound, whereas others are vocal sounds produced).
5. *dentist, nurse, surgeon, patient*
   - **Odd word:** **patient** (receives medical treatment, whereas others are medical healthcare providers).

## 2. Superordinate Category Matching:
Name the general category for each word group:
- *apple, banana, grape, fig* $\\to$ **Fruit**
- *car, bus, train, bicycle* $\\to$ **Vehicles / Transport**
- *emerald, ruby, diamond, sapphire* $\\to$ **Precious Stones / Gems**
- *cotton, silk, wool, linen* $\\to$ **Fabrics / Textiles**""",
                "sections": [
                    {"type": "exercise", "title": "Odd-One-Out Analytical Drills", "content": "10 categorization tasks requiring explicit semantic justifications.", "order": 1},
                    {"type": "vocabulary", "title": "Superordinate Categorization Gloss", "content": "Classifying lexical items under superordinate conceptual headers.", "order": 2}
                ],
                "examples": [
                    {"title": "Justifying the Odd Word", "problem": "Which word is the odd one out: 'fork, spoon, knife, book'? Why?", "solution": "Book. Because fork, spoon, and knife are eating utensils, while a book is for reading.", "explanation": "Functional categorization distinguishes utensils from reading material.", "difficulty": "easy", "order": 1}
                ],
                "exercises": [
                    {"type": "multiple_choice", "question": "Which of the following is the odd one out: 'gold, silver, plastic, platinum'?", "choices": ["plastic", "gold", "silver", "platinum"], "correct_answer": "plastic", "explanation": "Plastic is a synthetic polymer, while gold, silver, and platinum are precious metals.", "difficulty": "easy", "order": 1}
                ],
                "rag_keywords": "Workbook 5.1, word sets, odd one out, semantic classification, superordinate, category"
            },
            {
                "sort_order": 2,
                "title": "WB Lesson 5.2: Present deduction modal worksheets (تمارين الاستنتاج في المضارع)",
                "objectives": "To solve Workbook sentence completion drills using 'must', 'can't', and 'might' to express logical deduction in present contexts.",
                "content": """# Workbook Unit 5 - Lesson 5.2: Present Deduction Modal Worksheets

## 1. Choosing Between 'must', 'can't', and 'might':
Fill in the blanks with *must*, *can't*, or *might*:
1. *That man is shivering and his teeth are chattering. He **must** be freezing cold.*
2. *Ahmed has lived in London for twenty years. He **must** speak fluent English.*
3. *That woman **can't** be Bilal's grandmother; she looks about twenty-five years old!*
4. *Look at that ancient Greek coin. It is in museum condition; it **must** be very valuable.*
5. *Where are my house keys? - I am not sure; they **might** be on the kitchen table, or they **could** be in your jacket pocket.*
6. *He only earns $50 a month, so he **can't** afford to buy a brand-new Mercedes.*

## 2. Ministerial Rule Reminder:
- Never use *mustn't* for negative deduction!
- Always choose **can't** for logical impossibility in English exams.""",
                "sections": [
                    {"type": "grammar", "title": "Present Epistemic Modality Practice", "content": "Drills evaluating positive certainty (must), negative certainty (can't), and uncertainty (might).", "order": 1},
                    {"type": "exercise", "title": "Contextual Deduction Inferences", "content": "Analyzing real-world circumstantial evidence to reach valid modal deductions.", "order": 2}
                ],
                "examples": [
                    {"title": "Expressing Impossible Deduction", "problem": "Ali has broken both his legs. Choose must/can't: 'He _______ play in tomorrow's football final.'", "solution": "He **can't** play in tomorrow's football final.", "explanation": "Two broken legs make playing football logically impossible.", "difficulty": "easy", "order": 1}
                ],
                "exercises": [
                    {"type": "multiple_choice", "question": "Hassan has been working in the desert sun without water for 6 hours. He _______ be extremely thirsty.", "choices": ["must", "can't", "mightn't", "shouldn't"], "correct_answer": "must", "explanation": "'Must' expresses logical certainty based on obvious physical conditions.", "difficulty": "easy", "order": 1}
                ],
                "rag_keywords": "Workbook 5.2, modals of deduction, must be, can't be, might be, logical certainty, present deduction"
            },
            {
                "sort_order": 3,
                "title": "WB Lesson 5.3: Logic puzzles and riddles worksheets (أنشطة حل الألغاز المنطقية)",
                "objectives": "To solve matrix logic grids, eliminate false assumptions, and formulate step-by-step deductive proofs in English.",
                "content": """# Workbook Unit 5 - Lesson 5.3: Logic Puzzles and Riddles Worksheets

## 1. The Three Doctors Matrix Puzzle:
Three doctors (Dr. Saleh, Dr. Mona, Dr. Khalid) work in different departments (Cardiology, Pediatrics, Surgery) on different floors (1st, 2nd, 3rd):
- **Clue 1:** The pediatrician works on the 1st floor.
- **Clue 2:** Dr. Saleh is not a surgeon and works on the 3rd floor.
- **Clue 3:** Dr. Mona does not work on the 1st floor.
- **Deductive Solution:**
  1. From Clue 2: Dr. Saleh is on the 3rd floor. Since the pediatrician is on the 1st floor (Clue 1), Dr. Saleh is NOT the pediatrician. He is not a surgeon either, so Dr. Saleh **must be the Cardiologist**!
  2. From Clue 3: Dr. Mona is not on the 1st floor. She cannot be on the 3rd (Dr. Saleh is there). So Dr. Mona is on the **2nd floor**, making her the **Surgeon**!
  3. That leaves Dr. Khalid, who **must be the Pediatrician on the 1st floor**!

## 2. Riddles and Answers:
- *Riddle:* What becomes wetter the more it dries? $\\to$ **A towel**.
- *Riddle:* What has an eye but cannot see anything? $\\to$ **A needle** (or a hurricane).""",
                "sections": [
                    {"type": "exercise", "title": "Grid Elimination Method", "content": "Step-by-step deductive matrix resolving three-variable logic dilemmas.", "order": 1},
                    {"type": "vocabulary", "title": "Language of Logical Proof", "content": "if and only if, by elimination, leads to the conclusion, consistent with.", "order": 2}
                ],
                "examples": [
                    {"title": "Solving a Word Riddle", "problem": "What runs all day long but never walks, has a mouth but never talks?", "solution": "A river.", "explanation": "A river has a current that 'runs' and an opening called a 'mouth'.", "difficulty": "easy", "order": 1}
                ],
                "exercises": [
                    {"type": "multiple_choice", "question": "In the Three Doctors logic puzzle, who is the pediatrician working on the 1st floor?", "choices": ["Dr. Khalid", "Dr. Saleh", "Dr. Mona", "Dr. Ahmed"], "correct_answer": "Dr. Khalid", "explanation": "By logical elimination, Dr. Khalid works as pediatrician on the 1st floor.", "difficulty": "medium", "order": 1}
                ],
                "rag_keywords": "Workbook 5.3, logic puzzles, riddles, three doctors, elimination method, deduction matrix"
            },
            {
                "sort_order": 4,
                "title": "WB Lesson 5.4: Past deduction modal drills (تمارين الاستنتاج في الماضي)",
                "objectives": "To solve Workbook sentence completion and transformation drills using 'must have + V3', 'can't have + V3', and 'might have + V3'.",
                "content": """# Workbook Unit 5 - Lesson 5.4: Past Deduction Modal Drills

## 1. Past Deduction Drills:
Complete using *must have*, *can't have*, or *might have* + past participle:
1. *The kitchen window was smashed from the outside. The burglar **must have broken** (break) in through it.*
2. *Ali was in Sana'a all day yesterday. You **can't have seen** (see) him in Aden!*
3. *She did not answer my call last night. She **might have been** (be) asleep, or she **could have forgotten** her phone at work.*
4. *The ancient temple was built from giant 50-ton granite blocks. The builders **must have used** (use) ingenious engineering systems.*
5. *He drove 1,000 km across the desert without resting. He **must have been** (be) exhausted when he arrived.*
6. *The letter arrived in my mailbox without a postmark stamp. Someone **must have delivered** (deliver) it by hand.*

## 2. Transformation Drills:
- *I am sure he worked hard.* $\\to$ *He **must have worked** hard.*
- *It is impossible that they stole the car.* $\\to$ *They **can't have stolen** the car.*
- *Perhaps she missed the bus.* $\\to$ *She **might have missed** the bus.*""",
                "sections": [
                    {"type": "grammar", "title": "Past Modals of Deduction Formation", "content": "Formulaic structures: must have V3 (certain +), can't have V3 (certain -), might have V3 (possible).", "order": 1},
                    {"type": "exercise", "title": "Certainty Transformation Tasks", "content": "Converting 'I am sure / It is impossible / Perhaps' into corresponding modal auxiliaries.", "order": 2}
                ],
                "examples": [
                    {"title": "Converting Certainty to Past Modal", "problem": "Rewrite: 'I am certain that the fire was started by an electrical short circuit.'", "solution": "The fire must have been started by an electrical short circuit.", "explanation": "'I am certain' + past event converts to 'must have been'.", "difficulty": "medium", "order": 1}
                ],
                "exercises": [
                    {"type": "multiple_choice", "question": "The streets are covered in white snow this morning. It _______ heavily during the night.", "choices": ["must have snowed", "can't have snowed", "should snow", "might not snow"], "correct_answer": "must have snowed", "explanation": "Visible snow on the ground provides clear proof that it 'must have snowed'.", "difficulty": "easy", "order": 1}
                ],
                "rag_keywords": "Workbook Language review 9, must have been, can't have seen, might have left, past deduction drills"
            },
            {
                "sort_order": 5,
                "title": "WB Lesson 5.5: Mary Celeste evidence worksheets (أنشطة فحص أدلة سفينة ماري سيلست)",
                "objectives": "To review the physical clues found aboard the abandoned ship Mary Celeste, classify facts from rumors, and complete reading charts.",
                "content": """# Workbook Unit 5 - Lesson 5.5: Mary Celeste Evidence Worksheets

## 1. Classifying Facts vs Myths:
Mark each statement as **FACT** (documented by Dei Gratia boarding crew) or **MYTH**:
1. *The ship was completely deserted when found on Dec 4, 1872.* $\\to$ **FACT**.
2. *Cups of hot tea and warm food were still on the cabin table.* $\\to$ **MYTH** (Invented later in fictional stories; food was raw in storage).
3. *The cargo of 1,701 barrels of alcohol was intact, but 9 were empty.* $\\to$ **FACT**.
4. *The ship's lifeboat and navigation instruments were missing.* $\\to$ **FACT**.
5. *There were bloodstains on the captain's bed.* $\\to$ **MYTH** (The ship was in orderly condition with no sign of violence).
6. *The last logbook entry was dated Nov 25, 1872.* $\\to$ **FACT**.

## 2. Evidence Synthesis:
- If food and water for 6 months remained, why leave?
- If the ship was not sinking, why abandon it in a small lifeboat?""",
                "sections": [
                    {"type": "reading", "title": "Forensic Historical Fact Verification", "content": "Separating genuine naval court testimony from sensational literary legends.", "order": 1},
                    {"type": "exercise", "title": "Maritime Evidence Matrix", "content": "Categorizing physical findings: cargo, logbook, galley, rigging, and lifeboat.", "order": 2}
                ],
                "examples": [
                    {"title": "Identifying Fictional Embellishments", "problem": "Is the popular story about warm food on the table of the Mary Celeste historical fact?", "solution": "No, it is a fictional myth; official naval records prove all food was stored away uncooked.", "explanation": "Sir Arthur Conan Doyle and journalists popularized fictional additions.", "difficulty": "medium", "order": 1}
                ],
                "exercises": [
                    {"type": "multiple_choice", "question": "What critical survival craft was missing from the Mary Celeste when it was found drifting?", "choices": ["Its single lifeboat", "The ship's anchor", "The main mast", "The cargo crane"], "correct_answer": "Its single lifeboat", "explanation": "The ship's single lifeboat was gone, proving the crew abandoned ship intentionally.", "difficulty": "easy", "order": 1}
                ],
                "rag_keywords": "Workbook 5.5, Mary Celeste evidence, fact vs myth, 1701 barrels, missing lifeboat, logbook"
            },
            {
                "sort_order": 6,
                "title": "WB Lesson 5.6: Hypotheses and deduction essays (ورشة صياغة الفرضيات الاستنتاجية)",
                "objectives": "To formulate structured deductive arguments explaining the Mary Celeste enigma using 'must have', 'might have', and 'could have'.",
                "content": """# Workbook Unit 5 - Lesson 5.6: Hypotheses and Deduction Essays

## 1. Structuring an Explanatory Deductive Argument:
Write a paragraph evaluating the **Alcohol Vapor Explosion Theory**:
- *Opening Claim:* The most scientifically plausible explanation involves the cargo of industrial alcohol.
- *Evidence:* Nine barrels were found empty in the hold.
- *Deduction 1:* Fumes from the leaking barrels **must have accumulated** in the poorly ventilated hold during warm weather.
- *Deduction 2:* A friction spark or pressure build-up **might have caused** a harmless chemical rumble that blew the hatch covers off.
- *Deduction 3:* Captain Briggs **must have panicked**, fearing the whole ship was about to explode into flames.
- *Deduction 4:* He **must have ordered** his family and crew into the lifeboat, intending to trail behind the ship on a long rope until the danger passed.
- *Conclusion:* A sudden ocean squall **could have broken** the rope, separating the lifeboat from the drifting vessel.""",
                "sections": [
                    {"type": "writing", "title": "Deductive Essay Framework", "content": "Integrating observational evidence with modal deduction auxiliaries to support a historical thesis.", "order": 1},
                    {"type": "grammar", "title": "Logical Cause-and-Effect Linkers", "content": "This suggests that, Consequently, This strongly implies, Therefore.", "order": 2}
                ],
                "examples": [
                    {"title": "Refuting the Piracy Theory", "problem": "Write two sentences refuting the theory that pirates attacked the Mary Celeste.", "solution": "Pirates can't have attacked the Mary Celeste because nothing was stolen from the cargo or personal cabins. Furthermore, there were no signs of fighting or bloodshed.", "explanation": "Uses 'can't have attacked' with physical evidence.", "difficulty": "medium", "order": 1}
                ],
                "exercises": [
                    {"type": "multiple_choice", "question": "Which sentence correctly explains why mutiny was ruled out in the Mary Celeste case?", "choices": [
                        "Mutiny can't have occurred because Captain Briggs was known as a fair and respected leader.",
                        "Mutiny must have occurred because all crew members were pirates.",
                        "Mutiny should happen on every ship.",
                        "Mutiny will occur tomorrow."
                    ], "correct_answer": "Mutiny can't have occurred because Captain Briggs was known as a fair and respected leader.", "explanation": "Logical deduction ruling out mutiny based on character evidence.", "difficulty": "medium", "order": 1}
                ],
                "rag_keywords": "Workbook 5.6, hypotheses, alcohol vapor explosion, must have panicked, broken towline, deduction essay"
            },
            {
                "sort_order": 7,
                "title": "WB Lesson 5.7: Third conditional sentence drills (تمارين النوع الشرطي الثالث)",
                "objectives": "To solve Workbook drills completing and transforming Third Conditional sentences (`If + had + V3, would have + V3`) for past counterfactual situations.",
                "content": """# Workbook Unit 5 - Lesson 5.7: Third Conditional Sentence Drills

## 1. Third Conditional Gap-Filling Exercises:
Put the verbs in brackets into the correct Third Conditional form:
1. *If the towline **had not broken** (not / break), the crew **would have boarded** (board) the ship again safely.*
2. *If Captain Briggs **had known** (know) the alcohol would not burn, he **would not have abandoned** (not / abandon) his ship.*
3. *If Ahmed **had studied** (study) harder last semester, he **would have passed** (pass) his mathematics test.*
4. *We **would have arrived** (arrive) on time if our flight **had not been** (not / be) delayed by fog.*
5. *If you **had told** (tell) me about the meeting yesterday, I **would have attended** (attend).*

## 2. Inverting Third Conditionals (Eliminating 'If'):
In formal literary English, 'Had' can be fronted without 'if':
- *If he had known the danger...* $\\to$ ***Had he known** the danger, he would have stayed.*
- *If they had received help...* $\\to$ ***Had they received** help, they would have survived.*""",
                "sections": [
                    {"type": "grammar", "title": "Past Counterfactual Clause Completion", "content": "Formulaic pairing of past perfect (had + V3) and conditional perfect (would have + V3).", "order": 1},
                    {"type": "grammar", "title": "Literary Inversion with 'Had' Sentence-Initial", "content": "Replacing 'If + subject + had' with 'Had + subject + V3'.", "order": 2}
                ],
                "examples": [
                    {"title": "Third Conditional Inversion", "problem": "Invert without 'if': 'If the doctor had arrived earlier, the patient would have survived.'", "solution": "Had the doctor arrived earlier, the patient would have survived.", "explanation": "Fronting 'Had' eliminates 'if' in formal registers.", "difficulty": "hard", "order": 1}
                ],
                "exercises": [
                    {"type": "multiple_choice", "question": "If the weather _______ so stormy that fateful night, the lifeboat would have reached the Azores islands.", "choices": ["had not been", "was not", "is not", "would not be"], "correct_answer": "had not been", "explanation": "The main clause has 'would have reached', requiring Past Perfect 'had not been' in the if-clause.", "difficulty": "hard", "order": 1}
                ],
                "rag_keywords": "Workbook Language review 10, Third conditional drills, had studied, would have passed, had he known"
            },
            {
                "sort_order": 8,
                "title": "WB Lesson 5.8: Forensic tracking reasoning worksheets (تمارين الاستدلال على الآثار)",
                "objectives": "To deduce chronological events, speeds, weights, and physical actions from footprint and wheel track diagrams in Workbook 5.8.",
                "content": """# Workbook Unit 5 - Lesson 5.8: Forensic Tracking Reasoning Worksheets

## 1. Footprint Analysis Rules:
- **Shallow, even footprints:** The person was walking at a steady, relaxed pace.
- **Deep toe impressions with kicked-up sand:** The person was running or sprinting.
- **Deep, heavy footprints all over:** The person was carrying a heavy load (e.g., a heavy bag or victim).
- **Toe pointing inwards / dragging feet:** The person was exhausted or injured.

## 2. Solving a Footprint Scene:
- *Observation 1:* Two parallel bicycle tyre tracks proceed smoothly along the dirt lane.
- *Observation 2:* Suddenly, the bicycle tracks swerve sharply to the right and stop.
- *Observation 3:* Beside the stopped bicycle, there are two sets of running footprints heading towards the trees.
- *Deduction:*
  - *The cyclist **must have spotted** an obstacle or danger in the road.*
  - *He **must have jumped** off his bicycle and started running towards the trees.*
  - *He **can't have been** riding slowly because of the sharp skid marks.*""",
                "sections": [
                    {"type": "exercise", "title": "Forensic Print Identification", "content": "Deducing walking vs running, carrying burdens, and movement directions from diagrams.", "order": 1},
                    {"type": "grammar", "title": "Investigative Past Deduction Integration", "content": "Writing coherent forensic conclusions using must have, could have, and can't have.", "order": 2}
                ],
                "examples": [
                    {"title": "Deducing Pace from Tracks", "problem": "What evidence in footprint tracks proves that a person suddenly changed from walking to running?", "solution": "The stride length widened significantly and the toe impressions became much deeper.", "explanation": "Running lengthens the stride and concentrates weight on the toes.", "difficulty": "easy", "order": 1}
                ],
                "exercises": [
                    {"type": "multiple_choice", "question": "Very deep footprint indentations with short strides in soft sand typically prove that the walker was:", "choices": ["carrying a heavy burden", "running very fast", "riding a bicycle", "jumping in the air"], "correct_answer": "carrying a heavy burden", "explanation": "A heavy burden presses the feet deep into the sand without lengthening the stride.", "difficulty": "easy", "order": 1}
                ],
                "rag_keywords": "Workbook 5.8, tracks in the sand, forensic tracking, stride length, deep impressions, running"
            },
            {
                "sort_order": 9,
                "title": "WB Lesson 5.9: Reader 5 practice worksheets: Moon & Radiation (أنشطة القراءة الإثرائية: القمر والإشعاع)",
                "objectives": "To solve Workbook tasks on poetic devices (metaphor, simile, personification) and physics questions on lunar gravity and radioactivity types.",
                "content": """# Workbook Unit 5 - Lesson 5.9: Reader 5 Practice Worksheets

## 1. Poetic Devices Matching:
Match each poetic technique with its definition:
1. **Simile:** *comparing two different things using 'like' or 'as' (e.g., 'He fought like a lion').*
2. **Metaphor:** *describing something as though it were something else directly without 'like' (e.g., 'The snow was a white blanket over the hill').*
3. **Personification:** *attributing human feelings or traits to animals, objects, or nature (e.g., 'The cruel sea swallowed the ship').*
4. **Alliteration:** *repetition of the initial consonant sound in adjacent words (e.g., 'sweet birds sing').*

## 2. Science of the Moon and Radioactivity Exercises:
- True or False Scientific Statements:
  1. *An astronaut's mass changes when traveling to the Moon.* $\\to$ **FALSE** (Mass is constant; weight changes due to gravity).
  2. *The Moon has violent windstorms.* $\\to$ **FALSE** (No atmosphere means no wind).
  3. *Alpha particles can penetrate a thick concrete wall.* $\\to$ **FALSE** (Alpha particles are stopped by a sheet of paper).
  4. *Gamma rays are high-energy electromagnetic waves.* $\\to$ **TRUE**.
  5. *Radioactive decay occurs randomly in unstable atomic nuclei.* $\\to$ **TRUE**.""",
                "sections": [
                    {"type": "literature", "title": "Poetic Figurative Devices", "content": "Identification drills for similes, metaphors, personification, and alliteration.", "order": 1},
                    {"type": "science", "title": "Nuclear Radiation & Lunar Physics Validation", "content": "Penetrating power of alpha, beta, and gamma radiation, alongside lunar environmental facts.", "order": 2}
                ],
                "examples": [
                    {"title": "Identifying Personification", "problem": "Which literary device is used in: 'The howling wind banged against the wooden door'?", "solution": "Personification.", "explanation": "Attributing the human/animal action of 'howling' to the wind.", "difficulty": "easy", "order": 1}
                ],
                "exercises": [
                    {"type": "multiple_choice", "question": "Which type of nuclear radiation has the highest penetrating ability and requires thick lead or concrete shielding to stop?", "choices": ["Gamma rays", "Alpha particles", "Beta particles", "Sound waves"], "correct_answer": "Gamma rays", "explanation": "Gamma rays are high-energy photons with maximum penetration.", "difficulty": "easy", "order": 1}
                ],
                "rag_keywords": "Workbook Reader 5, metaphor, simile, personification, the Moon, gamma rays, alpha particles, penetration"
            }
        ]
    },
    {
        "unit_order": 6,
        "title": "Unit 6: Workbook - Looking back and Revision (أنشطة الطوارئ ومراجعة المنهج الشاملة)",
        "description": "Workbook exercises for emergency services and first aid; narrative suspense writing workshops; mountain rescue case studies; hospital departments worksheets; public service careers; historical healthcare improvements; ancient Yemeni civilization worksheets; and comprehensive secondary exam revision drills.",
        "lessons": [
            {
                "sort_order": 1,
                "title": "WB Lesson 6.1: Emergency call communication tasks (تمارين الاتصال والإبلاغ عن الطوارئ)",
                "objectives": "To practice drafting and performing realistic emergency telephone dialogues (police, fire, ambulance), communicating location, casualties, and hazards.",
                "content": """# Workbook Unit 6 - Lesson 6.1: Emergency Call Communication Tasks

## 1. Emergency Dispatch Dialogue Simulation:
Complete the dispatcher-caller dialogue:
- **Operator:** *«Emergency. Which service do you require: Fire, Police, or Ambulance?»*
- **Caller:** *«**Ambulance**, please! It's urgent!»*
- **Operator:** *«Connecting you to Ambulance Control. What is your exact location?»*
- **Caller:** *«We are on the **Al-Sabeen road near the central fountain in Sana'a**.»*
- **Operator:** *«Can you tell me what has happened?»*
- **Caller:** *«A car has collided with a lamp post. Two passengers are **trapped inside** and one of them is unconscious.»*
- **Operator:** *«Stay calm. An ambulance with paramedics is on its way. Do not move the injured person unless there is immediate danger of fire.»*

## 2. Emergency Information Checklist:
1. Exact address or prominent landmarks.
2. Number of vehicles and casualties involved.
3. Patient condition (conscious, breathing, severe bleeding).
4. Potential hazards (leaking petrol, fallen electrical wires).""",
                "sections": [
                    {"type": "dialogue", "title": "Emergency Call Dispatch Script", "content": "Authentic operational telephone protocol for reporting road traffic collisions.", "order": 1},
                    {"type": "exercise", "title": "Critical Hazard Assessment", "content": "Identifying site dangers and prioritizing paramedic interventions.", "order": 2}
                ],
                "examples": [
                    {"title": "Communicating Vital Location Details", "problem": "Why is giving landmarks vital when reporting an accident on rural mountain highways?", "solution": "Because rural roads often lack street numbers, so landmarks (bridges, towers, wadis) guide ambulances quickly.", "explanation": "Accelerates emergency response time.", "difficulty": "easy", "order": 1}
                ],
                "exercises": [
                    {"type": "multiple_choice", "question": "What is the very first question an emergency telephone operator asks a caller?", "choices": [
                        "«Which service do you require?»",
                        "«How old are you?»",
                        "«What is your name?»",
                        "«Where did you go to school?»"
                    ], "correct_answer": "«Which service do you require?»", "explanation": "Ensures immediate routing to Police, Fire, or Ambulance dispatchers.", "difficulty": "easy", "order": 1}
                ],
                "rag_keywords": "Workbook 6.1, emergency call, dispatcher, ambulance, location, casualties, trapped"
            },
            {
                "sort_order": 2,
                "title": "WB Lesson 6.2: Narrative tenses writing workshop (ورشة كتابة القصة والسرد المشوق)",
                "objectives": "To compose a 120-word dramatic narrative integrating Past Continuous, Past Simple, and Past Perfect to tell a survival story from Workbook 6.2.",
                "content": """# Workbook Unit 6 - Lesson 6.2: Narrative Tenses Writing Workshop

## 1. Story Construction Framework:
Write a narrative entitled **«A Narrow Escape in the Valley»**:
- **Orientation (Past Continuous):**
  - *«Heavy grey clouds **were gathering** over the valley, and rain **was pouring** down the mountain slopes as we hiked towards the village.»*
- **Complication / Crisis (Past Simple & Past Perfect):**
  - *«Suddenly, we **heard** a terrifying roaring sound echoing through the wadi. A flash flood **had broken** through an upstream dam wall and a wall of muddy water **was rushing** towards us!»*
- **Climax:**
  - *«We **scrambled** frantically up the rocky embankment just as the flood waters submerged the path we had been walking on seconds earlier.»*
- **Resolution:**
  - *«Shivering with cold, we sat safely on the high rocks until the torrent subsided. We had escaped disaster in the nick of time.»*

## 2. Self-Correction Grammar Points:
- Avoid switching into the present tense during a past story.
- Use variety in reporting verbs (*scrambled, roared, echoed, submerged*).""",
                "sections": [
                    {"type": "writing", "title": "Dramatic Narrative Essay Model", "content": "Complete model essay featuring wadi flash flood survival with tense integration.", "order": 1},
                    {"type": "grammar", "title": "Pacing & Transition Markers", "content": "Suddenly, Seconds earlier, Fortunately, By that time, Shivering with cold.", "order": 2}
                ],
                "examples": [
                    {"title": "Using Past Perfect in Suspense", "problem": "Why is 'had broken' used in: 'A flash flood had broken through the dam'?", "solution": "Because the dam wall broke before the hikers heard the roaring sound.", "explanation": "Past Perfect establishes anteriority before the main narrative action.", "difficulty": "medium", "order": 1}
                ],
                "exercises": [
                    {"type": "multiple_choice", "question": "In narrative essay writing, which tense is primarily used to set the background atmospheric scene?", "choices": ["Past Continuous", "Present Simple", "Future Simple", "Past Perfect"], "correct_answer": "Past Continuous", "explanation": "The Past Continuous (was/were + -ing) establishes ongoing background scenes.", "difficulty": "easy", "order": 1}
                ],
                "rag_keywords": "Workbook 6.2, narrative writing workshop, flash flood, Past Continuous, Past Perfect, suspense"
            },
            {
                "sort_order": 3,
                "title": "WB Lesson 6.3: Mountain rescue case study worksheets (أنشطة الإنقاذ في جبل كبير)",
                "objectives": "To solve reading analysis questions, sequence rescue helicopter operations, and evaluate alpine safety measures from Workbook 6.3.",
                "content": """# Workbook Unit 6 - Lesson 6.3: Mountain Rescue Case Study Worksheets

## 1. Chronological Sequence of the Jebel Kebir Rescue:
1. *Two hikers, Fuad and Hisham, lost their way in thick mountain fog during their descent.*
2. *Fuad slipped on loose stones and fractured his leg on a steep ledge.*
3. *Hisham called emergency mountain rescue on his mobile phone and stayed with his injured friend.*
4. *Mountain rescue alerted the search-and-rescue helicopter squadron.*
5. *The helicopter crew spotted the hikers using thermal imaging infrared cameras in the dark.*
6. *A winchman paramedic was lowered down, immobilized Fuad's leg in a splint, and strapped him to a stretcher.*
7. *Both hikers were winched up into the aircraft and flown directly to the emergency trauma hospital.*

## 2. Mountain Safety Rules:
- Never hike alone; always go with an experienced guide.
- Check weather forecasts for sudden mountain fog.
- Carry warm thermal clothing, a whistle, a flashlight, and a charged phone.
- If injured, stay where you are; do not try to walk on a fractured limb.""",
                "sections": [
                    {"type": "reading", "title": "Alpine Evacuation Sequence", "content": "Step-by-step chronology of search, thermal detection, winching, splinting, and air transport.", "order": 1},
                    {"type": "vocabulary", "title": "High-Altitude Safety Principles", "content": "Guidelines for preventing disorientation, hypothermia, and falls in mountain terrain.", "order": 2}
                ],
                "examples": [
                    {"title": "Function of Thermal Imaging", "problem": "How did the rescue helicopter locate the hikers on the dark mountain face?", "solution": "By using thermal imaging cameras that detect body heat in total darkness.", "explanation": "Infrared cameras detect human heat signatures against cold rocks.", "difficulty": "easy", "order": 1}
                ],
                "exercises": [
                    {"type": "multiple_choice", "question": "During the mountain rescue at Jebel Kebir, what specialized device was used to immobilize Fuad's fractured bone?", "choices": ["A splint", "A rope", "A compass", "A flashlight"], "correct_answer": "A splint", "explanation": "A splint (جبيرة) prevents movement of fractured bones.", "difficulty": "easy", "order": 1}
                ],
                "rag_keywords": "Workbook 6.3, Jebel Kebir, mountain rescue, thermal imaging, splint, helicopter winch, alpine safety"
            },
            {
                "sort_order": 4,
                "title": "WB Lesson 6.4: First aid practical worksheets (تمارين الإسعافات الأولية والتطبيق العملي)",
                "objectives": "To match medical emergency situations with appropriate first aid interventions (recovery position, stopping arterial bleeding, treating burns).",
                "content": """# Workbook Unit 6 - Lesson 6.4: First Aid Practical Worksheets

## 1. Matching Emergency Scenarios with Correct First Aid Actions:
1. **Unconscious casualty breathing normally:**
   - *Action:* Place them immediately into the **recovery position** on their side and tilt the head back to keep the airway clear.
2. **Severe arterial bleeding from a deep wound:**
   - *Action:* Apply firm, direct pressure with a sterile pad and **elevate** the wounded limb above heart level.
3. **Severe thermal burn from boiling water:**
   - *Action:* Cool the burn under running cold water for at least **10 to 20 minutes**; do not apply butter or oil; cover with sterile clingfilm.
4. **Choking on food (airway obstructed):**
   - *Action:* Deliver up to five sharp back blows between shoulder blades, followed by abdominal thrusts (Heimlich maneuver).
5. **Suspected spinal neck fracture:**
   - *Action:* Do **NOT** move the casualty; keep the head and neck completely immobilized and call 999.

## 2. DR ABC Rule Check:
- **D**anger $\\to$ **R**esponse $\\to$ **A**irway $\\to$ **B**reathing $\\to$ **C**irculation.""",
                "sections": [
                    {"type": "exercise", "title": "First Aid Decision Tree Matching", "content": "Matching trauma conditions with correct clinical response actions.", "order": 1},
                    {"type": "science", "title": "Pathophysiology of Emergency Interventions", "content": "Airway maintenance, hemostasis through elevation, and thermal dissipation in burns.", "order": 2}
                ],
                "examples": [
                    {"title": "Treating a Scald Burn", "problem": "What is the mandatory first aid treatment for a burn caused by boiling tea?", "solution": "Cool the burn immediately under clean, running cold water for 10-20 minutes.", "explanation": "Cold water dissipates heat trapped in skin layers.", "difficulty": "easy", "order": 1}
                ],
                "exercises": [
                    {"type": "multiple_choice", "question": "If a person is unconscious but breathing normally after a road accident, you must place them in the:", "choices": ["recovery position", "standing position", "sitting position", "upside-down position"], "correct_answer": "recovery position", "explanation": "The recovery position keeps the airway open and prevents choking.", "difficulty": "easy", "order": 1}
                ],
                "rag_keywords": "Workbook 6.4, first aid worksheets, recovery position, DR ABC, burns, bleeding, elevate"
            },
            {
                "sort_order": 5,
                "title": "WB Lesson 6.5: Hospital departments worksheets (تمارين أقسام وموظفي المستشفى)",
                "objectives": "To solve Workbook tasks matching medical departments (ICU, A&E, radiology, pharmacy) with their clinical functions and staff titles.",
                "content": """# Workbook Unit 6 - Lesson 6.5: Hospital Departments Worksheets

## 1. Matching Departments with Medical Functions:
1. **Accident & Emergency (A&E):** *treats acute traumatic injuries and sudden life-threatening crises.*
2. **Intensive Care Unit (ICU):** *provides specialized 24-hour monitoring and life-support machinery for critical patients.*
3. **Radiology Department:** *takes X-rays, ultrasound scans, and MRI imaging to examine internal bones and organs.*
4. **Outpatient Clinic:** *provides medical consultations and diagnoses for patients who do not stay overnight.*
5. **Operating Theatre:** *sterile surgical suites where surgeons perform operative procedures.*
6. **Pharmacy:** *dispenses medications prescribed by physicians and provides dosage instructions.*

## 2. Healthcare Roles Matching:
- **Radiographer:** takes X-rays.
- **Surgeon:** performs operations.
- **Consultant:** senior doctor specialist in a department.
- **Nurse:** administers bedside patient care, medications, and monitors vital signs.""",
                "sections": [
                    {"type": "vocabulary", "title": "Clinical Ward Nomenclature", "content": "A&E, ICU, outpatient, inpatient, radiology, pathology, pharmacy.", "order": 1},
                    {"type": "exercise", "title": "Staff Duty Allocation Tasks", "content": "Matching professional titles with specific clinical duties.", "order": 2}
                ],
                "examples": [
                    {"title": "Explaining Triage in A&E", "problem": "What is the purpose of the 'triage' system in hospital emergency departments?", "solution": "To assess and prioritize incoming patients so that the most critically ill receive treatment first.", "explanation": "Prevents delays in life-or-death emergencies.", "difficulty": "medium", "order": 1}
                ],
                "exercises": [
                    {"type": "multiple_choice", "question": "Which hospital department uses X-ray, CT scan, and MRI technology to diagnose internal bone fractures?", "choices": ["Radiology", "Catering", "Pharmacy", "Reception"], "correct_answer": "Radiology", "explanation": "The Radiology department (قسم الأشعة) conducts medical diagnostic imaging.", "difficulty": "easy", "order": 1}
                ],
                "rag_keywords": "Workbook 6.5, hospital departments, ICU, A&E, radiology, triage, outpatient, surgeon"
            },
            {
                "sort_order": 6,
                "title": "WB Lesson 6.6: Public service careers worksheets (تمارين مهن الخدمة العامة والمجتمعية)",
                "objectives": "To complete career profile worksheets comparing public sector occupations (civil defence, police, nursing) with private corporate employment.",
                "content": """# Workbook Unit 6 - Lesson 6.6: Public Service Careers Worksheets

## 1. Vocabulary Collocations in Public Administration:
Complete using: *civil servant, pension, welfare, public sector, duty*.
1. *A person working for a municipal council or government ministry is a **civil servant**.*
2. *Public sector workers often enjoy job security and an official retirement **pension**.*
3. *Firefighters and police officers are motivated by a sense of civic **duty** to protect their neighbors.*
4. *Government taxation funds hospitals, schools, and social **welfare** services.*
5. *Unlike private businesses seeking profit, the **public sector** focuses on community service.*

## 2. Career Evaluation Matrix:
| Feature | Public Sector | Private Sector |
| :--- | :--- | :--- |
| **Primary Goal** | Citizen service & public good | Commercial profit & growth |
| **Job Stability** | Generally high | Dependent on market performance |
| **Salary** | Standardized salary scales | Potentially higher, with bonuses |
| **Community Impact** | Direct civic contribution | Economic products & services |""",
                "sections": [
                    {"type": "vocabulary", "title": "Civil Service Vocabulary Cloze", "content": "Contextual placement of civil servant, pension, welfare, and civic duty.", "order": 1},
                    {"type": "reading", "title": "Public vs Private Sector Comparative Matrix", "content": "Comparative evaluation of employment motives, security, and salary scales.", "order": 2}
                ],
                "examples": [
                    {"title": "Defining Public Service Ethos", "problem": "What is the primary driving motivation for workers entering public service professions?", "solution": "A sense of civic duty and the desire to serve and protect the community.", "explanation": "Public service prioritizes social welfare over commercial profit.", "difficulty": "easy", "order": 1}
                ],
                "exercises": [
                    {"type": "multiple_choice", "question": "Services provided by the state for the benefit of all citizens, such as healthcare, education, and sanitation, belong to the:", "choices": ["public sector", "private sector", "stock market", "banking sector"], "correct_answer": "public sector", "explanation": "The public sector (القطاع العام) encompasses state and municipal citizen services.", "difficulty": "easy", "order": 1}
                ],
                "rag_keywords": "Workbook 6.6, public service, civil servant, public sector, civic duty, pension, welfare"
            },
            {
                "sort_order": 7,
                "title": "WB Lesson 6.7: Healthcare development reading worksheets (أنشطة تطور الرعاية الصحية والإحصاء)",
                "objectives": "To analyze comparative statistical tables, evaluate demographic changes, and calculate life expectancy improvements from Workbook 6.7.",
                "content": """# Workbook Unit 6 - Lesson 6.7: Healthcare Development Worksheets

## 1. Analyzing Demographic Healthcare Indices:
Complete the comparative analysis based on the reading text:
- **Index 1: Infant Mortality Rate (معدل وفيات الرضع):**
  - In the 1950s: Extremely high due to water-borne diseases, lack of trained midwives, and absence of vaccines.
  - Modern era: Plunged by more than 80% due to compulsory childhood immunization and modern maternity hospitals.
- **Index 2: Life Expectancy (متوسط العمر المتوقع):**
  - In the 1950s: Less than 45 years.
  - Modern era: Rose dramatically to over 72 years.
- **Index 3: Medical Facilities:**
  - Expanded from a handful of primitive clinics to hundreds of general hospitals and polyclinics.

## 2. Sentence Construction with 'whereas' and 'while':
- *In 1950, most rural villages had no access to clean piped water, **whereas** today clean water networks reach almost all communities.*
- *While infectious diseases like malaria were once widespread, they have now been largely brought under control through modern public health programs.*""",
                "sections": [
                    {"type": "reading", "title": "Longitudinal Demographic Analysis", "content": "Comparing infant mortality, life expectancy, and hospital bed ratios across decades.", "order": 1},
                    {"type": "grammar", "title": "Contrast Connectors in Historical Prose", "content": "Practicing whereas, while, in contrast to, and compared with.", "order": 2}
                ],
                "examples": [
                    {"title": "Calculating Longevity Improvement", "problem": "By approximately how many years did life expectancy increase following healthcare expansion?", "solution": "By approximately 27 to 30 years (from under 45 to over 72).", "explanation": "Statistical difference calculated from historical data.", "difficulty": "medium", "order": 1}
                ],
                "exercises": [
                    {"type": "multiple_choice", "question": "The sharp drop in infant mortality rates worldwide over the last half-century is primarily attributed to:", "choices": [
                        "compulsory childhood vaccination and clean drinking water",
                        "television broadcasts",
                        "faster airplanes",
                        "space exploration"
                    ], "correct_answer": "compulsory childhood vaccination and clean drinking water", "explanation": "Vaccines and clean water are the two greatest factors in reducing infant deaths.", "difficulty": "easy", "order": 1}
                ],
                "rag_keywords": "Workbook 6.7, healthcare development, life expectancy, infant mortality, whereas, vaccination"
            },
            {
                "sort_order": 8,
                "title": "WB Lesson 6.8: Discovering Yemen archaeological worksheets (أنشطة استكشاف آثار وحضارة اليمن)",
                "objectives": "To solve reading comprehension and historical matching worksheets on the Kingdom of Saba, the Great Dam of Marib, Old Sana'a, and Shibam.",
                "content": """# Workbook Unit 6 - Lesson 6.8: Discovering Yemen Archaeological Worksheets

## 1. Historical Fact-Matching Tasks:
Match the Yemeni landmark with its historical fame:
1. **The Great Dam of Marib (سد مأرب العظيم):** *built in the 8th century BCE by the Sabaeans to control monsoon floods and irrigate 25,000 acres of desert farmland.*
2. **Old City of Sana'a (صنعاء القديمة):** *inhabited for over 2,500 years; famous for multi-storey tower houses with stained alabaster qamariyah windows.*
3. **Shibam Hadramawt (شبام حضرموت):** *the world's oldest skyscraper city, built entirely of sundried mud brick rising up to eight stories.*
4. **Socotra Archipelago (أرخبيل سقطرى):** *UNESCO natural heritage island with iconic Dragon's Blood trees and rare endemic species found nowhere else.*
5. **The Incense Route (طريق اللبان):** *ancient trading highway connecting southern Arabia to Mediterranean empires.*

## 2. Vocabulary in Context:
- *alabaster* (رخام شفاف / مرمر)
- *qamariyah* (القمريات: نوافذ جصية ملونة زجاجية)
- *mud brick* (طوب الطين المجفف بالشمس / اللِبن)
- *endemic species* (أنواع حية متوطنة وفريدة)""",
                "sections": [
                    {"type": "history", "title": "South Arabian Heritage Matching", "content": "Archaeological identification drills for Marib Dam, Old Sana'a, Shibam, and Socotra.", "order": 1},
                    {"type": "vocabulary", "title": "Traditional Yemeni Architectural Terms", "content": "qamariyah, gypsum, sundried mud brick, tower house, frankincense route.", "order": 2}
                ],
                "examples": [
                    {"title": "Explaining the Qamariyah Window", "problem": "What is a 'qamariyah' in traditional Sana'ani architecture?", "solution": "A semicircular stained glass and gypsum window placed above rectangular windows, named after the moon (qamar).", "explanation": "Filters multi-colored daylight into traditional tower rooms.", "difficulty": "medium", "order": 1}
                ],
                "exercises": [
                    {"type": "multiple_choice", "question": "The Great Dam of Marib was constructed in ancient times by the famous civilization of:", "choices": ["Saba (Sheba)", "Rome", "Babylon", "Athens"], "correct_answer": "Saba (Sheba)", "explanation": "The Kingdom of Saba constructed the Great Dam of Marib.", "difficulty": "easy", "order": 1}
                ],
                "rag_keywords": "Workbook 6.8, Discovering Yemen, Saba, Marib Dam, Old Sana'a, Shibam Hadramawt, qamariyah, Socotra"
            },
            {
                "sort_order": 9,
                "title": "WB Lesson 6.9: Eco-tourism & Comprehensive course revision (السياحة البيئية والمراجعة الوزارية الشاملة)",
                "objectives": "To analyze principles of eco-tourism, and solve comprehensive ministerial exam revision questions covering all major grammar and vocabulary of Grade 12 English.",
                "content": """# Workbook Unit 6 - Lesson 6.9: Eco-Tourism & Comprehensive Course Revision

## 1. Eco-Tourism Principles Worksheet:
Which actions promote **responsible eco-tourism**?
- *Littering on Socotra's pristine beaches.* $\\to$ **NO**.
- *Hiring local Yemeni guides and eating in local restaurants.* $\\to$ **YES**.
- *Damaging live coral reefs while diving.* $\\to$ **NO**.
- *Buying handicrafts directly from village artisans.* $\\to$ **YES**.
- *Carving initials into ancient archaeological stones.* $\\to$ **NO**.

## 2. Comprehensive Ministerial Exam Grammar Revision:
Review the core grammar tested in the final Grade 12 national exam:
1. **Adjective Order:** Opinion $\\to$ Size $\\to$ Age $\\to$ Shape $\\to$ Colour $\\to$ Origin $\\to$ Material.
2. **Comparison:** *as old as* (adj) vs *the same age as* (noun).
3. **Passive Voice:** Present (*is/are + V3*); Past (*was/were + V3*); Modal (*must be + V3*).
4. **Reported Speech:** Backshift tenses; indirect questions use affirmative order (*if / wh- + subject + verb*).
5. **Modals of Deduction:**
   - Present: *must be* (certain +), *can't be* (certain -), *might be* (possible).
   - Past: *must have been*, *can't have been*, *might have been*.
6. **Conditionals:**
   - Type 1: *If + Present, will + Inf*.
   - Type 2: *If + Past, would + Inf*.
   - Type 3: *If + had + V3, would have + V3*.""",
                "sections": [
                    {"type": "reading", "title": "Eco-Tourism Environmental Ethics", "content": "Guidelines for sustainable conservation travel in fragile biodiversity hotspots.", "order": 1},
                    {"type": "review", "title": "Grand Ministerial Grammar Blueprint", "content": "Consolidated rules for adjective order, passives, reported speech, modals, and conditionals.", "order": 2}
                ],
                "examples": [
                    {"title": "Comprehensive Conditional Identification", "problem": "Identify the conditional type: 'If scientists had discovered the vaccine earlier, thousands would have been saved.'", "solution": "Third Conditional (Type 3).", "explanation": "'had discovered' + 'would have been saved' represents past counterfactual.", "difficulty": "easy", "order": 1}
                ],
                "exercises": [
                    {"type": "multiple_choice", "question": "Tourism that conserves the natural environment, respects local customs, and supports local inhabitants is called:", "choices": ["eco-tourism", "destructive tourism", "industrial tourism", "mass tourism"], "correct_answer": "eco-tourism", "explanation": "Eco-tourism (السياحة البيئية) is responsible, sustainable travel.", "difficulty": "easy", "order": 1}
                ],
                "rag_keywords": "Workbook 6.9, eco-tourism, comprehensive revision, adjective order, reported speech, conditionals, modals of deduction"
            }
        ]
    }
]
'''
    with open("scripts/grade12_english_wb_part2_data.py", "w", encoding="utf-8") as f:
        f.write(content)
    print("Created scripts/grade12_english_wb_part2_data.py successfully.")

if __name__ == "__main__":
    generate()
