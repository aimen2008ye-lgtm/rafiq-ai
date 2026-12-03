# -*- coding: utf-8 -*-
"""
Full curriculum definitions for Grade 9 remaining subjects:
English, Quran, Islamic Studies, History, Geography, and National Education.
"""

ENGLISH_CURRICULUM = [
    {
        "part_number": 1,
        "part_title": "الجزء الأول (Units 1-4)",
        "book_file": "pupils_book_9.pdf",
        "book_file_wb": "work_book_9.pdf",
        "doc_title_pb": "كتاب حصة إنجليزي - Crescent English 3 Pupil's Book (الجزء الأول)",
        "doc_title_wb": "كتاب واجب إنجليزي - Crescent English 3 Workbook (الجزء الأول)",
        "units": [
            {
                "unit_order": 1,
                "title": "Unit 1: Revision & Holidays",
                "description": "Revision of past simple, descriptions, postcards, and daily routines.",
                "lessons": [
                    {
                        "sort_order": 1,
                        "title": "Presents from London & Holiday Postcards",
                        "objectives": "To practice writing postcards, using the past simple tense, and describing holiday experiences.",
                        "content": "# Presents from London & Holiday Postcards\n\n## 1. Past Simple Tense Review:\nWe use the Past Simple to talk about completed actions in the past.\n- **Regular verbs:** add -ed (visited, stayed, arrived).\n- **Irregular verbs:** (went, bought, saw, took, had).\n\n## 2. Key Vocabulary:\n- **Postcard:** A card with a picture on one side sent by mail without an envelope.\n- **Souvenir / Present:** Something you buy to remind yourself or others of a holiday.\n- **Sightseeing:** Visiting interesting places in a city or town.\n\n## 3. Writing a Postcard Template:\n- Start with: `Dear [Name],`\n- Say where you are: `Greetings from London! I am having a wonderful time here.`\n- Talk about what you did: `Yesterday we visited the British Museum and Big Ben.`\n- Close with: `Wish you were here. Best wishes, [Your Name]`",
                        "sections": [
                            {"type": "grammar", "title": "Past Simple Form & Use", "content": "Subject + Verb(past) + Object. Negative: didn't + infinitive. Question: Did + Subject + infinitive?", "order": 1},
                            {"type": "vocabulary", "title": "London Sights & Travel Words", "content": "Flight, airport, passport, tourist, museum, souvenir.", "order": 2}
                        ],
                        "examples": [
                            {"title": "Correcting Verb Forms", "problem": "Correct the verb: «Last week Fuad (buy) some presents from London.»", "solution": "Last week Fuad bought some presents from London.", "explanation": "Buy is an irregular verb. Its past simple form is 'bought'.", "difficulty": "easy", "order": 1}
                        ],
                        "exercises": [
                            {"type": "multiple_choice", "question": "What is the past simple of the verb 'go'?", "choices": ["went", "goed", "gone", "going"], "correct_answer": "went", "explanation": "Go is an irregular verb: go -> went -> gone.", "difficulty": "easy", "order": 1}
                        ],
                        "rag_keywords": "English 9th, Crescent 3, Unit 1, Past Simple, Postcards, London presents"
                    }
                ]
            },
            {
                "unit_order": 2,
                "title": "Unit 2: Describing People & Making Plans",
                "description": "Describing appearances, personality traits, and using 'going to' for future plans.",
                "lessons": [
                    {
                        "sort_order": 1,
                        "title": "Describing Appearances & Future Plans (Going to)",
                        "objectives": "To describe people's physical features and express future intentions with 'be going to'.",
                        "content": "# Describing Appearances & Future Plans\n\n## 1. Physical Descriptions:\n- **Height & Build:** tall, short, slim, well-built.\n- **Hair:** long, short, curly, straight, dark, fair.\n- **Facial features:** glasses, beard, moustache.\n\n## 2. Grammar: Future with (Going to):\nWe use `am/is/are + going to + verb` to talk about planned intentions in the future.\n- *Example:* «I am going to visit my grandparents in Taiz tomorrow.»\n- *Question:* «What are you going to do during the weekend?»",
                        "sections": [{"type": "grammar", "title": "Going to vs Will", "content": "Going to expresses prior plans and intentions, while will is used for spontaneous decisions and promises.", "order": 1}],
                        "examples": [{"title": "Making a Future Sentence", "problem": "Form a sentence: (They / visit / Sana'a museum next Friday)", "solution": "They are going to visit Sana'a museum next Friday.", "explanation": "Subject 'They' takes 'are going to' followed by base verb 'visit'.", "difficulty": "easy", "order": 1}],
                        "exercises": [{"type": "multiple_choice", "question": "Which sentence correctly expresses a planned future action?", "choices": ["He is going to study medicine next year.", "He study medicine next year.", "He going to medicine.", "He is study medicine next year."], "correct_answer": "He is going to study medicine next year.", "explanation": "The correct structure is: Subject + is/are/am + going to + infinitive verb.", "difficulty": "easy", "order": 1}],
                        "rag_keywords": "English 9th, Describing people, Future plans, Going to, Crescent 3"
                    }
                ]
            },
            {
                "unit_order": 3,
                "title": "Unit 3: Other Countries & The Weather",
                "description": "Comparing countries, weather patterns in Yemen and abroad, and comparative adjectives.",
                "lessons": [
                    {
                        "sort_order": 1,
                        "title": "Comparative & Superlative Adjectives & Weather",
                        "objectives": "To compare two or more places using comparative and superlative forms.",
                        "content": "# Comparative & Superlative Adjectives\n\n## 1. Short Adjectives:\n- Comparative: add `-er + than` (cold -> colder than, hot -> hotter than).\n- Superlative: add `the + -est` (the coldest, the hottest).\n\n## 2. Long Adjectives (2+ syllables):\n- Comparative: `more + adjective + than` (more beautiful than).\n- Superlative: `the most + adjective` (the most famous).\n\n## 3. Weather in Yemen:\n- Coastal areas (Aden, Hodeidah) are hot and humid in summer.\n- Highlands (Sana'a, Dhamar) are mild in summer and cold in winter.",
                        "sections": [{"type": "rule", "title": "Spelling rules for comparatives", "content": "Double final consonant after short vowel (big -> bigger). Change y to i (sunny -> sunnier).", "order": 1}],
                        "examples": [{"title": "Comparing Cities", "problem": "Make comparison: (Sana'a / cold / Aden in winter)", "solution": "Sana'a is colder than Aden in winter.", "explanation": "Cold is a one-syllable adjective so we add -er + than.", "difficulty": "easy", "order": 1}],
                        "exercises": [{"type": "multiple_choice", "question": "Mount Everest is _______ mountain in the world.", "choices": ["the highest", "higher than", "high", "most high"], "correct_answer": "the highest", "explanation": "Superlative form of short adjective 'high' is 'the highest'.", "difficulty": "easy", "order": 1}],
                        "rag_keywords": "Comparative, Superlative, Weather in Yemen, English 9th, Crescent 3"
                    }
                ]
            },
            {
                "unit_order": 4,
                "title": "Unit 4: Visiting Japan & World Cultures",
                "description": "Present perfect tense, life experiences, cultural traditions and Japanese etiquette.",
                "lessons": [
                    {
                        "sort_order": 1,
                        "title": "Visiting Japan: Present Perfect & Life Experiences",
                        "objectives": "To talk about life experiences using 'Have you ever...?' and understand different cultures.",
                        "content": "# Visiting Japan & The Present Perfect\n\n## 1. Present Perfect for Experiences:\nWe use `have/has + past participle` to talk about experiences at any time up to now.\n- *Question:* «Have you ever eaten sushi?»\n- *Answer:* «Yes, I have.» or «No, I haven't. I have never eaten sushi.»\n\n## 2. Japanese Traditions & Etiquette:\n- Taking off shoes before entering a traditional house.\n- Bowing politely as a sign of respect.\n- Using chopsticks to eat rice and noodles.\n- Wearing kimonos on special festivals.",
                        "sections": [{"type": "grammar", "title": "Ever and Never with Present Perfect", "content": "'Ever' is used in questions (Have you ever...?), while 'Never' expresses a negative experience.", "order": 1}],
                        "examples": [{"title": "Forming Present Perfect Question", "problem": "Complete the question: (you / ever / visit / Socotra island?)", "solution": "Have you ever visited Socotra island?", "explanation": "We use 'Have' + subject + 'ever' + past participle 'visited'.", "difficulty": "easy", "order": 1}],
                        "exercises": [{"type": "multiple_choice", "question": "Have you ever _______ traditional Japanese food?", "choices": ["eaten", "ate", "eat", "eating"], "correct_answer": "eaten", "explanation": "The present perfect requires the past participle form 'eaten'.", "difficulty": "easy", "order": 1}],
                        "rag_keywords": "Present Perfect, Have you ever, Visiting Japan, Crescent 3, English Grade 9"
                    }
                ]
            }
        ]
    },
    {
        "part_number": 2,
        "part_title": "الجزء الثاني (Units 5-8)",
        "book_file": "pupils_book_9.pdf",
        "book_file_wb": "work_book_9.pdf",
        "doc_title_pb": "كتاب حصة إنجليزي - Crescent English 3 Pupil's Book (الجزء الثاني)",
        "doc_title_wb": "كتاب واجب إنجليزي - Crescent English 3 Workbook (الجزء الثاني)",
        "units": [
            {
                "unit_order": 5,
                "title": "Unit 5: Safety & Giving Advice",
                "description": "Safety rules on roads and at sea, imperative warnings, giving advice with should/shouldn't.",
                "lessons": [
                    {
                        "sort_order": 1,
                        "title": "Road & Water Safety (Should / Shouldn't & Imperatives)",
                        "objectives": "To understand warning signs and give safety advice using modal verbs.",
                        "content": "# Safety & Giving Advice\n\n## 1. Modal Verbs for Advice:\n- **Should:** used for good advice («You should wear a seatbelt.»)\n- **Shouldn't:** used to advise against something dangerous («You shouldn't cross the road when the light is red.»)\n\n## 2. Imperatives for Warnings:\n- Positive: `Wear a life jacket when you go fishing!`\n- Negative: `Don't play with matches!`\n\n## 3. Road Safety Rules:\n1. Look left, right, and left again before crossing.\n2. Always walk on the pavement or sidewalk.\n3. Never run across busy streets.",
                        "sections": [{"type": "safety_rules", "title": "Crucial Life Safety Guidelines", "content": "Always tell someone where you are going when hiking or boating in Yemen's rugged terrain.", "order": 1}],
                        "examples": [{"title": "Giving Advice", "problem": "Give advice to a friend who is driving too fast in the rain.", "solution": "You shouldn't drive fast when the road is wet and slippery.", "explanation": "Shouldn't is the appropriate modal verb for negative safety advice.", "difficulty": "easy", "order": 1}],
                        "exercises": [{"type": "multiple_choice", "question": "Children _______ play with sharp knives or fire.", "choices": ["shouldn't", "should", "must", "can"], "correct_answer": "shouldn't", "explanation": "Shouldn't expresses strong safety advice against dangerous actions.", "difficulty": "easy", "order": 1}],
                        "rag_keywords": "Safety rules, Should, Shouldn't, Road safety, English Crescent 3"
                    }
                ]
            },
            {
                "unit_order": 6,
                "title": "Unit 6: Helping Others & Charities",
                "description": "Expressing obligation with have to / must, volunteering, Red Crescent and helping in emergencies.",
                "lessons": [
                    {
                        "sort_order": 1,
                        "title": "Helping in Emergencies & Obligation (Have to / Don't have to)",
                        "objectives": "To discuss community volunteering and express necessity and lack of obligation.",
                        "content": "# Helping Others & Obligation\n\n## 1. Expressing Obligation:\n- **Have to / Has to:** external rule or necessity («In an emergency, volunteers have to act quickly.»)\n- **Don't have to / Doesn't have to:** lack of necessity («You don't have to be a doctor to give first aid.»)\n\n## 2. Humanitarian Work:\n- The Red Crescent society provides medical care, food, and shelter to victims of natural disasters and crises.\n- Helping elderly people and orphans is a fundamental humanitarian duty.",
                        "sections": [{"type": "values", "title": "Community Solidarity", "content": "Volunteering strengthens bonds between members of society and spreads hope.", "order": 1}],
                        "examples": [{"title": "Expressing Obligation", "problem": "Complete: (Students _______ wear school uniforms on weekdays.)", "solution": "Students have to wear school uniforms on weekdays.", "explanation": "'Have to' expresses an official school rule.", "difficulty": "easy", "order": 1}],
                        "exercises": [{"type": "multiple_choice", "question": "Tomorrow is Friday, so we _______ go to school.", "choices": ["don't have to", "have to", "must", "should"], "correct_answer": "don't have to", "explanation": "'Don't have to' means there is no obligation because Friday is a weekend holiday.", "difficulty": "easy", "order": 1}],
                        "rag_keywords": "Helping others, Have to, Obligation, Red Crescent, English 9th"
                    }
                ]
            },
            {
                "unit_order": 7,
                "title": "Unit 7: Communications & Technology",
                "description": "Inventions, the internet, mobile phones, and the passive voice (present & past).",
                "lessons": [
                    {
                        "sort_order": 1,
                        "title": "Inventions & The Passive Voice (Present & Past Simple)",
                        "objectives": "To describe how inventions are made and used using the passive voice.",
                        "content": "# Communications & The Passive Voice\n\n## 1. Why Use Passive Voice?\nWe use the passive voice when the action or result is more important than who did it, or when the agent is unknown.\n\n## 2. Passive Structure:\n- **Present Simple Passive:** `am / is / are + past participle`\n  - *Example:* «Smartphones are used by millions of people every day.»\n- **Past Simple Passive:** `was / were + past participle`\n  - *Example:* «The telephone was invented by Alexander Graham Bell in 1876.»\n\n## 3. Communication Milestones:\n- Smoke signals -> Pigeon post -> Telegraph -> Landline phone -> Internet & 5G mobile networks.",
                        "sections": [{"type": "grammar", "title": "Active to Passive Conversion", "content": "Object of active becomes subject of passive: (People grow coffee in Yemen -> Coffee is grown in Yemen).", "order": 1}],
                        "examples": [{"title": "Changing to Passive", "problem": "Change to passive: «Farmers produce high-quality coffee in Yemen.»", "solution": "High-quality coffee is produced in Yemen by farmers.", "explanation": "Coffee is singular uncountable, so we use 'is' + past participle 'produced'.", "difficulty": "medium", "order": 1}],
                        "exercises": [{"type": "multiple_choice", "question": "The World Wide Web _______ invented in 1989.", "choices": ["was", "is", "were", "are"], "correct_answer": "was", "explanation": "The invention happened in the past (1989) and the subject is singular, so we use 'was'.", "difficulty": "easy", "order": 1}],
                        "rag_keywords": "Passive Voice, Inventions, Communications, English 9th, Crescent 3"
                    }
                ]
            },
            {
                "unit_order": 8,
                "title": "Unit 8: Sports & Winning Medals",
                "description": "Olympic sports, competitions, training habits, and First Conditional sentences.",
                "lessons": [
                    {
                        "sort_order": 1,
                        "title": "Olympic Games & First Conditional (If + will)",
                        "objectives": "To talk about sports achievements and express real possibilities using conditional type 1.",
                        "content": "# Sports & The First Conditional\n\n## 1. The First Conditional Structure:\nUsed to talk about real, possible events in the present or future.\n- **Pattern:** `If + Present Simple, ... will / won't + base verb`\n- *Example:* «If Ahmed trains hard every day, he will win a gold medal.»\n- *Negative:* «If it rains, we won't play football in the park.»\n\n## 2. Olympic Values:\n- Excellence, Respect, and Friendship.\n- Athletes from across the globe compete fairly for gold, silver, and bronze medals.",
                        "sections": [{"type": "grammar", "title": "Conditional Clauses", "content": "The 'if' clause can come first or second: (He will win if he trains hard). Notice no comma when 'if' is in the middle.", "order": 1}],
                        "examples": [{"title": "First Conditional Completion", "problem": "Complete: «If you (eat) nutritious food, you (become) stronger.»", "solution": "If you eat nutritious food, you will become stronger.", "explanation": "Present simple in the if-clause and 'will + verb' in the main result clause.", "difficulty": "easy", "order": 1}],
                        "exercises": [{"type": "multiple_choice", "question": "If our team plays well tomorrow, they _______ the tournament.", "choices": ["will win", "won", "wins", "winning"], "correct_answer": "will win", "explanation": "First conditional uses 'will + verb' in the main clause for future possibility.", "difficulty": "easy", "order": 1}],
                        "rag_keywords": "First Conditional, Olympic games, Sports, English Crescent 3, Grade 9"
                    }
                ]
            }
        ]
    }
]

