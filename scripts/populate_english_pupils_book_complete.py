# -*- coding: utf-8 -*-
"""
Curriculum population for Grade 9 English - Pupil's Book (pupils_book_9.pdf)
Based on official Yemeni Ministry of Education Table of Contents (Page 3 of Pupil's Book)
8 Units, 62 Comprehensive Lessons:
- Part 1 (Semester 1 / الفصل الدراسي الأول):
  - Unit 1: Revision (4 lessons)
  - Unit 2: Describing; Making plans (11 lessons)
  - Unit 3: Other countries (9 lessons)
  - Unit 4: Visiting Japan (8 lessons)
  Total Part 1 = 32 lessons.
- Part 2 (Semester 2 / الفصل الدراسي الثاني):
  - Unit 5: Safety (10 lessons)
  - Unit 6: Helping others (7 lessons)
  - Unit 7: Communications (9 lessons)
  - Unit 8: Winning medals (4 lessons)
  Total Part 2 = 30 lessons.
Grand Total = 62 lessons.
"""

import json
import fitz  # PyMuPDF

def sql_str(s):
    if s is None:
        return "NULL"
    return "'" + str(s).replace("'", "''") + "'"

def json_str(obj):
    if obj is None:
        return "NULL"
    s = json.dumps(obj, ensure_ascii=False)
    return "'" + s.replace("'", "''") + "'::jsonb"

