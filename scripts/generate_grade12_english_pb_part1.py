# -*- coding: utf-8 -*-
"""
Generate Grade 12 English - Pupil's Book (Part 1: Units 1 to 3 - 27 Lessons)
Directly from official Yemeni textbook 'pupils_book_12.pdf' (Crescent English Course 6)
"""

import os

def generate():
    content = '''# -*- coding: utf-8 -*-
"""
Official Curriculum Data for Grade 12 English - Pupil's Book (Part 1)
Directly extracted from Yemeni Ministry of Education Textbook 'pupils_book_12.pdf'
Units:
1. Unit 1: Describing things (9 lessons)
2. Unit 2: Reporting events (9 lessons)
3. Unit 3: Looking for a job (9 lessons)
Total: 27 lessons with complete grammar rules, vocabulary, exam examples, and ministerial exercises.
"""

ENGLISH_12_PB_PART1_UNITS = [
    {
        "unit_order": 1,
        "title": "Unit 1: Describing things (وصف الأشياء والمواد والأماكن)",
        "description": "Vocabulary for shapes, animal coverings, and materials; comparison and contrast structures (as...as, the same as, like/unlike, however, although, whereas); adjective ordering; emphasis and information focus; and descriptive writing.",
        "lessons": [
            {
                "sort_order": 1,
                "title": "Lesson 1.1: Shapes, coverings and materials (الأشكال والأغطية والمواد)",
                "objectives": "To identify and use adjectives for geometric shapes, animal coverings, and manufacturing materials, and form descriptive sentences.",
                "content": """# Unit 1: Describing Things - Lesson 1.1: Shapes, Coverings and Materials

## 1. Key Vocabulary:
### A. Shapes (الأشكال الهندسية):
- **rectangular** (مستطيل الشكل): having four straight sides with two longer than the others.
- **round** (دائري / مستدير): shaped like a circle or ball (e.g., an orange, a football).
- **curved** (منحنٍ): having a bend or curve without sharp angles (e.g., a banana).
- **square** (مربع): having four equal straight sides and four right angles.
- **triangular** (مثلث الشكل): having three straight sides and three angles.
- **straight** (مستقيم): continuing in one direction without bending (e.g., a ruler).

### B. Animal Coverings (أغطية أجسام الحيوانات):
- **hair** (شعر): e.g., dogs, cats, humans.
- **feathers** (ريش): e.g., birds, eagles, ducks.
- **skin** (جلد): e.g., frogs, elephants.
- **fur** (فرو): e.g., foxes, bears, cats.
- **scales** (قشور / حراشف): e.g., fish, snakes, reptiles.
- **wool** (صوف): e.g., sheep, camels, llamas.

### C. Materials (المواد المصنوع منها الشيء):
- **wood** (خشب): tables, doors, pencils.
- **glass** (زجاج): windows, drinking glasses, mirrors.
- **paper** (ورق): books, notebooks, newspapers.
- **plastic** (بلاستيك): pens, bottles, bowls.
- **metal** (معدن): forks, cars, keys, knives.
- **cloth** (قماش): dresses, shirts, curtains.

## 2. Sentence Patterns:
- To describe shape: *An orange is round.* / *The road sign is triangular.*
- To describe animal covering: *A sheep has wool.* / *A fish has scales.*
- To describe material: *A window is made of glass.* / *The ruler is made of plastic.*

## 3. Ministerial Exam Notes (تنبيهات وزارية):
- Pay close attention to prepositions: *made of* is used when the material does not change its chemical state (e.g., *The chair is made of wood*).
- Differentiate between noun and adjective forms: *rectangle* (noun) vs *rectangular* (adjective); *triangle* (noun) vs *triangular* (adjective).""",
                "sections": [
                    {"type": "vocabulary", "title": "Lexical Groups of Descriptions", "content": "Adjectives describing geometry (triangular, rectangular), biological coverings (fur, scales, wool), and physical composition (metal, glass).", "order": 1},
                    {"type": "grammar", "title": "Descriptive Sentence Construction", "content": "Subject + is made of + material / Subject + has + covering / Subject + is + shape adjective.", "order": 2}
                ],
                "examples": [
                    {"title": "Describing Objects and Materials", "problem": "Write a correct sentence describing a fork using the material 'metal' and the shape 'straight'.", "solution": "A fork is straight and is made of metal.", "explanation": "Use 'is + adjective' for shape, and 'is made of + noun' for material.", "difficulty": "easy", "order": 1}
                ],
                "exercises": [
                    {"type": "multiple_choice", "question": "Fish are covered with _______ which protect their bodies in water.", "choices": ["scales", "feathers", "wool", "fur"], "correct_answer": "scales", "explanation": "Fish have scales (قشور/حراشف) as their natural body covering.", "difficulty": "easy", "order": 1}
                ],
                "rag_keywords": "Grade 12 English, Pupil's Book, Shapes, Coverings, Materials, scales, rectangular, made of"
            },
            {
                "sort_order": 2,
                "title": "Lesson 1.2: Lost (وصف المفقودات والأشخاص التائهين)",
                "objectives": "To practice asking for help politely at information desks, describing lost luggage and persons using comparative adjectives and specific details.",
                "content": """# Unit 1 - Lesson 1.2: Lost

## 1. Dialogue 1: Lost Luggage at Airport Information Desk
- **Passenger:** *Excuse me! Excuse me, miss!*
- **Clerk:** *Can I help you, sir?*
- **Passenger:** *Yes. I've just got off the plane from Paris, but my luggage hasn't arrived yet.*
- **Clerk:** *What am I going to do? No clothes! Nothing!*
- **Clerk:** *Calm down, sir. There's no point in getting upset. Now, can you describe your luggage?*
- **Passenger:** *Two suitcases.*
- **Clerk:** *Are they the same size?*
- **Passenger:** *No. One is bigger than the other.*
- **Clerk:** *Are they the same colour?*
- **Passenger:** *Well, they're both green, but the smaller one is a very light green.*
- **Clerk:** *Ok. What shape are they?*
- **Passenger:** *The larger one is rectangular. The smaller one is more square-looking.*

## 2. Dialogue 2: Lost Sister at Police Station
- **Girl:** *Excuse me, officer. Can you help me, please? My name is June, and I've lost my sister, Kate.*
- **Officer:** *Oh, dear! How old is she?*
- **Girl:** *Ten. She's my twin sister. She's the same age as me.*
- **Officer:** *And does she look the same as you?*
- **Girl:** *No, not really. She's not as tall as me. And she's a little bit fatter. She eats a lot you see.*
- **Officer:** *Is her hair the same colour as yours?*
- **Girl:** *Yes, but mine isn't as long as hers. Hers is much longer.*

## 3. Language Focus:
- Comparing dimensions: *bigger than*, *smaller than*, *the same size*.
- Comparing equality: *the same age as me*, *not as tall as me*.
- Hair comparison: *mine isn't as long as hers*.""",
                "sections": [
                    {"type": "dialogue", "title": "Inquiring at Information Desks", "content": "Polite formulaic expressions: 'Excuse me, can you help me, please?' and 'Calm down, there is no point in getting upset.'", "order": 1},
                    {"type": "grammar", "title": "Comparative Structures in Spoken Contexts", "content": "Using comparative forms (bigger, lighter, longer) to distinguish between items.", "order": 2}
                ],
                "examples": [
                    {"title": "Comparing Two Lost Suitcases", "problem": "How did the passenger describe the shape of his two green suitcases?", "solution": "The larger suitcase is rectangular, while the smaller one is more square-looking.", "explanation": "The dialogue uses 'rectangular' and 'more square-looking' to differentiate between them.", "difficulty": "medium", "order": 1}
                ],
                "exercises": [
                    {"type": "multiple_choice", "question": "In the dialogue 'Lost', June says her twin sister Kate is: 'She's not as tall as me', which means June is _______ Kate.", "choices": ["taller than", "shorter than", "the same height as", "the tallest"], "correct_answer": "taller than", "explanation": "'Not as tall as me' implies the speaker (June) is taller than her sister.", "difficulty": "medium", "order": 1}
                ],
                "rag_keywords": "Lost luggage, describing people, twin sister, comparative adjectives, not as tall as"
            },
            {
                "sort_order": 3,
                "title": "Lesson 1.3: An unusual animal: Rama - the cama (حيوان غير مألوف: الكاما)",
                "objectives": "To read an informative text about animal cross-breeding, understand the genetic blend between camels and llamas, and extract specific factual details.",
                "content": """# Unit 1 - Lesson 1.3: An Unusual Animal - Rama the Cama

## 1. Scientific Background of Cross-Breeding:
- Animals are divided into families:
  - **The cat family:** house-cat, lion, tiger.
  - **The dog family:** dog, wolf, jackal.
- When closely related species mate, they produce a hybrid (crossbreed):
  - Lion + Tiger = **Liger**.
  - Male Camel + Female Llama = **Cama**.

## 2. Profile of Rama the Cama:
- **Date and Place of Birth:** Born in Dubai in January, 1998.
- **Parents:** Male camel (Arabia) and female llama (South America).
- **Physical Characteristics:**
  - **Hump:** Rama has **no hump** on its back (like its mother, the llama).
  - **Ears and Tail:** Short ears and a long tail (like its father, the camel).
  - **Size:** Bigger than a llama, but not as big as a camel.
  - **Fleece/Coat:** Wool coat of the llama (which is very valuable and soft), unlike the coarse hair coat of the camel.
- **Habitat Adaptation:** Camels live in hot desert countries (Arabia), whereas llamas live at heights of 8,000 metres in cold South American mountains.

## 3. Important Ministerial Comprehension Questions:
1. *Is it possible to crossbreed a cat and a dog?* No, because they belong to completely different biological families.
2. *Why would camas like Rama find it hard to live in the wild in Arabia?* Because of their heavy wool coats designed for cold mountain climates.
3. *What advantages does the cama possess?* It combines the strength and endurance of the camel with the valuable, soft wool of the llama.""",
                "sections": [
                    {"type": "reading", "title": "Scientific Hybridization Passage", "content": "Detailed article describing Rama the cama, bred in Dubai in 1998 between a camel and a llama.", "order": 1},
                    {"type": "vocabulary", "title": "Key Animal and Geographical Terms", "content": "crossbreed (تهجين), hump (سنام), llama (حيوان اللاما), valuable (قيّم/ثمين), wild (برّي).", "order": 2}
                ],
                "examples": [
                    {"title": "Analyzing Hybrid Physical Traits", "problem": "Which parent did Rama inherit his short ears and long tail from?", "solution": "Rama inherited short ears and a long tail from his father, the camel.", "explanation": "The text explicitly states: 'Like its father, it has the short ears and the long tail of the camel.'", "difficulty": "easy", "order": 1}
                ],
                "exercises": [
                    {"type": "multiple_choice", "question": "Rama the cama was born with _______ on his back.", "choices": ["no hump", "one large hump", "two small humps", "a curved hump"], "correct_answer": "no hump", "explanation": "Rama does not have a hump on his back, resembling his mother the llama.", "difficulty": "easy", "order": 1}
                ],
                "rag_keywords": "Rama the cama, Dubai 1998, camel and llama crossbreed, no hump, valuable wool"
            },
            {
                "sort_order": 4,
                "title": "Lesson 1.4: Language review 1: Comparison and Contrast (المقارنة والتناقض)",
                "objectives": "To master the rules of comparison (comparative/superlative, as...as, the same as, like/unlike) and contrast connectors (however, although, whereas).",
                "content": """# Unit 1 - Lesson 1.4: Language Review 1 - Comparison and Contrast

## 1. Comparison Structures:
### A. Comparative and Superlative:
- One-syllable adjectives: add *-er than* / *the -est* (e.g., *tall $\\to$ taller than $\\to$ the tallest*).
- Multi-syllable adjectives: *more ... than* / *the most ...* (e.g., *valuable $\\to$ more valuable than $\\to$ the most valuable*).

### B. Equal Comparison with 'as ... as':
- Positive equality: *My sister is as tall as me.*
- Negative (inequality): *My car is not as fast as yours.* (= My car is slower than yours).
- Rule: Always put the base adjective between *as* and *as* (NEVER comparative).

### C. 'the same (+ noun) as':
- Must be followed by a **noun**, NOT an adjective:
  - *My sister is the same **height** as me.* (NOT the same tall).
  - *He is the same **age** as his friend.* (NOT the same old).
  - *These two colours are the same.* (at the end of a sentence).

### D. 'like' vs 'unlike':
- **Like** shows similarity: *Like my father, I am interested in sports.*
- **Unlike** shows difference: *Unlike my father, I am not interested in football.*
- Note: Both phrases take a comma when placed at the beginning of a sentence.

## 2. Contrast Connectors (أدوات التناقض والتعارض):
### A. 'although' vs 'however':
- Both express an **unexpected contrast**:
  - *Although he worked hard, he didn't pass his exam.* (subordinate clause).
  - *He worked hard. However, he didn't pass his exam.* (starts a new sentence followed by a comma).

### B. 'whereas':
- Used strictly to contrast **two opposite facts or qualities**:
  - *Whereas Ahmed worked hard, his brother didn't.*
  - *Camels live in hot deserts, whereas llamas live in cold mountains.*

## 3. Ministerial Exam Traps (فخاخ امتحانات الثانوية):
- Choosing *the same* with an adjective instead of noun: Remember: *same age* (noun) / *as old as* (adj).
- Punctuation: *However* must be preceded by a full stop or semicolon and followed by a comma.""",
                "sections": [
                    {"type": "grammar", "title": "Equality and Inequality Formulations", "content": "Rules governing 'as...as' with base adjectives versus 'the same as' with abstract nouns (age, height, weight, size).", "order": 1},
                    {"type": "grammar", "title": "Conjunctions of Contrast: although, however, whereas", "content": "Syntactic positioning and semantic distinctions between unexpected results and direct opposite comparisons.", "order": 2}
                ],
                "examples": [
                    {"title": "Converting Adjectives to 'the same + noun'", "problem": "Rewrite using 'the same': 'Ali and Omar are both 18 years old.'", "solution": "Ali is the same age as Omar.", "explanation": "'old' is an adjective, its corresponding noun is 'age'.", "difficulty": "medium", "order": 1}
                ],
                "exercises": [
                    {"type": "multiple_choice", "question": "Tariq is 175 cm tall and his brother is also 175 cm. Tariq is the same _______ as his brother.", "choices": ["height", "tall", "tallest", "taller"], "correct_answer": "height", "explanation": "'The same' must be followed by a noun ('height'), not an adjective ('tall').", "difficulty": "medium", "order": 1}
                ],
                "rag_keywords": "Language review 1, comparison, as...as, the same height, although, however, whereas, unlike"
            },
            {
                "sort_order": 5,
                "title": "Lesson 1.5: The countryside (الريف: الطقس والتضاريس)",
                "objectives": "To acquire vocabulary for natural landscapes and weather conditions, and practice matching landscape features with visual descriptions.",
                "content": """# Unit 1 - Lesson 1.5: The Countryside

## 1. Weather Adjectives and Phrases:
- **a rainy weather** (طقس ممطر): grey clouds, rain falling over fields.
- **a misty day** (يوم ضبابي): thick mist or low clouds reducing visibility.
- **a sunny afternoon** (ظهيرة مشمسة): bright sunshine, clear skies.
- **a windy evening** (مساء عاصف الرياح): strong wind blowing trees and bending branches.

## 2. Landscape and Geographical Features:
- **a stream** (جدول ماء صغير): a small, narrow river of clear water.
- **a mountain** (جبل): a very high, steep rock elevation often snow-capped.
- **farmland** (أرض زراعية): fields cultivated with crops or grazing pasture.
- **a river** (نهر): a large, wide natural stream of water flowing towards the sea.
- **a coastline** (خط الساحل / شاطئ): land along the edge of the sea or ocean.
- **a valley** (وادٍ): low land between hills or mountains, often with a river.
- **a desert** (صحراء): large, dry, sandy or rocky area with very little rain.
- **a hill** (تل / هضبة): a naturally raised area of land, lower than a mountain.

## 3. Combinations and Collocations:
- *rolling hills* (تلال متموجة)
- *fertile farmland* (أرض زراعية خصبة)
- *mountain peak* (قمة جبلية)
- *winding stream* (جدول ماء متعرج)""",
                "sections": [
                    {"type": "vocabulary", "title": "Weather Collocations", "content": "rainy weather, misty morning, sunny afternoon, windy evening.", "order": 1},
                    {"type": "vocabulary", "title": "Geographical Landscape Terminology", "content": "stream, mountain, farmland, river, coastline, valley, desert, hill.", "order": 2}
                ],
                "examples": [
                    {"title": "Differentiating River and Stream", "problem": "What is the difference between a 'river' and a 'stream' in geographical terms?", "solution": "A river is large and wide, whereas a stream is smaller and narrower.", "explanation": "Both carry fresh water, but scale distinguishes them.", "difficulty": "easy", "order": 1}
                ],
                "exercises": [
                    {"type": "multiple_choice", "question": "A low area of land situated between two mountains or hills is called a:", "choices": ["valley", "coastline", "desert", "stream"], "correct_answer": "valley", "explanation": "A valley (وادٍ) is the low geographical land between mountains.", "difficulty": "easy", "order": 1}
                ],
                "rag_keywords": "Countryside, weather, misty, farmland, stream, valley, coastline, hills"
            },
            {
                "sort_order": 6,
                "title": "Lesson 1.6: A drive in the countryside (رحلة بالسيارة في الريف)",
                "objectives": "To read and analyze a rich descriptive passage, understand spatial organization in narrative prose, and identify the driver's perspective.",
                "content": """# Unit 1 - Lesson 1.6: A Drive in the Countryside

## 1. Reading Text Summary:
Last year, the narrator spent a holiday in Wales. On a bright sunny day, he drove along the coast road:
- **Paragraph 1 (Looking Left - Sea & Farmland):**
  - Sea to his left about 2 km away.
  - Between the sea and the road was farmland: cows grazing, a farmer on a tractor ploughing, and flock of birds looking for worms in the turned-over soil.
- **Paragraph 2 (Looking Right - Hills & River):**
  - High rocky hills to the right. As he drove higher, the road climbed gently then grew steeper and steeper.
  - A river on the left got narrower and narrower until it became just a stream.
- **Paragraph 3 (The Road End & Mountain Top):**
  - Road ended near the top of the hill. He walked to the peak and looked down at the whole valley.
- **Paragraph 4 (Resting & Sudden Weather Change):**
  - He went down to the stream, drank the cold clear water, and ate sandwiches on a warm rock.
  - Suddenly, a dark cloud came across the sun, a cold mist rolled down the mountain, and he had to drive back quickly before visibility was lost.

## 2. Text Structure and Spatial Organization:
- Writers organize descriptions logically so the reader can picture the scene:
  - **Left to Right:** Farmland and sea on the left $\\to$ rocky hills on the right.
  - **Near to Far:** Ploughing tractor nearby $\\to$ distant sea on the horizon.
  - **Low to High:** Road at sea level $\\to$ peak of the high hill.""",
                "sections": [
                    {"type": "reading", "title": "Wales Scenery Narrative", "content": "Analytical reading of the driver's journey through coastlines, farmland, valleys, and mountain peaks.", "order": 1},
                    {"type": "writing", "title": "Spatial Progression in Descriptive Writing", "content": "Techniques for ordering descriptions: near to far, left to right, bottom to top.", "order": 2}
                ],
                "examples": [
                    {"title": "Tracing Spatial Details", "problem": "What was the farmer on the tractor doing in the field closest to the road?", "solution": "The farmer was ploughing the field, and birds were looking for food in the newly turned-over soil.", "explanation": "Explicitly stated in paragraph 1 of the reading text.", "difficulty": "medium", "order": 1}
                ],
                "exercises": [
                    {"type": "multiple_choice", "question": "As the driver drove higher up the rocky hills, the river became _______ until it was just a stream.", "choices": ["narrower and narrower", "wider and wider", "deeper and deeper", "dirtier and dirtier"], "correct_answer": "narrower and narrower", "explanation": "The text states: 'the river got narrower and narrower, until it was just a stream.'", "difficulty": "easy", "order": 1}
                ],
                "rag_keywords": "A drive in the countryside, Wales holiday, spatial organization, narrower and narrower, ploughing"
            },
            {
                "sort_order": 7,
                "title": "Lesson 1.7: Language review 2: Adjective order, Emphasis and Inversion (ترتيب الصفات والتوكيد وتقديم شبه الجملة)",
                "objectives": "To master the official sequence of adjectives, understand emphasis through repetition, practice information focus (inversion), and use participial -ing clauses.",
                "content": """# Unit 1 - Lesson 1.7: Language Review 2

## 1. The Royal Order of Adjectives (ترتيب الصفات перед الاسم):
When using multiple adjectives before a noun, follow this exact standard order:
1. **Opinion (الرأي):** *good, beautiful, horrible, wonderful, amazing*
2. **Size / Build (الحجم / البنية):** *big, small, heavy, short, long, tiny*
3. **Age (العمر):** *new, young, old, ten-year-old, ancient*
4. **Shape (الشكل):** *round, square, rectangular, triangular, fat*
5. **Colour (اللون):** *black, white, dark green, blue-grey*
6. **Nationality / Origin (الجنسية / الأصل):** *Yemeni, British, Qatari, Italian*
7. **Material (المادة المصنوع منها):** *wooden, woolen, glass, metal, plastic, paper*

### Examples:
- *A **beautiful** (1) **old** (3) **Yemeni** (6) building.*
- *A **heavy** (2) **round** (4) **black** (5) stone.*
- *An **amazing** (1) **large** (2) **ancient** (3) **wooden** (7) chest.*

## 2. Emphasis through Repetition (التوكيد بالتكرار):
- Make descriptions more dramatic by repeating comparative forms:
  - *He drove **faster and faster**.* (adverb)
  - *The weather became **colder and colder**.* (adjective)
  - *I got **more and more worried**.*
  - *Up, up and up went the balloon into the sky.*

## 3. Information Focus and Inversion (تغيير بؤرة التركيز والتقديم):
- Move prepositional or adverbial phrases to the front for dramatic effect or scenic description:
  - Normal: *There were lots of goats on top of the hill.*
  - Focus: *On top of the hill were lots of goats.*
  - Normal: *Some of the hills were to the right of the road.*
  - Focus: *To the right of the road were some hills.* (Subject and verb switch places with verb *to be*).

## 4. Joining Sentences with the -ing Form (ربط الجمل باستخدام اسم الفاعل):
- Combine simultaneous actions sharing the same subject:
  - *The children ran out of school. They were laughing and shouting happily.*
  - Combined: *The children ran out of school, **laughing and shouting happily**.*""",
                "sections": [
                    {"type": "grammar", "title": "7-Stage Sequence of Cumulative Adjectives", "content": "Opinion, Size, Age, Shape, Colour, Nationality, Material + Noun.", "order": 1},
                    {"type": "grammar", "title": "Syntactic Inversion & Participle Clauses", "content": "Locative prepositions in sentence-initial position triggering inversion, and joining clauses with -ing.", "order": 2}
                ],
                "examples": [
                    {"title": "Ordering Multiple Adjectives", "problem": "Arrange the adjectives in brackets correctly: 'She bought a (woolen / lovely / green) sweater.'", "solution": "She bought a **lovely green woolen** sweater.", "explanation": "Lovely (Opinion) -> Green (Colour) -> Woolen (Material).", "difficulty": "medium", "order": 1}
                ],
                "exercises": [
                    {"type": "multiple_choice", "question": "Which of the following phrases follows the correct English adjective order?", "choices": [
                        "a beautiful old Yemeni dagger",
                        "a Yemeni old beautiful dagger",
                        "an old beautiful Yemeni dagger",
                        "a beautiful Yemeni old dagger"
                    ], "correct_answer": "a beautiful old Yemeni dagger", "explanation": "Order: Opinion (beautiful) -> Age (old) -> Nationality (Yemeni) + Noun (dagger).", "difficulty": "hard", "order": 1}
                ],
                "rag_keywords": "Language review 2, order of adjectives, opinion size age shape colour origin material, inversion, participle clauses"
            },
            {
                "sort_order": 8,
                "title": "Lesson 1.8: A view from a window (مشهد من النافذة والتعبير الوصفي)",
                "objectives": "To develop descriptive writing skills by analyzing Jane's morning perspective from her bedroom window, identifying spatial transition words.",
                "content": """# Unit 1 - Lesson 1.8: A View from a Window

## 1. Text Analysis:
Jane opens the curtains of her bedroom window at six o'clock in the morning:
- **Horizon (Far away):** A wall of white mist on the horizon that would disappear as the day grew hotter.
- **Middle Distance (A little bit nearer):** The wood she loved walking through after school, where birds were already singing early morning songs.
- **To Her Left (Nearby field):** More than twenty cows lying down and chewing the cud, accompanied by two horses (a mare and her two-week-old foal suckling milk).
- **Directly Below (Foreground):** Chickens cackling noisily, scratching in the dust with their claws and pecking for food.

## 2. Spatial Transition Phrases (عبارات الانتقال المكاني):
- *Far away on the horizon...* (في الأفق البعيد)
- *A little bit nearer was...* (أقرب قليلاً كان...)
- *In a nearby field...* (في حقل مجاور...)
- *Just below Jane's window...* (تحت نافذة جين مباشرة...)

## 3. Sensory Details (التفاصيل الحسية):
- Visual: *wall of white mist, two-week-old foal, scratching in the dust*.
- Auditory: *birds singing early morning songs, chickens cackling noisily*.""",
                "sections": [
                    {"type": "writing", "title": "Scenic Depth and Spatial Planes", "content": "Background (horizon) -> Middle ground (woods) -> Foreground (courtyard directly below).", "order": 1},
                    {"type": "vocabulary", "title": "Agricultural and Animal Verbs", "content": "chew the cud (يجتر), cackle (يقرقئ/صوت الدجاج), suckle (يرضع), scratch (ينبش).", "order": 2}
                ],
                "examples": [
                    {"title": "Identifying Direction of Description", "problem": "Does Jane's description move from near to far or from far to near?", "solution": "It moves from far away (horizon) to near (the yard just below her window).", "explanation": "The text begins with 'Far away on the horizon' and ends with 'Just below Jane's window'.", "difficulty": "easy", "order": 1}
                ],
                "exercises": [
                    {"type": "multiple_choice", "question": "In the text 'A view from a window', what were the chickens doing directly below Jane's window?", "choices": ["cackling noisily and scratching in the dust", "sleeping under the trees", "running towards the woods", "flying over the horizon"], "correct_answer": "cackling noisily and scratching in the dust", "explanation": "The text states: 'Just below Jane's window a number of chickens were cackling noisily, scratching in the dust with their claws.'", "difficulty": "easy", "order": 1}
                ],
                "rag_keywords": "A view from a window, spatial description, far away, cackling noisily, chew the cud"
            },
            {
                "sort_order": 9,
                "title": "Lesson 1.9: Arts & Science Reader 1: Proverbs, idioms and states of matter (القراءات الإثرائية: الأمثال وحالات المادة)",
                "objectives": "To explore cultural idioms and proverbs in English alongside scientific principles of acids, alkalis, and states of matter.",
                "content": """# Unit 1 - Lesson 1.9: Arts and Science Reader 1

## 1. Arts Reader: Proverbs and Idioms (الأمثال والتعابير الاصطلاحية):
- **A proverb** is a short, well-known traditional saying that offers advice about life.
  - *«A bird in the hand is worth two in the bush.»* (عصفور في اليد خير من عشرة على الشجرة: قدر ما تملك بدلاً من المخاطرة به).
  - *«Actions speak louder than words.»* (الأفعال أبلغ من الأقوال).
  - *«Don't judge a book by its cover.»* (لا تحكم على الكتاب من غلافه / المظاهر خداعة).
- **An idiom** is a phrase whose meaning cannot be understood from the literal meanings of its individual words:
  - *«To see eye to eye»* = to agree completely with someone (يتفق تماماً في الرأي).
  - *«Once in a blue moon»* = very rarely (نادراً جداً).
  - *«Under the weather»* = feeling slightly unwell or sick (متوعك صحياً).

## 2. Science Reader: Acids, Alkalis and States of Matter:
- **States of Matter (حالات المادة الثلاث):**
  1. **Solids (المواد الصلبة):** have fixed shape and volume; particles vibrate in fixed positions.
  2. **Liquids (السوائل):** have fixed volume but take the shape of their container; particles flow over one another.
  3. **Gases (الغازات):** have neither fixed shape nor fixed volume; particles move rapidly and freely.
- **Acids and Alkalis (الأحماض والقلويات):**
  - **Acids:** turn blue litmus paper red, have a sour taste, pH < 7 (e.g., hydrochloric acid, lemon juice).
  - **Alkalis (Bases):** turn red litmus paper blue, feel soapy, pH > 7 (e.g., sodium hydroxide, soap).
  - **Neutral:** pH = 7 (pure water).""",
                "sections": [
                    {"type": "reading", "title": "Arts Reader: Figurative Language", "content": "Analysis of common English proverbs, figurative metaphors, and contextual idiomatic expressions.", "order": 1},
                    {"type": "science", "title": "Science Reader: Chemical & Physical Concepts", "content": "Kinetic particle theory of solids, liquids, and gases, alongside acid-base indicators and the pH scale.", "order": 2}
                ],
                "examples": [
                    {"title": "Interpreting English Idioms", "problem": "What does the speaker mean when saying: 'Sami and Tariq don't see eye to eye on football'?", "solution": "It means Sami and Tariq do not agree with each other about football.", "explanation": "'To see eye to eye' is an idiom meaning to agree.", "difficulty": "medium", "order": 1}
                ],
                "exercises": [
                    {"type": "multiple_choice", "question": "The English idiom 'under the weather' means a person is:", "choices": ["feeling slightly ill or tired", "enjoying a rainy day", "standing in the cold", "very happy and excited"], "correct_answer": "feeling slightly ill or tired", "explanation": "'Under the weather' is an idiom meaning feeling sick or unwell.", "difficulty": "easy", "order": 1}
                ],
                "rag_keywords": "Arts reader, Science reader, proverbs and idioms, see eye to eye, acids and alkalis, states of matter"
            }
        ]
    },
    {
        "unit_order": 2,
        "title": "Unit 2: Reporting events (نقل الأحداث والأخبار والتقارير الصحفية)",
        "description": "Journalistic writing, newspaper headlines and grammar conventions, past tenses in narrative news, natural disasters, direct and reported speech, and earthquake reports.",
        "lessons": [
            {
                "sort_order": 1,
                "title": "Lesson 2.1: Newspaper headlines (عناوين الصحف وقواعد صياغتها)",
                "objectives": "To understand headline grammar (omission of auxiliary verbs and articles, use of passive voice, present tense for past events).",
                "content": """# Unit 2: Reporting Events - Lesson 2.1: Newspaper Headlines

## 1. The Language of Headlines:
Newspaper headlines are designed to be short, dramatic, and catchy:
- **Articles (a, an, the)** are usually omitted:
  - Full sentence: *A violent storm has struck the coastal city.*
  - Headline: *VIOLENT STORM STRIKES COASTAL CITY*
- **Auxiliary verbs (is, are, was, were, have, has)** are omitted:
  - Full sentence: *Three mountain climbers have been rescued by helicopter.*
  - Headline: *THREE CLIMBERS RESCUED BY HELICOPTER*
- **Present Simple** is used to report **recent past events**:
  - Full sentence: *The president visited the national university yesterday.*
  - Headline: *PRESIDENT VISITS NATIONAL UNIVERSITY*
- **Infinitive (to + verb)** is used for **future events**:
  - Full sentence: *The prime minister is going to open the new hospital next week.*
  - Headline: *PRIME MINISTER TO OPEN NEW HOSPITAL*

## 2. Passive Voice in Headlines:
- The past participle alone indicates the passive voice:
  - *HOSPITAL DESTROYED IN EXPLOSION* (= The hospital was destroyed).
  - *FIVE JAILED FOR THEFT* (= Five people have been jailed).

## 3. Secondary Exam Practice:
- Converting full sentences into headlines and vice versa.""",
                "sections": [
                    {"type": "grammar", "title": "Headline Telegraphic Grammar", "content": "Omission of grammatical function words (articles, aux verbs) and tense conventions (Present simple for past, to-infinitive for future).", "order": 1},
                    {"type": "vocabulary", "title": "Journalistic Shorthand", "content": "rescued, struck, destroyed, held, talks, toll, probe, quit.", "order": 2}
                ],
                "examples": [
                    {"title": "Converting Sentence to Headline", "problem": "Convert to a newspaper headline: 'A huge earthquake has hit northern Iran.'", "solution": "HUGE EARTHQUAKE HITS NORTHERN IRAN", "explanation": "Drop article 'A', auxiliary 'has', and change past participle 'hit' to present 'hits'.", "difficulty": "medium", "order": 1}
                ],
                "exercises": [
                    {"type": "multiple_choice", "question": "In a newspaper headline, the phrase 'MINISTER TO VISIT CAIRO' indicates an event that:", "choices": ["will happen in the future", "happened yesterday", "is happening right now", "never happens"], "correct_answer": "will happen in the future", "explanation": "In headlines, 'to + infinitive' indicates a scheduled future event.", "difficulty": "easy", "order": 1}
                ],
                "rag_keywords": "Newspaper headlines, headline grammar, to visit future, passive in headlines, reporting events"
            },
            {
                "sort_order": 2,
                "title": "Lesson 2.2: Today's news (أخبار اليوم والنشرات الإخبارية)",
                "objectives": "To practice listening and reading radio/TV news bulletins, and distinguish between past continuous for background and past simple for main events.",
                "content": """# Unit 2 - Lesson 2.2: Today's News

## 1. Typical News Bulletin Structure:
1. **Headline summary:** Brief overview of top stories.
2. **Main reports:** Detailed breakdown of domestic and international news.
3. **Eyewitness interviews:** Quotes from observers and victims.
4. **Official statements:** Police, government, or hospital spokespersons.

## 2. Grammar: Past Continuous vs Past Simple in News:
- **Past Continuous (was/were + -ing):** describes a background event already in progress.
- **Past Simple (V2):** introduces the sudden new event that interrupted the background action.
- *Example:* *The passengers **were sleeping** peacefully when the engine suddenly **caught** fire.*
- *Example:* *While rescue workers **were searching** the rubble, they **found** a young survivor.*

## 3. Key News Vocabulary:
- **casualty** (ضحية / مصاب): a person injured or killed in a serious accident or war.
- **spokesperson** (متحدث رسمي): an official designated to speak on behalf of an organization.
- **investigation** (تحقيق): formal examination of the facts of an event.""",
                "sections": [
                    {"type": "reading", "title": "News Broadcast Transcripts", "content": "Radio news bulletins featuring transport incidents, meteorological emergencies, and local achievements.", "order": 1},
                    {"type": "grammar", "title": "Background versus Interruption Clauses", "content": "Using past continuous for scene-setting and past simple for decisive actions.", "order": 2}
                ],
                "examples": [
                    {"title": "Combining Clauses with 'while'", "problem": "Combine: 'The ship was sailing near the reef. It struck an underwater rock.'", "solution": "While the ship was sailing near the reef, it struck an underwater rock.", "explanation": "'While' introduces the continuous background action.", "difficulty": "easy", "order": 1}
                ],
                "exercises": [
                    {"type": "multiple_choice", "question": "While the firefighters _______ to extinguish the blaze, the roof collapsed.", "choices": ["were trying", "tried", "try", "are trying"], "correct_answer": "were trying", "explanation": "Past continuous 'were trying' expresses the ongoing background action interrupted by 'collapsed'.", "difficulty": "medium", "order": 1}
                ],
                "rag_keywords": "Today's news, news bulletin, past continuous, past simple, while, casualty"
            },
            {
                "sort_order": 3,
                "title": "Lesson 2.3: Don and Debbie: dreamers (دون وديبي: الحالمون)",
                "objectives": "To analyze narrative character motivation, contrast romantic dreams with harsh realities, and practice past conditional structures.",
                "content": """# Unit 2 - Lesson 2.3: Don and Debbie: Dreamers

## 1. Narrative Summary:
- Don and Debbie were an adventurous young couple who dreamed of escaping city routine.
- They bought an old, rusty sailing boat and planned to circumnavigate the globe.
- Despite warnings from experienced sailors regarding dangerous ocean currents and weather storms, they set sail with high hopes.
- The reality at sea proved vastly different: severe seasickness, broken navigation equipment, leaking hull, and running out of fresh water.
- Ultimately, they had to be rescued by a passing cargo ship after sending distress flare signals.

## 2. Character Analysis & Themes:
- **Idealism vs Realism:** Having romantic dreams is wonderful, but without adequate practical preparation and respect for nature, disaster ensues.
- **Vocabulary:** *circumnavigate* (يبحر حول العالم), *distress flare* (شعلة استغاثة), *cargo ship* (سفينة شحن), *hull* (هيكل السفينة).""",
                "sections": [
                    {"type": "reading", "title": "Narrative Account of Ocean Misadventure", "content": "The story of Don and Debbie, their sailing aspirations, and emergency rescue at sea.", "order": 1},
                    {"type": "vocabulary", "title": "Nautical and Rescue Terminology", "content": "set sail, distress signal, life jacket, navigation, rough seas.", "order": 2}
                ],
                "examples": [
                    {"title": "Understanding Narrative Cause and Effect", "problem": "Why did Don and Debbie need to be rescued by the cargo ship?", "solution": "Because their boat was leaking, their navigation equipment was broken, and they had run out of fresh water.", "explanation": "Their lack of preparation resulted in multiple critical equipment failures.", "difficulty": "easy", "order": 1}
                ],
                "exercises": [
                    {"type": "multiple_choice", "question": "Don and Debbie sent a _______ into the sky to call for emergency help at sea.", "choices": ["distress flare", "radio telephone", "lighthouse beam", "telegram"], "correct_answer": "distress flare", "explanation": "A distress flare (شعلة استغاثة) is fired to signal emergency at sea.", "difficulty": "easy", "order": 1}
                ],
                "rag_keywords": "Don and Debbie, dreamers, sailing around the world, distress flare, cargo ship rescue"
            },
            {
                "sort_order": 4,
                "title": "Lesson 2.4: Language review 3: Past perfect and passive reporting (الماضي التام وصيغ المبني للمجهول)",
                "objectives": "To master the past perfect tense (had + V3) for anteriority, and construct formal passive reporting verbs (It is reported that / He is said to).",
                "content": """# Unit 2 - Lesson 2.4: Language Review 3

## 1. The Past Perfect Tense (الماضي التام):
- **Form:** `had + Past Participle (V3)`
- **Function:** Expresses an action that happened **before another action in the past**:
  $$\\text{Action 1 (Earlier) = Past Perfect} \\longrightarrow \\text{Action 2 (Later) = Past Simple}$$
  - *By the time the ambulance arrived, the injured driver **had died**.*
  - *After the earthquake **had struck**, thousands of people slept in the streets.*
  - *He had never seen a volcano before he visited Italy.*

### Common Time Conjunctions:
- **After / As soon as / Because + Past Perfect (had + V3):**
  - *After the police **had investigated** the crash, they reopened the road.*
- **Before / By the time / When + Past Simple (V2):**
  - *The fire **had destroyed** the warehouse before firefighters arrived.*

## 2. Passive Reporting Structures (المبني للمجهول في التقارير الإخبارية):
- Used in formal news reporting when facts are based on general belief or sources:
  1. *It is reported that ten people were injured.*
  2. *Ten people are reported **to have been** injured.*
  3. *It is believed that the storm is moving westward.*""",
                "sections": [
                    {"type": "grammar", "title": "Chronological Sequencing with Past Perfect", "content": "Rules for 'had + V3' with after, before, by the time, as soon as, and because.", "order": 1},
                    {"type": "grammar", "title": "Impersonal Passive Reporting Verbs", "content": "It is said/believed/reported that... and Subject + is said + to-infinitive.", "order": 2}
                ],
                "examples": [
                    {"title": "Sequencing Two Past Actions", "problem": "Combine: 'She finished her degree. Then she applied for the job.' (Use 'after')", "solution": "After she had finished her degree, she applied for the job.", "explanation": "Finishing the degree happened first, so it takes the past perfect 'had finished'.", "difficulty": "medium", "order": 1}
                ],
                "exercises": [
                    {"type": "multiple_choice", "question": "By the time the rescue helicopter landed on the mountain, the climbers _______ a snow shelter.", "choices": ["had already built", "have already built", "already built", "were building"], "correct_answer": "had already built", "explanation": "'By the time' + past simple requires the past perfect 'had already built' for the earlier event.", "difficulty": "hard", "order": 1}
                ],
                "rag_keywords": "Language review 3, past perfect, had + V3, by the time, after, passive reporting"
            },
            {
                "sort_order": 5,
                "title": "Lesson 2.5: Natural disasters (الكوارث الطبيعية)",
                "objectives": "To acquire precise terminology for environmental catastrophes, explain their geological causes and human consequences, and classify safety measures.",
                "content": """# Unit 2 - Lesson 2.5: Natural Disasters

## 1. Major Types of Natural Disasters:
- **Earthquake (زلزال):** Sudden violent shaking of the ground caused by movements within the earth's crust along fault lines. Measured on the **Richter Scale**.
- **Volcanic Eruption (ثوران بركاني):** Sudden ejection of molten lava, ash, steam, and toxic gases from a vent in the earth's crust.
- **Flood (فيضان):** Overflow of a large body of water beyond its normal confines, submerging normally dry land.
- **Tsunami (تسونامي):** Massive sea wave triggered by an undersea earthquake or volcanic eruption.
- **Drought (جفاف):** Prolonged period of abnormally low rainfall leading to acute water shortages and crop failure.
- **Hurricane / Cyclone (إعصار مداري):** Violent tropical storm with extremely high-speed winds and torrential rain.

## 2. Terminology and Impact:
- **richter scale** (مقياس ريختر لقوة الزلازل)
- **epicentre** (بؤرة الزلزال / المركز السطحي)
- **rubble / debris** (أنقاض وركام)
- **casualties** (ضحايا: قتلى وجرحى)
- **survivors** (ناجون)
- **evacuate** (يُجلي السكان من منطقة الخطر)
- **aid agencies** (وكالات الإغاثة الإنسانية)""",
                "sections": [
                    {"type": "vocabulary", "title": "Disaster Classification & Measurement", "content": "Definitions of seismological, meteorological, and geological phenomena.", "order": 1},
                    {"type": "reading", "title": "Impact of Catastrophes on Civil Infrastructure", "content": "Humanitarian response, emergency evacuation protocols, and emergency medical aid.", "order": 2}
                ],
                "examples": [
                    {"title": "Explaining the Richter Scale", "problem": "What instrument and scale are used by geologists to measure earthquake intensity?", "solution": "A seismograph measures the vibrations, and magnitude is measured on the Richter Scale.", "explanation": "Richter scale quantifies seismic energy released by earthquakes.", "difficulty": "easy", "order": 1}
                ],
                "exercises": [
                    {"type": "multiple_choice", "question": "The center point on the earth's surface directly above where an earthquake originates underground is called the:", "choices": ["epicentre", "volcano", "crater", "fault"], "correct_answer": "epicentre", "explanation": "The epicentre (المركز السطحي) is the surface point directly above the seismic focus.", "difficulty": "medium", "order": 1}
                ],
                "rag_keywords": "Natural disasters, earthquake, Richter scale, epicentre, tsunami, evacuation, aid agencies"
            },
            {
                "sort_order": 6,
                "title": "Lesson 2.6: A newspaper report (كتابة التقرير الصحفي وهيكلته)",
                "objectives": "To master the journalistic Inverted Pyramid structure, write effective lead paragraphs, and integrate eyewitness quotations with direct speech punctuation.",
                "content": """# Unit 2 - Lesson 2.6: A Newspaper Report

## 1. The Inverted Pyramid Structure (هرم الكتابة الصحفية المقلوب):
1. **Headline (العنوان الرئيسي):** Short, bold, and dramatic.
2. **The Lead Paragraph (المقدمة الإخبارية):** Answers the **5 Ws**:
   - **Who** was involved?
   - **What** happened?
   - **Where** did it occur?
   - **When** did it take place?
   - **Why / How** did it happen?
3. **Body Paragraphs (التفاصيل والشهادات):** Secondary details, chronological development, statistics, and impact.
4. **Eyewitness Quotes (أقوال شهود العيان):** Direct quotes using quotation marks:
   - *«I was preparing dinner when the walls began to shake,» said resident Fatima.*
5. **Conclusion / Future Actions (الخاتمة):** Ongoing rescue operations, official investigations, and contact helplines.

## 2. Direct Speech Rules in Journalism:
- Put exact spoken words between inverted commas / quotation marks («...» or \"...\").
- Punctuation (comma, exclamation mark, question mark) goes **inside** the quotation marks:
  - *\"We heard a deafening sound,\" the witness reported.*""",
                "sections": [
                    {"type": "writing", "title": "The 5 Ws of Journalism", "content": "Who, What, Where, When, and Why in constructing the lead paragraph.", "order": 1},
                    {"type": "grammar", "title": "Punctuation of Direct Quotations", "content": "Exact positioning of inverted commas, capital letters, and reporting attribution clauses.", "order": 2}
                ],
                "examples": [
                    {"title": "Analyzing a Lead Paragraph", "problem": "Identify the 5 Ws in: 'A passenger ferry carrying 150 people sank in the Red Sea yesterday morning due to severe gales.'", "solution": "Who: Passenger ferry with 150 people; What: Sank; Where: In the Red Sea; When: Yesterday morning; Why: Severe gales.", "explanation": "Contains all 5 essential journalistic details in a single opening sentence.", "difficulty": "medium", "order": 1}
                ],
                "exercises": [
                    {"type": "multiple_choice", "question": "In newspaper writing, the opening paragraph that answers Who, What, Where, When and Why is known as the:", "choices": ["lead paragraph", "headline", "byline", "editorial"], "correct_answer": "lead paragraph", "explanation": "The lead paragraph (المقدمة) summarizes the most vital facts in journalism.", "difficulty": "easy", "order": 1}
                ],
                "rag_keywords": "Newspaper report, inverted pyramid, lead paragraph, 5 Ws, direct speech punctuation"
            },
            {
                "sort_order": 7,
                "title": "Lesson 2.7: Language review 4: Reported speech (الكلام المنقول وغير المباشر)",
                "objectives": "To master the rules of reported speech for statements, wh-questions, yes/no questions, and commands, including tense shifts and pronoun adjustments.",
                "content": """# Unit 2 - Lesson 2.7: Language Review 4 - Reported Speech

## 1. Tense Shifts (تحويل الأزمنة للماضي خطوة واحدة إلى الوراء):
When the reporting verb is in the past (*said, told, asked, stated*):
- Present Simple $\\to$ **Past Simple** (*like $\\to$ liked*)
- Present Continuous $\\to$ **Past Continuous** (*is doing $\\to$ was doing*)
- Past Simple $\\to$ **Past Perfect** (*bought $\\to$ had bought*)
- Present Perfect $\\to$ **Past Perfect** (*has seen $\\to$ had seen*)
- will $\\to$ **would**, can $\\to$ **could**, may $\\to$ **might**, must $\\to$ **had to**

## 2. Reporting Statements:
- *Direct:* Ali said, «I am living in Sana'a.»
- *Reported:* Ali said (that) he **was living** in Sana'a.
- *Direct:* Salma said, «I bought a new computer yesterday.»
- *Reported:* Salma said (that) she **had bought** a new computer **the day before**.

## 3. Reporting Questions (تحويل الأسئلة):
- **Rule 1:** Subject comes BEFORE verb (affirmative order), and drop question mark.
- **Wh- Questions:** Keep the question word:
  - *Direct:* The policeman asked me, «Where do you live?»
  - *Reported:* The policeman asked me **where I lived**. (NOT where did I live).
- **Yes/No Questions:** Use **if** or **whether**:
  - *Direct:* «Did you see the fire?» the reporter asked him.
  - *Reported:* The reporter asked him **if he had seen** the fire.

## 4. Time and Place Expression Changes:
- now $\\to$ then
- today $\\to$ that day
- yesterday $\\to$ the day before / the previous day
- tomorrow $\\to$ the following day / the next day
- here $\\to$ there / this $\\to$ that / these $\\to$ those""",
                "sections": [
                    {"type": "grammar", "title": "Backshift of Tenses in Indirect Speech", "content": "Complete reference table for verb conversions from direct to reported speech.", "order": 1},
                    {"type": "grammar", "title": "Indirect Questions and Affirmative Inversion", "content": "Elimination of do/does/did auxiliaries and word order normalization in indirect questions.", "order": 2}
                ],
                "examples": [
                    {"title": "Reporting a Wh- Question", "problem": "Change into reported speech: Teacher: «Why were you absent yesterday, Tariq?»", "solution": "The teacher asked Tariq why he had been absent the day before.", "explanation": "'were' shifts to 'had been', subject 'he' comes before verb, and 'yesterday' becomes 'the day before'.", "difficulty": "hard", "order": 1}
                ],
                "exercises": [
                    {"type": "multiple_choice", "question": "The rescue officer asked the survivor: 'Can you walk?' -> The officer asked the survivor if he _______ walk.", "choices": ["could", "can", "could have", "was can"], "correct_answer": "could", "explanation": "'Can' shifts back to 'could' in reported speech.", "difficulty": "easy", "order": 1}
                ],
                "rag_keywords": "Language review 4, reported speech, indirect questions, if whether, tense shifts, said told asked"
            },
            {
                "sort_order": 8,
                "title": "Lesson 2.8: Armenia - 7, December 1988 (زلزال أرمينيا المدمر)",
                "objectives": "To read a factual historical news report on the Spitak earthquake, evaluate international rescue operations, and extract statistical information.",
                "content": """# Unit 2 - Lesson 2.8: Armenia - 7, December 1988

## 1. Factual Summary of the Catastrophe:
- **Date:** December 7, 1988, at 11:41 AM local time.
- **Magnitude:** 6.9 on the Richter Scale.
- **Location:** Northern Armenia (cities of Spitak, Leninakan - now Gyumri, and Kirovakan).
- **Destruction:**
  - The city of Spitak was almost completely destroyed in less than 30 seconds.
  - Substandard concrete buildings collapsed like packs of cards.
  - Winter weather with freezing temperatures (-15 °C) severely hampered rescue efforts and endangered trapped victims.
- **Casualties:** An estimated 25,000 to 50,000 people lost their lives, and over 500,000 were left homeless.

## 2. International Humanitarian Solidarity:
- More than 67 countries dispatched rescue dogs, heavy lifting cranes, medical doctors, and thermal tents to help survivors.
- Medical teams performed emergency amputations and field operations amid freezing cold.

## 3. Key Lesson Vocab:
- *devastating* (مدمر للغاية)
- *substandard construction* (بناء دون المواصفات القياسية)
- *trapped beneath the rubble* (محاصر تحت الأنقاض)
- *humanitarian aid* (مساعدات إنسانية)""",
                "sections": [
                    {"type": "reading", "title": "Armenian Disaster Case Study", "content": "Detailed historical document covering the 1988 seismic disaster, construction failures, and global relief.", "order": 1},
                    {"type": "vocabulary", "title": "Disaster Analysis Lexicon", "content": "Richter magnitude, freezing temperatures, structural failure, international solidarity.", "order": 2}
                ],
                "examples": [
                    {"title": "Analyzing Factors of High Casualty Toll", "problem": "What two non-geological factors made the Armenian earthquake especially deadly?", "solution": "1. Poor, substandard concrete construction of buildings. 2. Severe freezing winter cold (-15 °C).", "explanation": "Buildings collapsed immediately and trapped survivors succumbed to hypothermia.", "difficulty": "medium", "order": 1}
                ],
                "exercises": [
                    {"type": "multiple_choice", "question": "The earthquake that struck northern Armenia in December 1988 measured _______ on the Richter scale.", "choices": ["6.9", "8.9", "4.5", "9.2"], "correct_answer": "6.9", "explanation": "The text states the earthquake had a magnitude of 6.9 on the Richter Scale.", "difficulty": "easy", "order": 1}
                ],
                "rag_keywords": "Armenia 1988, Spitak earthquake, Richter scale 6.9, rubble, international aid"
            },
            {
                "sort_order": 9,
                "title": "Lesson 2.9: Arts & Science Reader 2: Shakespeare and the physics of light and sound (القراءات الإثرائية: مسرح شكسبير وفيزياء الضوء والصوت)",
                "objectives": "To explore classical English theatrical literature through Shakespeare's drama, alongside physical properties of light reflection, refraction, and sound waves.",
                "content": """# Unit 2 - Lesson 2.9: Arts and Science Reader 2

## 1. Arts Reader: A Famous Play by Shakespeare:
- **William Shakespeare (1564-1616):** England's greatest poet and playwright.
- **Theatrical Conventions of Elizabethan Drama:**
  - Plays were performed in open-air theatres (e.g., The Globe Theatre in London).
  - Divided into **Acts** and **Scenes**.
  - **Dialogue:** Speech between two or more characters.
  - **Soliloquy (مناجاة النفس):** A character speaks thoughts aloud while alone on stage to reveal innermost motivations to the audience.
  - **Stage Directions:** Instructions in brackets describing actor movements and sound effects.

## 2. Science Reader: Light and Sound:
### A. Light (الضوء):
- An electromagnetic wave that travels in straight lines at 300,000 km/s in a vacuum.
- **Reflection (الانعكاس):** Bouncing back of light when hitting a smooth surface (Angle of incidence = Angle of reflection).
- **Refraction (الانكسار):** Bending of light when passing from one medium to another of different optical density (e.g., air into water).

### B. Sound (الصوت):
- A mechanical longitudinal wave produced by vibrations, requiring a physical medium (cannot travel through a vacuum).
- **Speed of Sound:** Faster in solids (steel ~ 5,000 m/s), slower in liquids (water ~ 1,500 m/s), and slowest in gases (air ~ 340 m/s).
- **Echo (الصدى):** Reflection of sound waves off a hard, distant barrier.""",
                "sections": [
                    {"type": "literature", "title": "Dramatic Literary Conventions", "content": "Analysis of soliloquies, acts, stage directions, and poetic verse in Shakespearean tragedy.", "order": 1},
                    {"type": "science", "title": "Optics and Acoustic Waves", "content": "Comparative speeds, reflection, refraction, medium requirements for light vs sound.", "order": 2}
                ],
                "examples": [
                    {"title": "Comparing Propagation of Light and Sound", "problem": "Why do we see lightning before we hear thunder during a storm?", "solution": "Because light travels at 300,000,000 m/s, whereas sound travels at only about 340 m/s in air.", "explanation": "Enormous difference between the speed of light and sound.", "difficulty": "easy", "order": 1}
                ],
                "exercises": [
                    {"type": "multiple_choice", "question": "In drama, when an actor stands alone on stage speaking thoughts aloud to the audience, this is called a:", "choices": ["soliloquy", "headline", "dialogue", "proverb"], "correct_answer": "soliloquy", "explanation": "A soliloquy (مناجاة النفس) reveals a character's internal thoughts to the audience.", "difficulty": "medium", "order": 1}
                ],
                "rag_keywords": "Arts reader, Shakespeare, soliloquy, Science reader, light and sound, reflection, refraction, echo"
            }
        ]
    },
    {
        "unit_order": 3,
        "title": "Unit 3: Looking for a job (البحث عن وظيفة والمستقبل المهني)",
        "description": "Work experience and career paths, future verb tenses (will, going to, present continuous), careers advice and conditionals, personal attributes, CV and job application letters, and business correspondence.",
        "lessons": [
            {
                "sort_order": 1,
                "title": "Lesson 3.1: Getting work experience (اكتساب الخبرة المهنية والتطبيق العملي)",
                "objectives": "To discuss the value of secondary school internships, interview skills, work shadowing, and workplace etiquette.",
                "content": """# Unit 3: Looking for a Job - Lesson 3.1: Getting Work Experience

## 1. Importance of Work Experience:
- **Work experience (الخبرة العملية):** Spending a week or two working in an actual company, laboratory, hospital, or school during secondary studies.
- **Key Benefits:**
  1. Testing career interests before making irreversible university commitments.
  2. Gaining practical skills: punctuality, teamwork, professional communication.
  3. Enriching your **Curriculum Vitae (CV)** with real-world references.
  4. Building self-confidence and learning to handle responsibility.

## 2. Workplace Vocabulary:
- **intern / trainee** (متدرب)
- **supervisor / manager** (مشرف / مدير)
- **colleagues / co-workers** (زملاء العمل)
- **working hours / shifts** (ساعات العمل / المناوبات)
- **punctual** (منضبط في المواعيد)
- **responsible** (مسؤول ويعتمد عليه)""",
                "sections": [
                    {"type": "reading", "title": "Secondary School Internship Programs", "content": "Student perspectives on spending vocational training periods in varied economic sectors.", "order": 1},
                    {"type": "vocabulary", "title": "Vocational and Workplace Collocations", "content": "gain experience, apply for a placement, shadow a professional, meet deadlines.", "order": 2}
                ],
                "examples": [
                    {"title": "Defining Work Experience Benefits", "problem": "State two reasons why secondary students should do work experience.", "solution": "1. To discover whether they genuinely enjoy a career. 2. To develop teamwork and communication skills.", "explanation": "Work experience bridges classroom theory with actual professional demands.", "difficulty": "easy", "order": 1}
                ],
                "exercises": [
                    {"type": "multiple_choice", "question": "An employee who consistently arrives at work exactly on time is described as:", "choices": ["punctual", "punctualized", "impatient", "ambitious"], "correct_answer": "punctual", "explanation": "'Punctual' (منضبط في مواعيده) means arriving on time.", "difficulty": "easy", "order": 1}
                ],
                "rag_keywords": "Work experience, looking for a job, internship, punctual, CV, supervisor"
            },
            {
                "sort_order": 2,
                "title": "Lesson 3.2: Thinking about the future (التفكير في المستقبل وصيغ المستقبل)",
                "objectives": "To contrast different ways of expressing the future in English: 'will', 'going to', and the Present Continuous for fixed arrangements.",
                "content": """# Unit 3 - Lesson 3.2: Thinking About the Future

## 1. Comparing Future Forms (صيغ التعبير عن المستقبل):

### A. 'will + Infinitive':
- **Spontaneous decisions** made at the moment of speaking:
  - *The phone is ringing. I'll answer it.*
- **Predictions based on opinion or belief** (often with *think, hope, believe, probably*):
  - *I think engineers will build solar cities in Yemen by 2030.*
- **Offers and promises:**
  - *I will help you write your CV tonight.*

### B. 'be going to + Infinitive':
- **Premeditated intentions and plans** decided before the moment of speaking:
  - *I am going to study civil engineering at Sana'a University.*
- **Predictions based on clear present evidence:**
  - *Look at those dark clouds! It is going to rain.*

### C. Present Continuous ('am/is/are + -ing'):
- **Fixed arrangements** with specific times, dates, or other people:
  - *I am meeting the personnel manager tomorrow at 10:00 AM.*
  - *We are flying to Aden next Monday.*

## 2. Ministerial Exam Distinctions:
- If an appointment or booking exists $\\to$ Use **Present Continuous**.
- If a prior intention exists without fixed booking $\\to$ Use **be going to**.
- If decided on the spot $\\to$ Use **will**.""",
                "sections": [
                    {"type": "grammar", "title": "Tripartite Classification of Future Forms", "content": "will (instant decisions/opinions) vs going to (intentions/evidence) vs present continuous (fixed plans).", "order": 1},
                    {"type": "examples", "title": "Career Aspirations Expressions", "content": "Expressing long-term educational goals with going to and future predictions.", "order": 2}
                ],
                "examples": [
                    {"title": "Choosing Between 'will' and 'going to'", "problem": "Complete: 'Why have you bought that paint?' - 'I _______ paint my bedroom this weekend.'", "solution": "I **am going to paint** my bedroom this weekend.", "explanation": "Buying the paint proves prior intention and planning, so 'going to' is required.", "difficulty": "medium", "order": 1}
                ],
                "exercises": [
                    {"type": "multiple_choice", "question": "I have already booked the flight tickets. I _______ to Cairo next Friday morning.", "choices": ["am flying", "will fly", "fly", "have flown"], "correct_answer": "am flying", "explanation": "Fixed arrangements with booked tickets take the Present Continuous 'am flying'.", "difficulty": "hard", "order": 1}
                ],
                "rag_keywords": "Thinking about the future, will vs going to, present continuous for arrangements, career planning"
            },
            {
                "sort_order": 3,
                "title": "Lesson 3.3: Getting careers advice (استشارة التوجيه المهني)",
                "objectives": "To ask for and give career guidance using modal expressions (ought to, had better, should, why don't you).",
                "content": """# Unit 3 - Lesson 3.3: Getting Careers Advice

## 1. Dialogue between Careers Adviser and Student:
- **Adviser:** *What subjects do you enjoy most at school, Tariq?*
- **Tariq:** *I love mathematics and physics, but I don't really enjoy biology or chemistry.*
- **Adviser:** *Have you thought about an engineering career?*
- **Tariq:** *Yes, but I am not sure which branch to choose.*
- **Adviser:** *If I were you, I would visit the engineering faculty open day. You ought to speak with practicing electrical engineers.*

## 2. Expressions for Giving Advice:
- *You should / shouldn't + Inf* (نصيحة عامة)
- *You ought to + Inf* (واجب أو نصيحة قوية)
- *You had better ('d better) + Inf* (نصيحة مشددة مع تحذير من العواقب)
- *If I were you, I would + Inf* (لو كنت مكانك)
- *Why don't you + Inf ...?* (اقتراح مهذب)
- *Have you considered + V-ing ...?* (هل فكرت في...)""",
                "sections": [
                    {"type": "dialogue", "title": "Careers Guidance Counseling Session", "content": "Analytical dialogue evaluating academic interests, job market trends, and technical aptitudes.", "order": 1},
                    {"type": "grammar", "title": "Pragmatic Formulae for Advisory Functions", "content": "ought to, had better, should, if I were you, have you considered.", "order": 2}
                ],
                "examples": [
                    {"title": "Giving Strong Advice with 'had better'", "problem": "Give strong advice to an applicant who has an interview tomorrow at 8:00 AM.", "solution": "You had better go to bed early tonight so you aren't late for your interview.", "explanation": "'Had better' expresses urgent advice with negative consequences if ignored.", "difficulty": "medium", "order": 1}
                ],
                "exercises": [
                    {"type": "multiple_choice", "question": "If you want to become a commercial pilot, you _______ have excellent eyesight and mathematics skills.", "choices": ["must", "might", "can", "could"], "correct_answer": "must", "explanation": "'Must' expresses an absolute professional requirement.", "difficulty": "easy", "order": 1}
                ],
                "rag_keywords": "Careers advice, guidance, ought to, had better, if I were you, career options"
            },
            {
                "sort_order": 4,
                "title": "Lesson 3.4: Language review 5: Conditionals Type 1 and 2 (الجمل الشرطية: النوعان الأول والثاني)",
                "objectives": "To master First Conditional (real future possibilities) and Second Conditional (unreal/hypothetical situations) in career decision-making.",
                "content": """# Unit 3 - Lesson 3.4: Language Review 5 - Conditionals

## 1. First Conditional (النوع الشرطي الأول - الاحتمال الواقعي في المستقبل):
- **Function:** Real, probable situations in the future.
- **Form:**
  $$\\text{If} + \\text{Present Simple}, \\dots \\text{will / can / may} + \\text{Infinitive}$$
- *Examples:*
  - *If I **pass** my secondary exams with distinction, I **will study** medicine.*
  - *If the company **offers** him the job, he **will move** to Aden.*

## 2. Second Conditional (النوع الشرطي الثاني - الافتراض غير الواقعي):
- **Function:** Unreal, imaginary, or highly unlikely situations in the present or future.
- **Form:**
  $$\\text{If} + \\text{Past Simple}, \\dots \\text{would / could / might} + \\text{Infinitive}$$
- *Examples:*
  - *If I **had** a pilot's license, I **would fly** around the world.* (I don't have a license).
  - *If he **spoke** fluent French, he **could apply** for the diplomatic post.*
- **Note:** *were* is traditionally used for all persons with verb *to be*:
  - *If I **were** you, I would take that computer course.*

## 3. Comparison Summary Table:
| Conditional | If-Clause | Main Clause | Meaning |
| :--- | :--- | :--- | :--- |
| **Type 1** | Present Simple (do/does) | will + Inf | Real, likely future |
| **Type 2** | Past Simple (did) | would + Inf | Imaginary, hypothetical |""",
                "sections": [
                    {"type": "grammar", "title": "Type 1 vs Type 2 Syntactic Architectures", "content": "Contrasting verb tenses across both conditional clauses and communicative intentions.", "order": 1},
                    {"type": "grammar", "title": "The Hypothetical Subjunctive 'If I were you'", "content": "Usage of were across all singular subjects for advice and counterfactual assumptions.", "order": 2}
                ],
                "examples": [
                    {"title": "Transforming Conditional Types", "problem": "Transform to Second Conditional: 'If he trains hard, he will win the scholarship.'", "solution": "If he **trained** hard, he **would win** the scholarship.", "explanation": "Shift present simple 'trains' to past 'trained', and 'will' to 'would'.", "difficulty": "medium", "order": 1}
                ],
                "exercises": [
                    {"type": "multiple_choice", "question": "If you _______ a million dollars, what career would you pursue?", "choices": ["won", "win", "have won", "had won"], "correct_answer": "won", "explanation": "The result clause has 'would you pursue' (Type 2), requiring Past Simple 'won' in the if-clause.", "difficulty": "medium", "order": 1}
                ],
                "rag_keywords": "Language review 5, Conditionals Type 1 and 2, if past simple would, if present simple will, hypothetical"
            },
            {
                "sort_order": 5,
                "title": "Lesson 3.5: Jobs and qualities (المهن والصفات الشخصية والمهنية)",
                "objectives": "To match professional job titles with required personal attributes and character adjectives, expanding occupational vocabulary.",
                "content": """# Unit 3 - Lesson 3.5: Jobs and Qualities

## 1. Character and Professional Qualities:
- **reliable** (موثوق ويعتمد عليه): always does what they promise to do.
- **punctual** (منضبط المواعيد): never arrives late.
- **ambitious** (طموح): determined to succeed and reach leadership positions.
- **decisive** (حاسم وسريع البت): able to make quick, effective decisions under pressure.
- **patient** (صبور): calm and tolerant with difficult people or complex tasks.
- **cooperative** (متعاون): works effectively within a diverse team.
- **resourceful** (واسع الحيلة / مدبر): good at finding ingenious ways of solving problems.
- **conscientious** (مخلص ومتقن لعمله): extremely careful and hardworking.

## 2. Matching Jobs with Essential Qualities:
1. **Surgeon (جراح):** calm, decisive, physically resilient, and has steady hands.
2. **Accountant (محاسب):** accurate, methodical, honest, and good with numbers.
3. **Firefighter (رجل إطفاء):** brave, physically fit, and cooperative under intense danger.
4. **Teacher (معلم):** patient, inspiring, enthusiastic, and articulate.
5. **Architect (مهندس معماري):** creative, imaginative, and mathematically precise.""",
                "sections": [
                    {"type": "vocabulary", "title": "Adjectives of Professional Demeanor", "content": "reliable, punctual, ambitious, decisive, patient, cooperative, resourceful.", "order": 1},
                    {"type": "reading", "title": "Occupational Profiles and Job Person Specifications", "content": "Analyzing personnel requirements across medicine, engineering, education, and finance.", "order": 2}
                ],
                "examples": [
                    {"title": "Defining Professional Qualities", "problem": "Which adjective describes an employee who can make rapid and firm decisions in emergencies?", "solution": "Decisive (حاسم).", "explanation": "'Decisive' means having the ability to decide firmly and quickly.", "difficulty": "easy", "order": 1}
                ],
                "exercises": [
                    {"type": "multiple_choice", "question": "An accountant needs to be extremely _______ because any mistake in figures can cause massive financial losses.", "choices": ["accurate", "impatient", "careless", "noisy"], "correct_answer": "accurate", "explanation": "An accountant must be 'accurate' (دقيق للغاية) when dealing with financial figures.", "difficulty": "easy", "order": 1}
                ],
                "rag_keywords": "Jobs and qualities, reliable, punctual, ambitious, decisive, patient, accurate"
            },
            {
                "sort_order": 6,
                "title": "Lesson 3.6: Applying for a job: The CV and Cover Letter (التقدم لوظيفة: السيرة الذاتية ورسالة التغطية)",
                "objectives": "To understand the standardized structure of a Curriculum Vitae (CV) and draft a professional job application cover letter.",
                "content": """# Unit 3 - Lesson 3.6: Applying for a Job

## 1. Components of a Standard Curriculum Vitae (CV):
1. **Personal Details:** Full name, address, telephone number, email, date of birth, nationality.
2. **Personal Profile / Objective:** Brief 2-sentence summary of career goals and core strengths.
3. **Education and Qualifications:** Secondary School Certificate (grades, subjects, graduation year), academic awards.
4. **Work Experience:** Internships, part-time jobs, volunteering (role, company name, dates, key achievements).
5. **Skills:** Language proficiencies (Arabic native, English fluent), computer literacy, driving license.
6. **Interests / Activities:** Sports, reading, community service demonstrating teamwork.
7. **Referees (المعرفون):** Two professional individuals (teachers, former employers) with contact info.

## 2. Structure of the Cover Letter (رسالة التقديم):
- Opening: *«I am writing to apply for the post of [Job Title] advertised in [Newspaper/Website] on [Date].»*
- Middle: Explaining why your qualifications and experience match their requirements.
- Closing: *«I enclose my Curriculum Vitae for your consideration. I am available for an interview at any convenient time.»*""",
                "sections": [
                    {"type": "writing", "title": "Standard CV Modular Architecture", "content": "Step-by-step layout of personal information, education, work history, and referees.", "order": 1},
                    {"type": "writing", "title": "Application Cover Letter Formal Phrasing", "content": "Formulaic opening and closing conventions for professional recruitment correspondence.", "order": 2}
                ],
                "examples": [
                    {"title": "Drafting Cover Letter Opening", "problem": "Write the standard formal opening sentence for a job application letter for a technician post.", "solution": "I am writing to apply for the position of lab technician advertised in the Yemen Observer on 15th October.", "explanation": "States the post, source of advertisement, and date precisely.", "difficulty": "medium", "order": 1}
                ],
                "exercises": [
                    {"type": "multiple_choice", "question": "In a CV, people who can provide a professional reference regarding your character and work ability are called:", "choices": ["referees", "supervisors", "trainees", "applicants"], "correct_answer": "referees", "explanation": "Referees (المُعرّفون) are individuals listed on a CV to verify competence and integrity.", "difficulty": "easy", "order": 1}
                ],
                "rag_keywords": "Applying for a job, CV, curriculum vitae, cover letter, referees, personal profile"
            },
            {
                "sort_order": 7,
                "title": "Lesson 3.7: Language review 6: Modals of obligation and formal correspondence (أفعال الإلزام والمراسلات الرسمية)",
                "objectives": "To differentiate degrees of obligation (must, have to, should, need to) and master formal letter conventions.",
                "content": """# Unit 3 - Lesson 3.7: Language Review 6

## 1. Modals of Obligation and Necessity (أفعال الإلزام والضرورة):
- **must (إلزام قوي نابع من المتكلم أو قانون حاسم):**
  - *Applicants **must** submit their applications before 1st December.*
  - *You **must not** smoke in the laboratory.* (نهي قاطع / حظر).
- **have to / has to (إلزام مفروض بقواعد أو لوائح خارجية):**
  - *Doctors **have to** work night shifts.*
  - *I **had to** wear a suit for the interview.* (past obligation).
- **don't have to / doesn't have to (انعدام الضرورة):**
  - *You **don't have to** pay for the brochure; it is free.* (ليس من الضروري).
- **should / ought to (نصيحة وتوجيه أخلاقي):**
  - *You **should** prepare some questions to ask the interviewer.*

## 2. Formal Letter Conventions:
- **Salutation and Sign-off Pairing (قواعد افتتاح وختام الرسالة الرسمية):**
  - If you know the recipient's name:
    *Dear Mr. Al-Qadi $\\longrightarrow$ **Yours sincerely**,*
  - If you do NOT know the recipient's name:
    *Dear Sir or Madam $\\longrightarrow$ **Yours faithfully**,*
- **Forbidden in Formal Letters:**
  - Contractions (*I am*, NOT *I'm*; *I cannot*, NOT *I can't*).
  - Slang and informal colloquialisms.""",
                "sections": [
                    {"type": "grammar", "title": "Hierarchy of Modal Verbs of Obligation", "content": "must, have to, don't have to, should, mustn't (prohibition vs absence of obligation).", "order": 1},
                    {"type": "writing", "title": "Epistolary Salutations and Sign-Offs", "content": "Strict matching between Dear Sir/Madam + Yours faithfully, and Dear Mr/Ms + Yours sincerely.", "order": 2}
                ],
                "examples": [
                    {"title": "Distinguishing 'mustn't' from 'don't have to'", "problem": "Fill in the blank with 'mustn't' or 'don't have to': 'You _______ touch those live electric wires; it is deadly.'", "solution": "You **must not (mustn't)** touch those live electric wires.", "explanation": "'Mustn't' indicates strict danger and prohibition, whereas 'don't have to' means lack of obligation.", "difficulty": "medium", "order": 1}
                ],
                "exercises": [
                    {"type": "multiple_choice", "question": "If you begin a formal business letter with 'Dear Sir or Madam', you must conclude it with:", "choices": ["Yours faithfully", "Yours sincerely", "Best wishes", "Yours truly"], "correct_answer": "Yours faithfully", "explanation": "'Dear Sir or Madam' must strictly pair with 'Yours faithfully' in formal English.", "difficulty": "easy", "order": 1}
                ],
                "rag_keywords": "Language review 6, modals of obligation, must have to, Yours faithfully, Yours sincerely, formal letter"
            },
            {
                "sort_order": 8,
                "title": "Lesson 3.8: A business letter (الرسالة التجارية والرسمية)",
                "objectives": "To understand the full-block layout of formal business letters, formatting dates, addresses, subject lines, and professional sign-offs.",
                "content": """# Unit 3 - Lesson 3.8: A Business Letter

## 1. Standard Full-Block Business Letter Layout:
1. **Sender's Address:** Top right or top left (no recipient name here).
2. **Date:** Below sender address (e.g., *14th November 2026* or *November 14, 2026*).
3. **Recipient's Name, Title & Address:** Left margin (e.g., *The Personnel Director, Yemen Gas Company, Sana'a*).
4. **Salutation:** *Dear Mr. Kassem,* or *Dear Sir or Madam,*
5. **Subject Heading (Re:):** Underlined or bold (e.g., **Re: Application for Position of Junior Accountant**).
6. **Opening Paragraph:** Reason for writing.
7. **Body Paragraph(s):** Supporting information, qualifications, and response to specific requirements.
8. **Action Call / Closing Paragraph:** Stating what next step is expected.
9. **Complimentary Close:** *Yours sincerely,* / *Yours faithfully,*
10. **Signature and Typed Name:** Hand-written signature followed by printed full name and job title below.

## 2. Ministerial Exam Writing Sample:
- Practicing full layout reproduction with zero margin and punctuation mistakes.""",
                "sections": [
                    {"type": "writing", "title": "Anatomy of the Formal Business Letter", "content": "10-point checklist covering sender address, date format, inside address, subject line, and sign-offs.", "order": 1},
                    {"type": "writing", "title": "Communicative Business Phrasing", "content": "I look forward to hearing from you, Please find enclosed, Further to your advertisement.", "order": 2}
                ],
                "examples": [
                    {"title": "Formatting the Date in Formal Letters", "problem": "Which is the standard, unambiguous British English format for writing dates in formal business letters?", "solution": "15th October 2026 (or 15 October 2026).", "explanation": "Avoid numerical ambiguity like 10/11/2026 which differs between US and UK systems.", "difficulty": "easy", "order": 1}
                ],
                "exercises": [
                    {"type": "multiple_choice", "question": "In a business letter, the abbreviation 'Re:' preceding the subject line stands for:", "choices": ["Regarding / Reference", "Reply immediately", "Receiver address", "Return email"], "correct_answer": "Regarding / Reference", "explanation": "'Re:' stands for 'Regarding' or 'Reference' (بخصوص / بالإشارة إلى).", "difficulty": "easy", "order": 1}
                ],
                "rag_keywords": "A business letter, layout, full-block, sender address, subject line Re, Yours sincerely"
            },
            {
                "sort_order": 9,
                "title": "Lesson 3.9: Arts & Science Reader 3: Arab scientists and vaccinations (القراءات الإثرائية: علماء العرب واللقاحات)",
                "objectives": "To celebrate historical Arab contributions to science and medicine, and analyze Edward Jenner's discovery of vaccination and the immune system.",
                "content": """# Unit 3 - Lesson 3.9: Arts and Science Reader 3

## 1. Arts & Science Reader: Great Arab Scientists:
- **Ibn al-Haytham (Alhazen, 965-1040 CE):**
  - Father of modern optics (*Kitab al-Manazir*).
  - Proved that light travels from objects into the human eye (refuting the Greek belief that the eye emits light).
  - Invented the camera obscura (*Al-Bayt al-Muthlim*).
- **Al-Razi (Rhazes, 865-925 CE):**
  - Pioneer of clinical medicine and pharmacology.
  - First physician to distinguish clearly between smallpox (الجدري) and measles (الحصبة).
- **Ibn Sina (Avicenna, 980-1037 CE):**
  - Author of *The Canon of Medicine* (*Al-Qanun fi al-Tibb*), the primary medical textbook in Europe for 600 years.

## 2. Science Reader: The History of Vaccinations:
- **Edward Jenner (1796):**
  - Observed that milkmaids who contracted mild **cowpox** were immune to deadly **smallpox**.
  - Inoculated young James Phipps with cowpox pus and proved protection against smallpox.
  - Derived the term **vaccine** from the Latin word *vacca* (meaning cow).
- **Modern Vaccines:**
  - Stimulate the human immune system to produce **antibodies** against pathogens without causing the actual disease.
  - Eradicated smallpox globally and dramatically reduced polio and measles worldwide.""",
                "sections": [
                    {"type": "history", "title": "Golden Age of Islamic Science", "content": "Contributions of Ibn al-Haytham (optics), Al-Razi (medicine), and Ibn Sina (canon of medicine).", "order": 1},
                    {"type": "science", "title": "Immunology & Disease Eradication", "content": "Edward Jenner's cowpox hypothesis, antibody generation, and public health immunization programs.", "order": 2}
                ],
                "examples": [
                    {"title": "Ibn al-Haytham's Discovery", "problem": "What fundamental breakthrough did Ibn al-Haytham make concerning the mechanism of human vision?", "solution": "He demonstrated scientifically that vision occurs because light rays reflect from objects into the eye, not vice versa.", "explanation": "Overturned centuries of Greek misconceptions.", "difficulty": "medium", "order": 1}
                ],
                "exercises": [
                    {"type": "multiple_choice", "question": "The English physician who developed the first successful smallpox vaccine in 1796 was:", "choices": ["Edward Jenner", "Alexander Fleming", "Louis Pasteur", "Ibn Sina"], "correct_answer": "Edward Jenner", "explanation": "Edward Jenner developed the smallpox vaccine using cowpox in 1796.", "difficulty": "easy", "order": 1}
                ],
                "rag_keywords": "Arts reader, Arab scientists, Ibn al-Haytham, Al-Razi, Ibn Sina, vaccination, Edward Jenner, smallpox"
            }
        ]
    }
]
'''
    with open("scripts/grade12_english_pb_part1_data.py", "w", encoding="utf-8") as f:
        f.write(content)
    print("Created scripts/grade12_english_pb_part1_data.py successfully.")

if __name__ == "__main__":
    generate()