QURAN_CURRICULUM = [
    {
        "part_number": 1,
        "part_title": "الجزء الأول (الفصل الدراسي الأول)",
        "book_file": "quran_9.pdf",
        "doc_title": "كتاب القرآن الكريم وعلومه - الجزء الأول (الفصل الدراسي الأول)",
        "units": [
            {
                "unit_order": 1,
                "title": "الوحدة الأولى: أحكام التلاوة والتجويد",
                "description": "أحكام الميم الساكنة وأحكام المد الأصلي والفرعي.",
                "lessons": [
                    {
                        "sort_order": 1,
                        "title": "أحكام الميم الساكنة: الإخفاء والإدغام والإظهار",
                        "objectives": "أن يتعرف الطالب على أحكام الميم الساكنة الثلاثة وتطبيقها في التلاوة.",
                        "content": "# أحكام الميم الساكنة\n\nالميم الساكنة هي الميم الخالية من الحركة، ولها عند أحرف الهجاء ثلاثة أحكام:\n\n1. **الإخفاء الشفوي:** عند حرف الباء بغنة (مثل: ﴿تَرْمِيهِم بِحِجَارَةٍ﴾).\n2. **الإدغام الشفوي:** عند حرف الميم بغنة (مثل: ﴿لَهُم مَّا يَشَاءُونَ﴾).\n3. **الإظهار الشفوي:** عند بقية الأحرف الـ 26 بدون غنة، وأشد ما يكون عند الواو والفاء لقربهما من مخرج الميم.",
                        "sections": [{"type": "rule", "title": "قاعدة أحكام الميم الساكنة", "content": "الباء: إخفاء، الميم: إدغام، بقية الحروف: إظهار.", "order": 1}],
                        "examples": [{"title": "تطبيق التجويد", "problem": "ما حكم الميم في: ﴿يَعْتَصِم بِاللَّهِ﴾؟", "solution": "إخفاء شفوي مع الغنة لوقوع الباء بعد الميم الساكنة.", "explanation": "حرف الباء هو الحرف الوحيد للإخفاء الشفوي.", "difficulty": "easy", "order": 1}],
                        "exercises": [{"type": "multiple_choice", "question": "كم عدد أحرف الإخفاء الشفوي للميم الساكنة؟", "choices": ["حرف واحد وهو الباء", "حرفان الميم والباء", "ستة أحرف", "خمسة عشر حرفاً"], "correct_answer": "حرف واحد وهو الباء", "explanation": "حرف الباء فقط هو حرف الإخفاء الشفوي.", "difficulty": "easy", "order": 1}],
                        "rag_keywords": "الميم الساكنة, الإخفاء الشفوي, الإدغام الشفوي, الإظهار الشفوي, تجويد القرآن"
                    },
                    {
                        "sort_order": 2,
                        "title": "أحكام المد: المد الأصلي والمد الفرعي بسبب الهمز",
                        "objectives": "أن يفرق الطالب بين المد الطبيعي والمد المتصل والمنفصل والبدل ومقادير مد كل منها.",
                        "content": "# أحكام المد وقواعده\n\n## 1. المد الطبيعي (الأصلي):\nهو الذي لا تقوم ذات الحرف إلا به ولا يتوقف على سبب، ومقداره حركتان (مثل: نوحيها).\n\n## 2. المد الفرعي بسبب الهمز:\n- **المد المتصل:** أن يقع الهمز بعد حرف المد في كلمة واحدة (مثل: ﴿السَّمَاءِ﴾، ﴿جِيءَ﴾)، وحكمه واجب، ومقداره 4 إلى 5 حركات.\n- **المد المنفصل:** أن يقع حرف المد في آخر الكلمة والهمز في أول الكلمة التالية (مثل: ﴿إِنَّا أَعْطَيْنَاكَ﴾)، وحكمه جائز، ومقداره 4 إلى 5 حركات (ويجوز قصره لحركتين في بعض الروايات).\n- **مد البدل:** أن تتقدم الهمزة على حرف المد (مثل: ﴿آمَنُوا﴾، ﴿أُوتُوا﴾)، ومقداره حركتان.",
                        "sections": [{"type": "rule", "title": "مقادير المدود", "content": "المتصل واجب المد 4-5 حركات، المنفصل جائز المد، والبدل حركتان عند حفص.", "order": 1}],
                        "examples": [{"title": "تحديد نوع المد", "problem": "ما نوع المد في كلمة: ﴿جَاءَ﴾؟", "solution": "مد متصل واجب، لوقوع حرف المد والهمز في كلمة واحدة، ويمد 4 أو 5 حركات.", "explanation": "المد المتصل واجب لا يجوز قصره لحركتين.", "difficulty": "easy", "order": 1}],
                        "exercises": [{"type": "multiple_choice", "question": "ما حكم المد المتصل في رواية حفص عن عاصم؟", "choices": ["واجب ويمد 4 إلى 5 حركات", "جائز ويمد حركتين فقط", "لازم ويمد 6 حركات", "مكروه المد"], "correct_answer": "واجب ويمد 4 إلى 5 حركات", "explanation": "المد المتصل حكمه الوجوب ويمد أربع أو خمس حركات.", "difficulty": "easy", "order": 1}],
                        "rag_keywords": "أحكام المد, المد المتصل, المد المنفصل, مد البدل, المد الطبيعي"
                    }
                ]
            },
            {
                "unit_order": 2,
                "title": "الوحدة الثانية: سورة النور - الآداب الأسرية والاجتماعية",
                "description": "تفسير آيات سورة النور في حفظ الأعراض والاستئذان وغض البصر.",
                "lessons": [
                    {
                        "sort_order": 1,
                        "title": "آداب الاستئذان وغض البصر في سورة النور (الآيات 27-31)",
                        "objectives": "أن يستنبط الطالب الأحكام والآداب الإسلامية لحماية خصوصية البيوت وطهارة المجتمع.",
                        "content": "# آداب الاستئذان وغض البصر في سورة النور\n\n## 1. الاستئذان حرمة للبيوت:\nقال تعالى: ﴿يَا أَيُّهَا الَّذِينَ آمَنُوا لَا تَدْخُلُوا بُيُوتًا غَيْرَ بُيُوتِكُمْ حَتَّىٰ تَسْتَأْنِسُوا وَتُسَلِّمُوا عَلَىٰ أَهْلِهَا﴾. شرع الاستئذان من أجل البصر وحفظ عورات المسلمين وخصوصياتهم.\n\n## 2. الأمر بغض البصر:\nقال تعالى: ﴿قُل لِّلْمُؤْمِنِينَ يَغُضُّوا مِنْ أَبْصَارِهِمْ وَيَحْفَظُوا فُرُوجَهُمْ ۚ ذَٰلِكَ أَزْكَىٰ لَهُمْ﴾. غض البصر يورث حلاوة الإيمان ونقاء القلب ويمنع الفتن والفساد الأخلاقي.",
                        "sections": [{"type": "morals", "title": "الحكمة التشريعية", "content": "الاستئذان ثلاثاً، فإن أذن له وإلا فليرجع ولا يغضب إذا قيل له ارجع.", "order": 1}],
                        "examples": [{"title": "استنباط الحكم", "problem": "ما الحكمة الأساسية من تشريع الاستئذان قبل دخول البيوت؟", "solution": "صيانة خصوصية أهل البيت وحفظ عوراتهم من أن تقع عليها الأعين بغير رضاهم.", "explanation": "قال النبي صلى الله عليه وسلم: «إنما جعل الاستئذان من أجل البصر».", "difficulty": "easy", "order": 1}],
                        "exercises": [{"type": "multiple_choice", "question": "كم عدد مرات الاستئذان المشروعة قبل الانصراف؟", "choices": ["ثلاث مرات", "مرة واحدة", "خمس مرات", "سبع مرات"], "correct_answer": "ثلاث مرات", "explanation": "الاستئذان ثلاثاً، فإن أذن لك وإلا فارجع.", "difficulty": "easy", "order": 1}],
                        "rag_keywords": "سورة النور, آداب الاستئذان, غض البصر, حفظ الفروج, التربية الأسرية"
                    }
                ]
            }
        ]
    },
    {
        "part_number": 2,
        "part_title": "الجزء الثاني (الفصل الدراسي الثاني)",
        "book_file": "quran_9.pdf",
        "doc_title": "كتاب القرآن الكريم وعلومه - الجزء الثاني (الفصل الدراسي الثاني)",
        "units": [
            {
                "unit_order": 3,
                "title": "الوحدة الثالثة: أحكام التفخيم والترقيق والمد اللازم",
                "description": "أحكام تفخيم وترقيق الراء ولام لفظ الجلالة، وأحكام المد اللازم الكلمي والحرفي.",
                "lessons": [
                    {
                        "sort_order": 1,
                        "title": "أحكام التفخيم والترقيق في الراء ولام لفظ الجلالة",
                        "objectives": "أن يتعرف الطالب على حالات تفخيم الراء وترقيقها، وتفخيم لام لفظ الجلالة بعد الفتح والضم وترقيقها بعد الكسر.",
                        "content": "# أحكام التفخيم والترقيق\n\n## 1. تفخيم وترقيق الراء:\n- **تفخم الراء:** إذا كانت مفتوحة (رَبَّنا) أو مضمومة (رُسُلنا)، أو ساكنة بعد فتح أو ضم.\n- **ترقق الراء:** إذا كانت مكسورة (رِزْقاً)، أو ساكنة بعد كسر أصلي وليس بعدها حرف استعلاء.\n\n## 2. لام لفظ الجلالة (الله):\n- **تفخم:** إذا سبقت بفتح (قَالَ اللَّهُ) أو بضم (نَصْرُ اللَّهِ).\n- **ترقق:** إذا سبقت بكسر (بِسْمِ اللَّهِ)، أو بتنوين.",
                        "sections": [{"type": "rule", "title": "قاعدة التفخيم والترقيق", "content": "الحركات تحدد التفخيم (الفتحة والضمة للتفخيم، والكسرة للترقيق).", "order": 1}],
                        "examples": [{"title": "حكم الراء", "problem": "ما حكم الراء في كلمة: ﴿فِرْعَوْنَ﴾؟", "solution": "مرققة، لأن الراء ساكنة وما قبلها مكسور وليس بعدها حرف استعلاء.", "explanation": "الكسر الأصلي يوجب ترقيق الراء.", "difficulty": "medium", "order": 1}],
                        "exercises": [{"type": "multiple_choice", "question": "ما حكم لام لفظ الجلالة في قوله تعالى: ﴿بِسْمِ اللَّهِ﴾؟", "choices": ["مرققة لوقوعها بعد كسر", "مفخمة لوقوعها بعد كسر", "مفخمة دائماً", "يجوز فيها الوجهان"], "correct_answer": "مرققة لوقوعها بعد كسر", "explanation": "ترقق لام لفظ الجلالة إذا سبقت بكسر مثل ميم (بسمِ).", "difficulty": "easy", "order": 1}],
                        "rag_keywords": "تفخيم الراء, ترقيق الراء, لام لفظ الجلالة, أحكام التجويد, القرآن الكريم"
                    },
                    {
                        "sort_order": 2,
                        "title": "المد اللازم الكلمي والحرفي ومقداره",
                        "objectives": "أن يميز الطالب بين المد اللازم الكلمي والحرفي (المثقل والمخفف) ويمده ست حركات لزوماً.",
                        "content": "# المد اللازم وأنواعه\n\n## 1. تعريف المد اللازم:\nهو أن يأتي بعد حرف المد حرف ساكن سكوناً أصلياً وصلاً ووقفاً، ومقداره 6 حركات لزوماً لجميع القراء.\n\n## 2. أقسام المد اللازم:\n1. **كلمي مثقل:** بعد حرف المد حرف مشدد في كلمة (مثل: ﴿الضَّالِّينَ﴾، ﴿الحَاقَّةُ﴾).\n2. **كلمي مخفف:** بعد حرف المد سكون غير مشدد في كلمة (مثل: ﴿آلْآنَ﴾ في سورة يونس).\n3. **حرفي مثقل:** في فواتح السور إذا أدغم الحرف فيما بعده (مثل: اللام في ﴿الم﴾).\n4. **حرفي مخفف:** في فواتح السور إذا لم يدغم (مثل: الميم في ﴿الم﴾، ﴿ق﴾، ﴿ص﴾).",
                        "sections": [{"type": "rule", "title": "مقدار المد اللازم", "content": "يمد المد اللازم بجميع أنواعه 6 حركات مشبعة لزوماً.", "order": 1}],
                        "examples": [{"title": "نوع المد اللازم", "problem": "ما نوع المد في كلمة: ﴿الصَّاخَّةُ﴾؟", "solution": "مد لازم كلمي مثقل، لأن بعد حرف المد حرفاً مشدداً في كلمة واحدة، ويمد 6 حركات لزوماً.", "explanation": "الإدغام يجعله مثقلاً.", "difficulty": "medium", "order": 1}],
                        "exercises": [{"type": "multiple_choice", "question": "كم حركة يمد المد اللازم لزوماً؟", "choices": ["6 حركات", "حركتان", "4 حركات", "3 حركات"], "correct_answer": "6 حركات", "explanation": "المد اللازم يمد ست حركات مشبعة بلا خلاف.", "difficulty": "easy", "order": 1}],
                        "rag_keywords": "المد اللازم, كلمي مثقل, كلمي مخفف, حرفي مثقل, فواتح السور"
                    }
                ]
            },
            {
                "unit_order": 4,
                "title": "الوحدة الرابعة: سورة الحجرات - الآداب والأخوة الإسلامية",
                "description": "تفسير سورة الحجرات في التثبت من الأخبار والنهي عن السخرية والغيبة وإصلاح ذات البين.",
                "lessons": [
                    {
                        "sort_order": 1,
                        "title": "التثبت من الأخبار والأخوة والنهي عن الغيبة (سورة الحجرات 6-12)",
                        "objectives": "أن يستوعب الطالب قواعد التثبت من الشائعات وقيم الأخوة والنهي عن السخرية والتجسس والغيبة.",
                        "content": "# آداب المجتمع الإسلامي في سورة الحجرات\n\n## 1. التثبت من الأنباء:\nقال تعالى: ﴿يَا أَيُّهَا الَّذِينَ آمَنُوا إِن جَاءَكُمْ فَاسِقٌ بِنَبَإٍ فَتَبَيَّنُوا أَن تُصِيبُوا قَوْمًا بِجَهَالَةٍ فَتُصْبِحُوا عَلَىٰ مَا فَعَلْتُمْ نَادِمِينَ﴾. واجب المسلم التحري والتثبت قبل نقل الأخبار لدرء الفتن والشائعات.\n\n## 2. الأخوة والإصلاح بين المؤمنين:\n﴿إِنَّمَا الْمُؤْمِنُونَ إِخْوَةٌ فَأَصْلِحُوا بَيْنَ أَخَوَيْكُمْ﴾.\n\n## 3. محرمات السلوك الاجتماعي:\n- النهي عن السخرية واللمز والتنابز بالألقاب.\n- اجتناب كثير من الظن السيئ.\n- تحريم التجسس وتتبع عورات الناس.\n- تحريم الغيبة وشبهها القرآن بأكل لحم الأخ ميتاً: ﴿أَيُحِبُّ أَحَدُكُمْ أَن يَأْكُلَ لَحْمَ أَخِيهِ مَيْتًا فَكَرِهْتُمُوهُ﴾.",
                        "sections": [{"type": "values", "title": "ميثاق الأخلاق الإسلامية", "content": "سورة الحجرات تسمى سورة الأخلاق والآداب الرفيعة التي تحفظ للمجتمع نقاءه ووحدته.", "order": 1}],
                        "examples": [{"title": "النهي القرآني", "problem": "بماذا شبه القرآن الكريم من يغتاب أخاه المسلم؟", "solution": "شبهه بمن يأكل لحم أخيه وهو ميت، في أبشع صورة للتقبيح والتنفير من هذه الجريمة.", "explanation": "لبيان عظم حرمة عرض المسلم.", "difficulty": "easy", "order": 1}],
                        "exercises": [{"type": "multiple_choice", "question": "ما الواجب الشرعي عند سماع خبر من مصدر غير موثوق به بحسب الآية؟", "choices": ["التبيّن والتثبت قبل الحكم أو النشر", "نشر الخبر فوراً", "تصديقه بلا تردد", "اتهام الناس مباشرة"], "correct_answer": "التبيّن والتثبت قبل الحكم أو النشر", "explanation": "أمر الله تعالى بالتبيّن والتثبت منعاً للوقوع في ظلم الأبرياء والندم.", "difficulty": "easy", "order": 1}],
                        "rag_keywords": "سورة الحجرات, التثبت من الأخبار, الأخوة الإسلامية, النهي عن الغيبة, التجسس"
                    }
                ]
            }
        ]
    }
]