# Official 62 Lessons structured according to Contents page (p. 3)
UNITS_DATA = [
    # ================= PART 1 =================
    {
        "part_num": 1,
        "unit_order": 1,
        "title": "Unit 1: Revision",
        "description": "Reviewing vocabulary, polite suggestions (How about...?), talking about occupations and daily duties, past simple for holidays, and writing holiday postcards.",
        "lessons": [
            {
                "sort_order": 1,
                "title": "Presents from London",
                "book_page": 1,
                "grammar": "Making suggestions using 'How about + noun / -ing?', expressing likes/dislikes (likes sport, loves jewellery, doesn't like reading).",
                "vocab": "presents (هدايا), holiday (عطلة), jewellery (مجوهرات), earrings (أقراط/حلق), shorts (سروال قصير), suggestions (اقتراحات)",
                "example": {
                    "title": "Making suggestions with 'How about'",
                    "problem": "How do you suggest buying earrings for a friend who loves jewellery in English?",
                    "solution": "How about some earrings? / Why don't we buy some earrings?",
                    "explanation": "'How about' is followed by a noun or a gerund (verb+ing) to propose ideas politely."
                },
                "exercise": {
                    "question": "Choose the correct phrase to suggest a gift: 'How about ________ a book for Saleh?'",
                    "choices": ["buying", "buy", "bought", "buys"],
                    "correct_answer": "buying",
                    "explanation": "'How about' takes a gerund (-ing form of the verb) when making a suggestion."
                }
            },
            {
                "sort_order": 2,
                "title": "What's my job?",
                "book_page": 2,
                "grammar": "Present simple for routines and occupations; expressing necessity with 'have to / don't have to'.",
                "vocab": "dentist (طبيب أسنان), clinic (عيادة), pull out teeth (يخلع الأسنان), nurse (ممرض/ممرضة), uniform (زي موحد), hard work (عمل شاق)",
                "example": {
                    "title": "Expressing obligation with 'have to'",
                    "problem": "Which modal verb expresses obligation when a nurse must wear special clothes at the hospital?",
                    "solution": "She has to wear a uniform.",
                    "explanation": "'Have to / has to' indicates an external rule or professional necessity."
                },
                "exercise": {
                    "question": "A dentist works in a clinic and takes care of people's:",
                    "choices": ["teeth", "cars", "houses", "animals"],
                    "correct_answer": "teeth",
                    "explanation": "Dentists examine, clean, and treat dental health and teeth."
                }
            },
            {
                "sort_order": 3,
                "title": "The holidays",
                "book_page": 3,
                "grammar": "Past Simple questions and answers (Did you go away...? Yes, I went... / No, I stayed...; went swimming, went climbing, learned to cook).",
                "vocab": "holidays (إجازة/عطلة), village (قرية), fishing (صيد السمك), swimming (السباحة), climbing (التسلق), zoo (حديقة الحيوان)",
                "example": {
                    "title": "Past Simple questions with 'Did'",
                    "problem": "Change to a question in the past: 'You went away in the holidays.'",
                    "solution": "Did you go away in the holidays?",
                    "explanation": "In past simple questions, use auxiliary 'Did' + subject + base verb."
                },
                "exercise": {
                    "question": "What is the past tense of the verb 'go' in the sentence: 'Last summer, I ________ to a village by the sea'?",
                    "choices": ["went", "gone", "going", "goes"],
                    "correct_answer": "went",
                    "explanation": "'Went' is the irregular past simple form of 'go'."
                }
            },
            {
                "sort_order": 4,
                "title": "A postcard from London",
                "book_page": 4,
                "grammar": "Writing an informal postcard: address format, salutation (Dear...), past simple narrative, and sign-off (Love, Amna).",
                "vocab": "postcard (بطاقة بريدية), park (حديقة عامة), lake (بحيرة), boat (قارب), grass (عشب), hungry (جائع)",
                "example": {
                    "title": "Postcard layout and address writing",
                    "problem": "Where do you write the recipient's address on an English postcard?",
                    "solution": "On the right-hand side of the postcard (Name, P.O. Box, City, Country).",
                    "explanation": "Postcards have the greeting and message on the left and the mailing address on the right."
                },
                "exercise": {
                    "question": "On her holiday in London, Amna went in a boat on the lake in:",
                    "choices": ["Hyde Park", "Sana'a Park", "Aden Beach", "Cairo Garden"],
                    "correct_answer": "Hyde Park",
                    "explanation": "Amna visited the famous lake in Hyde Park in London."
                }
            }
        ]
    },
    {
        "part_num": 1,
        "unit_order": 2,
        "title": "Unit 2: Describing; Making plans",
        "description": "Describing physical appearance (height, weight, hair, eyes, clothes), opposites, animal descriptions, telling the time, arranging meetings, future plans with 'going to', and the adventure story of the snake.",
        "lessons": [
            {
                "sort_order": 1,
                "title": "What do they look like?",
                "book_page": 5,
                "grammar": "Describing physical appearance: 'He is tall/short/slim. He has got short dark hair and brown eyes. He is wearing...'",
                "vocab": "tall (طويل), short (قصير), slim (نحيف), dark hair (شعر داكن), brown eyes (عيون بنية), weigh (يزن), metre (متر)",
                "example": {
                    "title": "Asking about physical appearance",
                    "problem": "Which question asks about someone's physical appearance?",
                    "solution": "What does he / she look like?",
                    "explanation": "'What does he look like?' asks for a physical description, whereas 'What is he like?' asks about personality."
                },
                "exercise": {
                    "question": "To ask about someone's weight in English, we say:",
                    "choices": ["How much does he weigh?", "How many weight is he?", "How long does he weigh?", "What is his tall?"],
                    "correct_answer": "How much does he weigh?",
                    "explanation": "'How much does he weigh?' is the correct question pattern for weight."
                }
            },
            {
                "sort_order": 2,
                "title": "Opposites",
                "book_page": 6,
                "grammar": "Antonyms and adjectives of size, speed, age, and quality (tall x short, fat x slim, young x old, fast x slow, cheap x expensive).",
                "vocab": "opposites (أضداد), fat (سمين), slow (بطيء), expensive (غالٍ), cheap (رخيص), heavy (ثقيل), light (خفيف)",
                "example": {
                    "title": "Identifying adjective opposites",
                    "problem": "What is the opposite of the adjective 'expensive'?",
                    "solution": "cheap",
                    "explanation": "Expensive means costing a lot of money; cheap means costing little money."
                },
                "exercise": {
                    "question": "The opposite of 'fast' is:",
                    "choices": ["slow", "slim", "high", "short"],
                    "correct_answer": "slow",
                    "explanation": "Slow is the exact antonym of fast."
                }
            },
            {
                "sort_order": 3,
                "title": "Describing people",
                "book_page": 7,
                "grammar": "Compound descriptions: age + build + hair + clothing; using adjectives in correct order.",
                "vocab": "curly hair (شعر مجعد), straight hair (شعر أملس), fair hair (شعر أشقر), glasses (نظارات), beard (لحية), moustache (شارب)",
                "example": {
                    "title": "Describing facial features",
                    "problem": "How do you describe a man with hair above his lip and on his chin?",
                    "solution": "He has got a moustache and a beard.",
                    "explanation": "Moustache is facial hair above the lip; beard is on the chin and cheeks."
                },
                "exercise": {
                    "question": "Someone who has hair with tight curves is described as having:",
                    "choices": ["curly hair", "straight hair", "bald head", "flat hair"],
                    "correct_answer": "curly hair",
                    "explanation": "Curly hair is the opposite of straight hair."
                }
            },
            {
                "sort_order": 4,
                "title": "Describing animals",
                "book_page": 8,
                "grammar": "Comparative sentences describing animal features, habitats, speed, and size.",
                "vocab": "leopard (فهد), camel (جمل), goat (ماعز), horns (قرون), tail (ذيل), spots (بقع), fur (فرو)",
                "example": {
                    "title": "Describing an animal's features",
                    "problem": "Describe a cheetah/leopard using its coat pattern.",
                    "solution": "It has yellow fur with black spots.",
                    "explanation": "Spots describe the distinctive dot markings on leopards and cheetahs."
                },
                "exercise": {
                    "question": "Which animal is famous as 'the ship of the desert' in the Arabian Peninsula?",
                    "choices": ["The camel", "The lion", "The leopard", "The zebra"],
                    "correct_answer": "The camel",
                    "explanation": "The camel is adapted to desert survival and transportation."
                }
            },
            {
                "sort_order": 5,
                "title": "What's the time?",
                "book_page": 9,
                "grammar": "Telling the time: o'clock, quarter past, half past, quarter to; digital vs analogue time.",
                "vocab": "quarter past (وربع), half past (ونصف), quarter to (إلا ربع), o'clock (تماماً), minutes (دقائق)",
                "example": {
                    "title": "Reading 7:15 in English",
                    "problem": "How do you express 7:15 in traditional English time?",
                    "solution": "It's quarter past seven.",
                    "explanation": "15 minutes after the hour is called 'quarter past'."
                },
                "exercise": {
                    "question": "3:30 is expressed in words as:",
                    "choices": ["half past three", "quarter to three", "three o'clock", "quarter past three"],
                    "correct_answer": "half past three",
                    "explanation": "Half past three means 30 minutes past 3."
                }
            },
            {
                "sort_order": 6,
                "title": "Arranging to meet someone",
                "book_page": 10,
                "grammar": "Dialogue for scheduling meetings: 'Can you meet me at...? Let's meet at... That sounds great / I'm afraid I can't.'",
                "vocab": "arrange (يرتب), appointment (موعد), meet (يقابل), busy (مشغول), free (متفرغ), library (مكتبة)",
                "example": {
                    "title": "Polite dialogue for meeting up",
                    "problem": "How do you propose a meeting time politely to a friend?",
                    "solution": "How about meeting at four o'clock outside the library?",
                    "explanation": "Proposing a specific place and time facilitates clear scheduling."
                },
                "exercise": {
                    "question": "To accept a meeting invitation enthusiastically, you can reply:",
                    "choices": ["That sounds great!", "I don't care.", "Never mind.", "I disagree."],
                    "correct_answer": "That sounds great!",
                    "explanation": "'That sounds great!' expresses polite agreement to an invitation."
                }
            },
            {
                "sort_order": 7,
                "title": "Things to do",
                "book_page": 11,
                "grammar": "Talking about leisure activities and schedules using present continuous and infinitive of purpose.",
                "vocab": "activities (أنشطة), football match (مباراة كرة قدم), museum (متحف), shopping centre (مركز تسوق), fun (مرح)",
                "example": {
                    "title": "Expressing purpose with 'to + verb'",
                    "problem": "Complete: 'Tariq went to the sports club ________ football.'",
                    "solution": "to play",
                    "explanation": "'To + infinitive' explains the purpose of an action."
                },
                "exercise": {
                    "question": "We go to the national museum in order to:",
                    "choices": ["see historical treasures and antiquities", "buy fresh vegetables", "play swimming games", "repair cars"],
                    "correct_answer": "see historical treasures and antiquities",
                    "explanation": "Museums preserve and display historical artifacts and heritage."
                }
            },
            {
                "sort_order": 8,
                "title": "Planning a garden",
                "book_page": 12,
                "grammar": "Future intentions with 'going to + verb'; sequencing words (First, Next, Then, After that, Finally).",
                "vocab": "garden (حديقة), plant flowers (يزرع أزهاراً), vegetables (خضروات), seeds (بذور), water (يسقي), dig (يحفر)",
                "example": {
                    "title": "Using 'going to' for future plans",
                    "problem": "Say that you intend to plant tomatoes tomorrow.",
                    "solution": "I am going to plant tomatoes tomorrow.",
                    "explanation": "'Be going to + base verb' is used for pre-decided plans and intentions."
                },
                "exercise": {
                    "question": "They ________ going to plant roses in their school garden next week.",
                    "choices": ["are", "is", "am", "was"],
                    "correct_answer": "are",
                    "explanation": "'They' takes the plural auxiliary 'are' in the 'going to' future structure."
                }
            },
            {
                "sort_order": 9,
                "title": "What are they going to be?",
                "book_page": 13,
                "grammar": "Future career aspirations: 'What are you going to be? I am going to be an engineer / a pilot / a doctor.'",
                "vocab": "career (مهنة/مسار وظيفي), engineer (مهندس), pilot (طيار), journalist (صحفي), mechanic (ميكانيكي), architect (معماري)",
                "example": {
                    "title": "Expressing future career ambition",
                    "problem": "How does someone express their dream of flying planes in the future?",
                    "solution": "I am going to be a pilot.",
                    "explanation": "'A pilot' is the professional title for someone who flies aircraft."
                },
                "exercise": {
                    "question": "A person who designs buildings and houses is an:",
                    "choices": ["architect", "carpenter", "baker", "electrician"],
                    "correct_answer": "architect",
                    "explanation": "An architect designs buildings and structural plans."
                }
            },
            {
                "sort_order": 10,
                "title": "The snake - episode 1",
                "book_page": 14,
                "grammar": "Narrative past continuous vs past simple: 'While they were walking, they saw a dangerous snake.'",
                "vocab": "snake (ثعبان/أفعى), dangerous (خطير), path (ممر/طريق), scream (يصرخ), stick (عصا), bite (يلدغ/يعض)",
                "example": {
                    "title": "Past Continuous with 'While'",
                    "problem": "Combine using While: 'Tom was walking on the path. He saw a snake.'",
                    "solution": "While Tom was walking on the path, he saw a snake.",
                    "explanation": "'While' is followed by past continuous for the ongoing background action interrupted by a past simple event."
                },
                "exercise": {
                    "question": "While the boys ________ through the woods, they heard a strange noise.",
                    "choices": ["were walking", "walk", "are walking", "walks"],
                    "correct_answer": "were walking",
                    "explanation": "The ongoing past action requires the past continuous 'were walking'."
                }
            },
            {
                "sort_order": 11,
                "title": "Language review 1",
                "book_page": 15,
                "grammar": "Consolidation of Unit 2: descriptive adjectives, opposites, telling time, 'going to' future plans, and past narrative tenses.",
                "vocab": "review (مراجعة), adjectives (صفات), tense (زمن), summary (ملخص), practice (تدريب)",
                "example": {
                    "title": "Unit 2 Grammar Summary",
                    "problem": "State the rule for future plans decided before the moment of speaking.",
                    "solution": "Subject + am/is/are + going to + base verb.",
                    "explanation": "'Going to' conveys planned future events and intentions."
                },
                "exercise": {
                    "question": "Which of the following sentences correctly expresses a planned future action?",
                    "choices": ["She is going to study medicine next year.", "She goes medicine next year.", "She went study next year.", "She study going medicine."],
                    "correct_answer": "She is going to study medicine next year.",
                    "explanation": "'Is going to study' follows the correct grammatical pattern."
                }
            }
        ]
    },
    {
        "part_num": 1,
        "unit_order": 3,
        "title": "Unit 3: Other countries",
        "description": "Weather forecasts, months of the year, seasons, climate of Yemen, writing dates, comparative and superlative adjectives, comparing countries (area, population, agriculture, industry), and the world.",
        "lessons": [
            {
                "sort_order": 1,
                "title": "What is the weather like?",
                "book_page": 16,
                "grammar": "Weather vocabulary and future predictions with 'will': 'It will be cloudy with some rain in the morning.'",
                "vocab": "weather (الطقس), forecast (النشرة الجوية), cloudy (غائم), sunny (مشمس), warm (دافئ), cool (معتدل البرودة), temperature (درجة الحرارة)",
                "example": {
                    "title": "Describing weather forecast",
                    "problem": "How do you say that tomorrow's temperature will be 25 degrees Celsius and rainy?",
                    "solution": "It will be rainy with a temperature of 25 degrees Celsius.",
                    "explanation": "'Will be' expresses future weather predictions."
                },
                "exercise": {
                    "question": "When the sky is completely covered with clouds and there is no sun, the weather is:",
                    "choices": ["cloudy", "sunny", "dry", "hot"],
                    "correct_answer": "cloudy",
                    "explanation": "'Cloudy' means full of clouds."
                }
            },
            {
                "sort_order": 2,
                "title": "The months of the year",
                "book_page": 17,
                "grammar": "Names and spellings of the 12 months; prepositions of time (in January, on 15th May).",
                "vocab": "January, February, March, April, May, June, July, August, September, October, November, December, seasons (فصول السنة)",
                "example": {
                    "title": "Prepositions with months vs dates",
                    "problem": "Which preposition do we use with months alone vs specific dates?",
                    "solution": "Use 'in' for months (in August), and 'on' for specific calendar dates (on 14th August).",
                    "explanation": "'In' is for general time periods like months/years; 'on' is for specific days and dates."
                },
                "exercise": {
                    "question": "Yemen's national revolution day is celebrated ________ September 26th.",
                    "choices": ["on", "in", "at", "by"],
                    "correct_answer": "on",
                    "explanation": "Specific dates always take the preposition 'on'."
                }
            },
            {
                "sort_order": 3,
                "title": "The weather in Yemen",
                "book_page": 18,
                "grammar": "Describing climatic variations across Yemeni regions (coasts, mountains, desert) in summer and winter.",
                "vocab": "mountainous (جبلي), coastal (ساحلي), humid (رطب), monsoon rains (أمطار موسمية), mild (معتدل), freezing (شديد البرودة)",
                "example": {
                    "title": "Climatic contrast in Yemen",
                    "problem": "Contrast the summer weather on the Yemeni coast with that in the western mountains (e.g. Ibb).",
                    "solution": "The coast is hot and humid, while the western mountains are mild with heavy monsoon rains.",
                    "explanation": "Topography significantly modifies Yemen's regional climate."
                },
                "exercise": {
                    "question": "In summer, the climate of the Yemeni coastal areas like Aden and Hodeidah is:",
                    "choices": ["hot and humid", "freezing cold", "snowy and dry", "cool and icy"],
                    "correct_answer": "hot and humid",
                    "explanation": "Yemen's coastal plains experience high temperatures and humidity in summer."
                }
            },
            {
                "sort_order": 4,
                "title": "Dates",
                "book_page": 19,
                "grammar": "Ordinal numbers for dates (first, second, third, fourth... thirty-first); writing vs speaking dates.",
                "vocab": "ordinal numbers (الأرقام الترتيبية), first (1st), second (2nd), third (3rd), calendar (تقويم)",
                "example": {
                    "title": "Pronouncing written dates",
                    "problem": "How is '2nd December' read aloud in formal English?",
                    "solution": "The second of December.",
                    "explanation": "Spoken dates include the definite article 'the' and the preposition 'of'."
                },
                "exercise": {
                    "question": "The abbreviation for 'third' in calendar dates is:",
                    "choices": ["3rd", "3th", "3st", "3nd"],
                    "correct_answer": "3rd",
                    "explanation": "Third is abbreviated as 3rd."
                }
            },
            {
                "sort_order": 5,
                "title": "Four countries",
                "book_page": 20,
                "grammar": "Reading texts about four distinct nations (France, India, Oman, Japan); area, population, agriculture, and exports.",
                "vocab": "country (دولة), population (عدد السكان), area (المساحة), crops (محاصيل), industry (صناعة), oil (نفط), rice (أرز)",
                "example": {
                    "title": "Extracting facts from country profiles",
                    "problem": "Which country among the four is famous for growing tea and spices and has a huge population?",
                    "solution": "India.",
                    "explanation": "India is renowned for tea plantations, spices, and a massive population."
                },
                "exercise": {
                    "question": "In the Arab Gulf, Oman is well known for producing oil and:",
                    "choices": ["frankincense and dates", "snowboards", "pineapples", "silk fabrics"],
                    "correct_answer": "frankincense and dates",
                    "explanation": "Oman has historically produced high-quality frankincense (luban) and dates."
                }
            },
            {
                "sort_order": 6,
                "title": "Comparing countries",
                "book_page": 22,
                "grammar": "Comparative and superlative forms of short and long adjectives (bigger than, the biggest; more populous than, the most populous).",
                "vocab": "comparative (مقارنة بين اثنين), superlative (تفضيل), bigger (أكبر), smaller (أصغر), more crowded (أكثر ازدحاماً)",
                "example": {
                    "title": "Forming comparative sentences",
                    "problem": "Compare India and Oman in terms of population size using 'large'.",
                    "solution": "India has a much larger population than Oman.",
                    "explanation": "'Larger than' is the comparative form of the one-syllable adjective 'large'."
                },
                "exercise": {
                    "question": "Russia is the ________ country in the world by land area.",
                    "choices": ["biggest", "bigger", "big", "more big"],
                    "correct_answer": "biggest",
                    "explanation": "'The biggest' is the superlative form required when comparing one item to all others."
                }
            },
            {
                "sort_order": 7,
                "title": "The world",
                "book_page": 23,
                "grammar": "Continents, oceans, hemispheres, and world geography; superlative facts (highest mountain, longest river).",
                "vocab": "continents (قارات), oceans (محيطات), Pacific (الهادئ), Atlantic (الأطلسي), Mount Everest (قمة إيفرست), River Nile (نهر النيل)",
                "example": {
                    "title": "World geography superlatives",
                    "problem": "What is the longest river and the highest mountain peak in the world?",
                    "solution": "The longest river is the River Nile; the highest mountain is Mount Everest.",
                    "explanation": "The Nile is approx 6,670 km long; Everest is 8,848 m high."
                },
                "exercise": {
                    "question": "The largest ocean in the world is the:",
                    "choices": ["Pacific Ocean", "Indian Ocean", "Atlantic Ocean", "Arctic Ocean"],
                    "correct_answer": "Pacific Ocean",
                    "explanation": "The Pacific Ocean is the largest and deepest ocean on Earth."
                }
            },
            {
                "sort_order": 8,
                "title": "The snake - episode 2",
                "book_page": 24,
                "grammar": "Narrative comprehension: resolving crises, quick thinking in the face of danger, past continuous.",
                "vocab": "crept (تسلل/زحف), motionless (بلا حراك), struck (ضرب/لدغ), brave (شجاع), rescue (إنقاذ)",
                "example": {
                    "title": "Reading narrative dialogue",
                    "problem": "What did the characters do when they realized the snake was poisonous?",
                    "solution": "They stood completely still without moving until it slithered away into the rocks.",
                    "explanation": "Staying still avoids provoking aggressive serpent defense strikes."
                },
                "exercise": {
                    "question": "The boys decided to stay completely still because snakes usually attack when they sense:",
                    "choices": ["sudden movement and threat", "quiet thinking", "gentle breathing", "closed eyes"],
                    "correct_answer": "sudden movement and threat",
                    "explanation": "Sudden movements trigger defensive strikes in reptiles."
                }
            },
            {
                "sort_order": 9,
                "title": "Language review 2",
                "book_page": 25,
                "grammar": "Consolidation of Unit 3: weather terminology, dates, comparatives (-er / more) and superlatives (-est / most).",
                "vocab": "review (مراجعة شاملة), comparative rules, weather charts",
                "example": {
                    "title": "Comparative vs Superlative rule",
                    "problem": "When do we use '-er than' versus 'the -est'?",
                    "solution": "Use '-er than' to compare two entities; use 'the -est' to single out one entity among three or more.",
                    "explanation": "Comparative = 2 items; Superlative = 3 or more items."
                },
                "exercise": {
                    "question": "Which sentence is grammatically correct?",
                    "choices": ["Sana'a is cooler than Hodeidah in summer.", "Sana'a is more cool than Hodeidah.", "Sana'a is cool than Hodeidah.", "Sana'a is coolest than Hodeidah."],
                    "correct_answer": "Sana'a is cooler than Hodeidah in summer.",
                    "explanation": "'Cool' is a one-syllable adjective, so its comparative form is 'cooler than'."
                }
            }
        ]
    },
    {
        "part_num": 1,
        "unit_order": 4,
        "title": "Unit 4: Visiting Japan",
        "description": "Cross-cultural communication, pen-friends, letters, air travel, meeting people at international airports, Japanese customs and traditional dining etiquette, and language review.",
        "lessons": [
            {
                "sort_order": 1,
                "title": "A Japanese pen-friend",
                "book_page": 26,
                "grammar": "Present Simple for personal introductions, age, hobbies, and polite pen-friend invitation letters.",
                "vocab": "pen-friend (صديق بالمراسلة), application form (استمارة طلب), Japan (اليابان), Japanese (ياباني), secondary school (مدرسة ثانوية)",
                "example": {
                    "title": "Writing to a pen-friend",
                    "problem": "How does Yuki start his introductory letter to Fuad?",
                    "solution": "'Dear Fuad, Would you like to be my pen-friend? Please say yes...'",
                    "explanation": "Friendly, polite opening expressions establish a welcoming relationship."
                },
                "exercise": {
                    "question": "Fuad received an introductory letter from a 14-year-old boy living in:",
                    "choices": ["Japan", "Canada", "Britain", "Australia"],
                    "correct_answer": "Japan",
                    "explanation": "Yuki is a Japanese boy who wrote to Fuad."
                }
            },
            {
                "sort_order": 2,
                "title": "A letter to Yuki",
                "book_page": 27,
                "grammar": "Informal letter writing conventions: sender address on top-right, date, greeting, paragraphs, ending.",
                "vocab": "invitation (دعوة), accept (يقبل), visit (يزور), ticket (تذكرة), flight (رحلة طيران)",
                "example": {
                    "title": "Informal letter sign-off",
                    "problem": "What sign-off phrase is suitable for a letter to a close friend?",
                    "solution": "Best wishes / Yours / Best regards.",
                    "explanation": "Informal letters use friendly sign-offs followed by the sender's first name."
                },
                "exercise": {
                    "question": "In an English letter, the date is usually written:",
                    "choices": ["below the sender's address", "at the very bottom of the page", "inside the envelope only", "in the middle of the text"],
                    "correct_answer": "below the sender's address",
                    "explanation": "The date is placed directly beneath the sender's address at the top right."
                }
            },
            {
                "sort_order": 3,
                "title": "Travelling by air",
                "book_page": 28,
                "grammar": "Airport procedures and vocabulary; modal verbs for passengers (must fasten seatbelts, boarding pass).",
                "vocab": "airport (مطار), boarding pass (بطاقة صعود الطائرة), passport (جواز سفر), flight attendant (مضيفة طيران), seatbelt (حزام الأمان), take off (تقلع الطائرة)",
                "example": {
                    "title": "Airport safety instruction",
                    "problem": "What announcement is made before an airplane takes off?",
                    "solution": "Please fasten your seatbelts and ensure your seats are in the upright position.",
                    "explanation": "Standard aviation safety regulation requires fastened seatbelts during takeoff and landing."
                },
                "exercise": {
                    "question": "The official document you must show to travel to another country is a:",
                    "choices": ["passport", "library card", "driving licence", "receipt"],
                    "correct_answer": "passport",
                    "explanation": "A passport is the official government document for international border crossings."
                }
            },
            {
                "sort_order": 4,
                "title": "Which one is Yuki?",
                "book_page": 29,
                "grammar": "Identifying people in a crowd using visual descriptors and present continuous ('He is wearing a kimono / a black jacket').",
                "vocab": "arrivals hall (صالة الوصول), recognize (يتعرف على), kimono (كيمونو - اللباس التقليدي الياباني), luggage (أمتعة)",
                "example": {
                    "title": "Identifying someone at the airport",
                    "problem": "How does Yuki describe his father so Fuad can recognize him at Tokyo airport?",
                    "solution": "He is tall with glasses and will be wearing a dark suit.",
                    "explanation": "Combining physical attributes with distinctive clothing enables easy recognition."
                },
                "exercise": {
                    "question": "Yuki's mother at the airport was wearing a traditional Japanese dress called a:",
                    "choices": ["kimono", "sari", "kilt", "scarf"],
                    "correct_answer": "kimono",
                    "explanation": "The kimono is the traditional national dress of Japan."
                }
            },
            {
                "sort_order": 5,
                "title": "Fuad meets Yuki",
                "book_page": 30,
                "grammar": "Greetings and cultural etiquette: bowing (Japanese custom) vs shaking hands; polite introductions ('Pleased to meet you').",
                "vocab": "bow (ينحني تحية), shake hands (يصافح باليد), welcome (يرحب), polite (مؤدب), custom (عادة اجتماعية)",
                "example": {
                    "title": "Responding to formal introductions",
                    "problem": "What is the polite standard response to 'Pleased to meet you'?",
                    "solution": "Pleased to meet you, too.",
                    "explanation": "Repeating the courtesy with 'too' affirms mutual pleasure."
                },
                "exercise": {
                    "question": "In Japanese cultural etiquette, people greet each other respectfully by:",
                    "choices": ["bowing", "hugging", "waving flags", "snapping fingers"],
                    "correct_answer": "bowing",
                    "explanation": "Bowing is the customary traditional Japanese greeting."
                }
            },
            {
                "sort_order": 6,
                "title": "Fuad's first meal in Japan",
                "book_page": 31,
                "grammar": "Dining etiquette; using chopsticks; expressing opinions about new food ('delicious, strange, tasty').",
                "vocab": "chopsticks (عيدان الأكل), raw fish (سمك نيئ - ساشيمي), green tea (شاي أخضر), delicious (لذيذ), floor cushions (وسائد جلوس)",
                "example": {
                    "title": "Describing dining customs",
                    "problem": "How do traditional Japanese families sit and eat their meals?",
                    "solution": "They take off their shoes, sit on cushions on the floor, and eat with chopsticks.",
                    "explanation": "Traditional Japanese dining involves tatami mats, low tables, and chopsticks."
                },
                "exercise": {
                    "question": "Instead of knives and forks, people in Japan traditionally eat their food using:",
                    "choices": ["chopsticks", "toothpicks", "metal spoons only", "fingers only"],
                    "correct_answer": "chopsticks",
                    "explanation": "Chopsticks are the traditional eating utensils in East Asia."
                }
            },
            {
                "sort_order": 7,
                "title": "The snake - episode 3",
                "book_page": 33,
                "grammar": "Concluding narrative story; past simple and past perfect sequence of events.",
                "vocab": "safe (آمن), relieved (مرتاح البال), reward (مكافأة), village leader (شيخ/عاقل القرية)",
                "example": {
                    "title": "Story conclusion lesson",
                    "problem": "What moral lesson did the children learn from their snake encounter?",
                    "solution": "Always watch the path carefully in the countryside and never panic when encountering wildlife.",
                    "explanation": "Staying calm and alert prevents outdoor accidents."
                },
                "exercise": {
                    "question": "At the end of the adventure, the boys were happy because they were finally:",
                    "choices": ["safe and unharmed", "lost in the woods", "bitten by the snake", "hungry and crying"],
                    "correct_answer": "safe and unharmed",
                    "explanation": "The story resolves with the boys returning home safely."
                }
            },
            {
                "sort_order": 8,
                "title": "Language review 3",
                "book_page": 34,
                "grammar": "Consolidation of Unit 4: letter writing conventions, cultural etiquette, travel terminology, and past narrative tenses.",
                "vocab": "review (مراجعة), etiquette (آداب السلوك), international travel",
                "example": {
                    "title": "Unit 4 Comprehensive Rule",
                    "problem": "What distinguishes formal and informal letters in English?",
                    "solution": "Informal letters use casual greetings (Dear friend), contractions (I'm, can't), and warm sign-offs (Love, Best wishes).",
                    "explanation": "Audience dictates the tone and register of written English."
                },
                "exercise": {
                    "question": "Which phrase is commonly used to end a friendly, informal letter to a pen-friend?",
                    "choices": ["Best wishes,", "Yours faithfully,", "To whom it may concern,", "Sincerely sir,"],
                    "correct_answer": "Best wishes,",
                    "explanation": "'Best wishes' is a standard warm sign-off for friends and peers."
                }
            }
        ]
    },

    # ================= PART 2 =================
    {
        "part_num": 2,
        "unit_order": 5,
        "title": "Unit 5: Safety",
        "description": "Safety warnings and imperatives, home hazards, parental precautions, giving advice with should/shouldn't, newspaper accident reports, road and maritime safety, and language review.",
        "lessons": [
            {
                "sort_order": 1,
                "title": "Warnings to children",
                "book_page": 35,
                "grammar": "Negative imperatives for safety warnings: 'Don't touch that! You'll cut yourself. Don't play in the kitchen! You'll burn yourself.'",
                "vocab": "warnings (تحذيرات), scissors (مقص), matches (أعواد ثقاب), sharp knife (سكين حاد), burn (يحترق), cut (يجرح)",
                "example": {
                    "title": "Imperative warning with consequence",
                    "problem": "Warn a child not to touch hot boiling water, giving the consequence.",
                    "solution": "Don't touch that hot water! You will burn yourself.",
                    "explanation": "'Don't + verb' gives an immediate warning; 'You will...' states the resulting danger."
                },
                "exercise": {
                    "question": "Don't play with matches, because you will:",
                    "choices": ["burn yourself and start a fire", "win a gold medal", "learn to cook delicious food", "read a nice story"],
                    "correct_answer": "burn yourself and start a fire",
                    "explanation": "Playing with matches risks severe burns and dangerous house fires."
                }
            },
            {
                "sort_order": 2,
                "title": "Warnings to parents",
                "book_page": 36,
                "grammar": "Imperatives and advice directed to parents: 'Keep medicines out of reach of children. Never leave plastic bags near babies.'",
                "vocab": "medicines (أدوية), out of reach (بعيداً عن متناول الأيدي), suffocate (يختنق), poison (سم), plastic bags (أكياس بلاستيكية)",
                "example": {
                    "title": "Medicine safety warning",
                    "problem": "State the standard safety rule for storing household medicines.",
                    "solution": "Always keep medicines in a locked cabinet out of the reach of children.",
                    "explanation": "Children mistake colorful pills for candy, leading to poisoning."
                },
                "exercise": {
                    "question": "Parents should keep household chemicals and medicines:",
                    "choices": ["out of reach of young children", "on the kitchen floor", "in toy boxes", "on the dining table"],
                    "correct_answer": "out of reach of young children",
                    "explanation": "Chemicals and medicines must be stored high up and locked away."
                }
            },
            {
                "sort_order": 3,
                "title": "Giving advice",
                "book_page": 37,
                "grammar": "Modal verbs for advice: 'You should / You shouldn't + base verb'; 'If I were you, I would...'",
                "vocab": "advice (نصيحة), helmet (خوذة), seatbelt (حزام أمان), cross the road (يعبر الشارع), sensible (عاقل/حكيم)",
                "example": {
                    "title": "Giving advice with 'should'",
                    "problem": "Give advice to a classmate who is riding a bicycle in busy traffic.",
                    "solution": "You should always wear a protective helmet.",
                    "explanation": "'Should' expresses recommended and prudent behavior."
                },
                "exercise": {
                    "question": "You look very tired and ill. You ________ see a doctor.",
                    "choices": ["should", "shouldn't", "mustn't", "don't"],
                    "correct_answer": "should",
                    "explanation": "'Should' is used to give constructive health advice."
                }
            },
            {
                "sort_order": 4,
                "title": "Accidents in the news",
                "book_page": 38,
                "grammar": "Past simple and passive voice in journalistic reports: 'A young boy was rescued from a burning building yesterday.'",
                "vocab": "accident (حادث), headline (عنوان رئيسي), ambulance (سيارة إسعاف), firefighter (رجل إطفاء), injure (يصيب)",
                "example": {
                    "title": "Journalistic headline comprehension",
                    "problem": "Turn this news event into a passive report: 'Firefighters saved three children.'",
                    "solution": "Three children were saved by firefighters.",
                    "explanation": "News reports emphasize the victims/result using the passive voice."
                },
                "exercise": {
                    "question": "When a severe traffic accident happens, people immediately call an:",
                    "choices": ["ambulance", "aeroplane", "air balloon", "ice-cream truck"],
                    "correct_answer": "ambulance",
                    "explanation": "Ambulances transport injured people to emergency hospital care."
                }
            },
            {
                "sort_order": 5,
                "title": "Road safety",
                "book_page": 39,
                "grammar": "Imperatives and rules for pedestrian safety: 'Look left, look right, then look left again before crossing.'",
                "vocab": "pedestrian (مشاة), zebra crossing (ممر مشاة مخطط), traffic lights (إشارات المرور), pavement (رصيف), kerb (حافة الرصيف)",
                "example": {
                    "title": "Safe road crossing rule",
                    "problem": "What is the golden rule of pedestrian road crossing?",
                    "solution": "Stop at the kerb, look left, look right, listen for traffic, and cross only when the road is clear.",
                    "explanation": "Looking both ways prevents vehicle collisions."
                },
                "exercise": {
                    "question": "Pedestrians should always walk on the ________ instead of walking in the middle of the road.",
                    "choices": ["pavement / sidewalk", "highway lanes", "car roofs", "railway tracks"],
                    "correct_answer": "pavement / sidewalk",
                    "explanation": "Pavements provide safe walking areas separated from motorized traffic."
                }
            },
            {
                "sort_order": 6,
                "title": "Going fishing",
                "book_page": 40,
                "grammar": "Maritime safety vocabulary; 'always / never' imperatives for boat trips.",
                "vocab": "lifejacket (سترة نجاة), sea (بحر), motor (محرك), oars (مجدافان), radio (جهاز لاسلكي), storm (عاصفة)",
                "example": {
                    "title": "Boating safety rule",
                    "problem": "What vital safety item must every person wear on a fishing boat trip?",
                    "solution": "A lifejacket.",
                    "explanation": "Lifejackets keep people afloat in the water if the boat capsizes."
                },
                "exercise": {
                    "question": "Before going out to sea on a fishing trip, fishermen must always check the:",
                    "choices": ["weather forecast", "cinema schedule", "sports scores", "dinner menu"],
                    "correct_answer": "weather forecast",
                    "explanation": "Checking the weather forecast prevents getting caught in dangerous sea storms."
                }
            },
            {
                "sort_order": 7,
                "title": "Peter's boat",
                "book_page": 41,
                "grammar": "Narrative reading: assessing nautical risks; contrasting sensible preparation with carelessness.",
                "vocab": "sensible (حكيم/حريص), check (يفحص), equipment (معدات), flare (مشعل استغاثة), engine (محرك)",
                "example": {
                    "title": "Preparedness vs carelessness",
                    "problem": "Why was Peter's boat trip safe and successful?",
                    "solution": "Because Peter carefully checked his engine, brought spare fuel, oars, lifejackets, and a radio.",
                    "explanation": "Thorough preparation ensures safety in hazardous environments."
                },
                "exercise": {
                    "question": "Peter brought spare fuel and oars because if the engine stops, he can:",
                    "choices": ["row the boat safely back to shore", "abandon the boat", "swim across the ocean", "fly into the sky"],
                    "correct_answer": "row the boat safely back to shore",
                    "explanation": "Oars provide manual propulsion if mechanical motors fail."
                }
            },
            {
                "sort_order": 8,
                "title": "Terry's boat",
                "book_page": 42,
                "grammar": "Past continuous vs past simple in an emergency narrative: 'While they were fishing, the motor stopped.'",
                "vocab": "careless (مهمل/مستهتر), run out of petrol (نفد الوقود), drifted (انجرف مع التيارات), rescue helicopter (طائرة إنقاذ)",
                "example": {
                    "title": "Consequences of negligence",
                    "problem": "What mistake did Terry make before setting sail?",
                    "solution": "He did not check his fuel tank, forgot lifejackets, and took no emergency radio.",
                    "explanation": "Neglecting basic safety rules leads to life-threatening distress at sea."
                },
                "exercise": {
                    "question": "Terry's boat was in grave danger at sea because he ran out of:",
                    "choices": ["petrol (fuel)", "water to swim in", "salt", "passengers"],
                    "correct_answer": "petrol (fuel)",
                    "explanation": "The motor stopped working because the fuel tank was empty."
                }
            },
            {
                "sort_order": 9,
                "title": "Tom and Tariq - the suitcases",
                "book_page": 43,
                "grammar": "Humorous narrative story; confusing identical suitcases; reported speech clues.",
                "vocab": "suitcases (حقائب سفر), identical (متطابقة), baggage reclaim (استلام الأمتعة), mix-up (خلط/التباس)",
                "example": {
                    "title": "Airport baggage mix-up",
                    "problem": "What happened to Tom and Tariq's luggage at the airport terminal?",
                    "solution": "They accidentally took someone else's black suitcase that looked identical to theirs.",
                    "explanation": "Identical bags without distinctive tags cause frequent luggage mix-ups."
                },
                "exercise": {
                    "question": "To avoid suitcase mix-ups at airports, passengers should attach a clear:",
                    "choices": ["name and address luggage tag", "sticker with no name", "blank envelope", "mirror"],
                    "correct_answer": "name and address luggage tag",
                    "explanation": "Luggage tags with names ensure correct suitcase identification."
                }
            },
            {
                "sort_order": 10,
                "title": "Language review 4",
                "book_page": 45,
                "grammar": "Consolidation of Unit 5: imperatives (Don't... / Always...), modals of advice (should / shouldn't), safety vocabulary.",
                "vocab": "review (مراجعة), safety rules (قواعد السلامة), road signs",
                "example": {
                    "title": "Unit 5 Grammar Summary",
                    "problem": "Differentiate between an imperative warning and friendly advice.",
                    "solution": "Imperative warning: 'Don't run across the road!' (urgent command). Advice: 'You should look both ways.' (recommendation).",
                    "explanation": "Imperatives convey urgency; 'should' conveys counsel."
                },
                "exercise": {
                    "question": "Which of these is a direct safety imperative?",
                    "choices": ["Don't touch that broken glass!", "You might like to read.", "I think it is nice.", "She was sleeping."],
                    "correct_answer": "Don't touch that broken glass!",
                    "explanation": "'Don't touch...' is a direct negative imperative command for safety."
                }
            }
        ]
    },
    {
        "part_num": 2,
        "unit_order": 6,
        "title": "Unit 6: Helping others",
        "description": "Community services and helping professions (firefighters, social workers, paramedics), emergency responses, people with disabilities, special education teachers and schools, and language review.",
        "lessons": [
            {
                "sort_order": 1,
                "title": "People who help others",
                "book_page": 46,
                "grammar": "Relative clauses with 'who': 'A fireman is a person who puts out fires. A nurse is someone who takes care of the sick.'",
                "vocab": "firefighter (رجل إطفاء), paramedic (مسعف), social worker (أخصائي اجتماعي), volunteer (متطوع), community service (خدمة المجتمع)",
                "example": {
                    "title": "Defining professions with 'who'",
                    "problem": "Define the role of a paramedic using a relative clause with 'who'.",
                    "solution": "A paramedic is a trained professional who provides emergency medical care at accidents.",
                    "explanation": "'Who' links a person to their characteristic action or duty."
                },
                "exercise": {
                    "question": "A firefighter is a brave person who:",
                    "choices": ["puts out fires and saves lives", "sells vegetables in market", "repairs watches and clocks", "flies passenger airplanes"],
                    "correct_answer": "puts out fires and saves lives",
                    "explanation": "Firefighters extinguish fires and rescue trapped individuals."
                }
            },
            {
                "sort_order": 2,
                "title": "What to do in an emergency",
                "book_page": 47,
                "grammar": "Instructions and telephone dialogue for reporting emergencies (police, fire, ambulance); staying calm.",
                "vocab": "emergency (حالة طوارئ), caller (المتصل), operator (مأمور المقسم), address (العنوان), calm (هادئ), service (خدمة)",
                "example": {
                    "title": "Calling emergency services",
                    "problem": "What two vital pieces of information must an emergency caller give immediately?",
                    "solution": "1. What the emergency is (fire, injury, crime). 2. The exact location or address.",
                    "explanation": "Emergency responders need location and nature of distress to dispatch teams."
                },
                "exercise": {
                    "question": "When dialling emergency telephone services, the most important thing to do is to:",
                    "choices": ["stay calm and give your exact address clearly", "scream loudly and hang up", "sing a song", "whisper in secret"],
                    "correct_answer": "stay calm and give your exact address clearly",
                    "explanation": "Remaining calm allows clear communication of vital rescue details."
                }
            },
            {
                "sort_order": 3,
                "title": "People who need help",
                "book_page": 48,
                "grammar": "Modal verbs of ability and empathy: can / cannot; supporting elderly and disabled community members.",
                "vocab": "elderly (كبار السن), blind (كفيف/فاقد البصر), deaf (أصم), wheelchair (كرسي متحرك), support (دعم/مساندة)",
                "example": {
                    "title": "Community solidarity and kindness",
                    "problem": "How can students help an elderly or blind person at a busy road junction?",
                    "solution": "Ask politely: 'May I help you cross the street safely?' and guide them across.",
                    "explanation": "Polite offers of assistance demonstrate civic responsibility and respect."
                },
                "exercise": {
                    "question": "A person who is unable to see with their eyes is described as:",
                    "choices": ["blind", "deaf", "lame", "mute"],
                    "correct_answer": "blind",
                    "explanation": "'Blind' refers to the condition of visual impairment or lack of sight."
                }
            },
            {
                "sort_order": 4,
                "title": "Four special teachers",
                "book_page": 49,
                "grammar": "Reading comprehension: dedication of specialized educators teaching Braille, sign language, and remedial skills.",
                "vocab": "Braille (طريقة برايل للقراءة باللمس), sign language (لغة الإشارة), patient (صبور), dedicated (مخلص), inspire (يلهم)",
                "example": {
                    "title": "Braille reading system",
                    "problem": "How do blind students read books in specialized schools?",
                    "solution": "They use the Braille system, feeling raised dots on paper with their fingertips.",
                    "explanation": "Braille uses patterns of raised dots to represent letters and numbers."
                },
                "exercise": {
                    "question": "Deaf people communicate with their teachers and friends using:",
                    "choices": ["sign language", "loud speakers", "telephones only", "radio waves"],
                    "correct_answer": "sign language",
                    "explanation": "Sign language uses manual hand gestures and facial expressions to communicate."
                }
            },
            {
                "sort_order": 5,
                "title": "Two special schools",
                "book_page": 50,
                "grammar": "Comparative reading: specialized school facilities for hearing and visually impaired children in Yemen.",
                "vocab": "special school (مدرسة خاصة لرعاية ذوي الاحتياجات), facilities (مرافق), equal opportunities (تكافؤ الفرص), talent (موهبة)",
                "example": {
                    "title": "Inclusion in education",
                    "problem": "Why is establishing specialized schools for students with disabilities essential for society?",
                    "solution": "To guarantee every child's right to quality education, build self-reliance, and integrate them fully into national development.",
                    "explanation": "Equitable education unlocks the potential of all citizens."
                },
                "exercise": {
                    "question": "Special schools help students with sensory impairments develop their abilities so they can be:",
                    "choices": ["independent and productive citizens", "isolated from society", "prevented from learning", "neglected at home"],
                    "correct_answer": "independent and productive citizens",
                    "explanation": "Specialized education fosters autonomy, confidence, and civic participation."
                }
            },
            {
                "sort_order": 6,
                "title": "Tom and Tariq - the eggs",
                "book_page": 52,
                "grammar": "Humorous narrative; past simple sequence of mishaps; carrying fragile objects.",
                "vocab": "carton of eggs (طبق بيض), fragile (قابل للكسر), trip over (يتعثر), scrambled (مبعثر/مخفوق), laugh (يضحك)",
                "example": {
                    "title": "Narrative sequence comprehension",
                    "problem": "What mishap occurred when Tariq was carrying the fresh eggs home from the grocer?",
                    "solution": "He tripped over a stone, dropped the box, and all the eggs cracked.",
                    "explanation": "Physical comedy in narratives highlights common childhood accidents."
                },
                "exercise": {
                    "question": "Because eggs are very fragile, people must handle them:",
                    "choices": ["carefully", "roughly", "carelessly", "angrily"],
                    "correct_answer": "carefully",
                    "explanation": "Fragile items break easily unless handled with gentle care."
                }
            },
            {
                "sort_order": 7,
                "title": "Language review 5",
                "book_page": 54,
                "grammar": "Consolidation of Unit 6: relative pronouns (who/which), emergency dialogues, community helping vocabulary.",
                "vocab": "review (مراجعة), relative clause rules, summary",
                "example": {
                    "title": "Relative pronouns: 'Who' vs 'Which'",
                    "problem": "When do we use 'who' versus 'which' in relative clauses?",
                    "solution": "Use 'who' for people; use 'which' (or 'that') for animals, objects, and concepts.",
                    "explanation": "'Who' refers to human beings; 'which' refers to non-humans."
                },
                "exercise": {
                    "question": "The doctor ________ treated my broken arm was very kind and skilled.",
                    "choices": ["who", "which", "where", "when"],
                    "correct_answer": "who",
                    "explanation": "'The doctor' is a person, so the correct relative pronoun is 'who'."
                }
            }
        ]
    },
    {
        "part_num": 2,
        "unit_order": 7,
        "title": "Unit 7: Communications",
        "description": "Signs and non-verbal messages, postal systems and how letters travel across borders, history and evolution of communications technology, distress radio signals, and language review.",
        "lessons": [
            {
                "sort_order": 1,
                "title": "Signs and messages",
                "book_page": 55,
                "grammar": "Interpreting symbols and public signs: 'No smoking, No parking, Emergency exit, Fragile'.",
                "vocab": "signs (إشارات/رموز), public notices (لوحات إرشادية), international symbols (رموز دولية), prohibited (ممنوع), exit (مخرج)",
                "example": {
                    "title": "Interpreting public symbol signs",
                    "problem": "What does a red circle with a diagonal red line across a cigarette indicate?",
                    "solution": "No smoking is allowed in this area.",
                    "explanation": "The red slashed circle universally indicates prohibition."
                },
                "exercise": {
                    "question": "A sign showing a running green figure towards an open door indicates an:",
                    "choices": ["emergency exit", "entrance fee", "underground tunnel", "airport runway"],
                    "correct_answer": "emergency exit",
                    "explanation": "The green running figure is the international sign for an emergency exit."
                }
            },
            {
                "sort_order": 2,
                "title": "Sending a letter",
                "book_page": 56,
                "grammar": "Passive voice: Present Simple ('A letter is written, stamped, posted, sorted, and delivered').",
                "vocab": "stamp (طابع بريد), envelope (ظرف), postbox (صندوق بريد), postman (ساعي البريد), deliver (يسلّم)",
                "example": {
                    "title": "Passive Voice in a process",
                    "problem": "Describe the journey of a letter using the Present Simple Passive.",
                    "solution": "The letter is written, an envelope is stamped, and it is posted in the postbox.",
                    "explanation": "Process descriptions use 'is/are + past participle' to focus on the object and actions."
                },
                "exercise": {
                    "question": "After letters are dropped in the postbox, they are collected and ________ by postal workers.",
                    "choices": ["sorted", "sorting", "sorts", "sort"],
                    "correct_answer": "sorted",
                    "explanation": "Passive voice structure: 'are' + past participle ('sorted')."
                }
            },
            {
                "sort_order": 3,
                "title": "How letters get to different countries",
                "book_page": 57,
                "grammar": "International airmail and overland transport routes; passive voice continued.",
                "vocab": "airmail (البريد الجوي), cargo plane (طائرة شحن), international delivery (تسليم دولي), sorted by country (مفروزة حسب الدولة)",
                "example": {
                    "title": "Airmail transit process",
                    "problem": "How are international letters transported across continents quickly?",
                    "solution": "They are sent as airmail aboard cargo airplanes.",
                    "explanation": "Aviation facilitates rapid international mail distribution."
                },
                "exercise": {
                    "question": "Letters sent to overseas countries are transported rapidly by:",
                    "choices": ["airmail planes", "sailing rafts", "horses", "runners on foot"],
                    "correct_answer": "airmail planes",
                    "explanation": "Airmail is the standard mode for long-distance international postal transport."
                }
            },
            {
                "sort_order": 4,
                "title": "When and where?",
                "book_page": 58,
                "grammar": "Wh- questions for time and place in history: 'When was the telephone invented? Where was paper first made?'",
                "vocab": "invent (يخترع), discover (يكتشف), telephone (هاتف), printing press (مطبعة), centuries ago (منذ قرون)",
                "example": {
                    "title": "Historical passive questions",
                    "problem": "Form a question asking about the time of the telephone's invention.",
                    "solution": "When was the telephone invented?",
                    "explanation": "'When + was/were + subject + past participle' asks about historical dates."
                },
                "exercise": {
                    "question": "Paper was first invented in ________ nearly two thousand years ago.",
                    "choices": ["China", "England", "Australia", "Brazil"],
                    "correct_answer": "China",
                    "explanation": "Historical records credit ancient China with the invention of paper."
                }
            },
            {
                "sort_order": 5,
                "title": "Ways of sending messages",
                "book_page": 59,
                "grammar": "Chronological development of communication: smoke signals, carrier pigeons, telegraph, radio, internet, mobile phones.",
                "vocab": "smoke signals (إشارات دخانية), carrier pigeons (الحمام الزاجل), telegraph (التلغراف), satellite (قمر صناعي), internet (الإنترنت)",
                "example": {
                    "title": "Evolution of telecommunications",
                    "problem": "Contrast ancient long-distance communication with modern communication.",
                    "solution": "Ancients used smoke signals, drum beats, and carrier pigeons; modern people communicate instantly via satellites and the internet.",
                    "explanation": "Technological evolution transformed transmission speed from days to milliseconds."
                },
                "exercise": {
                    "question": "Before electronic cables and telegraphs, people sent urgent written messages across long distances using:",
                    "choices": ["carrier pigeons", "submarines", "bicycles", "television sets"],
                    "correct_answer": "carrier pigeons",
                    "explanation": "Homing pigeons were historically trained to carry light messages over hundreds of miles."
                }
            },
            {
                "sort_order": 6,
                "title": "Flight to Black Mountain",
                "book_page": 61,
                "grammar": "Dramatic adventure narrative: radio communication between pilots and air traffic control tower in bad weather.",
                "vocab": "air traffic control (برج المراقبة الجوية), radar (رادار), distress call (نداء استغاثة - Mayday), turbulence (اضطراب جوي), landing strip (مدرج الهبوط)",
                "example": {
                    "title": "Aviation emergency radio call",
                    "problem": "What international distress call does a pilot transmit during a grave in-flight emergency?",
                    "solution": "'Mayday! Mayday! Mayday!' followed by the aircraft call sign, position, and problem.",
                    "explanation": "'Mayday' is the universal voice distress signal in aviation and maritime operations."
                },
                "exercise": {
                    "question": "The universal emergency distress call used by pilots and ship captains on the radio is:",
                    "choices": ["Mayday", "Hello", "Good morning", "Goodbye"],
                    "correct_answer": "Mayday",
                    "explanation": "'Mayday' (derived from French 'venez m'aider') signifies life-threatening distress."
                }
            },
            {
                "sort_order": 7,
                "title": "What would you do?",
                "book_page": 63,
                "grammar": "Second Conditional for hypothetical scenarios: 'If you were lost in a storm, what would you do? I would call for help.'",
                "vocab": "hypothetical (افتراضي), survive (ينجو), dilemma (معضلة/مأزق), decision (قرار), flash (يومض)",
                "example": {
                    "title": "Second conditional pattern",
                    "problem": "Complete the conditional sentence: 'If I saw a car accident, I (call) ________ the emergency services immediately.'",
                    "solution": "would call",
                    "explanation": "Second conditional structure: 'If + past simple, ... would + base verb'."
                },
                "exercise": {
                    "question": "If you ________ lost in the desert at night, what would you do?",
                    "choices": ["were", "are", "will be", "have been"],
                    "correct_answer": "were",
                    "explanation": "In hypothetical conditional sentences, the past tense 'were' is used with all subjects."
                }
            },
            {
                "sort_order": 8,
                "title": "Tom and Tariq - in the mountains",
                "book_page": 64,
                "grammar": "Narrative conclusion; using mirror reflections and flashlight signals to communicate across mountains.",
                "vocab": "mirror reflection (انعكاس المرآة), flashlight (كشاف ضوئي), Morse code (شفرة مورس), mountain peak (قمة جبلية)",
                "example": {
                    "title": "Optical signalling in emergencies",
                    "problem": "How did the boys signal their location when their phone batteries died in the mountains?",
                    "solution": "They used a pocket mirror to flash sunlight towards the rescue team in the valley.",
                    "explanation": "Mirrors reflect sunlight over great distances and require zero electrical power."
                },
                "exercise": {
                    "question": "On sunny days, lost hikers can signal distress across long distances using a:",
                    "choices": ["pocket mirror reflecting sunlight", "black paper", "silent watch", "bottle of ink"],
                    "correct_answer": "pocket mirror reflecting sunlight",
                    "explanation": "Signal mirrors create brilliant flashes visible for miles."
                }
            },
            {
                "sort_order": 9,
                "title": "Language review 6",
                "book_page": 65,
                "grammar": "Consolidation of Unit 7: Passive voice (Present and Past), communication history, Second Conditional (If + past, would + verb).",
                "vocab": "review (مراجعة), passive voice transformation, conditional forms",
                "example": {
                    "title": "Passive Voice transformation",
                    "problem": "Convert to passive: 'Alexander Graham Bell invented the telephone in 1876.'",
                    "solution": "The telephone was invented by Alexander Graham Bell in 1876.",
                    "explanation": "Past simple passive: 'was/were + past participle'."
                },
                "exercise": {
                    "question": "Millions of electronic emails ________ sent across the world every single minute.",
                    "choices": ["are", "is", "was", "has"],
                    "correct_answer": "are",
                    "explanation": "Plural subject 'emails' requires 'are' in the present passive."
                }
            }
        ]
    },
    {
        "part_num": 2,
        "unit_order": 8,
        "title": "Unit 8: Winning medals",
        "description": "Sports, athletics, Olympic Games history and records, school sports day competitions, sportsmanship, and celebrating champions.",
        "lessons": [
            {
                "sort_order": 1,
                "title": "Sporting facts",
                "book_page": 66,
                "grammar": "Superlative adjectives in sports records: 'The longest race, the fastest runner, the highest jump, the farthest throw.'",
                "vocab": "Olympic Games (الألعاب الأولمبية), marathon (سباق الماراثون - 42.195 كم), gold medal (ميدالية ذهبية), silver (فضية), bronze (برونزية), record (رقم قياسي)",
                "example": {
                    "title": "Superlative in sporting records",
                    "problem": "What is the longest running race in the Olympic athletics program?",
                    "solution": "The Marathon, which is over 42 kilometres long.",
                    "explanation": "The Olympic marathon commemorates the ancient Greek messenger's historic run."
                },
                "exercise": {
                    "question": "The Olympic Games are a global sporting competition that takes place every:",
                    "choices": ["four years", "two years", "ten years", "single year"],
                    "correct_answer": "four years",
                    "explanation": "The Olympic Games occur once every four years."
                }
            },
            {
                "sort_order": 2,
                "title": "The school games",
                "book_page": 67,
                "grammar": "Past simple narrative of athletic events: 'Saleh ran in the 100 metres race. Ali won the high jump.'",
                "vocab": "sports day (يوم رياضي مدرسي), 100 metres race (سباق 100 متر), high jump (الوثب العالي), long jump (الوثب الطويل), winner (فائز), applaud (يصفق)",
                "example": {
                    "title": "Reporting race outcomes",
                    "problem": "How do you report the winner of a 100m sprint race in the past tense?",
                    "solution": "Tariq ran the fastest and won first place in the 100 metres race.",
                    "explanation": "'Won' is the irregular past tense of 'win'."
                },
                "exercise": {
                    "question": "The event in which athletes jump over a high horizontal bar without knocking it down is the:",
                    "choices": ["high jump", "marathon", "swimming race", "relay race"],
                    "correct_answer": "high jump",
                    "explanation": "The high jump tests vertical leaping capability over an elevated crossbar."
                }
            },
            {
                "sort_order": 3,
                "title": "What went wrong?",
                "book_page": 68,
                "grammar": "Explaining reasons and excuses with 'because / so': 'He slipped because the track was wet.'",
                "vocab": "slipped (انزلق), false start (انطلاقة خاطئة), dropped the baton (أسقط عصا التتابع), sportsmanship (روح رياضية), consolation (مواساة)",
                "example": {
                    "title": "Expressing cause with 'because'",
                    "problem": "Explain why the relay team did not win the race.",
                    "solution": "They lost the race because one runner accidentally dropped the baton.",
                    "explanation": "'Because' introduces the cause of an unfortunate outcome."
                },
                "exercise": {
                    "question": "In a 4x100m relay race, runners must pass a smooth wooden or metal stick called a ________ to the next teammate.",
                    "choices": ["baton", "racket", "whistle", "rope"],
                    "correct_answer": "baton",
                    "explanation": "A baton is the cylinder handed over from one runner to another in relay races."
                }
            },
            {
                "sort_order": 4,
                "title": "Tom and Tariq - the medals",
                "book_page": 69,
                "grammar": "Course conclusion story; celebrating teamwork, achievement, friendship, and true sportsmanship.",
                "vocab": "celebration (احتفال), teamwork (عمل جماعي), proud (فخور), trophy (كأس البطولة), medal ceremony (حفل توزيع الميداليات)",
                "example": {
                    "title": "True sportsmanship moral",
                    "problem": "What is the true spirit of sportsmanship celebrated in Unit 8?",
                    "solution": "Playing fairly, doing one's best, respecting opponents, and congratulating the winners cheerfully.",
                    "explanation": "Sportsmanship values respect, effort, and integrity above winning alone."
                },
                "exercise": {
                    "question": "At the award ceremony, the athlete who finishes in first place is awarded a:",
                    "choices": ["gold medal", "bronze medal", "wooden stick", "yellow card"],
                    "correct_answer": "gold medal",
                    "explanation": "First place receives gold, second receives silver, and third receives bronze."
                }
            }
        ]
    }
]

