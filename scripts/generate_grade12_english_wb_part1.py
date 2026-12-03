# -*- coding: utf-8 -*-
"""
Generate Grade 12 English - Workbook (Part 2: Units 1 to 3 - 27 Lessons)
Directly from official Yemeni textbook 'work_book_12.pdf' (Crescent English Course 6 Workbook)
"""

import os

def generate():
    content = '''# -*- coding: utf-8 -*-
"""
Official Curriculum Data for Grade 12 English - Workbook (Units 1 to 3)
Directly extracted from Yemeni Ministry of Education Textbook 'work_book_12.pdf'
Units:
1. Unit 1: Workbook - Describing things (9 lessons)
2. Unit 2: Workbook - Reporting events (9 lessons)
3. Unit 3: Workbook - Looking for a job (9 lessons)
Total: 27 lessons with practical exercises, grammar worksheets, vocabulary drills, and ministerial questions.
"""

ENGLISH_12_WB_PART1_UNITS = [
    {
        "unit_order": 1,
        "title": "Unit 1: Workbook - Describing things (تمارين وأنشطة وصف الأشياء والمواد)",
        "description": "Workbook activities for shapes, coverings and materials; describing people and lost items; vocabulary drills on Rama the cama; comparison and contrast worksheets (as...as, the same as, however, whereas); adjective ordering drills; and spatial writing exercises.",
        "lessons": [
            {
                "sort_order": 1,
                "title": "WB Lesson 1.1: Shapes, coverings and materials exercises (تمارين مطابقة الأشكال والمواد)",
                "objectives": "To solve Workbook activity 1.1 A & B: matching vocabulary to pictures, completing contextual sentences with shape and material words, and distinguishing physical properties.",
                "content": """# Workbook Unit 1 - Lesson 1.1: Shapes, Coverings and Materials Exercises

## 1. Workbook Activity A: Picture Matching (PB page 1):
Match the letters to the correct descriptive terms:
- **Shapes:** A (rectangular), B (round), C (curved), D (square), E (triangular), F (straight).
- **Animal Coverings:** G (hair), H (feathers), I (skin), J (fur), K (scales), L (wool).
- **Materials:** M (wood), N (glass), O (paper), P (plastic), Q (metal), R (cloth).

## 2. Workbook Activity B: Sentence Completion with Key Words:
Complete the sentences using: *rectangular, scales, straight, plastic, fur, round, paper, curved, metal, feathers, hair, glass*.

### A. Shapes:
1. *Aisha's hair is long, **straight** and black.*
2. *A djambia (traditional Yemeni dagger) has a **curved** blade.*
3. *Many team sports use a **round** ball (e.g., football, basketball).*
4. *If you look around a room, you will see many **rectangular** objects, for example, doors, windows, tables, books and shelves.*

### B. Animal Coverings:
5. *You have to remove the **scales** of a fish before you cook it.*
6. *We can study the **feathers** of birds to understand how they fly.*
7. *Some animals, such as cats, are covered in **fur**, while other animals, such as camels, are covered in **hair**.*

### C. Made of (Materials):
8. *Windows are usually made of wood and **glass**, but sometimes **metal** or plastic is used instead of wood.*
9. *Newspapers, magazines and books are all made of **paper**.*
10. *You should be careful when leaving things made of **plastic** in a hot car. Objects such as cassettes can be easily damaged.*

## 3. Ministerial Exam Focus (أسئلة وزارية هامة):
- Pay attention to collocations: *curved blade* (نصل منحنٍ), *round ball* (كرة مستديرة), *remove the scales* (إزالة القشور).""",
                "sections": [
                    {"type": "exercise", "title": "Workbook 1.1 B Sentences & Solutions", "content": "Complete solutions with grammatical and contextual explanations for all 10 textbook sentences.", "order": 1},
                    {"type": "vocabulary", "title": "Material and Shape Collocations", "content": "djambia with curved blade, straight hair, plastic cassettes, rectangular shelves.", "order": 2}
                ],
                "examples": [
                    {"title": "Workbook Sentence Completion", "problem": "Fill in the blank: 'A traditional Yemeni djambia has a _______ blade.'", "solution": "curved", "explanation": "The blade of a djambia curves distinctly upwards.", "difficulty": "easy", "order": 1}
                ],
                "exercises": [
                    {"type": "multiple_choice", "question": "Complete the sentence from Workbook 1.1: 'You have to remove the _______ of a fish before you cook it.'", "choices": ["scales", "feathers", "wool", "skin"], "correct_answer": "scales", "explanation": "Fish have scales (قشور) which must be descaled before cooking.", "difficulty": "easy", "order": 1}
                ],
                "rag_keywords": "Workbook 1.1, djambia curved blade, scales of a fish, rectangular objects, made of plastic"
            },
            {
                "sort_order": 2,
                "title": "WB Lesson 1.2: Lost & Describing people exercises (تمارين وصف المفقودات والأشخاص)",
                "objectives": "To solve listening and written descriptive exercises from Workbook 1.2 & 1.3, contrasting heights, builds, clothing, and facial features.",
                "content": """# Workbook Unit 1 - Lesson 1.2: Lost - Describing People Exercises

## 1. Workbook Activity 1.2 A & B: Matching Descriptions of Persons:
- Listening to and reading descriptions of two men:
  - **Man 1:** *He had short, curly grey hair and blue eyes. He wore a dark suit, white shirt, and striped tie. His trousers were baggy and he had polished black leather shoes on his feet.*
  - **Man 2:** *He was tall and thin with long dark hair and glasses. He was wearing casual clothes: a leather jacket and light-coloured jeans.*

## 2. Workbook Activity 1.3 C & D: Describing Lost Items and Relatives:
- Sentence patterns used in the police report:
  - *«Can you describe the person you last saw?»*
  - *«She is about ten years old, with straight brown hair down to her shoulders.»*
  - *«She was wearing a yellow short-sleeved dress and red sandals.»*
- Adjective pairs:
  - *tall $\\ne$ short*
  - *thin / slim $\\ne$ fat / plump*
  - *long hair $\\ne$ short hair*
  - *curly hair $\\ne$ straight hair / wavy hair*

## 3. Practice Drill:
- Using compound adjectives for hair and clothing: *dark-haired*, *blue-eyed*, *short-sleeved*.""",
                "sections": [
                    {"type": "exercise", "title": "Physical Appearance Descriptions", "content": "Systematic breakdown of height, build, age, hair type, and clothing items.", "order": 1},
                    {"type": "vocabulary", "title": "Compound Descriptive Adjectives", "content": "dark-haired, blue-eyed, long-sleeved, square-faced.", "order": 2}
                ],
                "examples": [
                    {"title": "Describing Hairstyle and Colour", "problem": "Write a sentence describing someone who has curly hair that is black and short.", "solution": "He has short, curly black hair.", "explanation": "Adjective order: Length (short) -> Shape/Style (curly) -> Colour (black).", "difficulty": "medium", "order": 1}
                ],
                "exercises": [
                    {"type": "multiple_choice", "question": "In descriptive writing, the opposite of 'curly hair' is:", "choices": ["straight hair", "wavy hair", "short hair", "thick hair"], "correct_answer": "straight hair", "explanation": "'Straight hair' (شعر مسترسل/ناعم) is the antonym of 'curly hair' (شعر مجعد).", "difficulty": "easy", "order": 1}
                ],
                "rag_keywords": "Workbook 1.2, describing people, curly hair, straight hair, lost sister, physical appearance"
            },
            {
                "sort_order": 3,
                "title": "WB Lesson 1.3: Rama the cama reading activities (تمارين استيعاب قراءة الكاما)",
                "objectives": "To complete comprehension, true/false, and vocabulary worksheets on the breeding and biology of Rama the cama from Workbook 1.4.",
                "content": """# Workbook Unit 1 - Lesson 1.3: Rama the Cama Reading Activities

## 1. Workbook Activity 1.4 A: Comprehension Questions:
1. *What two animals were crossbred to produce Rama?*
   - **Answer:** A male camel from Arabia and a female llama from South America.
2. *Where and when was Rama born?*
   - **Answer:** In Dubai, United Arab Emirates, in January 1998.
3. *Does Rama have a hump?*
   - **Answer:** No, Rama has no hump on his back, resembling his mother the llama.
4. *What type of coat does Rama have?*
   - **Answer:** Rama has a wool coat like a llama, which is very soft and economically valuable.
5. *Why are camels and llamas able to crossbreed?*
   - **Answer:** Because they belong to the same biological animal family (Camelidae).

## 2. Workbook Activity 1.4 B: True or False Worksheet:
1. *A lion and a tiger belong to different animal families.* $\\to$ **FALSE** (Both belong to the cat family).
2. *Llamas live in hot desert plains.* $\\to$ **FALSE** (Llamas live in cold South American mountains).
3. *Rama is bigger than a camel.* $\\to$ **FALSE** (Rama is bigger than a llama, but not as big as a camel).
4. *The wool of a llama is more valuable than camel hair.* $\\to$ **TRUE**.

## 3. Vocabulary Practice:
- *crossbreed* (تهجين بين سلالتين)
- *valuable* (ثمين وذو قيمة عالية)
- *hump* (سنام الجمل)""",
                "sections": [
                    {"type": "exercise", "title": "Comprehension Question Solutions", "content": "Detailed, verified answers to Workbook 1.4 questions with textual justifications.", "order": 1},
                    {"type": "vocabulary", "title": "Biological Vocabulary Drills", "content": "crossbreed, Camelidae, fleece, habitat adaptation, hybrid.", "order": 2}
                ],
                "examples": [
                    {"title": "True/False Textual Justification", "problem": "Is the statement true or false: 'Rama has a single hump on his back'? Justify from text.", "solution": "False. The text explicitly states: 'Unlike its father, it has no hump on its back.'", "explanation": "Rama inherited the flat back of his mother the llama.", "difficulty": "easy", "order": 1}
                ],
                "exercises": [
                    {"type": "multiple_choice", "question": "Rama the cama is described as being: 'Bigger than a llama, but _______ as a camel.'", "choices": ["not as big", "bigger than", "the biggest", "same size"], "correct_answer": "not as big", "explanation": "Textual match: Rama is 'bigger than a llama, but not as big as a camel.'", "difficulty": "easy", "order": 1}
                ],
                "rag_keywords": "Workbook 1.4, Rama the cama exercises, comprehension, true false, Dubai 1998, no hump"
            },
            {
                "sort_order": 4,
                "title": "WB Lesson 1.4: Language review 1 grammar drills (تمارين قواعد المقارنة والتناقض)",
                "objectives": "To solve Workbook exercises on comparison (as...as, the same + noun as, like/unlike) and contrast connectors (however, although, whereas).",
                "content": """# Workbook Unit 1 - Lesson 1.4: Language Review 1 Grammar Drills

## 1. Sentence Transformation with 'the same (+ noun) as':
Rewrite the sentences using *the same ... as*:
1. *Ali is 180 cm tall. Tariq is 180 cm tall.*
   - **Answer:** Ali is **the same height as** Tariq.
2. *My watch cost $100. Your watch cost $100.*
   - **Answer:** My watch was **the same price as** yours.
3. *Mona is 17 years old. Huda is 17 years old.*
   - **Answer:** Mona is **the same age as** Huda.
4. *This bag weighs 5 kg and that bag weighs 5 kg.*
   - **Answer:** This bag is **the same weight as** that one.

## 2. Adjective to Noun Reference Table:
| Adjective | Noun after 'the same' |
| :--- | :--- |
| tall / high | **height** |
| old / young | **age** |
| heavy / light | **weight** |
| long / short | **length** |
| wide / broad | **width** |
| deep / shallow | **depth** |
| big / small | **size** |

## 3. Contrast Drills with 'although', 'however', and 'whereas':
- *Although it rained heavily, we enjoyed the school trip.*
- *It rained heavily. However, we enjoyed the school trip.*
- *Lions eat meat, whereas camels eat grass.* (direct factual opposition).""",
                "sections": [
                    {"type": "grammar", "title": "Nominal Transformation Drills", "content": "Systematic transformation of base adjectives into their corresponding nominal forms with 'the same'.", "order": 1},
                    {"type": "exercise", "title": "Conjunction Choice Matrix", "content": "Practice distinguishing between unexpected contrast (although/however) and factual polarity (whereas).", "order": 2}
                ],
                "examples": [
                    {"title": "Transforming Adjective to Noun", "problem": "Combine using 'the same': 'The Red Sea is 2,000 meters deep. The Arabian Sea is also 2,000 meters deep here.'", "solution": "The Red Sea has the same depth as the Arabian Sea.", "explanation": "'deep' is an adjective, its noun form is 'depth'.", "difficulty": "medium", "order": 1}
                ],
                "exercises": [
                    {"type": "multiple_choice", "question": "This suitcase is 20 kg and that suitcase is 20 kg. This suitcase is the same _______ as that one.", "choices": ["weight", "heavy", "heavier", "heaviness"], "correct_answer": "weight", "explanation": "'The same' must take the noun 'weight' (not the adjective 'heavy').", "difficulty": "medium", "order": 1}
                ],
                "rag_keywords": "Workbook Language review 1, the same height, the same age, the same weight, although, however, whereas"
            },
            {
                "sort_order": 5,
                "title": "WB Lesson 1.5: The countryside vocabulary worksheet (ورقة عمل مفردات الريف والطقس)",
                "objectives": "To solve Workbook matching and gap-filling tasks for natural geography, landscape types, and weather conditions.",
                "content": """# Workbook Unit 1 - Lesson 1.5: The Countryside Vocabulary Worksheet

## 1. Geographical Landscape Matching Tasks:
Match terms with their official definitions:
1. **stream:** *a natural body of running water smaller than a river.*
2. **coastline:** *the boundary where land meets the sea or ocean.*
3. **valley:** *a low stretch of land lying between hills or mountains.*
4. **farmland:** *fertile rural land used for growing agricultural crops or grazing cattle.*
5. **desert:** *a vast, arid region with scarce rainfall and sparse vegetation.*

## 2. Weather Collocation Practice:
Complete the sentences with appropriate weather adjectives (*misty, rainy, sunny, windy*):
1. *Drivers must turn on their fog lights on a **misty** morning because visibility is poor.*
2. *Strong gusts of wind blew down power lines during the **windy** evening.*
3. *We sat under the shade of the mango tree on a bright, **sunny** afternoon.*
4. *Farmers in the mountains welcome **rainy** weather because it fills their irrigation cisterns.*

## 3. Landscape Prepositions:
- *at the foot of the mountain* (عند سفح الجبل)
- *along the winding stream* (على طول جدول الماء)
- *on top of the hill* (فوق قمة التل)""",
                "sections": [
                    {"type": "exercise", "title": "Definitions & Glossary Matching", "content": "Matching exercises pairing geographical vocabulary with morphological definitions.", "order": 1},
                    {"type": "vocabulary", "title": "Weather Adjectives Collocations", "content": "misty morning, rainy day, sunny afternoon, windy evening.", "order": 2}
                ],
                "examples": [
                    {"title": "Contextual Vocabulary Completion", "problem": "Complete: 'A thick _______ morning made it impossible to see the mountain peaks.'", "solution": "misty", "explanation": "'misty' describes atmospheric condensation reducing visibility.", "difficulty": "easy", "order": 1}
                ],
                "exercises": [
                    {"type": "multiple_choice", "question": "The low geographic land situated between two mountain ranges where a stream usually flows is a:", "choices": ["valley", "coastline", "hill", "desert"], "correct_answer": "valley", "explanation": "A valley (وادٍ) is the low land between mountains.", "difficulty": "easy", "order": 1}
                ],
                "rag_keywords": "Workbook 1.5, countryside vocabulary, valley, stream, misty morning, windy, farmland"
            },
            {
                "sort_order": 6,
                "title": "WB Lesson 1.6: A drive in the countryside writing tasks (أنشطة كتابة وتحليل رحلة في الريف)",
                "objectives": "To analyze paragraph transitions, spatial movement, and descriptive vocabulary from Workbook activity 1.8 & 1.9.",
                "content": """# Workbook Unit 1 - Lesson 1.6: A Drive in the Countryside Writing Tasks

## 1. Analyzing Paragraph Organization:
Workbook activities analyzing the reading text 'A drive in the countryside':
- **Paragraph 1:** The author looks to the **left** (sea, farmland, grazing cows, farmer on tractor).
- **Paragraph 2:** The author turns to the **right** (rocky hills, road climbing, river narrowing into a stream).
- **Paragraph 3:** The author reaches the **summit** (highest elevation, looking back down over the valley).
- **Paragraph 4:** The author returns to the **stream** (relaxing on rock, sudden cold mist descending).

## 2. Descriptive Adverbs and Verbs:
- *grazing* (ترعى العشب): cows eating pasture quietly.
- *ploughing* (يحرث الأرض): turning over the soil with a tractor.
- *climbing gently* (يرتفع بانحدار طفيف).
- *steeper and steeper* (أكثر فأكثر انحداراً).
- *narrower and narrower* (أضيق فأضيق).

## 3. Writing Practice:
- Drafting a 100-word paragraph describing a trip through the mountains of Yemen (e.g., Sana'a to Manakhah or Ibb) using spatial order:
  - Mention what is on your right, on your left, in the foreground, and on the distant horizon.""",
                "sections": [
                    {"type": "reading", "title": "Structural Text Mapping", "content": "Mapping the driver's geographical route and identifying paragraph boundaries.", "order": 1},
                    {"type": "writing", "title": "Descriptive Spatial Drafting", "content": "Guided writing task utilizing spatial markers: to the right, to the left, further up.", "order": 2}
                ],
                "examples": [
                    {"title": "Identifying Transitional Progression", "problem": "In 'A drive in the countryside', what words show that the road was becoming more difficult to drive on?", "solution": "'steeper and steeper'", "explanation": "The repetition of comparative 'steeper and steeper' indicates an escalating mountain gradient.", "difficulty": "easy", "order": 1}
                ],
                "exercises": [
                    {"type": "multiple_choice", "question": "In the countryside text, what were the flock of birds doing behind the farmer's tractor?", "choices": [
                        "looking for food in the newly turned-over soil",
                        "sleeping in the trees",
                        "flying over the sea",
                        "attacking the cows"
                    ], "correct_answer": "looking for food in the newly turned-over soil", "explanation": "The text states birds were looking for worms and food in the freshly ploughed soil.", "difficulty": "easy", "order": 1}
                ],
                "rag_keywords": "Workbook 1.6, a drive in the countryside, ploughing, steeper and steeper, spatial paragraph writing"
            },
            {
                "sort_order": 7,
                "title": "WB Lesson 1.7: Language review 2 adjective order drills (تمارين ترتيب الصفات والتقديم)",
                "objectives": "To solve Workbook exercises on cumulative adjective order, emphatic repetition, syntactic inversion, and participle clauses.",
                "content": """# Workbook Unit 1 - Lesson 1.7: Language Review 2 Adjective Order Drills

## 1. Workbook Adjective Order Exercises:
Put the adjectives in brackets into the correct order:
1. *He lives in a (old / stone / beautiful) house.*
   - **Answer:** a **beautiful old stone** house.
   - *Reason:* Opinion (beautiful) $\\to$ Age (old) $\\to$ Material (stone).
2. *She bought a (silk / green / lovely) dress.*
   - **Answer:** a **lovely green silk** dress.
   - *Reason:* Opinion (lovely) $\\to$ Colour (green) $\\to$ Material (silk).
3. *They found a (round / heavy / black) metal box.*
   - **Answer:** a **heavy round black** metal box.
   - *Reason:* Size/Weight (heavy) $\\to$ Shape (round) $\\to$ Colour (black) $\\to$ Material (metal).
4. *Look at that (Yemeni / tall / young) engineer.*
   - **Answer:** that **tall young Yemeni** engineer.
   - *Reason:* Size (tall) $\\to$ Age (young) $\\to$ Nationality (Yemeni).

## 2. Emphatic Repetition Drills:
- *The days are getting (short) $\\to$ **shorter and shorter**.*
- *The airplane flew (high) $\\to$ **higher and higher**.*
- *I became (worried) $\\to$ **more and more worried**.*

## 3. Inversion Drills:
Rewrite by putting the underlined phrase at the beginning:
- *A magnificent mosque stood in the center of the town.*
  - $\\to$ *In the center of the town **stood a magnificent mosque**.*
- *A wild deer ran across the road.*
  - $\\to$ *Across the road **ran a wild deer**.*""",
                "sections": [
                    {"type": "grammar", "title": "Adjective Sequence Exercises", "content": "Practical drills ordering opinion, size, age, shape, colour, origin, and material.", "order": 1},
                    {"type": "exercise", "title": "Inversion and Participle Drills", "content": "Practice with locative phrase fronting and joining sentences with -ing.", "order": 2}
                ],
                "examples": [
                    {"title": "Ordering Three Adjectives", "problem": "Arrange: 'an (antique / Italian / expensive) watch.'", "solution": "an expensive antique Italian watch.", "explanation": "Opinion (expensive) -> Age (antique) -> Nationality (Italian).", "difficulty": "medium", "order": 1}
                ],
                "exercises": [
                    {"type": "multiple_choice", "question": "Which sentence demonstrates the correct grammatical order of adjectives?", "choices": [
                        "He bought an expensive ancient Yemeni coin.",
                        "He bought a Yemeni ancient expensive coin.",
                        "He bought an ancient expensive Yemeni coin.",
                        "He bought an expensive Yemeni ancient coin."
                    ], "correct_answer": "He bought an expensive ancient Yemeni coin.", "explanation": "Order: Opinion (expensive) -> Age (ancient) -> Origin (Yemeni) + Noun (coin).", "difficulty": "hard", "order": 1}
                ],
                "rag_keywords": "Workbook Language review 2, adjective order, inversion, shorter and shorter, participle clauses"
            },
            {
                "sort_order": 8,
                "title": "WB Lesson 1.8: A view from a window writing workshop (ورشة التعبير الإنشائي: مشهد من نافذة)",
                "objectives": "To complete descriptive writing workshops, analyze spatial perspective transitions, and use sensory vocabulary in essay composition.",
                "content": """# Workbook Unit 1 - Lesson 1.8: A View from a Window Writing Workshop

## 1. Analyzing Spatial Perspectives in Descriptive Writing:
- **Depth of Field in Writing:**
  1. **Background (The Horizon / Distance):** Establish the overarching atmosphere, light, and weather:
     - *«Far away in the distance, the rugged blue peaks of the mountains met the morning sky.»*
  2. **Middle Distance:** Intermediate landscape features:
     - *«A little closer, green cultivated terraces sloped down towards the valley.»*
  3. **Foreground (Immediately Below):** Immediate intimate details:
     - *«Directly below my balcony, a stray cat was drinking water from a stone basin.»*

## 2. Sensory Language Palette:
- **Visual:** *golden dawn light, dusty winding path, glistening morning dew*.
- **Auditory:** *chirping sparrows, distant honking car, rustling palm fronds*.
- **Tactile / Thermal:** *crisp mountain air, warm sunbeam on the windowsill*.

## 3. Editing Checklist for Secondary Students:
- Check that adjectives follow standard order.
- Check that prepositions of place are accurate (*on, in, between, below, beyond*).
- Check that verb tenses remain consistent throughout the description.""",
                "sections": [
                    {"type": "writing", "title": "Spatial Perspective Framework", "content": "Three-plane compositional structure: Background -> Middle ground -> Foreground.", "order": 1},
                    {"type": "writing", "title": "Sensory Lexicon Palette", "content": "Visual, auditory, and thermal descriptive vocabulary bank.", "order": 2}
                ],
                "examples": [
                    {"title": "Drafting Foreground Transition", "problem": "Write a sentence transitioning from the distant horizon to the area directly below a window.", "solution": "Looking down from the distant mountains to the yard directly below, I saw children playing with a ball.", "explanation": "Creates a natural, cinematic shift in reader focus.", "difficulty": "medium", "order": 1}
                ],
                "exercises": [
                    {"type": "multiple_choice", "question": "In descriptive writing, which phrase establishes an observation in the furthest visible background?", "choices": ["Far away on the horizon", "Just below the windowsill", "In the near foreground", "Directly beside me"], "correct_answer": "Far away on the horizon", "explanation": "'Far away on the horizon' refers to the most distant spatial plane.", "difficulty": "easy", "order": 1}
                ],
                "rag_keywords": "Workbook 1.8, descriptive writing workshop, spatial perspective, sensory language, horizon, foreground"
            },
            {
                "sort_order": 9,
                "title": "WB Lesson 1.9: Reader 1 practice worksheets (أنشطة القراءة الإثرائية: الأمثال وحالات المادة)",
                "objectives": "To solve Workbook tasks matching traditional English proverbs with contextual situations, and answering scientific comprehension questions on states of matter.",
                "content": """# Workbook Unit 1 - Lesson 1.9: Reader 1 Practice Worksheets

## 1. Proverb Context Matching Exercises:
Match the proverb with its real-life application:
1. *«A bird in the hand is worth two in the bush.»*
   - Situation: Salem was offered a guaranteed job paying $500, but wanted to decline in the hope of finding a $1,000 job that might not exist. His father gave him this advice.
2. *«Don't judge a book by its cover.»*
   - Situation: The old computer looked scratched and dirty on the outside, but inside it had the fastest processor and newest components.
3. *«Actions speak louder than words.»*
   - Situation: Tariq promised to clean the school garden, but Omar actually spent two hours planting trees.

## 2. States of Matter Scientific Drills:
- Complete the table:
| Property | Solid | Liquid | Gas |
| :--- | :--- | :--- | :--- |
| **Shape** | Fixed | Takes shape of container | Takes shape of container |
| **Volume** | Fixed | Fixed | Fills entire volume |
| **Compressible?** | No | No | Yes (easily) |
| **Particle Motion** | Vibrate in place | Slide over each other | Rapid, random motion |

## 3. Acids and Alkalis Test:
- Acid turns blue litmus **red**.
- Alkali turns red litmus **blue**.""",
                "sections": [
                    {"type": "exercise", "title": "Proverb Contextual Applications", "content": "Scenarios illustrating proverb usage in modern communicative situations.", "order": 1},
                    {"type": "science", "title": "States of Matter Properties Table", "content": "Comparative matrix of solids, liquids, and gases regarding shape, volume, and compressibility.", "order": 2}
                ],
                "examples": [
                    {"title": "Applying a Proverb to a Context", "problem": "Which English proverb advises someone not to form an opinion based purely on external appearance?", "solution": "«Don't judge a book by its cover.»", "explanation": "Means external appearances can be deceiving.", "difficulty": "easy", "order": 1}
                ],
                "exercises": [
                    {"type": "multiple_choice", "question": "In chemistry, which substance turns red litmus paper into a blue colour?", "choices": ["An alkali (base)", "An acid", "Pure distilled water", "Lemon juice"], "correct_answer": "An alkali (base)", "explanation": "Alkalis (bases) turn red litmus paper blue.", "difficulty": "easy", "order": 1}
                ],
                "rag_keywords": "Workbook Reader 1, proverbs matching, states of matter, litmus test, acid turns red, alkali turns blue"
            }
        ]
    },
    {
        "unit_order": 2,
        "title": "Unit 2: Workbook - Reporting events (تمارين وأنشطة نقل الأحداث والأخبار)",
        "description": "Workbook exercises for headline grammar; listening and reporting broadcasts; Don and Debbie character worksheets; past perfect sequencing drills; natural disasters terminology tasks; newspaper lead paragraph writing; reported speech transformation drills; and earthquake case studies.",
        "lessons": [
            {
                "sort_order": 1,
                "title": "WB Lesson 2.1: Headline grammar exercises (تمارين صياغة عناوين الأخبار)",
                "objectives": "To convert full sentences into compressed newspaper headlines by omitting grammatical function words and using journalistic verb tenses.",
                "content": """# Workbook Unit 2 - Lesson 2.1: Headline Grammar Exercises

## 1. Headline Conversion Exercises (PB & WB page 9):
Convert the following full news sentences into authentic newspaper headlines:
1. *Full:* A major earthquake has struck northern Japan.
   - **Headline:** **MAJOR EARTHQUAKE STRIKES NORTHERN JAPAN**
2. *Full:* The prime minister is going to hold emergency peace talks in Geneva.
   - **Headline:** **PRIME MINISTER TO HOLD TALKS IN GENEVA**
3. *Full:* Three mountain climbers were rescued from Mount Everest yesterday.
   - **Headline:** **THREE CLIMBERS RESCUED FROM EVEREST**
4. *Full:* Police have arrested five men suspected of bank robbery.
   - **Headline:** **FIVE ARRESTED FOR BANK ROBBERY**

## 2. Re-expanding Headlines into Full Sentences:
Expand the telegraphic headlines into full standard English:
1. *HOSPITAL OPENED BY PRESIDENT*
   - $\\to$ *A new hospital was opened by the president yesterday.*
2. *STORM KILLS FOUR IN ADEN*
   - $\\to$ *A violent storm has killed four people in the coastal city of Aden.*
3. *MINISTER TO RESIGN*
   - $\\to$ *The minister is going to resign from his position.*

## 3. Key Grammar Rules for Headlines:
- Delete: *a, an, the, is, are, was, were, has, have*.
- Use Present Simple for past events.
- Use *to + Infinitive* for future events.""",
                "sections": [
                    {"type": "exercise", "title": "Headline Synthesis Drills", "content": "Step-by-step conversion of journalistic narrative statements into compressed headline format.", "order": 1},
                    {"type": "grammar", "title": "Headline Expansion Rules", "content": "Restoring missing articles, auxiliary verbs, and past time markers in standard prose.", "order": 2}
                ],
                "examples": [
                    {"title": "Converting to Headline Format", "problem": "Convert to headline: 'Two rare tigers were discovered in Sumatra.'", "solution": "TWO RARE TIGERS DISCOVERED IN SUMATRA", "explanation": "Omit auxiliary 'were'; keep past participle 'discovered' for passive voice.", "difficulty": "medium", "order": 1}
                ],
                "exercises": [
                    {"type": "multiple_choice", "question": "Which of the following is the correct newspaper headline for: 'The Foreign Minister will travel to Riyadh tomorrow'?", "choices": [
                        "FOREIGN MINISTER TO TRAVEL TO RIYADH",
                        "FOREIGN MINISTER TRAVELLED TO RIYADH",
                        "FOREIGN MINISTER WAS TRAVELLING",
                        "FOREIGN MINISTER TRAVELS YESTERDAY"
                    ], "correct_answer": "FOREIGN MINISTER TO TRAVEL TO RIYADH", "explanation": "In headlines, future events are expressed using 'to + Infinitive'.", "difficulty": "medium", "order": 1}
                ],
                "rag_keywords": "Workbook 2.1, headline grammar, to travel, passive headlines, telegraphic style, reporting events"
            },
            {
                "sort_order": 2,
                "title": "WB Lesson 2.2: Broadcast reporting worksheets (أوراق عمل البث الإخباري والماضي المستمر)",
                "objectives": "To solve Workbook tasks on news bulletins, combining clauses using 'while' and 'when' to balance background and interrupting events.",
                "content": """# Workbook Unit 2 - Lesson 2.2: Broadcast Reporting Worksheets

## 1. Combining News Events with 'When' and 'While':
Combine the two ideas into a single news sentence:
1. *The oil tanker was crossing the Red Sea. An explosion occurred in the engine room.*
   - **Combined:** *While the oil tanker **was crossing** the Red Sea, an explosion **occurred** in the engine room.*
2. *Rescue teams were searching through the debris. They heard faint cries for help.*
   - **Combined:** *Rescue teams **were searching** through the debris when they **heard** faint cries for help.*
3. *The passengers were boarding the plane. The fire alarm rang suddenly.*
   - **Combined:** *While the passengers **were boarding** the plane, the fire alarm **rang** suddenly.*

## 2. Vocabulary in Context:
- *broadcast* (بث إذاعي أو تلفزيوني)
- *bulletin* (نشرة إخبارية موجزة)
- *eyewitness* (شاهد عيان)
- *injured / wounded* (جرحى ومصابون)
- *damage* (أضرار وخسائر مادية)""",
                "sections": [
                    {"type": "exercise", "title": "Complex Sentence Joining Drills", "content": "Joining past continuous background clauses with past simple interruptions using while and when.", "order": 1},
                    {"type": "vocabulary", "title": "Broadcast Terminology Gloss", "content": "bulletin, live coverage, correspondent, casualty toll, investigation.", "order": 2}
                ],
                "examples": [
                    {"title": "Using 'when' vs 'while'", "problem": "Fill in 'when' or 'while': '_______ the geologist was examining the rock samples, the volcano erupted.'", "solution": "While", "explanation": "'While' introduces the continuous ongoing activity 'was examining'.", "difficulty": "easy", "order": 1}
                ],
                "exercises": [
                    {"type": "multiple_choice", "question": "The security guards were monitoring the cameras when the electricity _______ off.", "choices": ["went", "was going", "has gone", "goes"], "correct_answer": "went", "explanation": "'When' introduces the sudden interrupting action in the Past Simple ('went').", "difficulty": "easy", "order": 1}
                ],
                "rag_keywords": "Workbook 2.2, news bulletin, while, when, past continuous, past simple, broadcast"
            },
            {
                "sort_order": 3,
                "title": "WB Lesson 2.3: Don and Debbie reading worksheets (أنشطة قراءة قصة دون وديبي)",
                "objectives": "To answer comprehension questions, sequence story events, and analyze causes of the maritime emergency from Workbook 2.3.",
                "content": """# Workbook Unit 2 - Lesson 2.3: Don and Debbie Reading Worksheets

## 1. Chronological Sequencing of Events:
Put the events of Don and Debbie's voyage in chronological order (1 to 6):
1. *Don and Debbie bought an old sailing boat and dreamed of sailing around the world.*
2. *Experienced sailors warned them about hazardous currents and unpredictable storms.*
3. *They ignored the warnings and set sail into the open ocean.*
4. *Violent gales damaged their boat, causing leaks and destroying navigation equipment.*
5. *They fired a distress flare into the night sky to signal for urgent help.*
6. *A passing commercial cargo ship spotted the flare and rescued them from the sinking boat.*

## 2. Comprehension Questions:
- *Why did experienced sailors tell Don and Debbie not to go?*
  - Because their boat was old, they lacked navigation experience, and the ocean was dangerous.
- *What went wrong with their boat?*
  - The hull began to leak, the navigation equipment failed, and they ran out of fresh drinking water.
- *What saved their lives?*
  - Having a distress flare to alert the passing cargo ship in the dark.""",
                "sections": [
                    {"type": "exercise", "title": "Chronological Plot Ordering", "content": "Reconstructing the narrative sequence from departure to distress flare and rescue.", "order": 1},
                    {"type": "reading", "title": "Causal Analysis of Maritime Risk", "content": "Evaluating preparation failures, equipment neglect, and survival decision-making.", "order": 2}
                ],
                "examples": [
                    {"title": "Identifying Narrative Turning Point", "problem": "What specific survival equipment alerted the rescue ship to Don and Debbie's location?", "solution": "A distress flare fired into the night sky.", "explanation": "The distress flare provided visual location in the open sea.", "difficulty": "easy", "order": 1}
                ],
                "exercises": [
                    {"type": "multiple_choice", "question": "Why did the cargo ship notice Don and Debbie's sinking boat in the dark?", "choices": [
                        "They saw a distress flare in the sky",
                        "They heard them shouting",
                        "They received a radio telegram",
                        "The lighthouse spotted them"
                    ], "correct_answer": "They saw a distress flare in the sky", "explanation": "A bright distress flare fired into the night sky alerted the passing vessel.", "difficulty": "easy", "order": 1}
                ],
                "rag_keywords": "Workbook 2.3, Don and Debbie, chronology, distress flare, cargo ship, maritime rescue"
            },
            {
                "sort_order": 4,
                "title": "WB Lesson 2.4: Past perfect and reporting passive drills (تمارين الماضي التام والمبني للمجهول)",
                "objectives": "To master Workbook exercises on past perfect sequencing (had + V3) and impersonal passive reporting (It is reported that / He is believed to).",
                "content": """# Workbook Unit 2 - Lesson 2.4: Past Perfect and Reporting Passive Drills

## 1. Past Perfect Gap-Filling Exercises:
Put the verbs in brackets into the Past Simple or Past Perfect:
1. *By the time the fire engine arrived, the neighbors **had already put out** (already / put out) the fire.*
2. *After the storm **had passed** (pass), residents began clearing the fallen trees.*
3. *She did not recognize her cousin because she **had not seen** (not / see) him for ten years.*
4. *The pilot was able to land safely because he **had trained** (train) for emergency landings.*

## 2. Converting Active Statements into Impersonal Passive Reporting:
Transform the sentences into formal journalistic passive:
1. *People report that five fishermen are missing.*
   - $\\to$ *It **is reported that** five fishermen are missing.*
   - $\\to$ *Five fishermen **are reported to be** missing.*
2. *Experts believe that the earthquake caused over $100 million in damage.*
   - $\\to$ *It **is believed that** the earthquake caused massive damage.*
   - $\\to$ *The earthquake **is believed to have caused** massive damage.*

## 3. Formula Summary:
- *Subject + is/are reported + to + Infinitive* (present state)
- *Subject + is/are reported + to have + Past Participle* (past event)""",
                "sections": [
                    {"type": "grammar", "title": "Past Perfect vs Past Simple Contrast Drills", "content": "Chronological sentence completion with after, before, by the time, and because.", "order": 1},
                    {"type": "grammar", "title": "Double Passive Reporting Transformations", "content": "Converting 'people believe' to 'it is believed' and 'subject is believed to have + V3'.", "order": 2}
                ],
                "examples": [
                    {"title": "Transforming Active to Impersonal Passive", "problem": "Transform: 'Journalists say that the President has arrived in Aden.'", "solution": "The President is said to have arrived in Aden.", "explanation": "Subject + is said + to have + V3 represents past action.", "difficulty": "hard", "order": 1}
                ],
                "exercises": [
                    {"type": "multiple_choice", "question": "Before the paramedics arrived at the scene, the first aiders _______ the patient in the recovery position.", "choices": ["had already placed", "already placed", "have already placed", "were already placed"], "correct_answer": "had already placed", "explanation": "'Before' + past simple requires the Past Perfect 'had already placed' for the prior action.", "difficulty": "hard", "order": 1}
                ],
                "rag_keywords": "Workbook Language review 3, past perfect drills, had already placed, impersonal passive, is reported to"
            },
            {
                "sort_order": 5,
                "title": "WB Lesson 2.5: Natural disasters vocabulary tasks (تمارين مفردات الكوارث الطبيعية)",
                "objectives": "To solve Workbook crossword puzzles, gap-filling tasks, and definition matching for geological and meteorological catastrophes.",
                "content": """# Workbook Unit 2 - Lesson 2.5: Natural Disasters Vocabulary Tasks

## 1. Disaster Definition Matching:
Match each disaster with its precise scientific description:
1. **Earthquake:** *vibrations of the earth's crust caused by sudden slipping along geological fault lines.*
2. **Tsunami:** *a giant destructive sea wave triggered by an underwater seismic disturbance.*
3. **Drought:** *a long, continuous period of weather with no rain, leading to severe crop failure.*
4. **Flood:** *an overflow of water that submerges land which is usually dry.*
5. **Hurricane:** *a violent tropical cyclone with winds exceeding 120 km/h.*

## 2. Fill in the Gaps with Disaster Terms:
- *rubble, Richter, casualties, evacuated, epicentre*
1. *The earthquake measured 7.2 on the **Richter** scale.*
2. *Rescue dogs sniffed through the concrete **rubble** to find trapped survivors.*
3. *The **epicentre** of the quake was located 20 km offshore.*
4. *Over 10,000 residents were safely **evacuated** before the volcano erupted.*
5. *Fortunately, there were very few **casualties** because the earthquake occurred in an uninhabited desert area.*""",
                "sections": [
                    {"type": "vocabulary", "title": "Seismological Glossary Matching", "content": "Richter scale, epicentre, fault line, seismic waves, tremor.", "order": 1},
                    {"type": "exercise", "title": "Disaster Response Cloze Tasks", "content": "Contextual insertion of casualty, rubble, evacuate, and humanitarian aid.", "order": 2}
                ],
                "examples": [
                    {"title": "Differentiating Casualty and Survivor", "problem": "What is the difference between a 'casualty' and a 'survivor' in disaster reports?", "solution": "A casualty is a person killed or injured; a survivor is a person who remains alive through the disaster.", "explanation": "Casualties include fatalities and wounded; survivors are the living.", "difficulty": "easy", "order": 1}
                ],
                "exercises": [
                    {"type": "multiple_choice", "question": "The broken concrete, stones, and bricks left behind when buildings collapse during an earthquake are called:", "choices": ["rubble", "crops", "scales", "terraces"], "correct_answer": "rubble", "explanation": "Rubble (أنقاض وركام) refers to the broken masonry of destroyed buildings.", "difficulty": "easy", "order": 1}
                ],
                "rag_keywords": "Workbook 2.5, natural disasters, rubble, casualties, epicentre, Richter scale, evacuated"
            },
            {
                "sort_order": 6,
                "title": "WB Lesson 2.6: Newspaper report writing workshop (ورشة كتابة التقرير الصحفي)",
                "objectives": "To draft a complete journalistic article using the 5 Ws, formatting direct speech quotes with correct punctuation from Workbook 2.6.",
                "content": """# Workbook Unit 2 - Lesson 2.6: Newspaper Report Writing Workshop

## 1. Constructing a Lead Paragraph from Notes:
- **Given Notes:**
  - Event: School bus collision with a tractor.
  - Location: Taiz-Ibb mountain highway.
  - Time: 7:30 AM yesterday.
  - Outcome: Minor injuries to 5 students; no fatalities.
  - Cause: Dense mountain fog.
- **Model Lead Paragraph:**
  *«Five secondary school students were injured yesterday morning when their school bus collided with a tractor on the Taiz-Ibb mountain highway amid dense fog.»*

## 2. Direct Speech Punctuation Rules Practice:
Punctuate the quotes correctly:
1. *The police chief said we are investigating the cause of the fire*
   - $\\to$ *The police chief said, **«We are investigating the cause of the fire.»***
2. *I was terrified said the driver the brakes simply failed*
   - $\\to$ *«I was terrified,» said the driver. «The brakes simply failed.»*

## 3. Journalistic Writing Checklist:
- Catchy, short headline without articles.
- First sentence answers Who, What, Where, When.
- Formal, objective tone (avoid emotional slang).""",
                "sections": [
                    {"type": "writing", "title": "Journalistic Synthesis from Field Notes", "content": "Step-by-step drafting of opening lead paragraphs from factual bullet points.", "order": 1},
                    {"type": "grammar", "title": "Direct Speech Quotation Mechanics", "content": "Rules for comma placement, capitalization, and quotation marks in journalistic quotes.", "order": 2}
                ],
                "examples": [
                    {"title": "Punctuating Direct Speech in News", "problem": "Punctuate correctly: The doctor said all the injured patients are in a stable condition", "solution": "The doctor said, «All the injured patients are in a stable condition.»", "explanation": "Comma after said; opening quotation mark; capital letter 'All'; full stop inside closing quotation mark.", "difficulty": "medium", "order": 1}
                ],
                "exercises": [
                    {"type": "multiple_choice", "question": "Which sentence has the correct journalistic punctuation for a direct quote?", "choices": [
                        "«The rescue mission was successful,» said the officer.",
                        "«The rescue mission was successful» said the officer,",
                        "The rescue mission was successful, said the officer.",
                        "«The rescue mission was successful, said the officer»"
                    ], "correct_answer": "«The rescue mission was successful,» said the officer.", "explanation": "The spoken words are enclosed in quotation marks with a comma inside.", "difficulty": "medium", "order": 1}
                ],
                "rag_keywords": "Workbook 2.6, newspaper report workshop, 5 Ws, direct speech punctuation, lead paragraph"
            },
            {
                "sort_order": 7,
                "title": "WB Lesson 2.7: Reported speech transformation drills (تمارين تحويل الكلام المنقول)",
                "objectives": "To solve extensive sentence transformation drills from direct to reported speech across statements, questions, and commands.",
                "content": """# Workbook Unit 2 - Lesson 2.7: Reported Speech Transformation Drills

## 1. Transforming Statements:
Change from direct into reported speech:
1. *«I want to be an engineer,» Salim said.*
   - $\\to$ *Salim said that he **wanted** to be an engineer.*
2. *«We are building a new solar station,» the director stated.*
   - $\\to$ *The director stated that they **were building** a new solar station.*
3. *«I have lost my passport,» the tourist cried.*
   - $\\to$ *The tourist cried that he **had lost** his passport.*
4. *«We will dispatch the ambulance immediately,» the operator promised.*
   - $\\to$ *The operator promised that they **would dispatch** the ambulance immediately.*

## 2. Transforming Questions:
Change questions into indirect speech:
1. *«Where is the nearest hospital?» the driver asked me.*
   - $\\to$ *The driver asked me **where the nearest hospital was**.*
2. *«Do you speak English?» the tourist asked the guide.*
   - $\\to$ *The tourist asked the guide **if he spoke** English.*
3. *«Why did you arrive late?» the teacher asked Tariq.*
   - $\\to$ *The teacher asked Tariq **why he had arrived** late.*

## 3. Transforming Commands and Requests:
- *«Fasten your seatbelts,» the flight attendant told us.*
  - $\\to$ *The flight attendant told us **to fasten** our seatbelts.*
- *«Do not touch the broken glass,» the paramedic warned.*
  - $\\to$ *The paramedic warned them **not to touch** the broken glass.*""",
                "sections": [
                    {"type": "grammar", "title": "Statement Backshift Drills", "content": "Converting present, past, and perfect tenses into their reported past counterparts.", "order": 1},
                    {"type": "grammar", "title": "Wh- and Yes/No Question Indirect Conversions", "content": "Subject-verb inversion neutralization and insertion of if/whether.", "order": 2}
                ],
                "examples": [
                    {"title": "Converting a Direct Question", "problem": "Report: '«What time does the plane take off?» she asked.'", "solution": "She asked what time the plane took off.", "explanation": "'does' is removed, subject 'the plane' precedes past verb 'took off', and question mark is dropped.", "difficulty": "hard", "order": 1}
                ],
                "exercises": [
                    {"type": "multiple_choice", "question": "Direct: '«Did you see the accident?» the police officer asked Ali.' -> Reported: The officer asked Ali _______ the accident.", "choices": [
                        "if he had seen",
                        "if did he see",
                        "whether he saw",
                        "what had he seen"
                    ], "correct_answer": "if he had seen", "explanation": "Yes/No question requires 'if' + subject 'he' + past perfect 'had seen' in affirmative order.", "difficulty": "hard", "order": 1}
                ],
                "rag_keywords": "Workbook Language review 4, reported speech drills, asked if he had seen, backshift, indirect questions"
            },
            {
                "sort_order": 8,
                "title": "WB Lesson 2.8: Armenia earthquake case study worksheets (أنشطة دراسة زلزال أرمينيا)",
                "objectives": "To extract statistical data, identify building vulnerabilities, and answer comprehension questions on the Armenian earthquake text.",
                "content": """# Workbook Unit 2 - Lesson 2.8: Armenia Earthquake Case Study Worksheets

## 1. Fact-File Data Extraction:
Complete the earthquake fact file based on the reading text:
- **Event:** Spitak Earthquake, Northern Armenia.
- **Date & Time:** December 7, 1988, at 11:41 AM.
- **Richter Measurement:** 6.9.
- **Duration:** Less than 30 seconds of intense shaking.
- **Fatalities:** Between 25,000 and 50,000 casualties.
- **Homeless Residents:** More than 500,000 people.
- **Weather Factor:** Extreme freezing winter cold (-15 °C).

## 2. Reading Analysis Questions:
1. *Why did so many multi-storey buildings collapse so quickly?*
   - Because they were constructed from poor-quality, substandard concrete without adequate steel reinforcement.
2. *Why was the freezing cold such a deadly factor?*
   - Trapped survivors suffered hypothermia, and rescue teams could only survive outdoors for short periods.
3. *What international assistance was provided?*
   - 67 foreign nations sent specialized search-and-rescue dogs, heavy crane equipment, blood plasma, and winter tents.""",
                "sections": [
                    {"type": "reading", "title": "Statistical Fact-File Synthesis", "content": "Data extraction matrix covering magnitude, casualties, temperatures, and relief logistics.", "order": 1},
                    {"type": "exercise", "title": "Critical Construction Analysis", "content": "Evaluating engineering vulnerabilities that amplified the earthquake's lethal impact.", "order": 2}
                ],
                "examples": [
                    {"title": "Analyzing Relief Logistics", "problem": "What specialized animal was brought in by international rescue teams to locate victims buried under rubble?", "solution": "Specially trained search-and-rescue dogs (sniffer dogs).", "explanation": "Dogs can detect the scent of living humans buried deep beneath collapsed concrete.", "difficulty": "easy", "order": 1}
                ],
                "exercises": [
                    {"type": "multiple_choice", "question": "In the 1988 Armenia earthquake, the severe winter temperature of _______ caused many trapped survivors to freeze to death.", "choices": ["-15 °C", "0 °C", "10 °C", "-45 °C"], "correct_answer": "-15 °C", "explanation": "The text states temperatures plunged to -15 °C during the catastrophe.", "difficulty": "easy", "order": 1}
                ],
                "rag_keywords": "Workbook 2.8, Armenia earthquake, fact file, -15 C, substandard construction, rescue dogs"
            },
            {
                "sort_order": 9,
                "title": "WB Lesson 2.9: Reader 2 practice worksheets: Shakespeare and optics (أنشطة القراءة الإثرائية: شكسبير والبصريات)",
                "objectives": "To solve Workbook tasks on Shakespearean dramatic terminology (soliloquy, scene, dialogue) and answer physics questions on light and sound.",
                "content": """# Workbook Unit 2 - Lesson 2.9: Reader 2 Practice Worksheets

## 1. Dramatic Terms Matching:
Match each theatrical term with its function:
1. **Soliloquy:** *a dramatic speech delivered by an actor alone on stage revealing their inner conscience to the audience.*
2. **Dialogue:** *a conversational exchange between two or more characters.*
3. **Stage Directions:** *instructions printed in italics indicating actor movements, gestures, and sound effects.*
4. **Playwright:** *a person who writes dramatic plays for the theatre (e.g., William Shakespeare).*

## 2. Science of Light and Sound Exercises:
- True or False Scientific Statements:
  1. *Sound travels faster than light.* $\\to$ **FALSE** (Light travels at 300,000 km/s; sound travels at only 340 m/s in air).
  2. *Sound can travel through a vacuum.* $\\to$ **FALSE** (Sound is a mechanical wave requiring a material medium).
  3. *Light bends when it passes from air into water.* $\\to$ **TRUE** (This optical bending is called **refraction**).
  4. *Sound travels faster in steel than in air.* $\\to$ **TRUE** (Sound travels ~15 times faster in solids than in gases).
  5. *An echo is produced by the reflection of sound waves.* $\\to$ **TRUE**.""",
                "sections": [
                    {"type": "literature", "title": "Theatrical Conventions Matching", "content": "Glossary drills for soliloquy, aside, dialogue, act, scene, and dramatis personae.", "order": 1},
                    {"type": "science", "title": "Optics & Wave Mechanics Validation", "content": "Verifying physical laws of light refraction, acoustic medium requirements, and echo formation.", "order": 2}
                ],
                "examples": [
                    {"title": "Explaining Refraction", "problem": "What optical term describes the bending of a light beam as it passes from air into a glass prism?", "solution": "Refraction (انكسار الضوء).", "explanation": "Refraction occurs due to changes in light speed between media of different densities.", "difficulty": "easy", "order": 1}
                ],
                "exercises": [
                    {"type": "multiple_choice", "question": "Why cannot sound waves travel through outer space (vacuum)?", "choices": [
                        "Because sound requires a material medium (solid, liquid, or gas) to vibrate",
                        "Because light is too bright",
                        "Because space is too cold",
                        "Because sound waves are too heavy"
                    ], "correct_answer": "Because sound requires a material medium (solid, liquid, or gas) to vibrate", "explanation": "Sound is a mechanical pressure wave that cannot propagate across a vacuum.", "difficulty": "easy", "order": 1}
                ],
                "rag_keywords": "Workbook Reader 2, soliloquy, Shakespeare, refraction, reflection, speed of sound, speed of light, vacuum"
            }
        ]
    },
    {
        "unit_order": 3,
        "title": "Unit 3: Workbook - Looking for a job (تمارين وأنشطة البحث عن وظيفة والمستقبل)",
        "description": "Workbook exercises for work experience and job roles; future tense contrast drills (will, going to, present continuous); career counseling worksheets; Conditionals Type 1 & 2 practice; occupational adjectives; CV and job application drafting; and formal business letter exercises.",
        "lessons": [
            {
                "sort_order": 1,
                "title": "WB Lesson 3.1: Work experience vocabulary worksheets (تمارين مفردات الخبرة المهنية)",
                "objectives": "To solve Workbook tasks on vocational training, workplace duties, employee responsibilities, and professional etiquette.",
                "content": """# Workbook Unit 3 - Lesson 3.1: Work Experience Vocabulary Worksheets

## 1. Workplace Collocations Gap-Filling:
Complete the sentences using: *punctual, experience, supervisor, shift, trainee, responsible*.
1. *A **trainee** works alongside an experienced professional to learn the practical skills of a job.*
2. *Ali had to report to his **supervisor** at the start of each working day.*
3. *She works the night **shift** at the hospital, from 10:00 PM to 6:00 AM.*
4. *It is essential to be **punctual** for your work placement; arriving late creates a terrible impression.*
5. *Doing work experience provides valuable practical **experience** to include on your CV.*
6. *The bank manager is **responsible** for the security of all financial transactions.*

## 2. Workplace Etiquette:
- How to make a positive impression during an internship:
  - Dress appropriately in professional attire.
  - Ask intelligent questions when instructions are unclear.
  - Listen attentively and take notes in a pocket notebook.""",
                "sections": [
                    {"type": "vocabulary", "title": "Vocational Lexicon Insertion", "content": "Contextual placement of trainee, supervisor, shift, punctual, and responsible.", "order": 1},
                    {"type": "reading", "title": "Internship Professional Conduct Rules", "content": "Punctuality, professional attire, communication etiquette, and task initiative.", "order": 2}
                ],
                "examples": [
                    {"title": "Defining Workplace Roles", "problem": "What is the job title of a senior person who directs and oversees your daily work tasks in a company?", "solution": "A supervisor (or manager).", "explanation": "A supervisor monitors and guides employees.", "difficulty": "easy", "order": 1}
                ],
                "exercises": [
                    {"type": "multiple_choice", "question": "A person who is newly hired to learn a skilled trade or profession on the job is termed a:", "choices": ["trainee", "referee", "client", "customer"], "correct_answer": "trainee", "explanation": "A trainee (متدرب) learns job skills practically.", "difficulty": "easy", "order": 1}
                ],
                "rag_keywords": "Workbook 3.1, work experience, trainee, supervisor, punctual, shift, workplace etiquette"
            },
            {
                "sort_order": 2,
                "title": "WB Lesson 3.2: Future forms grammar worksheets (تمارين قواعد صيغ المستقبل)",
                "objectives": "To solve Workbook sentence completion drills differentiating 'will', 'going to', and the Present Continuous for fixed arrangements.",
                "content": """# Workbook Unit 3 - Lesson 3.2: Future Forms Grammar Worksheets

## 1. Choosing the Correct Future Verb Form:
Select between *will*, *be going to*, or the *Present Continuous*:
1. *«Why are you holding that bucket of soapy water?» - «I **am going to wash** (wash) the car.»*
   - *Reason:* Premeditated prior intention.
2. *«The doorbell is ringing.» - «Don't worry, I **will answer** (answer) it.»*
   - *Reason:* Instant, spontaneous decision.
3. *I have my dentist appointment written in my diary. I **am seeing** (see) the dentist at 3:30 PM tomorrow.*
   - *Reason:* Fixed appointment with another professional.
4. *Look at that boy climbing the tall rotten branch! He **is going to fall** (fall)!*
   - *Reason:* Prediction based on immediate physical evidence.
5. *I hope our national football team **will win** (win) the Gulf Cup.*
   - *Reason:* Prediction based on personal hope/belief with *hope*.

## 2. Summary of Decision Signals:
- *diary, ticket, appointment, meeting* $\\to$ **Present Continuous**
- *already decided, plan, intention, dark clouds* $\\to$ **be going to**
- *think, hope, promise, sudden offer, phone ringing* $\\to$ **will**""",
                "sections": [
                    {"type": "grammar", "title": "Syntactic Distinctions of Future Modality", "content": "Diagnostic criteria differentiating will (unpremeditated), going to (intention/evidence), and present continuous (arrangements).", "order": 1},
                    {"type": "exercise", "title": "Communicative Sentence Completion", "content": "10 authentic diagnostic sentences with justifications.", "order": 2}
                ],
                "examples": [
                    {"title": "Choosing Future Based on Evidence", "problem": "Complete: 'Look at the car with a flat tyre wobbling down the road! It (crash)!'", "solution": "It **is going to crash**!", "explanation": "Immediate visual evidence requires 'is going to'.", "difficulty": "medium", "order": 1}
                ],
                "exercises": [
                    {"type": "multiple_choice", "question": "Huda has bought her plane ticket and packed her bags. She _______ to Cairo tomorrow afternoon.", "choices": ["is flying", "will fly", "flies", "flew"], "correct_answer": "is flying", "explanation": "A booked flight with tickets is a fixed arrangement requiring the Present Continuous 'is flying'.", "difficulty": "hard", "order": 1}
                ],
                "rag_keywords": "Workbook 3.2, future forms, will vs going to, is flying, present continuous for arrangements, predictions"
            },
            {
                "sort_order": 3,
                "title": "WB Lesson 3.3: Careers advice worksheets (تمارين أساليب تقديم النصيحة المهنية)",
                "objectives": "To practice advisory modal structures ('should', 'ought to', 'had better', 'if I were you') in solving careers counseling scenarios.",
                "content": """# Workbook Unit 3 - Lesson 3.3: Careers Advice Worksheets

## 1. Modal Expressions for Giving Advice:
Rewrite the advice using the prompt in brackets:
1. *It is a very good idea for you to study computer programming.* (should)
   - $\\to$ *You **should study** computer programming.*
2. *It is your moral duty to be honest on your CV.* (ought to)
   - $\\to$ *You **ought to be** honest on your CV.*
3. *If you don't dress smartly, they will not hire you.* (had better)
   - $\\to$ *You **had better dress** smartly for the interview.*
4. *I advise you to research the company's background before the interview.* (If I were you)
   - $\\to$ *If I were you, I **would research** the company's background before the interview.*

## 2. Note on Negative Forms:
- *You should not (shouldn't) arrive late.*
- *You ought not to arrive late.*
- *You had better not ('d better not) arrive late.* (Notice: *had better not* without 'to').""",
                "sections": [
                    {"type": "grammar", "title": "Advisory Structures Transformation", "content": "Converting declarative suggestions into should, ought to, had better, and if I were you.", "order": 1},
                    {"type": "exercise", "title": "Career Counseling Scenarios", "content": "Advising prospective applicants on interview preparation and qualification acquisition.", "order": 2}
                ],
                "examples": [
                    {"title": "Using 'had better not'", "problem": "Warn an applicant using 'had better not': 'Do not tell lies on your application form.'", "solution": "You had better not tell lies on your application form.", "explanation": "'had better not' + base verb expresses an urgent warning.", "difficulty": "medium", "order": 1}
                ],
                "exercises": [
                    {"type": "multiple_choice", "question": "You _______ better review the job specifications tonight, or you will stumble during tomorrow's interview.", "choices": ["had", "would", "should", "could"], "correct_answer": "had", "explanation": "The idiom is 'had better' (not would better or should better).", "difficulty": "easy", "order": 1}
                ],
                "rag_keywords": "Workbook 3.3, careers advice, had better, ought to, if I were you, should, advice structures"
            },
            {
                "sort_order": 4,
                "title": "WB Lesson 3.4: Conditionals Type 1 and 2 worksheets (تمارين الجمل الشرطية 1 و 2)",
                "objectives": "To solve Workbook drills completing and transforming First Conditional (probable) and Second Conditional (hypothetical) sentences.",
                "content": """# Workbook Unit 3 - Lesson 3.4: Conditionals Type 1 and 2 Worksheets

## 1. First Conditional Drills (Real Possibility):
Complete with the correct verb tenses:
1. *If he **passes** (pass) his secondary examination, he **will enroll** (enroll) in medicine.*
2. *If the company **expands** (expand) its operations, they **will hire** (hire) more trainees.*
3. *You **will not get** (not / get) the job if you **arrive** (arrive) late for the interview.*

## 2. Second Conditional Drills (Hypothetical / Unreal):
Complete with the correct verb tenses:
1. *If I **won** (win) a university scholarship, I **would study** (study) aerospace engineering.*
2. *If he **knew** (know) how to write computer code, he **could apply** (can / apply) for the IT post.*
3. *What **would you do** (you / do) if you **were** (be) the manager of this bank?*
4. *If she **had** (have) enough capital, she **would open** (open) her own pharmacy.*

## 3. Transformation Drills:
- *First Conditional:* If it rains, I will take an umbrella.
- *Second Conditional:* If it rained, I would take an umbrella.
- *Shift:* Present Simple $\\to$ Past Simple; *will* $\\to$ *would*.""",
                "sections": [
                    {"type": "grammar", "title": "Type 1 Clause Completion Exercises", "content": "Present simple in if-clause paired with will + infinitive in result clause.", "order": 1},
                    {"type": "grammar", "title": "Type 2 Counterfactual Sentence Creation", "content": "Past simple in if-clause paired with would + infinitive in result clause.", "order": 2}
                ],
                "examples": [
                    {"title": "Transforming Conditional Tense", "problem": "Convert to Type 2: 'If I have time, I will help you with your CV.'", "solution": "If I had time, I would help you with your CV.", "explanation": "Have shifts to had; will shifts to would.", "difficulty": "easy", "order": 1}
                ],
                "exercises": [
                    {"type": "multiple_choice", "question": "If I _______ you, I would take the offer without hesitation.", "choices": ["were", "was", "am", "have been"], "correct_answer": "were", "explanation": "In formal English Second Conditional advice, 'were' is standard with all subjects.", "difficulty": "easy", "order": 1}
                ],
                "rag_keywords": "Workbook Language review 5, conditionals worksheets, if I were you, will enroll, would study"
            },
            {
                "sort_order": 5,
                "title": "WB Lesson 3.5: Jobs and personal qualities worksheets (تمارين مطابقة المهن والصفات)",
                "objectives": "To solve Workbook tasks matching jobs with required character attributes, defining adjectives, and answering person specification queries.",
                "content": """# Workbook Unit 3 - Lesson 3.5: Jobs and Personal Qualities Worksheets

## 1. Matching Adjectives with Definitions:
1. **punctual:** *never arriving late; always on time.*
2. **reliable:** *trusted to do what is required dependably.*
3. **ambitious:** *having a strong desire to achieve success, power, or wealth.*
4. **decisive:** *able to make decisions quickly and with certainty.*
5. **patient:** *able to remain calm and uncomplaining when dealing with delays or difficulties.*
6. **resourceful:** *skilled at finding quick, clever ways to overcome obstacles.*

## 2. Matching Jobs with Essential Personality Traits:
- **Pilot:** *decisive, calm under pressure, physically fit, excellent vision.*
- **Surgeon:** *meticulous, steady-handed, resilient, highly educated.*
- **Teacher:** *patient, communicative, enthusiastic, inspiring.*
- **Accountant:** *accurate, honest, methodical, detail-oriented.*
- **Sales Representative:** *persuasive, outgoing, energetic, polite.*""",
                "sections": [
                    {"type": "vocabulary", "title": "Adjective Definitions Matching", "content": "Defining punctual, reliable, ambitious, decisive, patient, and resourceful.", "order": 1},
                    {"type": "exercise", "title": "Career-Attribute Association Matrix", "content": "Mapping personality profiles to demanding occupational specializations.", "order": 2}
                ],
                "examples": [
                    {"title": "Identifying Essential Trait for Surgeons", "problem": "Why is being 'decisive' critical for a trauma surgeon in an emergency room?", "solution": "Because life-or-death decisions must be made in seconds without hesitation.", "explanation": "Indecision in surgery can lead to patient fatality.", "difficulty": "easy", "order": 1}
                ],
                "exercises": [
                    {"type": "multiple_choice", "question": "An employee who is described as 'resourceful' is someone who:", "choices": [
                        "is good at finding clever solutions to difficult problems",
                        "always arrives late to meetings",
                        "never speaks to co-workers",
                        "wants to leave work early"
                    ], "correct_answer": "is good at finding clever solutions to difficult problems", "explanation": "'Resourceful' (واسع الحيلة) means skilled at finding ingenious solutions.", "difficulty": "easy", "order": 1}
                ],
                "rag_keywords": "Workbook 3.5, jobs and qualities, punctual, reliable, decisive, ambitious, resourceful"
            },
            {
                "sort_order": 6,
                "title": "WB Lesson 3.6: CV and job application worksheets (تمارين إعداد السيرة الذاتية)",
                "objectives": "To analyze authentic CV samples, identify missing components, correct formatting errors, and complete job application forms from Workbook 3.6.",
                "content": """# Workbook Unit 3 - Lesson 3.6: CV and Job Application Worksheets

## 1. Analyzing a Model Curriculum Vitae:
Review the sample CV of Tariq Al-Hamdani and identify its 7 sections:
1. **Personal Details:** Full name, address in Sana'a, mobile number, email, date of birth.
2. **Career Objective:** Seeking a position as a trainee computer network technician.
3. **Education:** Secondary School Certificate (Scientific Section, 92% average).
4. **Work Experience:** Summer internship at Al-Amal Electronics Store (customer support, repairing hardware).
5. **Skills:** Fluent in Arabic, advanced English (IELTS 6.5), proficient in Python and network configuration.
6. **Interests:** Football captain, reading scientific journals.
7. **Referees:** Mr. H. Al-Qadi (Headteacher) and Eng. K. Saleh (Supervisor at Al-Amal Electronics).

## 2. Common CV Mistakes to Avoid:
- Including spelling or grammar errors (shows carelessness).
- Using an unprofessional email address (e.g., *cool_boy99@...* instead of *first.last@...*).
- Failing to include contact numbers for referees.""",
                "sections": [
                    {"type": "reading", "title": "Model Curriculum Vitae Audit", "content": "Comprehensive line-by-line review of candidate resume formatting standards.", "order": 1},
                    {"type": "exercise", "title": "Error Correction in Application Forms", "content": "Identifying omissions, typographical flaws, and register lapses in CV drafts.", "order": 2}
                ],
                "examples": [
                    {"title": "Identifying Essential CV Section", "problem": "Why is the 'Referees' section indispensable at the conclusion of a CV?", "solution": "It allows the employer to contact credible third parties to verify your honesty, skills, and character.", "explanation": "Referees authenticate candidate credentials.", "difficulty": "easy", "order": 1}
                ],
                "exercises": [
                    {"type": "multiple_choice", "question": "Which of the following email addresses is appropriate to write on a professional Curriculum Vitae?", "choices": [
                        "ahmed.alhamadi@email.com",
                        "superhero_fast2026@email.com",
                        "crazy_gamer_yemen@email.com",
                        "anonymous_star@email.com"
                    ], "correct_answer": "ahmed.alhamadi@email.com", "explanation": "Professional CVs require formal names in email addresses.", "difficulty": "easy", "order": 1}
                ],
                "rag_keywords": "Workbook 3.6, CV exercises, curriculum vitae, personal details, referees, professional email"
            },
            {
                "sort_order": 7,
                "title": "WB Lesson 3.7: Modals of obligation worksheets (تمارين أفعال الإلزام والتحريم)",
                "objectives": "To solve Workbook exercises differentiating 'must' (obligation), 'must not' (prohibition), and 'don't have to' (absence of obligation).",
                "content": """# Workbook Unit 3 - Lesson 3.7: Modals of Obligation Worksheets

## 1. Choosing Between 'must', 'mustn't', and 'don't have to':
Complete the sentences with *must*, *mustn't*, or *don't have to*:
1. *You **must** stop your car when the traffic light is red.* (Legal obligation).
2. *You **mustn't** use your mobile phone while driving.* (Strict prohibition / illegal).
3. *Tomorrow is a national public holiday, so we **don't have to** go to school.* (No obligation).
4. *Laboratory workers **must** wear safety goggles when handling hydrochloric acid.* (Safety requirement).
5. *You **mustn't** enter the operating theatre without sterile surgical gowns.* (Prohibition).
6. *You **don't have to** wash the dishes; I have already cleaned them.* (Absence of need).

## 2. Past Obligation with 'had to':
- *Yesterday, our flight was delayed, so we **had to wait** at the airport for four hours.*
- *Rule:* The past tense of both *must* and *have to* is **had to**.""",
                "sections": [
                    {"type": "grammar", "title": "Tripartite Modal Contrast Matrix", "content": "must (obligation), mustn't (prohibition), don't have to (absence of obligation).", "order": 1},
                    {"type": "exercise", "title": "Contextual Fill-in-the-Blank Tasks", "content": "10 practical real-world workplace scenarios testing modal comprehension.", "order": 2}
                ],
                "examples": [
                    {"title": "Choosing Between 'mustn't' and 'don't have to'", "problem": "Fill in: 'You _______ tell anyone this secret password; it is confidential.'", "solution": "mustn't (must not)", "explanation": "Telling the password is strictly forbidden.", "difficulty": "medium", "order": 1}
                ],
                "exercises": [
                    {"type": "multiple_choice", "question": "Museum admission is completely free for students. You _______ buy a ticket.", "choices": ["don't have to", "mustn't", "must", "should"], "correct_answer": "don't have to", "explanation": "'Don't have to' expresses that there is no obligation to pay because admission is free.", "difficulty": "medium", "order": 1}
                ],
                "rag_keywords": "Workbook Language review 6, must, mustn't, don't have to, had to, prohibition, obligation"
            },
            {
                "sort_order": 8,
                "title": "WB Lesson 3.8: Business letter writing workshop (ورشة صياغة الرسائل الرسمية والتجارية)",
                "objectives": "To draft a complete formal business letter with accurate layout, inside address, date formatting, salutation, body paragraphs, and sign-off from Workbook 3.8.",
                "content": """# Workbook Unit 3 - Lesson 3.8: Business Letter Writing Workshop

## 1. Full-Block Layout Practice:
Draft a letter inquiring about an advertised engineering trainee position:
- **Sender Address (Top Right / Left):**
  *P.O. Box 4521, Sana'a, Republic of Yemen.*
- **Date:**
  *12th November 2026*
- **Inside Address (Left Margin):**
  *The Personnel Manager, National Petroleum Company, P.O. Box 1102, Aden.*
- **Salutation:**
  *Dear Sir or Madam,*
- **Subject Heading:**
  *Re: Application for Trainee Field Engineer Position*
- **Opening:**
  *«I am writing in response to your advertisement in the Yemen Times of 5th November...»*
- **Body:**
  *«I have recently graduated with high honors in secondary school mathematics and physics...»*
- **Complimentary Close:**
  *Yours faithfully,*
- **Signature & Name:**
  *Ali Salem Al-Kahlani*

## 2. Punctuation Checklist:
- Capitalize job titles (*Personnel Manager*).
- Put a comma after salutation (*Dear Sir or Madam,*) and close (*Yours faithfully,*).""",
                "sections": [
                    {"type": "writing", "title": "Complete Full-Block Business Letter Template", "content": "Authentic template with addresses, dates, subject lines, formal register, and sign-offs.", "order": 1},
                    {"type": "exercise", "title": "Epistolary Salutation Matching", "content": "Pairing Dear Sir/Madam with Yours faithfully, and Dear Mr... with Yours sincerely.", "order": 2}
                ],
                "examples": [
                    {"title": "Pairing Salutation with Sign-off", "problem": "If a letter starts with 'Dear Mr. Al-Sayed,', what is the mandatory complimentary close?", "solution": "Yours sincerely,", "explanation": "When the recipient is named, use 'Yours sincerely'.", "difficulty": "easy", "order": 1}
                ],
                "exercises": [
                    {"type": "multiple_choice", "question": "In formal business correspondence, which complimentary close MUST follow 'Dear Sir or Madam'?", "choices": ["Yours faithfully,", "Yours sincerely,", "Best regards,", "Warmly,"], "correct_answer": "Yours faithfully,", "explanation": "'Dear Sir or Madam' strictly pairs with 'Yours faithfully,'.", "difficulty": "easy", "order": 1}
                ],
                "rag_keywords": "Workbook 3.8, business letter workshop, full block, Yours faithfully, Dear Sir or Madam, layout"
            },
            {
                "sort_order": 9,
                "title": "WB Lesson 3.9: Reader 3 practice worksheets: Arab scientists and vaccines (أنشطة القراءة الإثرائية: علماء العرب والتطعيم)",
                "objectives": "To solve Workbook tasks matching discoveries of Ibn al-Haytham, Al-Razi, and Ibn Sina, and answer scientific questions on immunization.",
                "content": """# Workbook Unit 3 - Lesson 3.9: Reader 3 Practice Worksheets

## 1. Arab Scientists Discovery Matching:
Match each historical scholar with their breakthrough achievement:
1. **Ibn al-Haytham:** *proved that light rays enter the eye from external objects, revolutionizing the science of optics.*
2. **Al-Razi:** *first clinical physician to clearly distinguish between smallpox and measles; pioneer of surgical sutures.*
3. **Ibn Sina:** *authored 'The Canon of Medicine', standardizing medical diagnosis and pharmacology for six centuries.*

## 2. History of Vaccinations Science Drills:
- Answer the scientific questions:
  1. *Who developed the first smallpox vaccine in 1796?* $\\to$ **Edward Jenner**.
  2. *What milder disease did Jenner use to protect against smallpox?* $\\to$ **Cowpox**.
  3. *What Latin word does 'vaccine' come from?* $\\to$ *Vacca*, meaning cow.
  4. *What proteins does the immune system produce in response to a vaccine?* $\\to$ **Antibodies** (الأجسام المضادة).
  5. *What deadly infectious disease was completely eradicated globally by 1980?* $\\to$ **Smallpox** (الجدري).""",
                "sections": [
                    {"type": "history", "title": "Islamic Scientific Discoveries Matching", "content": "Fact-matching drills for Ibn al-Haytham, Al-Razi, and Ibn Sina.", "order": 1},
                    {"type": "science", "title": "Immunology & Vaccine Mechanisms", "content": "How vaccines stimulate antibody production to eradicate viral epidemics.", "order": 2}
                ],
                "examples": [
                    {"title": "Explaining the Source of 'Vaccine'", "problem": "What is the linguistic origin of the medical word 'vaccine'?", "solution": "It comes from the Latin word 'vacca' meaning cow, because Jenner used cowpox.", "explanation": "Cowpox (جدري البقر) was the original inoculant.", "difficulty": "easy", "order": 1}
                ],
                "exercises": [
                    {"type": "multiple_choice", "question": "Which historic disease was declared officially eradicated from the world in 1980 thanks to global vaccination?", "choices": ["Smallpox", "Cholera", "Influenza", "Diabetes"], "correct_answer": "Smallpox", "explanation": "Smallpox (مرض الجدري) was completely eradicated through vaccination.", "difficulty": "easy", "order": 1}
                ],
                "rag_keywords": "Workbook Reader 3, Ibn al-Haytham, Al-Razi, Ibn Sina, Edward Jenner, smallpox, cowpox, antibodies"
            }
        ]
    }
]
'''
    with open("scripts/grade12_english_wb_part1_data.py", "w", encoding="utf-8") as f:
        f.write(content)
    print("Created scripts/grade12_english_wb_part1_data.py successfully.")

if __name__ == "__main__":
    generate()