print("English and Quran curriculum definitions ready.")

# =============================================================================
# 3. التربية الإسلامية للصف التاسع (islam_9_1.pdf & islam_9_2.pdf)
# =============================================================================
ISLAMIC_CURRICULUM = [
    {
        "part_number": 1,
        "part_title": "التربية الإسلامية - الجزء الأول",
        "book_file": "islam_9_1.pdf",
        "doc_title": "كتاب التربية الإسلامية - الجزء الأول",
        "units": [
            {
                "unit_order": 1,
                "title": "الوحدة الأولى: مجال الإيمان (العقيدة الإسلامية)",
                "description": "أركان الإيمان، الإيمان باليوم الآخر والبعث والحساب والجزاء العادل.",
                "lessons": [
                    {
                        "sort_order": 1,
                        "title": "الإيمان باليوم الآخر وأثره في سلوك المسلم",
                        "objectives": "أن يدرك الطالب حقيقة اليوم الآخر ومراحله وأثره الإيجابي في الاستقامة ومراقبة الله تعالى.",
                        "content": "# الإيمان باليوم الآخر وأثره في السلوك\n\n## 1. مكانة الإيمان باليوم الآخر:\nهو الركن الخامس من أركان الإيمان الستة، ولا يصح إيمان عبد بدونه. قال تعالى: ﴿وَبِالْآخِرَةِ هُمْ يُوقِنُونَ﴾.\n\n## 2. مراحل اليوم الآخر:\n- البعث والنشور: إحياء الموتى وخروجهم من القبور.\n- الحشر: جمع الخلائق في أرض المحشر للحساب.\n- الحساب والميزان وتطاير الصحف: ينال كل إنسان جزاء ما قدم.\n- الصراط والجنة والنار: المستقر الأبدي للمؤمنين الصالحين والكافرين الظالمين.\n\n## 3. أثر الإيمان باليوم الآخر في الحياة:\n1. يدفع المسلم للعمل الصالح ومراقبة الله في السر والعلن.\n2. يمنع من الظلم وأكل أموال الناس بالباطل.\n3. يبعث الطمأنينة والصبر عند الشدائد لعلمه أن الحقوق ستوفى عند الله.",
                        "sections": [{"type": "concept", "title": "العدالة الإلهية المطلقة", "content": "اليوم الآخر هو يوم إنصاف المظلومين ومجازاة المحسنين وإقامة ميزان القسط الأبدي.", "order": 1}],
                        "examples": [{"title": "الأثر السلوكي", "problem": "كيف يؤثر الإيمان باليوم الآخر على نزاهة الموظف وأمانته؟", "solution": "يجعله يستشعر رقابة الله في عمله ويمتنع عن الرشوة والتقصير لعلمه بأنه سيحاسب على كل صغيرة وكبيرة.", "explanation": "الوازع الديني أقوى حافز للنزاهة والإخلاص.", "difficulty": "easy", "order": 1}],
                        "exercises": [{"type": "multiple_choice", "question": "ما الركن الخامس من أركان الإيمان الستة؟", "choices": ["الإيمان باليوم الآخر", "الإيمان بالملائكة", "الإيمان بالقدر", "الإيمان بالكتب"], "correct_answer": "الإيمان باليوم الآخر", "explanation": "أركان الإيمان: الإيمان بالله وملائكته وكتبه ورسله واليوم الآخر وبالقدر خيره وشره.", "difficulty": "easy", "order": 1}],
                        "rag_keywords": "التربية الإسلامية, الإيمان باليوم الآخر, البعث والحساب, أثر الإيمان في السلوك"
                    }
                ]
            },
            {
                "unit_order": 2,
                "title": "الوحدة الثانية: مجال الحديث الشريف والأخلاق",
                "description": "دراسة أحاديث طلب العلم، الصدق والأمانة، وحرمة دم المسلم وماله وعرضه.",
                "lessons": [
                    {
                        "sort_order": 1,
                        "title": "حديث حرمة المسلم وأخوة الإيمان",
                        "objectives": "أن يستشعر الطالب حرمة دم المسلم وماله وعرضه ودعوة النبي لسلامة الصدور.",
                        "content": "# حديث حرمة المسلم\n\nعن أبي هريرة رضي الله عنه قال: قال رسول الله صلى الله عليه وسلم: «كُلُّ الْمُسْلِمِ عَلَى الْمُسْلِمِ حَرَامٌ: دَمُهُ، وَمَالُهُ، وَعِرْضُهُ».\n\n## الدلالات والأحكام:\n1. تحريم الاعتداء على الأنفس بغير حق.\n2. تحريم أكل أموال الناس بالباطل أو السرقة أو الغش.\n3. صيانة الأعراض من الغيبة والنميمة والقذف.",
                        "sections": [{"type": "hadith", "title": "شرح الحديث", "content": "الأخوة الإيمانية توجب التراحم والنصرة وحرمة المسلم أعظم عند الله من حرمة الكعبة.", "order": 1}],
                        "examples": [{"title": "التطبيق العملي", "problem": "ما هي الكليات الثلاث المحرمة في الحديث؟", "solution": "الدم والمال والعرض.", "explanation": "أهم مقاصد الشريعة الإسلامية.", "difficulty": "easy", "order": 1}],
                        "exercises": [{"type": "multiple_choice", "question": "ما حكم ترويج الشائعات والطعن في أعراض الناس في ميزان الإسلام؟", "choices": ["حرام ومن كبائر الذنوب", "مباح للترفيه", "مكروه فقط", "جائز في الخلافات"], "correct_answer": "حرام ومن كبائر الذنوب", "explanation": "عرض المسلم محرم شرعاً والطعن فيه اعتداء على كليات الإسلام.", "difficulty": "easy", "order": 1}],
                        "rag_keywords": "الحديث الشريف, حرمة المسلم, دمه وماله وعرضه, أخوة الإيمان"
                    }
                ]
            },
            {
                "unit_order": 3,
                "title": "الوحدة الثالثة: مجال الفقه الإسلامي",
                "description": "أحكام صلاة الجماعة والجمعة، وصلاة العيدين والكسوف والاستسقاء.",
                "lessons": [
                    {
                        "sort_order": 1,
                        "title": "صلاة الجماعة والجمعة وفضلها وأحكامها",
                        "objectives": "أن يتعرف الطالب على فضل صلاة الجماعة وشروط صحة صلاة الجمعة وآدابها.",
                        "content": "# صلاة الجماعة والجمعة\n\n## 1. فضل صلاة الجماعة:\nصلاة الجماعة تفضل صلاة الفذ (المنفرد) بسبع وعشرين درجة. وهي مظهر من مظاهر وحدة المسلمين والمساواة بينهم.\n\n## 2. صلاة الجمعة:\n- فرض عين على كل مسلم ذكر حر مكلف مقيم قادر.\n- تتكون من خطبتين وركعتين يجهر فيهما الإمام بالقراءة.\n- **من آدابها:** الاغتسال، التطيب، لبس أحسن الثياب، التبكير إلى المسجد، والإنصات للخطيب وعدم اللغو.",
                        "sections": [{"type": "fiqh", "title": "أحكام الجمعة", "content": "من تكلم والإمام يخطب فقد لغا ومن لغا فلا جمعة له.", "order": 1}],
                        "examples": [{"title": "حكم فقهي", "problem": "ما فضل صلاة الجماعة مقارنة بصلاة الفرد؟", "solution": "تفضلها بسبع وعشرين درجة في الأجر والثواب.", "explanation": "كما ورد في الحديث الصحيح المتفق عليه.", "difficulty": "easy", "order": 1}],
                        "exercises": [{"type": "multiple_choice", "question": "بكم درجة تفضل صلاة الجماعة صلاة الفرد؟", "choices": ["بـ 27 درجة", "بـ 10 درجات", "بـ 5 درجات", "بدرجة واحدة"], "correct_answer": "بـ 27 درجة", "explanation": "صلاة الجماعة تفضل صلاة الفذ بسبع وعشرين درجة.", "difficulty": "easy", "order": 1}],
                        "rag_keywords": "صلاة الجماعة, صلاة الجمعة, آداب الجمعة, الفقه الإسلامي, 27 درجة"
                    }
                ]
            },
            {
                "unit_order": 4,
                "title": "الوحدة الرابعة: مجال السيرة النبوية العطرة",
                "description": "الهجرة النبوية المباركة وبناء المجتمع المدني، ووثيقة المدينة وغزوة بدر الكبرى.",
                "lessons": [
                    {
                        "sort_order": 1,
                        "title": "الهجرة النبوية وأسس بناء الدولة الإسلامية في المدينة",
                        "objectives": "أن يستخلص الطالب الدروس العقدية والتنظيمية من الهجرة النبوية وبناء المسجد والمؤاخاة ووثيقة المدينة.",
                        "content": "# الهجرة وبناء الدولة الإسلامية\n\n## 1. أسس بناء المجتمع في المدينة:\n1. **بناء المسجد النبوي الشريف:** مركزاً للعبادة والشورى والتعليم والقيادة.\n2. **المؤاخاة بين المهاجرين والأنصار:** ضرب الأنصار أروع أمثلة الإيثار والبذل.\n3. **وثيقة المدينة المنورة:** أول دستور مدني ينظم التعايش السلمي وحقوق المواطنة بين المسلمين واليهود وسائر سكان المدينة.\n\n## 2. الدروس المستفادة:\n- التخطيط والأخذ بالأسباب مع التوكل التام على الله.\n- وحدة الصف والتعايش السلمي ركيزة استقرار المجتمعات.",
                        "sections": [{"type": "sira", "title": "وثيقة المدينة كدستور إنساني", "content": "أقرت وثيقة المدينة حرية الاعتقاد والتعاون المشترك في الدفاع عن الوطن ضد أي عدوان خارجي.", "order": 1}],
                        "examples": [{"title": "الدلالة القيادية", "problem": "ما الركيزة الأولى التي بدأ بها رسول الله ﷺ فور وصوله المدينة؟", "solution": "بناء المسجد النبوي الشريف ليكون مركز الإشعاع الروحي والتعليمي والقيادي للأمة.", "explanation": "المسجد قلب المجتمع الإسلامي النابض.", "difficulty": "easy", "order": 1}],
                        "exercises": [{"type": "multiple_choice", "question": "ما الوثيقة التاريخية التي وضعها النبي ﷺ لتنظيم التعايش بين سكان المدينة المنورة؟", "choices": ["وثيقة المدينة", "صلح الحديبية", "حلف الفضول", "بيعة العقبة"], "correct_answer": "وثيقة المدينة", "explanation": "وثيقة المدينة المنورة تعتبر أول دستور ينظم الحقوق والواجبات والمواطنة المشتركة.", "difficulty": "easy", "order": 1}],
                        "rag_keywords": "الهجرة النبوية, بناء المسجد, المؤاخاة, وثيقة المدينة, السيرة النبوية"
                    }
                ]
            }
        ]
    },
    {
        "part_number": 2,
        "part_title": "التربية الإسلامية - الجزء الثاني",
        "book_file": "islam_9_2.pdf",
        "doc_title": "كتاب التربية الإسلامية - الجزء الثاني",
        "units": [
            {
                "unit_order": 5,
                "title": "الوحدة الخامسة: مجال الإيمان (الإيمان قول وعمل)",
                "description": "الإيمان قول وعمل، الشهادتان، الولاء والبراء، والنفاق وخطر الكفر بالطاغوت.",
                "lessons": [
                    {
                        "sort_order": 1,
                        "title": "الإيمان قول وعمل وأثره في حياة الفرد والمجتمع",
                        "objectives": "أن يتعرف الطالب على حقيقة الإيمان وتكامله بين تصديق القلب وقول اللسان وعمل الجوارح.",
                        "content": "# الإيمان قول وعمل\n\n## 1. حقيقة الإيمان عند أهل الحق:\nالإيمان ليس مجرد أمنية بالقلب ولا كلمة باللسان فحسب، بل هو: **تصديق بالجنان (القلب)، وقول باللسان، وعمل بالأركان (الجوارح)**؛ يزيد بالطاعة وينقص بالمعصية.\n\n## 2. ثمار الإيمان في الحياة:\n- الطمأنينة والسكينة وراحة البال.\n- الاستقامة والشجاعة ورفض الظلم والتبعية لغير الله.\n- التكافل والتراحم والتعاون على البر والتقوى بين أفراد المجتمع.",
                        "sections": [{"type": "aqeedah", "title": "أركان الإيمان الثلاثة", "content": "القلب يصدق، واللسان يقر، والجوارح تعمل بمقتضى الأوامر والنواهي الشرعية.", "order": 1}],
                        "examples": [{"title": "تكامل الإيمان", "problem": "هل يكفي التلفظ بالشهادتين دون أداء الصلاة والعمل الصالح ليكون الإيمان كاملاً؟", "solution": "لا، لأن العمل ركن أساسي في الإيمان، والإيمان الحقيقي يثمر عملاً صالحاً والتزاماً بأوامر الله.", "explanation": "الإيمان قول وعمل.", "difficulty": "easy", "order": 1}],
                        "exercises": [{"type": "multiple_choice", "question": "ما هو التعريف الشرعي الصحيح للإيمان؟", "choices": ["تصديق بالقلب وقول باللسان وعمل بالجوارح", "قول باللسان فقط", "أمنيات في النفس دون عمل", "معرفة بالقلب دون طاعة"], "correct_answer": "تصديق بالقلب وقول باللسان وعمل بالجوارح", "explanation": "الإيمان مركب متكامل من الاعتقاد القلبي والإقرار اللساني والعمل الصالح بالجوارح.", "difficulty": "easy", "order": 1}],
                        "rag_keywords": "الإيمان قول وعمل, العقيدة, زيادة الإيمان, ثمار الإيمان, التربية الإسلامية ج2"
                    },
                    {
                        "sort_order": 2,
                        "title": "الولاء والبراء والنفاق ومظاهره",
                        "objectives": "أن يميز الطالب بين ولاء المؤمنين لأولياء الله والبراءة من أعداء الدين، ويتعرف على خطر النفاق.",
                        "content": "# الولاء والبراء والنفاق\n\n## 1. الولاء والبراء:\n- **الولاء:** محبة الله ورسوله والمؤمنين ونصرتهم وتأييدهم.\n- **البراء:** بغض الكفر والشرك وأعداء الله ومعاداتهم والبراءة من أفعالهم المنكرة.\n\n## 2. النفاق وعلاماته:\nالنفاق هو إظهار الإسلام وإبطان الكفر أو الخيانة. قال ﷺ: «آيَةُ الْمُنَافِقِ ثَلَاثٌ: إِذَا حَدَّثَ كَذَبَ، وَإِذَا وَعَدَ أَخْلَفَ، وَإِذَا اؤْتُمِنَ خَانَ».\n- المنافقون هم أشد الناس خطراً على الأمة الإسلامية لأنهم يطعنونها من الداخل.",
                        "sections": [{"type": "warning", "title": "خطر النفاق", "content": "المنافقون في الدرك الأسفل من النار لخداعهم وغدرهم بالمؤمنين.", "order": 1}],
                        "examples": [{"title": "علامات المنافق", "problem": "اذكر اثنتين من علامات المنافق كما بينها الحديث الشريف.", "solution": "إذا حدث كذب، وإذا وعد أخلف، وإذا اؤتمن خان.", "explanation": "تنبيه للمسلم للحذر من هذه الصفات المذمومة.", "difficulty": "easy", "order": 1}],
                        "exercises": [{"type": "multiple_choice", "question": "أي من الخصال التالية من صفات المنافقين التي حذر منها النبي ﷺ؟", "choices": ["الخيانة عند الأمانة وإخلاف الوعد", "الصدق في الحديث", "الوفاء بالعهود", "أداء الأمانات لأهلها"], "correct_answer": "الخيانة عند الأمانة وإخلاف الوعد", "explanation": "المنافق يخون إذا اؤتمن ويخلف إذا وعد ويكذب إذا حدث.", "difficulty": "easy", "order": 1}],
                        "rag_keywords": "الولاء والبراء, النفاق, آية المنافق ثلاث, الكفر بالطاغوت, التربية الإسلامية ج2"
                    }
                ]
            },
            {
                "unit_order": 6,
                "title": "الوحدة السادسة: مجال الحديث الشريف (الدعوة إلى الخير والعمل)",
                "description": "أحاديث الدعوة إلى الخير، فضل السعي والعمل، الكسب الحلال واغتنام الوقت.",
                "lessons": [
                    {
                        "sort_order": 1,
                        "title": "حديث فضل العمل والسعي والكسب الحلال",
                        "objectives": "أن يتعرف الطالب على قيمة الكسب من عمل اليد والاستغناء عن سؤال الناس.",
                        "content": "# فضل العمل والكسب الحلال\n\nعن المقدام رضي الله عنه عن رسول الله ﷺ قال: «مَا أَكَلَ أَحَدٌ طَعَامًا قَطُّ خَيْرًا مِنْ أَنْ يَأْكُلَ مِنْ عَمَلِ يَدِهِ، وَإِنَّ نَبِيَّ اللَّهِ دَاوُدَ عَلَيْهِ السَّلَامُ كَانَ يَأْكُلُ مِنْ عَمَلِ يَدِهِ».\n\n## التوجيهات النبوية:\n- الإسلام دين العمل والإنتاج وينهى عن التواكل والكسل والبطالة.\n- كان جميع الأنبياء أصحاب مهن وحرف (فرعوا الغنم وصنعوا الدروع والنجارة).\n- الكسب الحلال يبارك الله فيه ويستجيب به الدعاء.",
                        "sections": [{"type": "hadith_concept", "title": "شرف المهنة", "content": "المهن الحرفية واليدوية والزراعية شرف لأصحابها وسبيل لعزة الأوطان.", "order": 1}],
                        "examples": [{"title": "قدوة الأنبياء", "problem": "ما هي المهنة التي كان نبي الله داود عليه السلام يأكل من كسبها؟", "solution": "كان يصنع الدروع الحديدية المقواة (الحدادة) ويبيعها ليأكل من عمل يده.", "explanation": "رغم أنه كان ملكاً ونبياً.", "difficulty": "easy", "order": 1}],
                        "exercises": [{"type": "multiple_choice", "question": "ما أفضل طعام يأكله المسلم كما وصفه الرسول ﷺ؟", "choices": ["ما كان من كسب وعمل يده", "ما جمعه بغير تعب", "ما سأله من الناس", "ما ورثه دون عمل"], "correct_answer": "ما كان من كسب وعمل يده", "explanation": "خير الطعام ما كان بكسب اليد وعرق الجبين الحلال.", "difficulty": "easy", "order": 1}],
                        "rag_keywords": "الحديث الشريف, عمل اليد, الكسب الحلال, نبي الله داود, إتقان العمل"
                    }
                ]
            },
            {
                "unit_order": 7,
                "title": "الوحدة السابعة: مجال الفقه الإسلامي (الأطعمة والأيمان والنذور)",
                "description": "أحكام الأطعمة والأشربة واللباس وخصال الفطرة، وأحكام الأيمان والنذور واللقطة.",
                "lessons": [
                    {
                        "sort_order": 1,
                        "title": "الأطعمة والأشربة وآدابها وأحكام الذبائح",
                        "objectives": "أن يتقن الطالب أحكام الحلال والحرام في المأكولات وشروط التذكية الشرعية وآداب الأكل والشرب.",
                        "content": "# أحكام الأطعمة والأشربة\n\n## 1. الأصل في الأطعمة:\nالأصل في الأطعمة والأشربة الإباحة والحل، إلا ما نص الشرع على تحريمه لضرره وخُبثه (الميتة، الدم المسفوح، لحم الخنزير، وما أهل لغير الله به، والخمر والمخدرات).\n\n## 2. شروط الذكاة الشرعية (الذبح):\n1. أن يكون الذابح مسلماً أو كتابياً عاقلاً.\n2. التسمية عند الذبح («بسم الله والله أكبر»).\n3. الذبح بآلة حادة قاطعة.\n4. قطع الحلقوم والمريء والودجين.\n\n## 3. آداب الأكل والشرب:\nالتسمية في أوله، والأكل باليمين ومما يليه، وحمد الله في آخره.",
                        "sections": [{"type": "rules", "title": "شروط الذبح الحلال", "content": "لا تؤكل الميتة ولا المنخنقة ولا الموقوذة ولا ما ذبح لغير وجه الله.", "order": 1}],
                        "examples": [{"title": "حكم الذبيحة", "problem": "ما حكم أكل شاة ماتت خنقاً دون ذبح شرعي؟", "solution": "محرمة، لأنها ميتة منخنقة ولم تذكَّ الذكاة الشرعية.", "explanation": "حرم الله الميتة بنص القرآن الكريم.", "difficulty": "easy", "order": 1}],
                        "exercises": [{"type": "multiple_choice", "question": "ما هو الأصل العام في الأطعمة والأشربة في الشريعة الإسلامية؟", "choices": ["الإباحة والحل إلا ما دل الدليل على تحريمه", "التحريم حتى يثبت الحل", "الكراهة دائماً", "التوقف"], "correct_answer": "الإباحة والحل إلا ما دل الدليل على تحريمه", "explanation": "القاعدة الفقهية: الأصل في الأشياء والأطعمة الطاهرة الإباحة.", "difficulty": "easy", "order": 1}],
                        "rag_keywords": "الأطعمة والأشربة, الذكاة الشرعية, الميتة, آداب الأكل, الفقه الإسلامي ج2"
                    }
                ]
            },
            {
                "unit_order": 8,
                "title": "الوحدة الثامنة: مجال السيرة النبوية (صلح الحديبية وفتح مكة ووفاة الرسول)",
                "description": "صلح الحديبية، فتح مكة الأعظم، معركة حنين، غزوة تبوك، حجة الوداع وانتقال النبي ﷺ إلى الرفيق الأعلى.",
                "lessons": [
                    {
                        "sort_order": 1,
                        "title": "صلح الحديبية وفتح مكة الأعظم (8 هـ)",
                        "objectives": "أن يستخلص الطالب حكمة النبي ﷺ في صلح الحديبية وأسباب فتح مكة ومبدأ العفو عند المقدرة.",
                        "content": "# صلح الحديبية وفتح مكة\n\n## 1. صلح الحديبية (6 هـ):\nكان فتحاً مبيناً وهيأ لنشر الدعوة ومخاطبة ملوك العالم بالدخول في الإسلام، ودخل في الإسلام خلال سنتين أضعاف من دخلوا فيه من قبل.\n\n## 2. فتح مكة الأعظم (8 هـ):\n- **السبب:** نقض قريش للعهد بمساعدة بني بكر ضد خزاعة حليفة المسلمين.\n- **الفتح والتطهير:** دخل النبي ﷺ مكة خاشعاً لله، وحطم 360 صنماً حول الكعبة وهو يتلو: ﴿وَقُلْ جَاءَ الْحَقُّ وَزَهَقَ الْبَاطِلُ ۚ إِنَّ الْبَاطِلَ كَانَ زَهُوقًا﴾.\n- **العفو النبوي الشامل:** «اذهبوا فأنتم الطلقاء».",
                        "sections": [{"type": "leadership", "title": "دروس العفو والتواضع", "content": "العفو عند المقدرة من شيم العظماء، ومكن للإسلام في قلوب أهل مكة وشبه الجزيرة العربية.", "order": 1}],
                        "examples": [{"title": "الوفاء بالعهود", "problem": "ما الذي ترتب على نقض قريش لصلح الحديبية؟", "solution": "سقوط الهدنة وخروج جيش المسلمين لفتح مكة المكرمة وتطهير بيت الله الحرام.", "explanation": "الإسلام يوجب الوفاء بالعهود ولا يقبل الغدر.", "difficulty": "easy", "order": 1}],
                        "exercises": [{"type": "multiple_choice", "question": "ما الكلمة الخالدة التي قالها النبي ﷺ لأهل مكة يوم الفتح؟", "choices": ["اذهبوا فأنتم الطلقاء", "اليوم يوم الملحمة", "لا صلح بيننا", "سأنفيكم من مكة"], "correct_answer": "اذهبوا فأنتم الطلقاء", "explanation": "ضرب النبي ﷺ أروع مثل تاريخي في العفو العام والتسامح.", "difficulty": "easy", "order": 1}],
                        "rag_keywords": "صلح الحديبية, فتح مكة, اذهبوا فأنتم الطلقاء, تحطيم الأصنام, السيرة ج2"
                    }
                ]
            }
        ]
    }
]