def generate_sql():
    doc = fitz.open("كتب_الصف_التاسع/pupils_book_9.pdf")
    lines = []
    lines.append("""-- ==========================================================
-- Complete Official Yemeni Ministry Curriculum Population:
-- Grade 9 English - Pupil's Book (pupils_book_9.pdf)
-- Total 8 Units, 62 Comprehensive Lessons matching Contents page 3
-- ==========================================================

DO $$
DECLARE
    v_grade_id INT;
    v_subj_id INT;
    v_gs_id INT;
    v_part1_id INT;
    v_part2_id INT;
    v_doc1_id INT;
    v_doc2_id INT;
    v_unit_id INT;
    v_lesson_id INT;
BEGIN
    -- Grade 9
    SELECT id INTO v_grade_id FROM grades WHERE sort_order = 9;
    IF v_grade_id IS NULL THEN
        RAISE EXCEPTION 'Grade 9 not found in database.';
    END IF;

    -- English subject
    SELECT id INTO v_subj_id FROM subjects WHERE code = 'english' OR name LIKE '%إنجليز%';
    IF v_subj_id IS NULL THEN
        RAISE EXCEPTION 'English subject not found in database.';
    END IF;

    -- Grade Subject Link
    SELECT id INTO v_gs_id FROM grade_subjects WHERE grade_id = v_grade_id AND subject_id = v_subj_id;
    IF v_gs_id IS NULL THEN
        INSERT INTO grade_subjects (grade_id, subject_id) VALUES (v_grade_id, v_subj_id) RETURNING id INTO v_gs_id;
    END IF;

    -- ==========================================
    -- PART 1: Semester 1 (Units 1 - 4)
    -- ==========================================
    SELECT id INTO v_part1_id FROM parts WHERE grade_subject_id = v_gs_id AND part_number = 1;
    IF v_part1_id IS NULL THEN
        INSERT INTO parts (grade_subject_id, part_number, title)
        VALUES (v_gs_id, 1, 'اللغة الإنجليزية - الجزء الأول (Units 1-4)')
        RETURNING id INTO v_part1_id;
    ELSE
        UPDATE parts SET title = 'اللغة الإنجليزية - الجزء الأول (Units 1-4)' WHERE id = v_part1_id;
    END IF;

    SELECT id INTO v_doc1_id FROM curriculum_documents WHERE file_url = 'كتب_الصف_التاسع/pupils_book_9.pdf' AND part_id = v_part1_id;
    IF v_doc1_id IS NULL THEN
        INSERT INTO curriculum_documents (grade_id, subject_id, part_id, title, file_url, processed)
        VALUES (v_grade_id, v_subj_id, v_part1_id, 'كتاب الحصة - Pupil''s Book (الجزء الأول)', 'كتب_الصف_التاسع/pupils_book_9.pdf', true)
        RETURNING id INTO v_doc1_id;
    ELSE
        UPDATE curriculum_documents SET title = 'كتاب الحصة - Pupil''s Book (الجزء الأول)', processed = true WHERE id = v_doc1_id;
    END IF;

    -- Clean old units and chunks for Part 1 cleanly
    DELETE FROM lesson_exercises WHERE lesson_id IN (SELECT id FROM lessons WHERE unit_id IN (SELECT id FROM units WHERE part_id = v_part1_id));
    DELETE FROM lesson_examples WHERE lesson_id IN (SELECT id FROM lessons WHERE unit_id IN (SELECT id FROM units WHERE part_id = v_part1_id));
    DELETE FROM lesson_sections WHERE lesson_id IN (SELECT id FROM lessons WHERE unit_id IN (SELECT id FROM units WHERE part_id = v_part1_id));
    DELETE FROM curriculum_chunks WHERE document_id = v_doc1_id OR lesson_id IN (SELECT id FROM lessons WHERE unit_id IN (SELECT id FROM units WHERE part_id = v_part1_id));
    DELETE FROM lessons WHERE unit_id IN (SELECT id FROM units WHERE part_id = v_part1_id);
    DELETE FROM units WHERE part_id = v_part1_id;
""")

    # Populate Part 1 Units (Units 1 to 4)
    for u in [u for u in UNITS_DATA if u["part_num"] == 1]:
        u_order = u["unit_order"]
        lines.append(f"""
    INSERT INTO units (part_id, title, description, sort_order, is_published)
    VALUES (v_part1_id, {sql_str(u['title'])}, {sql_str(u.get('description', ''))}, {u_order}, true)
    RETURNING id INTO v_unit_id;
""")
        for l in u["lessons"]:
            l_order = l["sort_order"]
            bp = l["book_page"]
            pdf_p = bp + 3
            # Extract raw textbook text if page valid
            raw_text = ""
            if 0 <= pdf_p - 1 < len(doc):
                raw_text = doc[pdf_p - 1].get_text().strip()

            content_md = f"""# {u['title']}: {l['title']}
*(Pupil's Book Page {bp})*

## 1. Textbook Passage & Dialogue:
```text
{raw_text}
```

## 2. Key Vocabulary & Expressions:
- **Core Vocabulary:** {l.get('vocab', '')}

## 3. Grammar & Language Focus:
- **Target Structure:** {l.get('grammar', '')}

## 4. Comprehension & Study Notes:
- Focus on communicative competence, reading comprehension, pronunciation, and contextual usage of target English structures in Grade 9 Crescent English Course for Yemen."""

            objectives_str = f"Learn and master '{l['title']}', understand key vocabulary ({l.get('vocab', '')}), and practice target grammar ({l.get('grammar', '')})."

            lines.append(f"""
    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, {sql_str(l['title'])}, {sql_str(objectives_str)}, {sql_str(content_md)}, {l_order}, true)
    RETURNING id INTO v_lesson_id;
""")
            # Sections
            lines.append(f"""
    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'vocabulary', 'Vocabulary & Key Expressions', {sql_str(l.get('vocab', ''))}, 1, true);

    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'grammar', 'Grammar & Language Focus', {sql_str(l.get('grammar', ''))}, 2, true);
""")
            # Example
            if "example" in l:
                ex = l["example"]
                lines.append(f"""
    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, {sql_str(ex['title'])}, {sql_str(ex['problem'])}, {sql_str(ex['solution'])}, {sql_str(ex.get('explanation', ''))}, 'medium', 1, true);
""")
            # Exercise
            if "exercise" in l:
                exer = l["exercise"]
                lines.append(f"""
    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', {sql_str(exer['question'])}, {json_str(exer['choices'])}, {json_str(exer['correct_answer'])}, {sql_str(exer.get('explanation', ''))}, 'easy', 1, true);
""")
            # RAG chunk
            rag_keywords = f"English Grade 9 Pupil's Book {u['title']} {l['title']} Page {bp} {l.get('vocab', '')}"
            lines.append(f"""
    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc1_id, v_lesson_id, 1, {sql_str(content_md)}, {sql_str(rag_keywords)}, {bp});
""")

    lines.append("""
    -- ==========================================
    -- PART 2: Semester 2 (Units 5 - 8)
    -- ==========================================
    SELECT id INTO v_part2_id FROM parts WHERE grade_subject_id = v_gs_id AND part_number = 2;
    IF v_part2_id IS NULL THEN
        INSERT INTO parts (grade_subject_id, part_number, title)
        VALUES (v_gs_id, 2, 'اللغة الإنجليزية - الجزء الثاني (Units 5-8)')
        RETURNING id INTO v_part2_id;
    ELSE
        UPDATE parts SET title = 'اللغة الإنجليزية - الجزء الثاني (Units 5-8)' WHERE id = v_part2_id;
    END IF;

    SELECT id INTO v_doc2_id FROM curriculum_documents WHERE file_url = 'كتب_الصف_التاسع/pupils_book_9.pdf' AND part_id = v_part2_id;
    IF v_doc2_id IS NULL THEN
        INSERT INTO curriculum_documents (grade_id, subject_id, part_id, title, file_url, processed)
        VALUES (v_grade_id, v_subj_id, v_part2_id, 'كتاب الحصة - Pupil''s Book (الجزء الثاني)', 'كتب_الصف_التاسع/pupils_book_9.pdf', true)
        RETURNING id INTO v_doc2_id;
    ELSE
        UPDATE curriculum_documents SET title = 'كتاب الحصة - Pupil''s Book (الجزء الثاني)', processed = true WHERE id = v_doc2_id;
    END IF;

    -- Clean old units and chunks for Part 2 cleanly
    DELETE FROM lesson_exercises WHERE lesson_id IN (SELECT id FROM lessons WHERE unit_id IN (SELECT id FROM units WHERE part_id = v_part2_id));
    DELETE FROM lesson_examples WHERE lesson_id IN (SELECT id FROM lessons WHERE unit_id IN (SELECT id FROM units WHERE part_id = v_part2_id));
    DELETE FROM lesson_sections WHERE lesson_id IN (SELECT id FROM lessons WHERE unit_id IN (SELECT id FROM units WHERE part_id = v_part2_id));
    DELETE FROM curriculum_chunks WHERE document_id = v_doc2_id OR lesson_id IN (SELECT id FROM lessons WHERE unit_id IN (SELECT id FROM units WHERE part_id = v_part2_id));
    DELETE FROM lessons WHERE unit_id IN (SELECT id FROM units WHERE part_id = v_part2_id);
    DELETE FROM units WHERE part_id = v_part2_id;
""")

    # Populate Part 2 Units (Units 5 to 8)
    for u in [u for u in UNITS_DATA if u["part_num"] == 2]:
        u_order = u["unit_order"]
        lines.append(f"""
    INSERT INTO units (part_id, title, description, sort_order, is_published)
    VALUES (v_part2_id, {sql_str(u['title'])}, {sql_str(u.get('description', ''))}, {u_order}, true)
    RETURNING id INTO v_unit_id;
""")
        for l in u["lessons"]:
            l_order = l["sort_order"]
            bp = l["book_page"]
            pdf_p = bp + 3
            # Extract raw textbook text if page valid
            raw_text = ""
            if 0 <= pdf_p - 1 < len(doc):
                raw_text = doc[pdf_p - 1].get_text().strip()

            content_md = f"""# {u['title']}: {l['title']}
*(Pupil's Book Page {bp})*

## 1. Textbook Passage & Dialogue:
```text
{raw_text}
```

## 2. Key Vocabulary & Expressions:
- **Core Vocabulary:** {l.get('vocab', '')}

## 3. Grammar & Language Focus:
- **Target Structure:** {l.get('grammar', '')}

## 4. Comprehension & Study Notes:
- Focus on communicative competence, reading comprehension, pronunciation, and contextual usage of target English structures in Grade 9 Crescent English Course for Yemen."""

            objectives_str = f"Learn and master '{l['title']}', understand key vocabulary ({l.get('vocab', '')}), and practice target grammar ({l.get('grammar', '')})."

            lines.append(f"""
    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, {sql_str(l['title'])}, {sql_str(objectives_str)}, {sql_str(content_md)}, {l_order}, true)
    RETURNING id INTO v_lesson_id;
""")
            # Sections
            lines.append(f"""
    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'vocabulary', 'Vocabulary & Key Expressions', {sql_str(l.get('vocab', ''))}, 1, true);

    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'grammar', 'Grammar & Language Focus', {sql_str(l.get('grammar', ''))}, 2, true);
""")
            # Example
            if "example" in l:
                ex = l["example"]
                lines.append(f"""
    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, {sql_str(ex['title'])}, {sql_str(ex['problem'])}, {sql_str(ex['solution'])}, {sql_str(ex.get('explanation', ''))}, 'medium', 1, true);
""")
            # Exercise
            if "exercise" in l:
                exer = l["exercise"]
                lines.append(f"""
    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', {sql_str(exer['question'])}, {json_str(exer['choices'])}, {json_str(exer['correct_answer'])}, {sql_str(exer.get('explanation', ''))}, 'easy', 1, true);
""")
            # RAG chunk
            rag_keywords = f"English Grade 9 Pupil's Book {u['title']} {l['title']} Page {bp} {l.get('vocab', '')}"
            lines.append(f"""
    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc2_id, v_lesson_id, 1, {sql_str(content_md)}, {sql_str(rag_keywords)}, {bp});
""")

    lines.append("""
    RAISE NOTICE 'English Pupil''s Book (Units 1-8) successfully populated: 8 Units, 62 official Ministry lessons matching Contents page.';
END $$;
""")
    return "\n".join(lines)

if __name__ == "__main__":
    sql_text = generate_sql()
    with open("scripts/seed-complete-english-pupils.sql", "w", encoding="utf-8") as f:
        f.write(sql_text)
    print(f"Generated scripts/seed-complete-english-pupils.sql ({len(sql_text)} bytes)")