# =============================================================================
# 4. التاريخ للصف التاسع (history_9_1.pdf & history_9_2.pdf)
# =============================================================================
HISTORY_CURRICULUM = [
    {
        "part_number": 1,
        "part_title": "التاريخ - الجزء الأول",
        "book_file": "history_9_1.pdf",
        "doc_title": "كتاب التاريخ - الجزء الأول",
        "units": [
            {
                "unit_order": 1,
                "title": "الوحدة الأولى: الدويلات المستقلة في اليمن في العصر الإسلامي",
                "description": "قيام الدويلات اليمنية المستقلة: الزيادية والصليحية والرسولية وازدهار العمارة والعلم.",
                "lessons": [
                    {
                        "sort_order": 1,
                        "title": "الدولة الصليحية ودور الملكة أروى بنت أحمد الصليحي",
                        "objectives": "أن يتعرف الطالب على تأسيس الدولة الصليحية ونقل العاصمة إلى جبلة وإنجازات الحرة الملكة أروى.",
                        "content": "# الدولة الصليحية والملكة أروى بنت أحمد\n\n## 1. نشأة الدولة الصليحية:\nأسسها علي بن محمد الصليحي في القرن الخامس الهجري (439هـ)، ووحد اليمن تحت راية واحدة من صنعاء إلى عدن وحضرموت.\n\n## 2. عهد الملكة أروى بنت أحمد الصليحي (السيدة الحرة):\n- حكمت قرابة نصف قرن، وكانت حاكمة حكيمة قديرة.\n- نقلت عاصمة الدولة من صنعاء إلى مدينة **جِبلة** لخصوبة أراضيها وموقعها الحصين.\n- شقت الطرق المعبدة وبنت الجسور وأصلحت المدرجات الزراعية.\n- وسعت الجامع الكبير بصنعاء وجامع جبلة ووقفت الأوقاف الكثيرة على العلم وطلاب العلم.",
                        "sections": [{"type": "history_heritage", "title": "جبلة عاصمة العلم", "content": "دار العز وجامع السيدة أروى بجبلة معلمان تاريخيان بارزان يجسدان ازدهار تلك الحقبة.", "order": 1}],
                        "examples": [{"title": "إنجازات الملكة أروى", "problem": "إلى أي مدينة نقلت الملكة أروى عاصمة دولتها؟ ولماذا؟", "solution": "نقلتها إلى مدينة جِبلة (في محافظة إب حالياً) لموقعها الاستراتيجي الحصين وخصوبة أراضيها الزراعية.", "explanation": "موقع جغرافي واقتصادي ملائم.", "difficulty": "easy", "order": 1}],
                        "exercises": [{"type": "multiple_choice", "question": "ما هي المدينة التي اتخذتها الملكة أروى بنت أحمد الصليحي عاصمة لدولتها؟", "choices": ["جِبلة", "زبيد", "صعدة", "تعز"], "correct_answer": "جِبلة", "explanation": "اتخذت الملكة أروى مدينة جبلة عاصمة للدولة الصليحية.", "difficulty": "easy", "order": 1}],
                        "rag_keywords": "تاريخ اليمن, الدولة الصليحية, الملكة أروى بنت أحمد, جبلة, علي بن محمد الصليحي"
                    },
                    {
                        "sort_order": 2,
                        "title": "الدولة الرسولية والنهضة العلمية والمعمارية في اليمن",
                        "objectives": "أن يستعرض الطالب ازدهار الزراعة والعمارة والمدارس الإسلامية في عهد بني رسول في تعز وزبيد.",
                        "content": "# الدولة الرسولية في اليمن (626 - 858 هـ)\n\n## 1. مكانة الدولة الرسولية:\nتعتبر أطول الدول الإسلامية حكماً في اليمن وأعظمها ازدهاراً في مجالات العلم والعمارة والزراعة، واتخذت من مدينة **تعز** عاصمة لها.\n\n## 2. الإنجازات العلمية والثقافية:\n- كان ملوك بني رسول علماء وألفوا كتباً في الطب والفلك والزراعة واللغة (مثل الملك الأشرف إسماعيل والملك المظفر).\n- بنوا المدارس الشهيرة كالمدرسة الأشرفية والمظفرية والمعتبية في تعز، والتي لا تزال شواهدها المعمارية قائمة حتى اليوم بمآذنها وقبابها البيضاء الفريدة.\n- ازدهرت حركة التجارة البحرية والأسطول اليمني عبر ميناء عدن ومخا.",
                        "sections": [{"type": "civilization", "title": "المدرسة الأشرفية", "content": "تعد درة العمارة الرسولية بمئذنتيها الرشيقتين وزخارفها الجصية الملونة.", "order": 1}],
                        "examples": [{"title": "معالم تعز التاريخية", "problem": "اذكر اثنين من أشهر المعالم المعمارية الرسولية في تعز.", "solution": "المدرسة الأشرفية، والمدرسة المظفرية.", "explanation": "مؤسسات تعليمية ودينية شيدها ملوك بني رسول.", "difficulty": "easy", "order": 1}],
                        "exercises": [{"type": "multiple_choice", "question": "ما المدينة التي اتخذها ملوك الدولة الرسولية عاصمة لدولتهم؟", "choices": ["تعز", "المكلا", "مأرب", "ذمار"], "correct_answer": "تعز", "explanation": "كانت تعز الحاضرة السياسية والثقافية لدولة بني رسول.", "difficulty": "easy", "order": 1}],
                        "rag_keywords": "الدولة الرسولية, تعز, المدرسة الأشرفية, المظفرية, تاريخ اليمن الإسلامي"
                    }
                ]
            },
            {
                "unit_order": 2,
                "title": "الوحدة الثانية: اليمن في العصر العثماني والمقاومة الوطنية",
                "description": "الوجود العثماني الأول والثاني في اليمن، وبسالة اليمنيين في مقاومة السيطرة الأجنبية.",
                "lessons": [
                    {
                        "sort_order": 1,
                        "title": "المقاومة اليمنية للوجود العثماني وصمود الشعب اليمني",
                        "objectives": "أن يتعرف الطالب على أسباب الوجود العثماني الأول ومقاومة اليمنيين حتى خروج العثمانيين.",
                        "content": "# اليمن ومقاومة الحكم العثماني\n\n## 1. أسباب قدوم العثمانيين:\nجاء العثمانيون إلى البحر الأحمر واليمن في القرن العاشر الهجري بهدف التصدي للغزو البرتغالي الذي كان يهدد سواحل اليمن وموانئها وخطوط التجارة الإسلامية.\n\n## 2. اندلاع الثورات الشعبية:\nرفض اليمنيون الضرائب الثقيلة والاستبداد، وخاضوا معارك ضارية في صنعاء والجبال حتى أجبروا القوات العثمانية على الانسحاب في عهد الأئمة القاسميين بعد معاهدات متعددة.",
                        "sections": [{"type": "patriotism", "title": "مقبرة الغزاة", "content": "أطلق المؤرخون العثمانيون على اليمن لقب «مقبرة الأناضول» لشدة بأس المقاتل اليمني ووعورة تضاريسه.", "order": 1}],
                        "examples": [{"title": "أسباب المقاومة", "problem": "لماذا ثار الشعب اليمني ضد الولاة العثمانيين؟", "solution": "بسبب فرض الضرائب الجائرة وسوء الإدارة ومحاولة فرض السيطرة على القرار اليمني المستقل.", "explanation": "رفض الشعب اليمني للتبعية والاستبداد.", "difficulty": "easy", "order": 1}],
                        "exercises": [{"type": "multiple_choice", "question": "ما اللقب الذي عرفت به اليمن في التاريخ العسكري العثماني نتيجة صمود مقاتليها ووعورة جبالها؟", "choices": ["مقبرة الأناضول (مقبرة الغزاة)", "أرض الذهب", "بوابة الهند", "واحة السلام"], "correct_answer": "مقبرة الأناضول (مقبرة الغزاة)", "explanation": "سُميت بمقبرة الأناضول لكثرة خسائر الجيوش الغازية أمام صمود المقاتلين اليمنيين.", "difficulty": "easy", "order": 1}],
                        "rag_keywords": "اليمن والعثمانيون, الوجود العثماني الأول, مقبرة الأناضول, المقاومة اليمنية"
                    }
                ]
            }
        ]
    },
    {
        "part_number": 2,
        "part_title": "التاريخ - الجزء الثاني",
        "book_file": "history_9_2.pdf",
        "doc_title": "كتاب التاريخ - الجزء الثاني",
        "units": [
            {
                "unit_order": 3,
                "title": "الوحدة الثالثة: الثورة اليمنية المباركة (26 سبتمبر و 14 أكتوبر)",
                "description": "ثورتا 26 سبتمبر ضد الحكم الإمامي و 14 أكتوبر ضد الاستعمار البريطاني.",
                "lessons": [
                    {
                        "sort_order": 1,
                        "title": "ثورة 26 سبتمبر 1962م ضد الحكم الإمامي المستبد",
                        "objectives": "أن يحدد الطالب أسباب قيام ثورة 26 سبتمبر وأهدافها الستة وإعلان النظام الجمهوري في اليمن.",
                        "content": "# ثورة 26 سبتمبر 1962م الخالدة\n\n## 1. أسباب قيام الثورة:\n- التخلف والعزلة المفروضة على اليمن والجهل والفقر والمرض في ظل الحكم الإمامي.\n- غياب العدالة والاستبداد السياسي ومصادرة الحريات.\n\n## 2. اندلاع الثورة وأهدافها السامية:\nانطلقت الثورة في صباح 26 سبتمبر 1962م في صنعاء بقيادة الضباط الأحرار، وأعلنت أهدافها الستة التاريخية:\n1. التحرر من الاستبداد والاستعمار وإقامة حكم جمهوري عادل.\n2. بناء جيش وطني قوي.\n3. رفع المستوى الاقتصادي والاجتماعي.\n4. إنشاء مجتمع ديمقراطي عادل.\n5. العمل على تحقيق الوحدة الوطنية في نطاق الوحدة العربية.\n6. احترام مواثيق الأمم المتحدة والحياد الإيجابي.",
                        "sections": [{"type": "revolution_goals", "title": "أهداف الثورة الستة", "content": "تمثل أهداف 26 سبتمبر البوصلة الدائمة للدولة اليمنية ومكاسبها الوطنية الكبرى.", "order": 1}],
                        "examples": [{"title": "الهدف الأول للثورة", "problem": "ما هو الهدف الأول لثورة 26 سبتمبر؟", "solution": "التحرر من الاستبداد والاستعمار ومخلفاتهما وإقامة حكم جمهوري عادل وإزالة الفوارق بين الطبقات.", "explanation": "الأساس لإسقاط النظام الإمامي الرجعي.", "difficulty": "easy", "order": 1}],
                        "exercises": [{"type": "multiple_choice", "question": "في أي عام انطلقت ثورة 26 سبتمبر المجيدة في شمال الوطن؟", "choices": ["1962م", "1963م", "1967م", "1990م"], "correct_answer": "1962م", "explanation": "انطلقت ثورة 26 سبتمبر عام 1962م وأعلنت قيام الجمهورية العربية اليمنية.", "difficulty": "easy", "order": 1}],
                        "rag_keywords": "ثورة 26 سبتمبر, أهداف الثورة, النظام الجمهوري, الضباط الأحرار, 1962م"
                    },
                    {
                        "sort_order": 2,
                        "title": "ثورة 14 أكتوبر 1963م والكفاح المسلح حتى الاستقلال (30 نوفمبر 1967م)",
                        "objectives": "أن يستعرض الطالب شرارة 14 أكتوبر من ردفان ودور الفدائيين في عدن حتى نيل الاستقلال الوطني.",
                        "content": "# ثورة 14 أكتوبر والاستقلال الوطني\n\n## 1. انطلاق الشرارة:\nانطلقت الثورة المسلحة في 14 أكتوبر 1963م من جبال ردفان الشماء بقيادة الشهيد البطل راجح بن غالب لبوزة، ضد الاحتلال البريطاني الذي جثم على عدن وجنوب الوطن منذ عام 1839م.\n\n## 2. العمل الفدائي وجلاء المستعمر:\nخاض ثوار الجبهة القومية وجبهة التحرير ملاحم فدائية بطولية في شوارع عدن وكريتر والشيخ عثمان، مما أجبر بريطانيا على الانسحاب وتوقيع اتفاقية الاستقلال، ليرتفع علم الاستقلال في **30 نوفمبر 1967م** بعد 129 عاماً من الاحتلال.",
                        "sections": [{"type": "martyrs", "title": "شهداء ردفان وعدن", "content": "قدم الشعب اليمني قوافل من الشهداء في سبيل التحرر وطرد القواعد العسكرية الأجنبية.", "order": 1}],
                        "examples": [{"title": "قائد الشرارة الأولى", "problem": "من هو مفجر شرارة ثورة 14 أكتوبر الخالدة في جبال ردفان؟", "solution": "الشهيد راجح بن غالب لبوزة.", "explanation": "استشهد في أول معركة ضد القوات الاستعمارية البريطانية.", "difficulty": "easy", "order": 1}],
                        "exercises": [{"type": "multiple_choice", "question": "في أي تاريخ نال جنوب الوطن استقلاله التام وجلاء آخر جندي بريطاني عن عدن؟", "choices": ["30 نوفمبر 1967م", "14 أكتوبر 1963م", "26 سبتمبر 1962م", "22 مايو 1990م"], "correct_answer": "30 نوفمبر 1967م", "explanation": "يوم الجلاء الوطني والاستقلال المجيد في 30 نوفمبر 1967م.", "difficulty": "easy", "order": 1}],
                        "rag_keywords": "ثورة 14 أكتوبر, ردفان, راجح لبوزة, الاستقلال الوطني, 30 نوفمبر 1967م"
                    }
                ]
            },
            {
                "unit_order": 4,
                "title": "الوحدة الرابعة: مسيرة التحرر وإعادة تحقيق الوحدة اليمنية (22 مايو 1990م)",
                "description": "واحدية الثورة اليمنية والخطوات التاريخية نحو إعادة تحقيق الوحدة اليمنية المباركة.",
                "lessons": [
                    {
                        "sort_order": 1,
                        "title": "إعادة تحقيق الوحدة اليمنية المباركة (22 مايو 1990م)",
                        "objectives": "أن يتعرف الطالب على مسار الحوار والاتفاقيات التاريخية التي توجت برفع علم الجمهورية اليمنية في عدن.",
                        "content": "# الوحدة اليمنية المباركة (22 مايو 1990م)\n\n## 1. حتمية الوحدة اليمنية:\nظل الشعب اليمني شعباً واحداً تجمعه الهوية والتاريخ واللغة والدين والمصير المشترك رغم محاولات الاستعمار والإمامة تكريس التجزئة والتشطير.\n\n## 2. إعلان الجمهورية اليمنية:\nفي يوم تاريخي مشهود في **22 مايو 1990م**، أُعلن في مدينة عدن الباسلة إعادة تحقيق الوحدة اليمنية وقيام **الجمهورية اليمنية**، وارتفع العلم اليمني ذو الألوان الثلاثة (الأحمر والأبيض والأسود) ليرمز إلى التحرر والسلام ووحدة الشعب والأرض.",
                        "sections": [{"type": "unity", "title": "الوحدة اليمنية إنجاز قومي", "content": "تعتبر الوحدة اليمنية نقطة الضوء المضيئة في التاريخ العربي المعاصر كأول وحدة اندماجية ناجحة.", "order": 1}],
                        "examples": [{"title": "تاريخ الوحدة", "problem": "في أي مدينة ورُفع علم الجمهورية اليمنية الموحدة في 22 مايو 1990م؟", "solution": "في مدينة عدن العاصمة الاقتصادية والتجارية لليمن.", "explanation": "تتويجاً لنضال أجيال الشعب اليمني شمالاً وجنوباً.", "difficulty": "easy", "order": 1}],
                        "exercises": [{"type": "multiple_choice", "question": "في أي تاريخ أعيد تحقيق الوحدة اليمنية المباركة وإعلان قيام الجمهورية اليمنية؟", "choices": ["22 مايو 1990م", "30 نوفمبر 1967م", "26 سبتمبر 1962م", "14 أكتوبر 1963م"], "correct_answer": "22 مايو 1990م", "explanation": "22 مايو 1990م هو العيد الوطني للجمهورية اليمنية وإعادة تحقيق الوحدة.", "difficulty": "easy", "order": 1}],
                        "rag_keywords": "الوحدة اليمنية, 22 مايو 1990م, عدن, الجمهورية اليمنية, واحدية الثورة"
                    }
                ]
            }
        ]
    }
]

# =============================================================================
# 5. الجغرافيا للصف التاسع (geography_9.pdf - جزءان)
# =============================================================================
GEOGRAPHY_CURRICULUM = [
    {
        "part_number": 1,
        "part_title": "الجغرافيا - الجزء الأول (الفصل الدراسي الأول)",
        "book_file": "geography_9.pdf",
        "doc_title": "كتاب الجغرافيا - الجزء الأول (الفصل الدراسي الأول)",
        "units": [
            {
                "unit_order": 1,
                "title": "الوحدة الأولى: موقع اليمن وتضاريسه وموارده الطبيعية",
                "description": "الموقع الجغرافي والاستراتيجي لليمن وأهميته، والأقاليم التضاريسية والجزر اليمنية.",
                "lessons": [
                    {
                        "sort_order": 1,
                        "title": "الموقع الجغرافي وأهميته الاستراتيجية ومضيق باب المندب",
                        "objectives": "أن يحدد الطالب موقع اليمن الفلكي والجغرافي وأهمية إشرافه على مضيق باب المندب وطرق الملاحة الدولية.",
                        "content": "# الموقع الجغرافي لليمن وأهميته الاستراتيجية\n\n## 1. الموقع الجغرافي:\nتقع الجمهورية اليمنية في الركن الجنوبي الغربي من شبه الجزيرة العربية، ويحدها من الشمال المملكة العربية السعودية، ومن الشرق سلطنة عمان، ومن الجنوب البحر العربي وخليج عدن، ومن الغرب البحر الأحمر.\n\n## 2. الأهمية الاستراتيجية:\n- تتحكم اليمن في **مضيق باب المندب**، وهو أحد أهم المضايق المائية الاستراتيجية في العالم التي تربط بين المحيط الهندي والبحر الأبيض المتوسط عبر قناة السويس.\n- تمتلك سواحل طويلة تمتد لأكثر من 2500 كيلومتر غنية بالموارد الطبيعية والموانئ الحيوية كعدن والحديدة والمكلا ونشطون.\n- تحظى اليمن بموقع يربط بين قارات العالم القديم الثلاث (آسيا وإفريقيا وأوروبا).",
                        "sections": [{"type": "geography", "title": "مضيق باب المندب", "content": "يعبر من خلاله نسبة كبرى من تجارة النفط العالمية وحاويات البضائع الدولية بين الشرق والغرب.", "order": 1}],
                        "examples": [{"title": "تحديد الأهمية", "problem": "ما الممر المائي الدولي الذي تشرف عليه الجمهورية اليمنية وتتحكم في بوابته الجنوبية؟", "solution": "مضيق باب المندب.", "explanation": "يربط البحر الأحمر بخليج عدن والبحر العربي.", "difficulty": "easy", "order": 1}],
                        "exercises": [{"type": "multiple_choice", "question": "أي من المسطحات المائية التالية يحد الجمهورية اليمنية من جهة الغرب؟", "choices": ["البحر الأحمر", "الخليج العربي", "المحيط الأطلسي", "البحر الأبيض المتوسط"], "correct_answer": "البحر الأحمر", "explanation": "يحد اليمن من الغرب البحر الأحمر ومن الجنوب البحر العربي وخليج عدن.", "difficulty": "easy", "order": 1}],
                        "rag_keywords": "جغرافيا اليمن, مضيق باب المندب, البحر الأحمر, خليج عدن, الموقع الاستراتيجي"
                    },
                    {
                        "sort_order": 2,
                        "title": "الأقاليم التضاريسية الكبرى والجزر اليمنية (سقطرى)",
                        "objectives": "أن يصنف الطالب الأقاليم التضاريسية اليمنية ويتعرف على خصائص أرخبيل سقطرى البيئية الفريدة.",
                        "content": "# تضاريس اليمن وأرخبيل سقطرى\n\n## 1. الأقاليم التضاريسية في اليمن:\n1. **إقليم السهول الساحلية:** سهول تهامة على البحر الأحمر وسهول بحر العرب وأبين وتبن.\n2. **إقليم المرتفعات الجبلية:** أعلى قمم شبه الجزيرة العربية (قمة جبل النبي شعيب 3666 متراً فوق سطح البحر).\n3. **إقليم الهضاب الشرقية:** هضبة حضرموت والمهرة وشبوة.\n4. **إقليم الصحراء (الربع الخالي):** رمال رملة السبعتين وصحراء الربع الخالي.\n\n## 2. أرخبيل سقطرى جوهرة التنوع الحيوي:\n- يقع في المحيط الهندي وقبالة خليج عدن.\n- يصنف ضمن مواقع التراث العالمي الطبيعي لليونسكو بسبب تنوعه الحيوي الفريد.\n- موطن لأندر الأشجار والنباتات والطيور في العالم، مثل **شجرة دم الأخوين** (شجرة دم التنين) التي لا توجد في أي مكان آخر على وجه الأرض.",
                        "sections": [{"type": "ecology", "title": "شجرة دم الأخوين", "content": "شجرة فريدة تأخذ شكل المظلة وتفرز مادة صمغية حمراء دوائية استخدمت منذ آلاف السنين في الطب والطلاء.", "order": 1}],
                        "examples": [{"title": "أعلى قمة جبلية", "problem": "ما هي أعلى قمة جبلية في اليمن وشبه الجزيرة العربية؟ وكم يبلغ ارتفاعها تقريباً؟", "solution": "قمة جبل النبي شعيب في محافظة صنعاء بارتفاع يقارب 3666 متراً.", "explanation": "أعلى نقطة تضاريسية في شبه الجزيرة العربية وبلاد الشام.", "difficulty": "easy", "order": 1}],
                        "exercises": [{"type": "multiple_choice", "question": "ما الجزيرة اليمنية الشهيرة المصنفة عالمياً باحتوائها على شجرة دم الأخوين النادرة؟", "choices": ["جزيرة سقطرى", "جزيرة كمران", "جزيرة ميون", "جزيرة حنيش"], "correct_answer": "جزيرة سقطرى", "explanation": "سقطرى تعد من أهم المحميات الطبيعية العالمية وشجرة دم الأخوين رمزها الفريد.", "difficulty": "easy", "order": 1}],
                        "rag_keywords": "جبل النبي شعيب, سقطرى, شجرة دم الأخوين, تضاريس اليمن, سهول تهامة"
                    }
                ]
            },
            {
                "unit_order": 2,
                "title": "الوحدة الثانية: المناخ والموارد المائية في اليمن",
                "description": "عناصر المناخ اليمني، تباين الأمطار، مصادر المياه الجوفية والسطحية، وسدود اليمن التاريخية والحديثة.",
                "lessons": [
                    {
                        "sort_order": 1,
                        "title": "عناصر المناخ وتوزيع الأمطار والموارد المائية في اليمن",
                        "objectives": "أن يفسر الطالب تباين درجات الحرارة والأمطار في اليمن وأهمية السدود والحصاد المائي.",
                        "content": "# مناخ اليمن والموارد المائية\n\n## 1. العوامل المؤثرة في مناخ اليمن:\n- الموقع الفلكي المداري الحار.\n- الارتفاع وتنوع التضاريس (حيث تنخفض الحرارة درجة واحدة مئوية كلما ارتفعنا 150 متراً).\n- القرب والبعد من المسطحات المائية وهبوب الرياح الموسمية الصيفية الرطبة الممطرة.\n\n## 2. الموارد المائية:\n- مياه الأمطار: تسقط صيفاً وربيعاً في المرتفعات الجبلية.\n- المياه السطحية (السيول والغيول): تتدفق في الأودية الكبرى مثل وادي تبن، وادي بنا، وادي سردد، وادي زبيد، ووادي حضرموت.\n- المياه الجوفية وأهمية بناء السدود والحواجز المائية لتغذية الآبار ومنع انجراف التربة.",
                        "sections": [{"type": "hydrology", "title": "سدود الحصاد المائي", "content": "تمثل السدود مثل سد مأرب التاريخي والمعاصر شريان الحياة الزراعية في اليمن.", "order": 1}],
                        "examples": [{"title": "تأثير الارتفاع", "problem": "لماذا يسود صنعاء مناخ معتدل صيفاً وبارد شتاءً رغم وقوعها في النطاق المداري؟", "solution": "بسبب ارتفاعها الكبير عن مستوى سطح البحر (حوالي 2200 إلى 2400 متر).", "explanation": "الارتفاع التضاريسي يخفف درجات الحرارة.", "difficulty": "easy", "order": 1}],
                        "exercises": [{"type": "multiple_choice", "question": "في أي فصل تسقط معظم الأمطار الغزيرة على المرتفعات الجبلية في اليمن؟", "choices": ["فصل الصيف", "فصل الشتاء", "فصل الخريف فقط", "لا تسقط أمطار"], "correct_answer": "فصل الصيف", "explanation": "تسقط أمطار اليمن بشكل رئيسي في الصيف بفعل الرياح الموسمية الجنوبية الغربية الرطبة.", "difficulty": "easy", "order": 1}],
                        "rag_keywords": "مناخ اليمن, الأمطار الموسمية, وادي حضرموت, وادي زبيد, سدود اليمن, الموارد المائية"
                    }
                ]
            }
        ]
    },
    {
        "part_number": 2,
        "part_title": "الجغرافيا - الجزء الثاني (الفصل الدراسي الثاني)",
        "book_file": "geography_9.pdf",
        "doc_title": "كتاب الجغرافيا - الجزء الثاني (الفصل الدراسي الثاني)",
        "units": [
            {
                "unit_order": 3,
                "title": "الوحدة الثالثة: السكان والأنشطة الاقتصادية في اليمن",
                "description": "النمو السكاني وتوزيعه، الإنتاج الزراعي والمدرجات الجبلية، الثروة الحيوانية والسمكية.",
                "lessons": [
                    {
                        "sort_order": 1,
                        "title": "سكان اليمن وتوزيعهم الجغرافي والنشاط الزراعي",
                        "objectives": "أن يحلل الطالب توزيع الكثافة السكانية في اليمن وأهم المحاصيل الزراعية (الحبوب، البن، الفواكه).",
                        "content": "# سكان اليمن والزراعة\n\n## 1. التوزيع السكاني والكثافة:\n- يتركز معظم سكان اليمن في المرتفعات الجبلية الغربية والوسطى (إب، تعز، صنعاء، ذمار) لاعتدال المناخ ووفرة الأمطار وخصوبة التربة.\n- تقل الكثافة في المناطق الصحراوية والهضاب الشرقية.\n\n## 2. النشاط الزراعي:\n- تعتبر الزراعة النشاط الرئيسي لغالبية سكان الريف اليمني.\n- **أهم المحاصيل:**\n  - الحبوب الغذائية: الذرة الرفيعة والقمح والشعير.\n  - البن اليمني الشهير عالمياً (بن مطري، حرازي، يافعي).\n  - الفواكه والخضروات: العنب الصنعاني، الرمان الصعدي، المانجو التهامي، والتمور.",
                        "sections": [{"type": "economy", "title": "البن اليمني (الموكا)", "content": "ارتبط اسم قهوة الموكا عالمياً بميناء المخا اليمني التاريخي الذي صدّر أجود أنواع البن للعالم.", "order": 1}],
                        "examples": [{"title": "شهرة البن اليمني", "problem": "ما الميناء اليمني التاريخي الذي اشتهرت قهوة الموكا العالمية باسمه؟", "solution": "ميناء المخا (Mocha) على البحر الأحمر.", "explanation": "مركز تصدير البن اليمني الأصيل.", "difficulty": "easy", "order": 1}],
                        "exercises": [{"type": "multiple_choice", "question": "أين تتركز أعلى كثافة سكانية في الجمهورية اليمنية؟", "choices": ["المرتفعات الجبلية الغربية والوسطى", "صحراء الربع الخالي", "رمال السبعتين", "الهضاب الشرقية"], "correct_answer": "المرتفعات الجبلية الغربية والوسطى", "explanation": "لوفرة الأمطار واعتدال المناخ وصلاحية الأراضي للزراعة في إب وتعز وصنعاء.", "difficulty": "easy", "order": 1}],
                        "rag_keywords": "سكان اليمن, البن اليمني, ميناء المخا, المدرجات الزراعية, التوزيع السكاني"
                    },
                    {
                        "sort_order": 2,
                        "title": "الثروة السمكية والحيوانية في اليمن",
                        "objectives": "أن يتعرف الطالب على غنى السواحل اليمنية بالأحياء البحرية وأهمية صيد الأسماك كرافد اقتصادي.",
                        "content": "# الثروة السمكية والحيوانية\n\n## 1. الثروة السمكية:\n- تمتلك اليمن شريطاً ساحلياً يزيد عن 2500 كم يطل على البحر الأحمر وبحر العرب والمحيط الهندي.\n- مياه اليمن غنية بأكثر من 350 نوعاً من الأسماك والأحياء البحرية ذات القيمة العالية (الجمبري، الشروخ، التونة/الثمد، السردين، الديراك).\n- يشكل الصيد البحري مصدر دخل أساسي لآلاف الأسر في المحافظات الساحلية كحضرموت والمهرة والحديدة وعدن.\n\n## 2. الثروة الحيوانية:\nتربية الأغنام والماعز والأبقار والإبل في السهول والمراعي الجبلية.",
                        "sections": [{"type": "marine", "title": "موانئ الصيد", "content": "يمثل خليج عدن وبحر العرب منطقة غنية بالتيارات الصاعدة المغذية للأسماك.", "order": 1}],
                        "examples": [{"title": "أهم أنواع الأسماك", "problem": "اذكر اثنين من أشهر أنواع الأسماك ذات القيمة الاقتصادية العالية في مياه اليمن.", "solution": "سمك التونة (الثمد)، وسمك الديراك (الكنعد)، والجمبري.", "explanation": "تعد من أهم الصادرات السمكية اليمنية.", "difficulty": "easy", "order": 1}],
                        "exercises": [{"type": "multiple_choice", "question": "كم يبلغ طول السواحل البحرية للجمهورية اليمنية تقريباً؟", "choices": ["أكثر من 2500 كيلومتر", "500 كيلومتر", "1000 كيلومتر", "150 كيلومتر"], "correct_answer": "أكثر من 2500 كيلومتر", "explanation": "تمتد سواحل اليمن على البحرين الأحمر والعربي بطول يزيد عن 2500 كم.", "difficulty": "easy", "order": 1}],
                        "rag_keywords": "الثروة السمكية في اليمن, خليج عدن, أسماك التونة, السواحل اليمنية, الجمبري"
                    }
                ]
            },
            {
                "unit_order": 4,
                "title": "الوحدة الرابعة: الثروة المعدنية والبيئة والتنمية المستدامة",
                "description": "النفط والغاز الطبيعي، المعادن والصناعة، المشكلات البيئية (التصحر وشحة المياه) وحماية البيئة.",
                "lessons": [
                    {
                        "sort_order": 1,
                        "title": "النفط والغاز والمعادن والمشكلات البيئية في اليمن",
                        "objectives": "أن يتعرف الطالب على مناطق إنتاج النفط والغاز، والتحديات البيئية كالجفاف والتصحر وسبل التنمية المستدامة.",
                        "content": "# الثروة المعدنية وحماية البيئة\n\n## 1. النفط والغاز والمعادن:\n- حقول النفط والغاز في أحواض مأرب-الجوف (حوض مأرب)، وشبوة، والمسيلة بحضرموت.\n- ميناء بلحاف لتصدير الغاز الطبيعي المسال (LNG)، وميناء رأس عيسى والضبة لتصدير النفط الخام.\n- خامات المعادن: الذهب، الحديد، التيتانيوم، الحجر الجيري والجبس وخامات الإسمنت والرخام الصنعاني والتعزي.\n\n## 2. المشكلات البيئية وسبل حلها:\n- **شحة المياه:** هبوط مناسيب المياه الجوفية نتيجة الحفر العشوائي واستنزاف القات.\n- **التصحر وانجراف التربة:** بفعل الرياح والرعي الجائر والسيول الجارفة.\n- **الحلول:** التوسع في السدود، الطاقة الشمسية المتجددة، والتشجير ومكافحة التلوث.",
                        "sections": [{"type": "sustainability", "title": "التنمية المستدامة", "content": "الحفاظ على المياه للأجيال القادمة واجب وطني وأخلاقي ملح.", "order": 1}],
                        "examples": [{"title": "حقول النفط", "problem": "أين تقع أهم أحواض إنتاج النفط والغاز في الجمهورية اليمنية؟", "solution": "في مأرب (حوض مأرب الجوف)، والمسيلة بمحافظة حضرموت، وشبوة.", "explanation": "الروافد الأساسية للطاقة والإيرادات.", "difficulty": "easy", "order": 1}],
                        "exercises": [{"type": "multiple_choice", "question": "ما أهم ميناء يمني مخصص لتصدير الغاز الطبيعي المسال (LNG) على بحر العرب؟", "choices": ["ميناء بلحاف (شبوة)", "ميناء الحديدة", "ميناء المخا", "ميناء الصليف"], "correct_answer": "ميناء بلحاف (شبوة)", "explanation": "ميناء بلحاف في شبوة مجهز بمنشآت إسالة وتصدير الغاز الطبيعي المسال.", "difficulty": "easy", "order": 1}],
                        "rag_keywords": "النفط والغاز, حوض المسيلة, ميناء بلحاف, شحة المياه, التصحر في اليمن, الطاقة المتجددة"
                    }
                ]
            }
        ]
    }
]

# =============================================================================
# 6. التربية الوطنية للصف التاسع (national_education_9.pdf - جزءان)
# =============================================================================
NATIONAL_EDU_CURRICULUM = [
    {
        "part_number": 1,
        "part_title": "التربية الوطنية - الجزء الأول (الفصل الدراسي الأول)",
        "book_file": "national_education_9.pdf",
        "doc_title": "كتاب التربية الوطنية - الجزء الأول (الفصل الدراسي الأول)",
        "units": [
            {
                "unit_order": 1,
                "title": "الوحدة الأولى: مرحلة الشباب وعقل الإنسان وجسمه",
                "description": "مرحلة الشباب ومكانتها في بناء المجتمع، العقل السليم في الجسم السليم، والعادات الصحية.",
                "lessons": [
                    {
                        "sort_order": 1,
                        "title": "مرحلة الشباب والمسؤولية المجتمعية",
                        "objectives": "أن يتعرف الطالب على خصائص مرحلة الشباب وأهمية استثمار الطاقات في بناء الوطن وخدمة المجتمع.",
                        "content": "# مرحلة الشباب والمسؤولية المجتمعية\n\n## 1. مفهوم مرحلة الشباب:\nمرحلة الشباب هي أخصب مراحل العمر عطاءً وحيوية وقوة بدنية وفكرية. الشباب هم عماد التنمية وسياج الوطن المنيع.\n\n## 2. واجبات الشاب نحو مجتمعه:\n- التسلح بالعلم النافع والمعرفة الحديثة.\n- ممارسة العمل التطوعي وخدمة الفئات المحتاجة.\n- المحافظة على الممتلكات العامة والمرافق الوطنية.\n- التمسك بالقيم الأخلاقية والهوية الإيمانية والوطنية.",
                        "sections": [{"type": "civics", "title": "طاقات الشباب", "content": "الاستثمار في تدريب وتأهيل الشباب هو العامل الحاسم في نهضة الأوطان ومواجهة التحديات الاقتصادية.", "order": 1}],
                        "examples": [{"title": "المبادرة الشبابية", "problem": "اذكر مثالاً لمبادرة تطوعية يستطيع طلاب الصف التاسع تنفيذها في مدرستهم.", "solution": "حملة تشجير ونظافة للمدرسة والمقصف، أو تنظيم دوري رياضي وثقافي ينمي روح التعاون.", "explanation": "العمل الجماعي يغرس المسؤولية المجتمعية.", "difficulty": "easy", "order": 1}],
                        "exercises": [{"type": "multiple_choice", "question": "ما أهم ما يميز مرحلة الشباب في حياة الإنسان؟", "choices": ["طاقة العطاء والقدرة على التغيير والبناء", "التواكل والكسل", "الاعتماد الكلي على الآخرين", "العزلة عن المجتمع"], "correct_answer": "طاقة العطاء والقدرة على التغيير والبناء", "explanation": "الشباب هم طاقة المجتمع الحيوية ومحرك نهضته.", "difficulty": "easy", "order": 1}],
                        "rag_keywords": "التربية الوطنية, مرحلة الشباب, المسؤولية المجتمعية, العمل التطوعي"
                    },
                    {
                        "sort_order": 2,
                        "title": "عقل الإنسان وجسمه والعادات الصحية وطرق معالجتها",
                        "objectives": "أن يدرك الطالب أهمية الحفاظ على سلامة العقل والبدن والابتعاد عن العادات الضارة.",
                        "content": "# عقل الإنسان وجسمه والعادات الصحية\n\n## 1. تكريم الإنسان بالعقل:\nميز الله الإنسان بالعقل وجعله مناط التكليف والمسؤولية، وأمر بالمحافظة على الضرورات الخمس: الدين، النفس، العقل، النسل، والمال.\n\n## 2. العادات غير الصحية وأضرارها:\n- تعاطي الشمة والتبغ والتدخين والقات.\n- السهر المفرط وتناول الأغذية غير الصحية والمشروبات الضارة.\n- إهدار ساعات الشباب الثمينة في مجالس القات بدلاً من القراءة والرياضة والإنتاج.",
                        "sections": [{"type": "health", "title": "العقل السليم في الجسم السليم", "content": "ممارسة الرياضة والنوم الكافي والتغذية المتوازنة ركائز النمو العقلي والجسدي.", "order": 1}],
                        "examples": [{"title": "أضرار الشمة والتدخين", "problem": "ما هي الأضرار الصحية المباشرة لتعاطي الشمة والتدخين على الفم والجسم؟", "solution": "سرطانات اللثة والفم واللسان، أمراض القلب وتصلب الشرايين، والتهاب الجهاز التنفسي.", "explanation": "مواد سامة تدمر الأنسجة والخلايا.", "difficulty": "easy", "order": 1}],
                        "exercises": [{"type": "multiple_choice", "question": "ما النعمة الكبرى التي ميز الله بها الإنسان وجعلها مناط التكليف وحرم ما يفسدها؟", "choices": ["نعمة العقل", "القوة العضلية فقط", "كثرة المال", "الطول"], "correct_answer": "نعمة العقل", "explanation": "العقل أعظم نعم الله على الإنسان ويجب حفظه من المسكرات والمخدرات والمفترات.", "difficulty": "easy", "order": 1}],
                        "rag_keywords": "عقل الإنسان وجسمه, أضرار الشمة والتدخين, حفظ العقل, التربية الوطنية ج1"
                    }
                ]
            },
            {
                "unit_order": 2,
                "title": "الوحدة الثانية: التكافل الاجتماعي والتحديات الأسرية",
                "description": "التكافل الاجتماعي في المجتمع اليمني، مواجهة المغالاة في المهور، وحماية الأطفال من الاستغلال.",
                "lessons": [
                    {
                        "sort_order": 1,
                        "title": "ظاهرة المغالاة في المهور وعمل الأطفال فوق طاقتهم",
                        "objectives": "أن يحلل الطالب أسباب المغالاة في المهور وسبل تيسير الزواج، ومخاطر تشغيل الأطفال.",
                        "content": "# المغالاة في المهور وعمل الأطفال\n\n## 1. ظاهرة المغالاة في المهور:\n- **المشكلة:** فرض طلبات مالية باهظة وتكاليف عرس مرهقة على الشباب المقبلين على الزواج.\n- **الآثار السلبية:** عزوف الشباب عن الزواج، زيادة العنوسة، الديون المرهقة، وتأخر بناء الأسرة المستقرة.\n- **الحل الإسلامي والوطني:** تيسير المهور والابتعاد عن الإسراف والتفاخر، وتوقيع وثائق التيسير المجتمعية.\n\n## 2. حماية الأطفال من العمل الشاق:\n- حظر تشغيل الأطفال في الأعمال الخطرة والمرهقة التي تحرمهم من التعليم.\n- واجب الأسرة والدولة كفالة حق الطفل في التعليم والصحة والرعاية الكريمة.",
                        "sections": [{"type": "social_issues", "title": "تيسير المهور بركة", "content": "قال رسول الله ﷺ: «أَعْظَمُ النِّسَاءِ بَرَكَةً أَيْسَرُهُنَّ مَؤُونَةً».", "order": 1}],
                        "examples": [{"title": "علاج ظاهرة المهور", "problem": "ما هي الخطوة المجتمعية الإيجابية التي اتخذتها عدة قبائل وقرى يمنية لتيسير زواج الشباب؟", "solution": "صياغة وتوقيع وثائق قبلية واجتماعية تحدد مهوراً ميسرة وتمنع مظاهر الإسراف في الأعراس.", "explanation": "مبادرة مجتمعية تحمي الشباب وتعزز العفاف.", "difficulty": "easy", "order": 1}],
                        "exercises": [{"type": "multiple_choice", "question": "ما النتيجة الاجتماعية الخطيرة المترتبة على ظاهرة المغالاة في المهور؟", "choices": ["عزوف الشباب عن الزواج وزيادة الأعباء والديون", "زيادة الترابط الأسري", "ازدهار الاقتصاد", "تشجيع الشباب على العلم"], "correct_answer": "عزوف الشباب عن الزواج وزيادة الأعباء والديون", "explanation": "المغالاة في المهور عائق كبير أمام تكوين الأسر واستقرار المجتمع.", "difficulty": "easy", "order": 1}],
                        "rag_keywords": "المغالاة في المهور, تيسير الزواج, عمل الأطفال, التكافل الاجتماعي, التربية الوطنية"
                    }
                ]
            }
        ]
    },
    {
        "part_number": 2,
        "part_title": "التربية الوطنية - الجزء الثاني (الفصل الدراسي الثاني)",
        "book_file": "national_education_9.pdf",
        "doc_title": "كتاب التربية الوطنية - الجزء الثاني (الفصل الدراسي الثاني)",
        "units": [
            {
                "unit_order": 3,
                "title": "الوحدة الثالثة: الهوية الوطنية والمواطنة والتكامل العربي الإسلامي",
                "description": "الهوية الإيمانية واليمانية، حقوق المواطن وواجباته، الحفاظ على الممتلكات العامة، والتكامل العربي الإسلامي.",
                "lessons": [
                    {
                        "sort_order": 1,
                        "title": "الهوية الوطنية الإيمانية والمواطنة الصالحة",
                        "objectives": "أن يدرك الطالب معالم الهوية الإيمانية واليمانية ومسؤوليات المواطن الصالح في حماية الممتلكات العامة.",
                        "content": "# الهوية الإيمانية والمواطنة الصالحة\n\n## 1. معالم الهوية اليمنية:\n- الهوية الإيمانية المستمدة من القرآن الكريم وسنة رسوله ﷺ.\n- التاريخ الحضاري العريق والاعتزاز بالموروث القيمي النبيل (الكرم، الشجاعة، النجدة، ونصرة المظلوم).\n\n## 2. واجبات المواطنة الصالحة:\n- احترام الدستور والقوانين وحماية سيادة الوطن.\n- الحفاظ على الممتلكات العامة (المدارس، المستشفيات، الحدائق، والمرافق الخدمية).\n- نبذ النعرات المناطقية والمذهبية والتمسك بالوحدة الوطنية والنسيج الاجتماعي الواحد.",
                        "sections": [{"type": "identity", "title": "الإيمان يمان والحكمة يمانية", "content": "وسام شرف نبوي خالد يضع على عاتق كل يمني مسؤولية تمثيل هذه القيم في سلوكه اليومي.", "order": 1}],
                        "examples": [{"title": "حماية الممتلكات العامة", "problem": "لماذا يعتبر الاعتداء على المدرسة أو المستشفى العام جريمة في حق كل المواطنين؟", "solution": "لأنها ملك عام لجميع أفراد الشعب بُنيت بأموالهم لخدمتهم وخدمة أجيالهم.", "explanation": "المال العام أشد حرمة من المال الخاص.", "difficulty": "easy", "order": 1}],
                        "exercises": [{"type": "multiple_choice", "question": "ما التصرف السليم للمواطن الصالح تجاه أثاث المدرسة ومرافقها العامة؟", "choices": ["الحفاظ عليها كأمانة وطنية لخدمة جميع الطلاب", "إهمالها وتركها", "الكتابة على الجدران", "تخريبها"], "correct_answer": "الحفاظ عليها كأمانة وطنية لخدمة جميع الطلاب", "explanation": "المحافظة على المرافق العامة واجب وطني وديني وأخلاقي.", "difficulty": "easy", "order": 1}],
                        "rag_keywords": "الهوية الوطنية, الهوية الإيمانية, المواطنة الصالحة, الممتلكات العامة, التربية الوطنية ج2"
                    }
                ]
            },
            {
                "unit_order": 4,
                "title": "الوحدة الرابعة: مكافحة الفساد والرشوة والغش والاحتكار",
                "description": "أشكال الفساد وسبل مكافحة الرشوة والغش والاحتكار، وإرساء قيم النزاهة والعدالة وسيادة القانون.",
                "lessons": [
                    {
                        "sort_order": 1,
                        "title": "مكافحة الرشوة والغش والاحتكار وترسيخ النزاهة",
                        "objectives": "أن يتعرف الطالب على خطورة الرشوة والغش والاحتكار على الاقتصاد والعدالة، وواجب كل مواطن في محاربة الفساد.",
                        "content": "# مكافحة الفساد: الرشوة، الغش، والاحتكار\n\n## 1. جرائم الفساد وأضرارها:\n- **الرشوة:** دفع مال لإحقاق باطل أو إبطال حق. قال رسول الله ﷺ: «لَعَنَ اللَّهُ الرَّاشِي وَالْمُرْتَشِي».\n- **الغش:** في الامتحانات، وفي السلع والموازين ومواصفات المشاريع العامة («من غشنا فليس منا»).\n- **الاحتكار:** حبس السلع الضرورية لرفع أسعارها واستغلال حاجة المواطنين.\n\n## 2. وسائل مكافحة الفساد:\n- الامتناع التام عن التعامل بالرشوة أو الغش.\n- إبلاغ الجهات الرقابية والقضائية المختصة عن المخالفات.\n- غرس ثقافة النزاهة والرقابة الذاتية والوازع الديني في المدارس والجامعات والمؤسسات.",
                        "sections": [{"type": "anti_corruption", "title": "النزاهة أساس النهضة", "content": "لا تبنى الدول إلا على أساس النزاهة وتكافؤ الفرص وسيادة القانون على الجميع.", "order": 1}],
                        "examples": [{"title": "أثر الغش في الامتحانات", "problem": "لماذا يعتبر الغش في الاختبارات المدرسية مدمراً لمستقبل الوطن؟", "solution": "لأنه يخرج كوادر غير مؤهلة في الطب والهندسة والتعليم، مما يعرض أرواح الناس ومشاريع التنمية للخطر.", "explanation": "التعليم السليم ركيزة التقدم الحقيقي.", "difficulty": "easy", "order": 1}],
                        "exercises": [{"type": "multiple_choice", "question": "ما الحديث النبوي الشريف الذي يبين الموقف الإسلامي الصارم من جريمة الرشوة؟", "choices": ["لعن الله الراشي والمرتشي", "الصلح سيد الأحكام", "لا ضرر ولا ضرار", "يسروا ولا تعسروا"], "correct_answer": "لعن الله الراشي والمرتشي", "explanation": "اللعن يدل على أن الرشوة من كبائر الذنوب لما فيها من إفساد الذمم وضياع الحقوق.", "difficulty": "easy", "order": 1}],
                        "rag_keywords": "مكافحة الفساد, محاربة الرشوة, الغش في الامتحانات, الاحتكار, النزاهة, سيادة القانون"
                    }
                ]
            }
        ]
    }
]

print("All remaining curriculum definitions loaded successfully.")
