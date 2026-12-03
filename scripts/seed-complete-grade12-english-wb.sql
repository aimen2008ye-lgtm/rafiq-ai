-- ============================================================================
-- COMPLETE GRADE 12 ENGLISH WORKBOOK SEED (54 Lessons across 6 Units)
-- Extracted directly from official textbook 'work_book_12.pdf'
-- ============================================================================

DO $ENG12_WB_SEED$
DECLARE
    v_grade_id integer;
    v_subj_id integer;
    v_gs_id integer;
    v_part2_id integer;
    v_unit_id integer;
    v_lesson_id integer;
    v_doc2_id integer;
BEGIN
    -- 1. Identify Grade 12 and Subject english
    SELECT id INTO v_grade_id FROM grades WHERE sort_order = 12;
    IF v_grade_id IS NULL THEN
        RAISE EXCEPTION 'Grade 12 not found in grades table.';
    END IF;
    SELECT id INTO v_subj_id FROM subjects WHERE code = 'english';
    IF v_subj_id IS NULL THEN
        RAISE EXCEPTION 'Subject english not found in subjects table.';
    END IF;

    -- 2. Upsert grade_subjects
    INSERT INTO grade_subjects (grade_id, subject_id)
    VALUES (v_grade_id, v_subj_id)
    ON CONFLICT (grade_id, subject_id) DO UPDATE SET grade_id = EXCLUDED.grade_id
    RETURNING id INTO v_gs_id;

    -- 3. Upsert Part 2 (Workbook / كتاب الأنشطة والتمارين)
    SELECT id INTO v_part2_id FROM parts WHERE grade_subject_id = v_gs_id AND part_number = 2;
    IF v_part2_id IS NULL THEN
        INSERT INTO parts (grade_subject_id, part_number, title)
        VALUES (v_gs_id, 2, 'كتاب الأنشطة والتمارين (Workbook 12 - Crescent 6)')
        RETURNING id INTO v_part2_id;
    ELSE
        UPDATE parts SET title = 'كتاب الأنشطة والتمارين (Workbook 12 - Crescent 6)' WHERE id = v_part2_id;
    END IF;

    -- Clean previous units under Part 2 for clean synchronization
    DELETE FROM units WHERE part_id = v_part2_id;

    -- 4. Register curriculum document for Part 2
    SELECT id INTO v_doc2_id FROM curriculum_documents WHERE file_url = 'كتب_الصف_الثالث_الثانوي/work_book_12.pdf' AND part_id = v_part2_id;
    IF v_doc2_id IS NULL THEN
        INSERT INTO curriculum_documents (grade_id, subject_id, part_id, title, file_url, processed)
        VALUES (v_grade_id, v_subj_id, v_part2_id, 'كتاب تمارين إنجليزي - Crescent 6 Workbook', 'كتب_الصف_الثالث_الثانوي/work_book_12.pdf', true)
        RETURNING id INTO v_doc2_id;
    END IF;

    -- Unit 1: Unit 1: Workbook - Describing things (تمارين وأنشطة وصف الأشياء والمواد)
    INSERT INTO units (part_id, title, description, sort_order, is_published)
    VALUES (v_part2_id, 'Unit 1: Workbook - Describing things (تمارين وأنشطة وصف الأشياء والمواد)', 'Workbook activities for shapes, coverings and materials; describing people and lost items; vocabulary drills on Rama the cama; comparison and contrast worksheets (as...as, the same as, however, whereas); adjective ordering drills; and spatial writing exercises.', 1, true)
    RETURNING id INTO v_unit_id;

    -- Lesson 1: WB Lesson 1.1: Shapes, coverings and materials exercises (تمارين مطابقة الأشكال والمواد)
    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'WB Lesson 1.1: Shapes, coverings and materials exercises (تمارين مطابقة الأشكال والمواد)', 'To solve Workbook activity 1.1 A & B: matching vocabulary to pictures, completing contextual sentences with shape and material words, and distinguishing physical properties.', '# Workbook Unit 1 - Lesson 1.1: Shapes, Coverings and Materials Exercises

## 1. Workbook Activity A: Picture Matching (PB page 1):
Match the letters to the correct descriptive terms:
- **Shapes:** A (rectangular), B (round), C (curved), D (square), E (triangular), F (straight).
- **Animal Coverings:** G (hair), H (feathers), I (skin), J (fur), K (scales), L (wool).
- **Materials:** M (wood), N (glass), O (paper), P (plastic), Q (metal), R (cloth).

## 2. Workbook Activity B: Sentence Completion with Key Words:
Complete the sentences using: *rectangular, scales, straight, plastic, fur, round, paper, curved, metal, feathers, hair, glass*.

### A. Shapes:
1. *Aisha''s hair is long, **straight** and black.*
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
- Pay attention to collocations: *curved blade* (نصل منحنٍ), *round ball* (كرة مستديرة), *remove the scales* (إزالة القشور).', 1, true)
    RETURNING id INTO v_lesson_id;

    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'exercise', 'Workbook 1.1 B Sentences & Solutions', 'Complete solutions with grammatical and contextual explanations for all 10 textbook sentences.', 1, true);
    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'vocabulary', 'Material and Shape Collocations', 'djambia with curved blade, straight hair, plastic cassettes, rectangular shelves.', 2, true);
    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'Workbook Sentence Completion', 'Fill in the blank: ''A traditional Yemeni djambia has a _______ blade.''', 'curved', 'The blade of a djambia curves distinctly upwards.', 'easy', 1, true);
    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'Complete the sentence from Workbook 1.1: ''You have to remove the _______ of a fish before you cook it.''', '["scales", "feathers", "wool", "skin"]'::jsonb, '"scales"'::jsonb, 'Fish have scales (قشور) which must be descaled before cooking.', 'easy', 1, true);
    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc2_id, v_lesson_id, 1, '# Workbook Unit 1 - Lesson 1.1: Shapes, Coverings and Materials Exercises

## 1. Workbook Activity A: Picture Matching (PB page 1):
Match the letters to the correct descriptive terms:
- **Shapes:** A (rectangular), B (round), C (curved), D (square), E (triangular), F (straight).
- **Animal Coverings:** G (hair), H (feathers), I (skin), J (fur), K (scales), L (wool).
- **Materials:** M (wood), N (glass), O (paper), P (plastic), Q (metal), R (cloth).

## 2. Workbook Activity B: Sentence Completion with Key Words:
Complete the sentences using: *rectangular, scales, straight, plastic, fur, round, paper, curved, metal, feathers, hair, glass*.

### A. Shapes:
1. *Aisha''s hair is long, **straight** and black.*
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
10. *You should be caref', 'Workbook 1.1, djambia curved blade, scales of a fish, rectangular objects, made of plastic', 1);

    -- Lesson 2: WB Lesson 1.2: Lost & Describing people exercises (تمارين وصف المفقودات والأشخاص)
    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'WB Lesson 1.2: Lost & Describing people exercises (تمارين وصف المفقودات والأشخاص)', 'To solve listening and written descriptive exercises from Workbook 1.2 & 1.3, contrasting heights, builds, clothing, and facial features.', '# Workbook Unit 1 - Lesson 1.2: Lost - Describing People Exercises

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
  - *tall $
e$ short*
  - *thin / slim $
e$ fat / plump*
  - *long hair $
e$ short hair*
  - *curly hair $
e$ straight hair / wavy hair*

## 3. Practice Drill:
- Using compound adjectives for hair and clothing: *dark-haired*, *blue-eyed*, *short-sleeved*.', 2, true)
    RETURNING id INTO v_lesson_id;

    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'exercise', 'Physical Appearance Descriptions', 'Systematic breakdown of height, build, age, hair type, and clothing items.', 1, true);
    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'vocabulary', 'Compound Descriptive Adjectives', 'dark-haired, blue-eyed, long-sleeved, square-faced.', 2, true);
    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'Describing Hairstyle and Colour', 'Write a sentence describing someone who has curly hair that is black and short.', 'He has short, curly black hair.', 'Adjective order: Length (short) -> Shape/Style (curly) -> Colour (black).', 'medium', 1, true);
    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'In descriptive writing, the opposite of ''curly hair'' is:', '["straight hair", "wavy hair", "short hair", "thick hair"]'::jsonb, '"straight hair"'::jsonb, '''Straight hair'' (شعر مسترسل/ناعم) is the antonym of ''curly hair'' (شعر مجعد).', 'easy', 1, true);
    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc2_id, v_lesson_id, 1, '# Workbook Unit 1 - Lesson 1.2: Lost - Describing People Exercises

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
  - *tall $
e$ short*
  - *thin / slim $
e$ fat / plump*
  - *long hair $
e$ short hair*
  - *curly hair $
e$ straight hair / wavy hair*

## 3. Practice Drill:
- Using compound adjectives for hair and clothing: *dark-haired*, *blue-eyed*, *short-sleeved*.', 'Workbook 1.2, describing people, curly hair, straight hair, lost sister, physical appearance', 1);

    -- Lesson 3: WB Lesson 1.3: Rama the cama reading activities (تمارين استيعاب قراءة الكاما)
    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'WB Lesson 1.3: Rama the cama reading activities (تمارين استيعاب قراءة الكاما)', 'To complete comprehension, true/false, and vocabulary worksheets on the breeding and biology of Rama the cama from Workbook 1.4.', '# Workbook Unit 1 - Lesson 1.3: Rama the Cama Reading Activities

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
1. *A lion and a tiger belong to different animal families.* $	o$ **FALSE** (Both belong to the cat family).
2. *Llamas live in hot desert plains.* $	o$ **FALSE** (Llamas live in cold South American mountains).
3. *Rama is bigger than a camel.* $	o$ **FALSE** (Rama is bigger than a llama, but not as big as a camel).
4. *The wool of a llama is more valuable than camel hair.* $	o$ **TRUE**.

## 3. Vocabulary Practice:
- *crossbreed* (تهجين بين سلالتين)
- *valuable* (ثمين وذو قيمة عالية)
- *hump* (سنام الجمل)', 3, true)
    RETURNING id INTO v_lesson_id;

    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'exercise', 'Comprehension Question Solutions', 'Detailed, verified answers to Workbook 1.4 questions with textual justifications.', 1, true);
    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'vocabulary', 'Biological Vocabulary Drills', 'crossbreed, Camelidae, fleece, habitat adaptation, hybrid.', 2, true);
    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'True/False Textual Justification', 'Is the statement true or false: ''Rama has a single hump on his back''? Justify from text.', 'False. The text explicitly states: ''Unlike its father, it has no hump on its back.''', 'Rama inherited the flat back of his mother the llama.', 'easy', 1, true);
    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'Rama the cama is described as being: ''Bigger than a llama, but _______ as a camel.''', '["not as big", "bigger than", "the biggest", "same size"]'::jsonb, '"not as big"'::jsonb, 'Textual match: Rama is ''bigger than a llama, but not as big as a camel.''', 'easy', 1, true);
    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc2_id, v_lesson_id, 1, '# Workbook Unit 1 - Lesson 1.3: Rama the Cama Reading Activities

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
1. *A lion and a tiger belong to different animal families.* $	o$ **FALSE** (Both belong to the cat family).
2. *Llamas live in hot desert plains.* $	o$ **FALSE** (Llamas live in cold South American mountains).
3. *Rama is bigger than a camel.* $	o$ **FALSE** (Rama is bigger than a llama, but not as big as a camel).
4. *The wool of a llama is more valuable than camel hair.* $	o$ **TRUE**.

## 3. Vocabulary Practice:
- *crossbreed* (تهجين بين سلالتين)
- *valuable* (ثمين وذو قيمة عالية)
- *hump* (سنام الجمل)', 'Workbook 1.4, Rama the cama exercises, comprehension, true false, Dubai 1998, no hump', 1);

    -- Lesson 4: WB Lesson 1.4: Language review 1 grammar drills (تمارين قواعد المقارنة والتناقض)
    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'WB Lesson 1.4: Language review 1 grammar drills (تمارين قواعد المقارنة والتناقض)', 'To solve Workbook exercises on comparison (as...as, the same + noun as, like/unlike) and contrast connectors (however, although, whereas).', '# Workbook Unit 1 - Lesson 1.4: Language Review 1 Grammar Drills

## 1. Sentence Transformation with ''the same (+ noun) as'':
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
| Adjective | Noun after ''the same'' |
| :--- | :--- |
| tall / high | **height** |
| old / young | **age** |
| heavy / light | **weight** |
| long / short | **length** |
| wide / broad | **width** |
| deep / shallow | **depth** |
| big / small | **size** |

## 3. Contrast Drills with ''although'', ''however'', and ''whereas'':
- *Although it rained heavily, we enjoyed the school trip.*
- *It rained heavily. However, we enjoyed the school trip.*
- *Lions eat meat, whereas camels eat grass.* (direct factual opposition).', 4, true)
    RETURNING id INTO v_lesson_id;

    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'grammar', 'Nominal Transformation Drills', 'Systematic transformation of base adjectives into their corresponding nominal forms with ''the same''.', 1, true);
    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'exercise', 'Conjunction Choice Matrix', 'Practice distinguishing between unexpected contrast (although/however) and factual polarity (whereas).', 2, true);
    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'Transforming Adjective to Noun', 'Combine using ''the same'': ''The Red Sea is 2,000 meters deep. The Arabian Sea is also 2,000 meters deep here.''', 'The Red Sea has the same depth as the Arabian Sea.', '''deep'' is an adjective, its noun form is ''depth''.', 'medium', 1, true);
    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'This suitcase is 20 kg and that suitcase is 20 kg. This suitcase is the same _______ as that one.', '["weight", "heavy", "heavier", "heaviness"]'::jsonb, '"weight"'::jsonb, '''The same'' must take the noun ''weight'' (not the adjective ''heavy'').', 'medium', 1, true);
    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc2_id, v_lesson_id, 1, '# Workbook Unit 1 - Lesson 1.4: Language Review 1 Grammar Drills

## 1. Sentence Transformation with ''the same (+ noun) as'':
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
| Adjective | Noun after ''the same'' |
| :--- | :--- |
| tall / high | **height** |
| old / young | **age** |
| heavy / light | **weight** |
| long / short | **length** |
| wide / broad | **width** |
| deep / shallow | **depth** |
| big / small | **size** |

## 3. Contrast Drills with ''although'', ''however'', and ''whereas'':
- *Although it rained heavily, we enjoyed the school trip.*
- *It rained heavily. However, we enjoyed the school trip.*
- *Lions eat meat, whereas camels eat grass.* (direct factual opposition).', 'Workbook Language review 1, the same height, the same age, the same weight, although, however, whereas', 1);

    -- Lesson 5: WB Lesson 1.5: The countryside vocabulary worksheet (ورقة عمل مفردات الريف والطقس)
    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'WB Lesson 1.5: The countryside vocabulary worksheet (ورقة عمل مفردات الريف والطقس)', 'To solve Workbook matching and gap-filling tasks for natural geography, landscape types, and weather conditions.', '# Workbook Unit 1 - Lesson 1.5: The Countryside Vocabulary Worksheet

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
- *on top of the hill* (فوق قمة التل)', 5, true)
    RETURNING id INTO v_lesson_id;

    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'exercise', 'Definitions & Glossary Matching', 'Matching exercises pairing geographical vocabulary with morphological definitions.', 1, true);
    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'vocabulary', 'Weather Adjectives Collocations', 'misty morning, rainy day, sunny afternoon, windy evening.', 2, true);
    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'Contextual Vocabulary Completion', 'Complete: ''A thick _______ morning made it impossible to see the mountain peaks.''', 'misty', '''misty'' describes atmospheric condensation reducing visibility.', 'easy', 1, true);
    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'The low geographic land situated between two mountain ranges where a stream usually flows is a:', '["valley", "coastline", "hill", "desert"]'::jsonb, '"valley"'::jsonb, 'A valley (وادٍ) is the low land between mountains.', 'easy', 1, true);
    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc2_id, v_lesson_id, 1, '# Workbook Unit 1 - Lesson 1.5: The Countryside Vocabulary Worksheet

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
- *on top of the hill* (فوق قمة التل)', 'Workbook 1.5, countryside vocabulary, valley, stream, misty morning, windy, farmland', 1);

    -- Lesson 6: WB Lesson 1.6: A drive in the countryside writing tasks (أنشطة كتابة وتحليل رحلة في الريف)
    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'WB Lesson 1.6: A drive in the countryside writing tasks (أنشطة كتابة وتحليل رحلة في الريف)', 'To analyze paragraph transitions, spatial movement, and descriptive vocabulary from Workbook activity 1.8 & 1.9.', '# Workbook Unit 1 - Lesson 1.6: A Drive in the Countryside Writing Tasks

## 1. Analyzing Paragraph Organization:
Workbook activities analyzing the reading text ''A drive in the countryside'':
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
- Drafting a 100-word paragraph describing a trip through the mountains of Yemen (e.g., Sana''a to Manakhah or Ibb) using spatial order:
  - Mention what is on your right, on your left, in the foreground, and on the distant horizon.', 6, true)
    RETURNING id INTO v_lesson_id;

    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'reading', 'Structural Text Mapping', 'Mapping the driver''s geographical route and identifying paragraph boundaries.', 1, true);
    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'writing', 'Descriptive Spatial Drafting', 'Guided writing task utilizing spatial markers: to the right, to the left, further up.', 2, true);
    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'Identifying Transitional Progression', 'In ''A drive in the countryside'', what words show that the road was becoming more difficult to drive on?', '''steeper and steeper''', 'The repetition of comparative ''steeper and steeper'' indicates an escalating mountain gradient.', 'easy', 1, true);
    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'In the countryside text, what were the flock of birds doing behind the farmer''s tractor?', '["looking for food in the newly turned-over soil", "sleeping in the trees", "flying over the sea", "attacking the cows"]'::jsonb, '"looking for food in the newly turned-over soil"'::jsonb, 'The text states birds were looking for worms and food in the freshly ploughed soil.', 'easy', 1, true);
    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc2_id, v_lesson_id, 1, '# Workbook Unit 1 - Lesson 1.6: A Drive in the Countryside Writing Tasks

## 1. Analyzing Paragraph Organization:
Workbook activities analyzing the reading text ''A drive in the countryside'':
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
- Drafting a 100-word paragraph describing a trip through the mountains of Yemen (e.g., Sana''a to Manakhah or Ibb) using spatial order:
  - Mention what is on your right, on your left, in the foreground, and on the distant horizon.', 'Workbook 1.6, a drive in the countryside, ploughing, steeper and steeper, spatial paragraph writing', 1);

    -- Lesson 7: WB Lesson 1.7: Language review 2 adjective order drills (تمارين ترتيب الصفات والتقديم)
    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'WB Lesson 1.7: Language review 2 adjective order drills (تمارين ترتيب الصفات والتقديم)', 'To solve Workbook exercises on cumulative adjective order, emphatic repetition, syntactic inversion, and participle clauses.', '# Workbook Unit 1 - Lesson 1.7: Language Review 2 Adjective Order Drills

## 1. Workbook Adjective Order Exercises:
Put the adjectives in brackets into the correct order:
1. *He lives in a (old / stone / beautiful) house.*
   - **Answer:** a **beautiful old stone** house.
   - *Reason:* Opinion (beautiful) $	o$ Age (old) $	o$ Material (stone).
2. *She bought a (silk / green / lovely) dress.*
   - **Answer:** a **lovely green silk** dress.
   - *Reason:* Opinion (lovely) $	o$ Colour (green) $	o$ Material (silk).
3. *They found a (round / heavy / black) metal box.*
   - **Answer:** a **heavy round black** metal box.
   - *Reason:* Size/Weight (heavy) $	o$ Shape (round) $	o$ Colour (black) $	o$ Material (metal).
4. *Look at that (Yemeni / tall / young) engineer.*
   - **Answer:** that **tall young Yemeni** engineer.
   - *Reason:* Size (tall) $	o$ Age (young) $	o$ Nationality (Yemeni).

## 2. Emphatic Repetition Drills:
- *The days are getting (short) $	o$ **shorter and shorter**.*
- *The airplane flew (high) $	o$ **higher and higher**.*
- *I became (worried) $	o$ **more and more worried**.*

## 3. Inversion Drills:
Rewrite by putting the underlined phrase at the beginning:
- *A magnificent mosque stood in the center of the town.*
  - $	o$ *In the center of the town **stood a magnificent mosque**.*
- *A wild deer ran across the road.*
  - $	o$ *Across the road **ran a wild deer**.*', 7, true)
    RETURNING id INTO v_lesson_id;

    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'grammar', 'Adjective Sequence Exercises', 'Practical drills ordering opinion, size, age, shape, colour, origin, and material.', 1, true);
    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'exercise', 'Inversion and Participle Drills', 'Practice with locative phrase fronting and joining sentences with -ing.', 2, true);
    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'Ordering Three Adjectives', 'Arrange: ''an (antique / Italian / expensive) watch.''', 'an expensive antique Italian watch.', 'Opinion (expensive) -> Age (antique) -> Nationality (Italian).', 'medium', 1, true);
    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'Which sentence demonstrates the correct grammatical order of adjectives?', '["He bought an expensive ancient Yemeni coin.", "He bought a Yemeni ancient expensive coin.", "He bought an ancient expensive Yemeni coin.", "He bought an expensive Yemeni ancient coin."]'::jsonb, '"He bought an expensive ancient Yemeni coin."'::jsonb, 'Order: Opinion (expensive) -> Age (ancient) -> Origin (Yemeni) + Noun (coin).', 'hard', 1, true);
    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc2_id, v_lesson_id, 1, '# Workbook Unit 1 - Lesson 1.7: Language Review 2 Adjective Order Drills

## 1. Workbook Adjective Order Exercises:
Put the adjectives in brackets into the correct order:
1. *He lives in a (old / stone / beautiful) house.*
   - **Answer:** a **beautiful old stone** house.
   - *Reason:* Opinion (beautiful) $	o$ Age (old) $	o$ Material (stone).
2. *She bought a (silk / green / lovely) dress.*
   - **Answer:** a **lovely green silk** dress.
   - *Reason:* Opinion (lovely) $	o$ Colour (green) $	o$ Material (silk).
3. *They found a (round / heavy / black) metal box.*
   - **Answer:** a **heavy round black** metal box.
   - *Reason:* Size/Weight (heavy) $	o$ Shape (round) $	o$ Colour (black) $	o$ Material (metal).
4. *Look at that (Yemeni / tall / young) engineer.*
   - **Answer:** that **tall young Yemeni** engineer.
   - *Reason:* Size (tall) $	o$ Age (young) $	o$ Nationality (Yemeni).

## 2. Emphatic Repetition Drills:
- *The days are getting (short) $	o$ **shorter and shorter**.*
- *The airplane flew (high) $	o$ **higher and higher**.*
- *I became (worried) $	o$ **more and more worried**.*

## 3. Inversion Drills:
Rewrite by putting the underlined phrase at the beginning:
- *A magnificent mosque stood in the center of the town.*
  - $	o$ *In the center of the town **stood a magnificent mosque**.*
- *A wild deer ran across the road.*
  - $	o$ *Across the road **ran a wild deer**.*', 'Workbook Language review 2, adjective order, inversion, shorter and shorter, participle clauses', 1);

    -- Lesson 8: WB Lesson 1.8: A view from a window writing workshop (ورشة التعبير الإنشائي: مشهد من نافذة)
    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'WB Lesson 1.8: A view from a window writing workshop (ورشة التعبير الإنشائي: مشهد من نافذة)', 'To complete descriptive writing workshops, analyze spatial perspective transitions, and use sensory vocabulary in essay composition.', '# Workbook Unit 1 - Lesson 1.8: A View from a Window Writing Workshop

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
- Check that verb tenses remain consistent throughout the description.', 8, true)
    RETURNING id INTO v_lesson_id;

    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'writing', 'Spatial Perspective Framework', 'Three-plane compositional structure: Background -> Middle ground -> Foreground.', 1, true);
    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'writing', 'Sensory Lexicon Palette', 'Visual, auditory, and thermal descriptive vocabulary bank.', 2, true);
    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'Drafting Foreground Transition', 'Write a sentence transitioning from the distant horizon to the area directly below a window.', 'Looking down from the distant mountains to the yard directly below, I saw children playing with a ball.', 'Creates a natural, cinematic shift in reader focus.', 'medium', 1, true);
    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'In descriptive writing, which phrase establishes an observation in the furthest visible background?', '["Far away on the horizon", "Just below the windowsill", "In the near foreground", "Directly beside me"]'::jsonb, '"Far away on the horizon"'::jsonb, '''Far away on the horizon'' refers to the most distant spatial plane.', 'easy', 1, true);
    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc2_id, v_lesson_id, 1, '# Workbook Unit 1 - Lesson 1.8: A View from a Window Writing Workshop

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
- Check that verb tenses remain consistent throughout the description.', 'Workbook 1.8, descriptive writing workshop, spatial perspective, sensory language, horizon, foreground', 1);

    -- Lesson 9: WB Lesson 1.9: Reader 1 practice worksheets (أنشطة القراءة الإثرائية: الأمثال وحالات المادة)
    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'WB Lesson 1.9: Reader 1 practice worksheets (أنشطة القراءة الإثرائية: الأمثال وحالات المادة)', 'To solve Workbook tasks matching traditional English proverbs with contextual situations, and answering scientific comprehension questions on states of matter.', '# Workbook Unit 1 - Lesson 1.9: Reader 1 Practice Worksheets

## 1. Proverb Context Matching Exercises:
Match the proverb with its real-life application:
1. *«A bird in the hand is worth two in the bush.»*
   - Situation: Salem was offered a guaranteed job paying $500, but wanted to decline in the hope of finding a $1,000 job that might not exist. His father gave him this advice.
2. *«Don''t judge a book by its cover.»*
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
- Alkali turns red litmus **blue**.', 9, true)
    RETURNING id INTO v_lesson_id;

    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'exercise', 'Proverb Contextual Applications', 'Scenarios illustrating proverb usage in modern communicative situations.', 1, true);
    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'science', 'States of Matter Properties Table', 'Comparative matrix of solids, liquids, and gases regarding shape, volume, and compressibility.', 2, true);
    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'Applying a Proverb to a Context', 'Which English proverb advises someone not to form an opinion based purely on external appearance?', '«Don''t judge a book by its cover.»', 'Means external appearances can be deceiving.', 'easy', 1, true);
    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'In chemistry, which substance turns red litmus paper into a blue colour?', '["An alkali (base)", "An acid", "Pure distilled water", "Lemon juice"]'::jsonb, '"An alkali (base)"'::jsonb, 'Alkalis (bases) turn red litmus paper blue.', 'easy', 1, true);
    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc2_id, v_lesson_id, 1, '# Workbook Unit 1 - Lesson 1.9: Reader 1 Practice Worksheets

## 1. Proverb Context Matching Exercises:
Match the proverb with its real-life application:
1. *«A bird in the hand is worth two in the bush.»*
   - Situation: Salem was offered a guaranteed job paying $500, but wanted to decline in the hope of finding a $1,000 job that might not exist. His father gave him this advice.
2. *«Don''t judge a book by its cover.»*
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
- Alkali turns red litmus **blue**.', 'Workbook Reader 1, proverbs matching, states of matter, litmus test, acid turns red, alkali turns blue', 1);

    -- Unit 2: Unit 2: Workbook - Reporting events (تمارين وأنشطة نقل الأحداث والأخبار)
    INSERT INTO units (part_id, title, description, sort_order, is_published)
    VALUES (v_part2_id, 'Unit 2: Workbook - Reporting events (تمارين وأنشطة نقل الأحداث والأخبار)', 'Workbook exercises for headline grammar; listening and reporting broadcasts; Don and Debbie character worksheets; past perfect sequencing drills; natural disasters terminology tasks; newspaper lead paragraph writing; reported speech transformation drills; and earthquake case studies.', 2, true)
    RETURNING id INTO v_unit_id;

    -- Lesson 1: WB Lesson 2.1: Headline grammar exercises (تمارين صياغة عناوين الأخبار)
    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'WB Lesson 2.1: Headline grammar exercises (تمارين صياغة عناوين الأخبار)', 'To convert full sentences into compressed newspaper headlines by omitting grammatical function words and using journalistic verb tenses.', '# Workbook Unit 2 - Lesson 2.1: Headline Grammar Exercises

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
   - $	o$ *A new hospital was opened by the president yesterday.*
2. *STORM KILLS FOUR IN ADEN*
   - $	o$ *A violent storm has killed four people in the coastal city of Aden.*
3. *MINISTER TO RESIGN*
   - $	o$ *The minister is going to resign from his position.*

## 3. Key Grammar Rules for Headlines:
- Delete: *a, an, the, is, are, was, were, has, have*.
- Use Present Simple for past events.
- Use *to + Infinitive* for future events.', 1, true)
    RETURNING id INTO v_lesson_id;

    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'exercise', 'Headline Synthesis Drills', 'Step-by-step conversion of journalistic narrative statements into compressed headline format.', 1, true);
    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'grammar', 'Headline Expansion Rules', 'Restoring missing articles, auxiliary verbs, and past time markers in standard prose.', 2, true);
    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'Converting to Headline Format', 'Convert to headline: ''Two rare tigers were discovered in Sumatra.''', 'TWO RARE TIGERS DISCOVERED IN SUMATRA', 'Omit auxiliary ''were''; keep past participle ''discovered'' for passive voice.', 'medium', 1, true);
    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'Which of the following is the correct newspaper headline for: ''The Foreign Minister will travel to Riyadh tomorrow''?', '["FOREIGN MINISTER TO TRAVEL TO RIYADH", "FOREIGN MINISTER TRAVELLED TO RIYADH", "FOREIGN MINISTER WAS TRAVELLING", "FOREIGN MINISTER TRAVELS YESTERDAY"]'::jsonb, '"FOREIGN MINISTER TO TRAVEL TO RIYADH"'::jsonb, 'In headlines, future events are expressed using ''to + Infinitive''.', 'medium', 1, true);
    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc2_id, v_lesson_id, 1, '# Workbook Unit 2 - Lesson 2.1: Headline Grammar Exercises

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
   - $	o$ *A new hospital was opened by the president yesterday.*
2. *STORM KILLS FOUR IN ADEN*
   - $	o$ *A violent storm has killed four people in the coastal city of Aden.*
3. *MINISTER TO RESIGN*
   - $	o$ *The minister is going to resign from his position.*

## 3. Key Grammar Rules for Headlines:
- Delete: *a, an, the, is, are, was, were, has, have*.
- Use Present Simple for past events.
- Use *to + Infinitive* for future events.', 'Workbook 2.1, headline grammar, to travel, passive headlines, telegraphic style, reporting events', 1);

    -- Lesson 2: WB Lesson 2.2: Broadcast reporting worksheets (أوراق عمل البث الإخباري والماضي المستمر)
    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'WB Lesson 2.2: Broadcast reporting worksheets (أوراق عمل البث الإخباري والماضي المستمر)', 'To solve Workbook tasks on news bulletins, combining clauses using ''while'' and ''when'' to balance background and interrupting events.', '# Workbook Unit 2 - Lesson 2.2: Broadcast Reporting Worksheets

## 1. Combining News Events with ''When'' and ''While'':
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
- *damage* (أضرار وخسائر مادية)', 2, true)
    RETURNING id INTO v_lesson_id;

    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'exercise', 'Complex Sentence Joining Drills', 'Joining past continuous background clauses with past simple interruptions using while and when.', 1, true);
    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'vocabulary', 'Broadcast Terminology Gloss', 'bulletin, live coverage, correspondent, casualty toll, investigation.', 2, true);
    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'Using ''when'' vs ''while''', 'Fill in ''when'' or ''while'': ''_______ the geologist was examining the rock samples, the volcano erupted.''', 'While', '''While'' introduces the continuous ongoing activity ''was examining''.', 'easy', 1, true);
    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'The security guards were monitoring the cameras when the electricity _______ off.', '["went", "was going", "has gone", "goes"]'::jsonb, '"went"'::jsonb, '''When'' introduces the sudden interrupting action in the Past Simple (''went'').', 'easy', 1, true);
    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc2_id, v_lesson_id, 1, '# Workbook Unit 2 - Lesson 2.2: Broadcast Reporting Worksheets

## 1. Combining News Events with ''When'' and ''While'':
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
- *damage* (أضرار وخسائر مادية)', 'Workbook 2.2, news bulletin, while, when, past continuous, past simple, broadcast', 1);

    -- Lesson 3: WB Lesson 2.3: Don and Debbie reading worksheets (أنشطة قراءة قصة دون وديبي)
    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'WB Lesson 2.3: Don and Debbie reading worksheets (أنشطة قراءة قصة دون وديبي)', 'To answer comprehension questions, sequence story events, and analyze causes of the maritime emergency from Workbook 2.3.', '# Workbook Unit 2 - Lesson 2.3: Don and Debbie Reading Worksheets

## 1. Chronological Sequencing of Events:
Put the events of Don and Debbie''s voyage in chronological order (1 to 6):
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
  - Having a distress flare to alert the passing cargo ship in the dark.', 3, true)
    RETURNING id INTO v_lesson_id;

    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'exercise', 'Chronological Plot Ordering', 'Reconstructing the narrative sequence from departure to distress flare and rescue.', 1, true);
    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'reading', 'Causal Analysis of Maritime Risk', 'Evaluating preparation failures, equipment neglect, and survival decision-making.', 2, true);
    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'Identifying Narrative Turning Point', 'What specific survival equipment alerted the rescue ship to Don and Debbie''s location?', 'A distress flare fired into the night sky.', 'The distress flare provided visual location in the open sea.', 'easy', 1, true);
    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'Why did the cargo ship notice Don and Debbie''s sinking boat in the dark?', '["They saw a distress flare in the sky", "They heard them shouting", "They received a radio telegram", "The lighthouse spotted them"]'::jsonb, '"They saw a distress flare in the sky"'::jsonb, 'A bright distress flare fired into the night sky alerted the passing vessel.', 'easy', 1, true);
    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc2_id, v_lesson_id, 1, '# Workbook Unit 2 - Lesson 2.3: Don and Debbie Reading Worksheets

## 1. Chronological Sequencing of Events:
Put the events of Don and Debbie''s voyage in chronological order (1 to 6):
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
  - Having a distress flare to alert the passing cargo ship in the dark.', 'Workbook 2.3, Don and Debbie, chronology, distress flare, cargo ship, maritime rescue', 1);

    -- Lesson 4: WB Lesson 2.4: Past perfect and reporting passive drills (تمارين الماضي التام والمبني للمجهول)
    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'WB Lesson 2.4: Past perfect and reporting passive drills (تمارين الماضي التام والمبني للمجهول)', 'To master Workbook exercises on past perfect sequencing (had + V3) and impersonal passive reporting (It is reported that / He is believed to).', '# Workbook Unit 2 - Lesson 2.4: Past Perfect and Reporting Passive Drills

## 1. Past Perfect Gap-Filling Exercises:
Put the verbs in brackets into the Past Simple or Past Perfect:
1. *By the time the fire engine arrived, the neighbors **had already put out** (already / put out) the fire.*
2. *After the storm **had passed** (pass), residents began clearing the fallen trees.*
3. *She did not recognize her cousin because she **had not seen** (not / see) him for ten years.*
4. *The pilot was able to land safely because he **had trained** (train) for emergency landings.*

## 2. Converting Active Statements into Impersonal Passive Reporting:
Transform the sentences into formal journalistic passive:
1. *People report that five fishermen are missing.*
   - $	o$ *It **is reported that** five fishermen are missing.*
   - $	o$ *Five fishermen **are reported to be** missing.*
2. *Experts believe that the earthquake caused over $100 million in damage.*
   - $	o$ *It **is believed that** the earthquake caused massive damage.*
   - $	o$ *The earthquake **is believed to have caused** massive damage.*

## 3. Formula Summary:
- *Subject + is/are reported + to + Infinitive* (present state)
- *Subject + is/are reported + to have + Past Participle* (past event)', 4, true)
    RETURNING id INTO v_lesson_id;

    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'grammar', 'Past Perfect vs Past Simple Contrast Drills', 'Chronological sentence completion with after, before, by the time, and because.', 1, true);
    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'grammar', 'Double Passive Reporting Transformations', 'Converting ''people believe'' to ''it is believed'' and ''subject is believed to have + V3''.', 2, true);
    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'Transforming Active to Impersonal Passive', 'Transform: ''Journalists say that the President has arrived in Aden.''', 'The President is said to have arrived in Aden.', 'Subject + is said + to have + V3 represents past action.', 'hard', 1, true);
    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'Before the paramedics arrived at the scene, the first aiders _______ the patient in the recovery position.', '["had already placed", "already placed", "have already placed", "were already placed"]'::jsonb, '"had already placed"'::jsonb, '''Before'' + past simple requires the Past Perfect ''had already placed'' for the prior action.', 'hard', 1, true);
    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc2_id, v_lesson_id, 1, '# Workbook Unit 2 - Lesson 2.4: Past Perfect and Reporting Passive Drills

## 1. Past Perfect Gap-Filling Exercises:
Put the verbs in brackets into the Past Simple or Past Perfect:
1. *By the time the fire engine arrived, the neighbors **had already put out** (already / put out) the fire.*
2. *After the storm **had passed** (pass), residents began clearing the fallen trees.*
3. *She did not recognize her cousin because she **had not seen** (not / see) him for ten years.*
4. *The pilot was able to land safely because he **had trained** (train) for emergency landings.*

## 2. Converting Active Statements into Impersonal Passive Reporting:
Transform the sentences into formal journalistic passive:
1. *People report that five fishermen are missing.*
   - $	o$ *It **is reported that** five fishermen are missing.*
   - $	o$ *Five fishermen **are reported to be** missing.*
2. *Experts believe that the earthquake caused over $100 million in damage.*
   - $	o$ *It **is believed that** the earthquake caused massive damage.*
   - $	o$ *The earthquake **is believed to have caused** massive damage.*

## 3. Formula Summary:
- *Subject + is/are reported + to + Infinitive* (present state)
- *Subject + is/are reported + to have + Past Participle* (past event)', 'Workbook Language review 3, past perfect drills, had already placed, impersonal passive, is reported to', 1);

    -- Lesson 5: WB Lesson 2.5: Natural disasters vocabulary tasks (تمارين مفردات الكوارث الطبيعية)
    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'WB Lesson 2.5: Natural disasters vocabulary tasks (تمارين مفردات الكوارث الطبيعية)', 'To solve Workbook crossword puzzles, gap-filling tasks, and definition matching for geological and meteorological catastrophes.', '# Workbook Unit 2 - Lesson 2.5: Natural Disasters Vocabulary Tasks

## 1. Disaster Definition Matching:
Match each disaster with its precise scientific description:
1. **Earthquake:** *vibrations of the earth''s crust caused by sudden slipping along geological fault lines.*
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
5. *Fortunately, there were very few **casualties** because the earthquake occurred in an uninhabited desert area.*', 5, true)
    RETURNING id INTO v_lesson_id;

    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'vocabulary', 'Seismological Glossary Matching', 'Richter scale, epicentre, fault line, seismic waves, tremor.', 1, true);
    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'exercise', 'Disaster Response Cloze Tasks', 'Contextual insertion of casualty, rubble, evacuate, and humanitarian aid.', 2, true);
    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'Differentiating Casualty and Survivor', 'What is the difference between a ''casualty'' and a ''survivor'' in disaster reports?', 'A casualty is a person killed or injured; a survivor is a person who remains alive through the disaster.', 'Casualties include fatalities and wounded; survivors are the living.', 'easy', 1, true);
    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'The broken concrete, stones, and bricks left behind when buildings collapse during an earthquake are called:', '["rubble", "crops", "scales", "terraces"]'::jsonb, '"rubble"'::jsonb, 'Rubble (أنقاض وركام) refers to the broken masonry of destroyed buildings.', 'easy', 1, true);
    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc2_id, v_lesson_id, 1, '# Workbook Unit 2 - Lesson 2.5: Natural Disasters Vocabulary Tasks

## 1. Disaster Definition Matching:
Match each disaster with its precise scientific description:
1. **Earthquake:** *vibrations of the earth''s crust caused by sudden slipping along geological fault lines.*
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
5. *Fortunately, there were very few **casualties** because the earthquake occurred in an uninhabited desert area.*', 'Workbook 2.5, natural disasters, rubble, casualties, epicentre, Richter scale, evacuated', 1);

    -- Lesson 6: WB Lesson 2.6: Newspaper report writing workshop (ورشة كتابة التقرير الصحفي)
    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'WB Lesson 2.6: Newspaper report writing workshop (ورشة كتابة التقرير الصحفي)', 'To draft a complete journalistic article using the 5 Ws, formatting direct speech quotes with correct punctuation from Workbook 2.6.', '# Workbook Unit 2 - Lesson 2.6: Newspaper Report Writing Workshop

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
   - $	o$ *The police chief said, **«We are investigating the cause of the fire.»***
2. *I was terrified said the driver the brakes simply failed*
   - $	o$ *«I was terrified,» said the driver. «The brakes simply failed.»*

## 3. Journalistic Writing Checklist:
- Catchy, short headline without articles.
- First sentence answers Who, What, Where, When.
- Formal, objective tone (avoid emotional slang).', 6, true)
    RETURNING id INTO v_lesson_id;

    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'writing', 'Journalistic Synthesis from Field Notes', 'Step-by-step drafting of opening lead paragraphs from factual bullet points.', 1, true);
    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'grammar', 'Direct Speech Quotation Mechanics', 'Rules for comma placement, capitalization, and quotation marks in journalistic quotes.', 2, true);
    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'Punctuating Direct Speech in News', 'Punctuate correctly: The doctor said all the injured patients are in a stable condition', 'The doctor said, «All the injured patients are in a stable condition.»', 'Comma after said; opening quotation mark; capital letter ''All''; full stop inside closing quotation mark.', 'medium', 1, true);
    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'Which sentence has the correct journalistic punctuation for a direct quote?', '["«The rescue mission was successful,» said the officer.", "«The rescue mission was successful» said the officer,", "The rescue mission was successful, said the officer.", "«The rescue mission was successful, said the officer»"]'::jsonb, '"«The rescue mission was successful,» said the officer."'::jsonb, 'The spoken words are enclosed in quotation marks with a comma inside.', 'medium', 1, true);
    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc2_id, v_lesson_id, 1, '# Workbook Unit 2 - Lesson 2.6: Newspaper Report Writing Workshop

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
   - $	o$ *The police chief said, **«We are investigating the cause of the fire.»***
2. *I was terrified said the driver the brakes simply failed*
   - $	o$ *«I was terrified,» said the driver. «The brakes simply failed.»*

## 3. Journalistic Writing Checklist:
- Catchy, short headline without articles.
- First sentence answers Who, What, Where, When.
- Formal, objective tone (avoid emotional slang).', 'Workbook 2.6, newspaper report workshop, 5 Ws, direct speech punctuation, lead paragraph', 1);

    -- Lesson 7: WB Lesson 2.7: Reported speech transformation drills (تمارين تحويل الكلام المنقول)
    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'WB Lesson 2.7: Reported speech transformation drills (تمارين تحويل الكلام المنقول)', 'To solve extensive sentence transformation drills from direct to reported speech across statements, questions, and commands.', '# Workbook Unit 2 - Lesson 2.7: Reported Speech Transformation Drills

## 1. Transforming Statements:
Change from direct into reported speech:
1. *«I want to be an engineer,» Salim said.*
   - $	o$ *Salim said that he **wanted** to be an engineer.*
2. *«We are building a new solar station,» the director stated.*
   - $	o$ *The director stated that they **were building** a new solar station.*
3. *«I have lost my passport,» the tourist cried.*
   - $	o$ *The tourist cried that he **had lost** his passport.*
4. *«We will dispatch the ambulance immediately,» the operator promised.*
   - $	o$ *The operator promised that they **would dispatch** the ambulance immediately.*

## 2. Transforming Questions:
Change questions into indirect speech:
1. *«Where is the nearest hospital?» the driver asked me.*
   - $	o$ *The driver asked me **where the nearest hospital was**.*
2. *«Do you speak English?» the tourist asked the guide.*
   - $	o$ *The tourist asked the guide **if he spoke** English.*
3. *«Why did you arrive late?» the teacher asked Tariq.*
   - $	o$ *The teacher asked Tariq **why he had arrived** late.*

## 3. Transforming Commands and Requests:
- *«Fasten your seatbelts,» the flight attendant told us.*
  - $	o$ *The flight attendant told us **to fasten** our seatbelts.*
- *«Do not touch the broken glass,» the paramedic warned.*
  - $	o$ *The paramedic warned them **not to touch** the broken glass.*', 7, true)
    RETURNING id INTO v_lesson_id;

    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'grammar', 'Statement Backshift Drills', 'Converting present, past, and perfect tenses into their reported past counterparts.', 1, true);
    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'grammar', 'Wh- and Yes/No Question Indirect Conversions', 'Subject-verb inversion neutralization and insertion of if/whether.', 2, true);
    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'Converting a Direct Question', 'Report: ''«What time does the plane take off?» she asked.''', 'She asked what time the plane took off.', '''does'' is removed, subject ''the plane'' precedes past verb ''took off'', and question mark is dropped.', 'hard', 1, true);
    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'Direct: ''«Did you see the accident?» the police officer asked Ali.'' -> Reported: The officer asked Ali _______ the accident.', '["if he had seen", "if did he see", "whether he saw", "what had he seen"]'::jsonb, '"if he had seen"'::jsonb, 'Yes/No question requires ''if'' + subject ''he'' + past perfect ''had seen'' in affirmative order.', 'hard', 1, true);
    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc2_id, v_lesson_id, 1, '# Workbook Unit 2 - Lesson 2.7: Reported Speech Transformation Drills

## 1. Transforming Statements:
Change from direct into reported speech:
1. *«I want to be an engineer,» Salim said.*
   - $	o$ *Salim said that he **wanted** to be an engineer.*
2. *«We are building a new solar station,» the director stated.*
   - $	o$ *The director stated that they **were building** a new solar station.*
3. *«I have lost my passport,» the tourist cried.*
   - $	o$ *The tourist cried that he **had lost** his passport.*
4. *«We will dispatch the ambulance immediately,» the operator promised.*
   - $	o$ *The operator promised that they **would dispatch** the ambulance immediately.*

## 2. Transforming Questions:
Change questions into indirect speech:
1. *«Where is the nearest hospital?» the driver asked me.*
   - $	o$ *The driver asked me **where the nearest hospital was**.*
2. *«Do you speak English?» the tourist asked the guide.*
   - $	o$ *The tourist asked the guide **if he spoke** English.*
3. *«Why did you arrive late?» the teacher asked Tariq.*
   - $	o$ *The teacher asked Tariq **why he had arrived** late.*

## 3. Transforming Commands and Requests:
- *«Fasten your seatbelts,» the flight attendant told us.*
  - $	o$ *The flight attendant told us **to fasten** our seatbelts.*
- *«Do not touch the broken glass,» the paramedic warned.*
  - $	o$ *The paramedic warned them **not to touch** the broken glass.*', 'Workbook Language review 4, reported speech drills, asked if he had seen, backshift, indirect questions', 1);

    -- Lesson 8: WB Lesson 2.8: Armenia earthquake case study worksheets (أنشطة دراسة زلزال أرمينيا)
    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'WB Lesson 2.8: Armenia earthquake case study worksheets (أنشطة دراسة زلزال أرمينيا)', 'To extract statistical data, identify building vulnerabilities, and answer comprehension questions on the Armenian earthquake text.', '# Workbook Unit 2 - Lesson 2.8: Armenia Earthquake Case Study Worksheets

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
   - 67 foreign nations sent specialized search-and-rescue dogs, heavy crane equipment, blood plasma, and winter tents.', 8, true)
    RETURNING id INTO v_lesson_id;

    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'reading', 'Statistical Fact-File Synthesis', 'Data extraction matrix covering magnitude, casualties, temperatures, and relief logistics.', 1, true);
    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'exercise', 'Critical Construction Analysis', 'Evaluating engineering vulnerabilities that amplified the earthquake''s lethal impact.', 2, true);
    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'Analyzing Relief Logistics', 'What specialized animal was brought in by international rescue teams to locate victims buried under rubble?', 'Specially trained search-and-rescue dogs (sniffer dogs).', 'Dogs can detect the scent of living humans buried deep beneath collapsed concrete.', 'easy', 1, true);
    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'In the 1988 Armenia earthquake, the severe winter temperature of _______ caused many trapped survivors to freeze to death.', '["-15 °C", "0 °C", "10 °C", "-45 °C"]'::jsonb, '"-15 °C"'::jsonb, 'The text states temperatures plunged to -15 °C during the catastrophe.', 'easy', 1, true);
    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc2_id, v_lesson_id, 1, '# Workbook Unit 2 - Lesson 2.8: Armenia Earthquake Case Study Worksheets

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
   - 67 foreign nations sent specialized search-and-rescue dogs, heavy crane equipment, blood plasma, and winter tents.', 'Workbook 2.8, Armenia earthquake, fact file, -15 C, substandard construction, rescue dogs', 1);

    -- Lesson 9: WB Lesson 2.9: Reader 2 practice worksheets: Shakespeare and optics (أنشطة القراءة الإثرائية: شكسبير والبصريات)
    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'WB Lesson 2.9: Reader 2 practice worksheets: Shakespeare and optics (أنشطة القراءة الإثرائية: شكسبير والبصريات)', 'To solve Workbook tasks on Shakespearean dramatic terminology (soliloquy, scene, dialogue) and answer physics questions on light and sound.', '# Workbook Unit 2 - Lesson 2.9: Reader 2 Practice Worksheets

## 1. Dramatic Terms Matching:
Match each theatrical term with its function:
1. **Soliloquy:** *a dramatic speech delivered by an actor alone on stage revealing their inner conscience to the audience.*
2. **Dialogue:** *a conversational exchange between two or more characters.*
3. **Stage Directions:** *instructions printed in italics indicating actor movements, gestures, and sound effects.*
4. **Playwright:** *a person who writes dramatic plays for the theatre (e.g., William Shakespeare).*

## 2. Science of Light and Sound Exercises:
- True or False Scientific Statements:
  1. *Sound travels faster than light.* $	o$ **FALSE** (Light travels at 300,000 km/s; sound travels at only 340 m/s in air).
  2. *Sound can travel through a vacuum.* $	o$ **FALSE** (Sound is a mechanical wave requiring a material medium).
  3. *Light bends when it passes from air into water.* $	o$ **TRUE** (This optical bending is called **refraction**).
  4. *Sound travels faster in steel than in air.* $	o$ **TRUE** (Sound travels ~15 times faster in solids than in gases).
  5. *An echo is produced by the reflection of sound waves.* $	o$ **TRUE**.', 9, true)
    RETURNING id INTO v_lesson_id;

    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'literature', 'Theatrical Conventions Matching', 'Glossary drills for soliloquy, aside, dialogue, act, scene, and dramatis personae.', 1, true);
    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'science', 'Optics & Wave Mechanics Validation', 'Verifying physical laws of light refraction, acoustic medium requirements, and echo formation.', 2, true);
    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'Explaining Refraction', 'What optical term describes the bending of a light beam as it passes from air into a glass prism?', 'Refraction (انكسار الضوء).', 'Refraction occurs due to changes in light speed between media of different densities.', 'easy', 1, true);
    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'Why cannot sound waves travel through outer space (vacuum)?', '["Because sound requires a material medium (solid, liquid, or gas) to vibrate", "Because light is too bright", "Because space is too cold", "Because sound waves are too heavy"]'::jsonb, '"Because sound requires a material medium (solid, liquid, or gas) to vibrate"'::jsonb, 'Sound is a mechanical pressure wave that cannot propagate across a vacuum.', 'easy', 1, true);
    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc2_id, v_lesson_id, 1, '# Workbook Unit 2 - Lesson 2.9: Reader 2 Practice Worksheets

## 1. Dramatic Terms Matching:
Match each theatrical term with its function:
1. **Soliloquy:** *a dramatic speech delivered by an actor alone on stage revealing their inner conscience to the audience.*
2. **Dialogue:** *a conversational exchange between two or more characters.*
3. **Stage Directions:** *instructions printed in italics indicating actor movements, gestures, and sound effects.*
4. **Playwright:** *a person who writes dramatic plays for the theatre (e.g., William Shakespeare).*

## 2. Science of Light and Sound Exercises:
- True or False Scientific Statements:
  1. *Sound travels faster than light.* $	o$ **FALSE** (Light travels at 300,000 km/s; sound travels at only 340 m/s in air).
  2. *Sound can travel through a vacuum.* $	o$ **FALSE** (Sound is a mechanical wave requiring a material medium).
  3. *Light bends when it passes from air into water.* $	o$ **TRUE** (This optical bending is called **refraction**).
  4. *Sound travels faster in steel than in air.* $	o$ **TRUE** (Sound travels ~15 times faster in solids than in gases).
  5. *An echo is produced by the reflection of sound waves.* $	o$ **TRUE**.', 'Workbook Reader 2, soliloquy, Shakespeare, refraction, reflection, speed of sound, speed of light, vacuum', 1);

    -- Unit 3: Unit 3: Workbook - Looking for a job (تمارين وأنشطة البحث عن وظيفة والمستقبل)
    INSERT INTO units (part_id, title, description, sort_order, is_published)
    VALUES (v_part2_id, 'Unit 3: Workbook - Looking for a job (تمارين وأنشطة البحث عن وظيفة والمستقبل)', 'Workbook exercises for work experience and job roles; future tense contrast drills (will, going to, present continuous); career counseling worksheets; Conditionals Type 1 & 2 practice; occupational adjectives; CV and job application drafting; and formal business letter exercises.', 3, true)
    RETURNING id INTO v_unit_id;

    -- Lesson 1: WB Lesson 3.1: Work experience vocabulary worksheets (تمارين مفردات الخبرة المهنية)
    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'WB Lesson 3.1: Work experience vocabulary worksheets (تمارين مفردات الخبرة المهنية)', 'To solve Workbook tasks on vocational training, workplace duties, employee responsibilities, and professional etiquette.', '# Workbook Unit 3 - Lesson 3.1: Work Experience Vocabulary Worksheets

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
  - Listen attentively and take notes in a pocket notebook.', 1, true)
    RETURNING id INTO v_lesson_id;

    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'vocabulary', 'Vocational Lexicon Insertion', 'Contextual placement of trainee, supervisor, shift, punctual, and responsible.', 1, true);
    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'reading', 'Internship Professional Conduct Rules', 'Punctuality, professional attire, communication etiquette, and task initiative.', 2, true);
    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'Defining Workplace Roles', 'What is the job title of a senior person who directs and oversees your daily work tasks in a company?', 'A supervisor (or manager).', 'A supervisor monitors and guides employees.', 'easy', 1, true);
    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'A person who is newly hired to learn a skilled trade or profession on the job is termed a:', '["trainee", "referee", "client", "customer"]'::jsonb, '"trainee"'::jsonb, 'A trainee (متدرب) learns job skills practically.', 'easy', 1, true);
    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc2_id, v_lesson_id, 1, '# Workbook Unit 3 - Lesson 3.1: Work Experience Vocabulary Worksheets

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
  - Listen attentively and take notes in a pocket notebook.', 'Workbook 3.1, work experience, trainee, supervisor, punctual, shift, workplace etiquette', 1);

    -- Lesson 2: WB Lesson 3.2: Future forms grammar worksheets (تمارين قواعد صيغ المستقبل)
    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'WB Lesson 3.2: Future forms grammar worksheets (تمارين قواعد صيغ المستقبل)', 'To solve Workbook sentence completion drills differentiating ''will'', ''going to'', and the Present Continuous for fixed arrangements.', '# Workbook Unit 3 - Lesson 3.2: Future Forms Grammar Worksheets

## 1. Choosing the Correct Future Verb Form:
Select between *will*, *be going to*, or the *Present Continuous*:
1. *«Why are you holding that bucket of soapy water?» - «I **am going to wash** (wash) the car.»*
   - *Reason:* Premeditated prior intention.
2. *«The doorbell is ringing.» - «Don''t worry, I **will answer** (answer) it.»*
   - *Reason:* Instant, spontaneous decision.
3. *I have my dentist appointment written in my diary. I **am seeing** (see) the dentist at 3:30 PM tomorrow.*
   - *Reason:* Fixed appointment with another professional.
4. *Look at that boy climbing the tall rotten branch! He **is going to fall** (fall)!*
   - *Reason:* Prediction based on immediate physical evidence.
5. *I hope our national football team **will win** (win) the Gulf Cup.*
   - *Reason:* Prediction based on personal hope/belief with *hope*.

## 2. Summary of Decision Signals:
- *diary, ticket, appointment, meeting* $	o$ **Present Continuous**
- *already decided, plan, intention, dark clouds* $	o$ **be going to**
- *think, hope, promise, sudden offer, phone ringing* $	o$ **will**', 2, true)
    RETURNING id INTO v_lesson_id;

    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'grammar', 'Syntactic Distinctions of Future Modality', 'Diagnostic criteria differentiating will (unpremeditated), going to (intention/evidence), and present continuous (arrangements).', 1, true);
    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'exercise', 'Communicative Sentence Completion', '10 authentic diagnostic sentences with justifications.', 2, true);
    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'Choosing Future Based on Evidence', 'Complete: ''Look at the car with a flat tyre wobbling down the road! It (crash)!''', 'It **is going to crash**!', 'Immediate visual evidence requires ''is going to''.', 'medium', 1, true);
    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'Huda has bought her plane ticket and packed her bags. She _______ to Cairo tomorrow afternoon.', '["is flying", "will fly", "flies", "flew"]'::jsonb, '"is flying"'::jsonb, 'A booked flight with tickets is a fixed arrangement requiring the Present Continuous ''is flying''.', 'hard', 1, true);
    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc2_id, v_lesson_id, 1, '# Workbook Unit 3 - Lesson 3.2: Future Forms Grammar Worksheets

## 1. Choosing the Correct Future Verb Form:
Select between *will*, *be going to*, or the *Present Continuous*:
1. *«Why are you holding that bucket of soapy water?» - «I **am going to wash** (wash) the car.»*
   - *Reason:* Premeditated prior intention.
2. *«The doorbell is ringing.» - «Don''t worry, I **will answer** (answer) it.»*
   - *Reason:* Instant, spontaneous decision.
3. *I have my dentist appointment written in my diary. I **am seeing** (see) the dentist at 3:30 PM tomorrow.*
   - *Reason:* Fixed appointment with another professional.
4. *Look at that boy climbing the tall rotten branch! He **is going to fall** (fall)!*
   - *Reason:* Prediction based on immediate physical evidence.
5. *I hope our national football team **will win** (win) the Gulf Cup.*
   - *Reason:* Prediction based on personal hope/belief with *hope*.

## 2. Summary of Decision Signals:
- *diary, ticket, appointment, meeting* $	o$ **Present Continuous**
- *already decided, plan, intention, dark clouds* $	o$ **be going to**
- *think, hope, promise, sudden offer, phone ringing* $	o$ **will**', 'Workbook 3.2, future forms, will vs going to, is flying, present continuous for arrangements, predictions', 1);

    -- Lesson 3: WB Lesson 3.3: Careers advice worksheets (تمارين أساليب تقديم النصيحة المهنية)
    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'WB Lesson 3.3: Careers advice worksheets (تمارين أساليب تقديم النصيحة المهنية)', 'To practice advisory modal structures (''should'', ''ought to'', ''had better'', ''if I were you'') in solving careers counseling scenarios.', '# Workbook Unit 3 - Lesson 3.3: Careers Advice Worksheets

## 1. Modal Expressions for Giving Advice:
Rewrite the advice using the prompt in brackets:
1. *It is a very good idea for you to study computer programming.* (should)
   - $	o$ *You **should study** computer programming.*
2. *It is your moral duty to be honest on your CV.* (ought to)
   - $	o$ *You **ought to be** honest on your CV.*
3. *If you don''t dress smartly, they will not hire you.* (had better)
   - $	o$ *You **had better dress** smartly for the interview.*
4. *I advise you to research the company''s background before the interview.* (If I were you)
   - $	o$ *If I were you, I **would research** the company''s background before the interview.*

## 2. Note on Negative Forms:
- *You should not (shouldn''t) arrive late.*
- *You ought not to arrive late.*
- *You had better not (''d better not) arrive late.* (Notice: *had better not* without ''to'').', 3, true)
    RETURNING id INTO v_lesson_id;

    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'grammar', 'Advisory Structures Transformation', 'Converting declarative suggestions into should, ought to, had better, and if I were you.', 1, true);
    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'exercise', 'Career Counseling Scenarios', 'Advising prospective applicants on interview preparation and qualification acquisition.', 2, true);
    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'Using ''had better not''', 'Warn an applicant using ''had better not'': ''Do not tell lies on your application form.''', 'You had better not tell lies on your application form.', '''had better not'' + base verb expresses an urgent warning.', 'medium', 1, true);
    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'You _______ better review the job specifications tonight, or you will stumble during tomorrow''s interview.', '["had", "would", "should", "could"]'::jsonb, '"had"'::jsonb, 'The idiom is ''had better'' (not would better or should better).', 'easy', 1, true);
    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc2_id, v_lesson_id, 1, '# Workbook Unit 3 - Lesson 3.3: Careers Advice Worksheets

## 1. Modal Expressions for Giving Advice:
Rewrite the advice using the prompt in brackets:
1. *It is a very good idea for you to study computer programming.* (should)
   - $	o$ *You **should study** computer programming.*
2. *It is your moral duty to be honest on your CV.* (ought to)
   - $	o$ *You **ought to be** honest on your CV.*
3. *If you don''t dress smartly, they will not hire you.* (had better)
   - $	o$ *You **had better dress** smartly for the interview.*
4. *I advise you to research the company''s background before the interview.* (If I were you)
   - $	o$ *If I were you, I **would research** the company''s background before the interview.*

## 2. Note on Negative Forms:
- *You should not (shouldn''t) arrive late.*
- *You ought not to arrive late.*
- *You had better not (''d better not) arrive late.* (Notice: *had better not* without ''to'').', 'Workbook 3.3, careers advice, had better, ought to, if I were you, should, advice structures', 1);

    -- Lesson 4: WB Lesson 3.4: Conditionals Type 1 and 2 worksheets (تمارين الجمل الشرطية 1 و 2)
    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'WB Lesson 3.4: Conditionals Type 1 and 2 worksheets (تمارين الجمل الشرطية 1 و 2)', 'To solve Workbook drills completing and transforming First Conditional (probable) and Second Conditional (hypothetical) sentences.', '# Workbook Unit 3 - Lesson 3.4: Conditionals Type 1 and 2 Worksheets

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
- *Shift:* Present Simple $	o$ Past Simple; *will* $	o$ *would*.', 4, true)
    RETURNING id INTO v_lesson_id;

    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'grammar', 'Type 1 Clause Completion Exercises', 'Present simple in if-clause paired with will + infinitive in result clause.', 1, true);
    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'grammar', 'Type 2 Counterfactual Sentence Creation', 'Past simple in if-clause paired with would + infinitive in result clause.', 2, true);
    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'Transforming Conditional Tense', 'Convert to Type 2: ''If I have time, I will help you with your CV.''', 'If I had time, I would help you with your CV.', 'Have shifts to had; will shifts to would.', 'easy', 1, true);
    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'If I _______ you, I would take the offer without hesitation.', '["were", "was", "am", "have been"]'::jsonb, '"were"'::jsonb, 'In formal English Second Conditional advice, ''were'' is standard with all subjects.', 'easy', 1, true);
    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc2_id, v_lesson_id, 1, '# Workbook Unit 3 - Lesson 3.4: Conditionals Type 1 and 2 Worksheets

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
- *Shift:* Present Simple $	o$ Past Simple; *will* $	o$ *would*.', 'Workbook Language review 5, conditionals worksheets, if I were you, will enroll, would study', 1);

    -- Lesson 5: WB Lesson 3.5: Jobs and personal qualities worksheets (تمارين مطابقة المهن والصفات)
    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'WB Lesson 3.5: Jobs and personal qualities worksheets (تمارين مطابقة المهن والصفات)', 'To solve Workbook tasks matching jobs with required character attributes, defining adjectives, and answering person specification queries.', '# Workbook Unit 3 - Lesson 3.5: Jobs and Personal Qualities Worksheets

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
- **Sales Representative:** *persuasive, outgoing, energetic, polite.*', 5, true)
    RETURNING id INTO v_lesson_id;

    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'vocabulary', 'Adjective Definitions Matching', 'Defining punctual, reliable, ambitious, decisive, patient, and resourceful.', 1, true);
    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'exercise', 'Career-Attribute Association Matrix', 'Mapping personality profiles to demanding occupational specializations.', 2, true);
    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'Identifying Essential Trait for Surgeons', 'Why is being ''decisive'' critical for a trauma surgeon in an emergency room?', 'Because life-or-death decisions must be made in seconds without hesitation.', 'Indecision in surgery can lead to patient fatality.', 'easy', 1, true);
    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'An employee who is described as ''resourceful'' is someone who:', '["is good at finding clever solutions to difficult problems", "always arrives late to meetings", "never speaks to co-workers", "wants to leave work early"]'::jsonb, '"is good at finding clever solutions to difficult problems"'::jsonb, '''Resourceful'' (واسع الحيلة) means skilled at finding ingenious solutions.', 'easy', 1, true);
    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc2_id, v_lesson_id, 1, '# Workbook Unit 3 - Lesson 3.5: Jobs and Personal Qualities Worksheets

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
- **Sales Representative:** *persuasive, outgoing, energetic, polite.*', 'Workbook 3.5, jobs and qualities, punctual, reliable, decisive, ambitious, resourceful', 1);

    -- Lesson 6: WB Lesson 3.6: CV and job application worksheets (تمارين إعداد السيرة الذاتية)
    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'WB Lesson 3.6: CV and job application worksheets (تمارين إعداد السيرة الذاتية)', 'To analyze authentic CV samples, identify missing components, correct formatting errors, and complete job application forms from Workbook 3.6.', '# Workbook Unit 3 - Lesson 3.6: CV and Job Application Worksheets

## 1. Analyzing a Model Curriculum Vitae:
Review the sample CV of Tariq Al-Hamdani and identify its 7 sections:
1. **Personal Details:** Full name, address in Sana''a, mobile number, email, date of birth.
2. **Career Objective:** Seeking a position as a trainee computer network technician.
3. **Education:** Secondary School Certificate (Scientific Section, 92% average).
4. **Work Experience:** Summer internship at Al-Amal Electronics Store (customer support, repairing hardware).
5. **Skills:** Fluent in Arabic, advanced English (IELTS 6.5), proficient in Python and network configuration.
6. **Interests:** Football captain, reading scientific journals.
7. **Referees:** Mr. H. Al-Qadi (Headteacher) and Eng. K. Saleh (Supervisor at Al-Amal Electronics).

## 2. Common CV Mistakes to Avoid:
- Including spelling or grammar errors (shows carelessness).
- Using an unprofessional email address (e.g., *cool_boy99@...* instead of *first.last@...*).
- Failing to include contact numbers for referees.', 6, true)
    RETURNING id INTO v_lesson_id;

    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'reading', 'Model Curriculum Vitae Audit', 'Comprehensive line-by-line review of candidate resume formatting standards.', 1, true);
    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'exercise', 'Error Correction in Application Forms', 'Identifying omissions, typographical flaws, and register lapses in CV drafts.', 2, true);
    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'Identifying Essential CV Section', 'Why is the ''Referees'' section indispensable at the conclusion of a CV?', 'It allows the employer to contact credible third parties to verify your honesty, skills, and character.', 'Referees authenticate candidate credentials.', 'easy', 1, true);
    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'Which of the following email addresses is appropriate to write on a professional Curriculum Vitae?', '["ahmed.alhamadi@email.com", "superhero_fast2026@email.com", "crazy_gamer_yemen@email.com", "anonymous_star@email.com"]'::jsonb, '"ahmed.alhamadi@email.com"'::jsonb, 'Professional CVs require formal names in email addresses.', 'easy', 1, true);
    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc2_id, v_lesson_id, 1, '# Workbook Unit 3 - Lesson 3.6: CV and Job Application Worksheets

## 1. Analyzing a Model Curriculum Vitae:
Review the sample CV of Tariq Al-Hamdani and identify its 7 sections:
1. **Personal Details:** Full name, address in Sana''a, mobile number, email, date of birth.
2. **Career Objective:** Seeking a position as a trainee computer network technician.
3. **Education:** Secondary School Certificate (Scientific Section, 92% average).
4. **Work Experience:** Summer internship at Al-Amal Electronics Store (customer support, repairing hardware).
5. **Skills:** Fluent in Arabic, advanced English (IELTS 6.5), proficient in Python and network configuration.
6. **Interests:** Football captain, reading scientific journals.
7. **Referees:** Mr. H. Al-Qadi (Headteacher) and Eng. K. Saleh (Supervisor at Al-Amal Electronics).

## 2. Common CV Mistakes to Avoid:
- Including spelling or grammar errors (shows carelessness).
- Using an unprofessional email address (e.g., *cool_boy99@...* instead of *first.last@...*).
- Failing to include contact numbers for referees.', 'Workbook 3.6, CV exercises, curriculum vitae, personal details, referees, professional email', 1);

    -- Lesson 7: WB Lesson 3.7: Modals of obligation worksheets (تمارين أفعال الإلزام والتحريم)
    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'WB Lesson 3.7: Modals of obligation worksheets (تمارين أفعال الإلزام والتحريم)', 'To solve Workbook exercises differentiating ''must'' (obligation), ''must not'' (prohibition), and ''don''t have to'' (absence of obligation).', '# Workbook Unit 3 - Lesson 3.7: Modals of Obligation Worksheets

## 1. Choosing Between ''must'', ''mustn''t'', and ''don''t have to'':
Complete the sentences with *must*, *mustn''t*, or *don''t have to*:
1. *You **must** stop your car when the traffic light is red.* (Legal obligation).
2. *You **mustn''t** use your mobile phone while driving.* (Strict prohibition / illegal).
3. *Tomorrow is a national public holiday, so we **don''t have to** go to school.* (No obligation).
4. *Laboratory workers **must** wear safety goggles when handling hydrochloric acid.* (Safety requirement).
5. *You **mustn''t** enter the operating theatre without sterile surgical gowns.* (Prohibition).
6. *You **don''t have to** wash the dishes; I have already cleaned them.* (Absence of need).

## 2. Past Obligation with ''had to'':
- *Yesterday, our flight was delayed, so we **had to wait** at the airport for four hours.*
- *Rule:* The past tense of both *must* and *have to* is **had to**.', 7, true)
    RETURNING id INTO v_lesson_id;

    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'grammar', 'Tripartite Modal Contrast Matrix', 'must (obligation), mustn''t (prohibition), don''t have to (absence of obligation).', 1, true);
    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'exercise', 'Contextual Fill-in-the-Blank Tasks', '10 practical real-world workplace scenarios testing modal comprehension.', 2, true);
    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'Choosing Between ''mustn''t'' and ''don''t have to''', 'Fill in: ''You _______ tell anyone this secret password; it is confidential.''', 'mustn''t (must not)', 'Telling the password is strictly forbidden.', 'medium', 1, true);
    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'Museum admission is completely free for students. You _______ buy a ticket.', '["don''t have to", "mustn''t", "must", "should"]'::jsonb, '"don''t have to"'::jsonb, '''Don''t have to'' expresses that there is no obligation to pay because admission is free.', 'medium', 1, true);
    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc2_id, v_lesson_id, 1, '# Workbook Unit 3 - Lesson 3.7: Modals of Obligation Worksheets

## 1. Choosing Between ''must'', ''mustn''t'', and ''don''t have to'':
Complete the sentences with *must*, *mustn''t*, or *don''t have to*:
1. *You **must** stop your car when the traffic light is red.* (Legal obligation).
2. *You **mustn''t** use your mobile phone while driving.* (Strict prohibition / illegal).
3. *Tomorrow is a national public holiday, so we **don''t have to** go to school.* (No obligation).
4. *Laboratory workers **must** wear safety goggles when handling hydrochloric acid.* (Safety requirement).
5. *You **mustn''t** enter the operating theatre without sterile surgical gowns.* (Prohibition).
6. *You **don''t have to** wash the dishes; I have already cleaned them.* (Absence of need).

## 2. Past Obligation with ''had to'':
- *Yesterday, our flight was delayed, so we **had to wait** at the airport for four hours.*
- *Rule:* The past tense of both *must* and *have to* is **had to**.', 'Workbook Language review 6, must, mustn''t, don''t have to, had to, prohibition, obligation', 1);

    -- Lesson 8: WB Lesson 3.8: Business letter writing workshop (ورشة صياغة الرسائل الرسمية والتجارية)
    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'WB Lesson 3.8: Business letter writing workshop (ورشة صياغة الرسائل الرسمية والتجارية)', 'To draft a complete formal business letter with accurate layout, inside address, date formatting, salutation, body paragraphs, and sign-off from Workbook 3.8.', '# Workbook Unit 3 - Lesson 3.8: Business Letter Writing Workshop

## 1. Full-Block Layout Practice:
Draft a letter inquiring about an advertised engineering trainee position:
- **Sender Address (Top Right / Left):**
  *P.O. Box 4521, Sana''a, Republic of Yemen.*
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
- Put a comma after salutation (*Dear Sir or Madam,*) and close (*Yours faithfully,*).', 8, true)
    RETURNING id INTO v_lesson_id;

    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'writing', 'Complete Full-Block Business Letter Template', 'Authentic template with addresses, dates, subject lines, formal register, and sign-offs.', 1, true);
    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'exercise', 'Epistolary Salutation Matching', 'Pairing Dear Sir/Madam with Yours faithfully, and Dear Mr... with Yours sincerely.', 2, true);
    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'Pairing Salutation with Sign-off', 'If a letter starts with ''Dear Mr. Al-Sayed,'', what is the mandatory complimentary close?', 'Yours sincerely,', 'When the recipient is named, use ''Yours sincerely''.', 'easy', 1, true);
    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'In formal business correspondence, which complimentary close MUST follow ''Dear Sir or Madam''?', '["Yours faithfully,", "Yours sincerely,", "Best regards,", "Warmly,"]'::jsonb, '"Yours faithfully,"'::jsonb, '''Dear Sir or Madam'' strictly pairs with ''Yours faithfully,''.', 'easy', 1, true);
    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc2_id, v_lesson_id, 1, '# Workbook Unit 3 - Lesson 3.8: Business Letter Writing Workshop

## 1. Full-Block Layout Practice:
Draft a letter inquiring about an advertised engineering trainee position:
- **Sender Address (Top Right / Left):**
  *P.O. Box 4521, Sana''a, Republic of Yemen.*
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
- Put a comma after salutation (*Dear Sir or Madam,*) and close (*Yours faithfully,*).', 'Workbook 3.8, business letter workshop, full block, Yours faithfully, Dear Sir or Madam, layout', 1);

    -- Lesson 9: WB Lesson 3.9: Reader 3 practice worksheets: Arab scientists and vaccines (أنشطة القراءة الإثرائية: علماء العرب والتطعيم)
    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'WB Lesson 3.9: Reader 3 practice worksheets: Arab scientists and vaccines (أنشطة القراءة الإثرائية: علماء العرب والتطعيم)', 'To solve Workbook tasks matching discoveries of Ibn al-Haytham, Al-Razi, and Ibn Sina, and answer scientific questions on immunization.', '# Workbook Unit 3 - Lesson 3.9: Reader 3 Practice Worksheets

## 1. Arab Scientists Discovery Matching:
Match each historical scholar with their breakthrough achievement:
1. **Ibn al-Haytham:** *proved that light rays enter the eye from external objects, revolutionizing the science of optics.*
2. **Al-Razi:** *first clinical physician to clearly distinguish between smallpox and measles; pioneer of surgical sutures.*
3. **Ibn Sina:** *authored ''The Canon of Medicine'', standardizing medical diagnosis and pharmacology for six centuries.*

## 2. History of Vaccinations Science Drills:
- Answer the scientific questions:
  1. *Who developed the first smallpox vaccine in 1796?* $	o$ **Edward Jenner**.
  2. *What milder disease did Jenner use to protect against smallpox?* $	o$ **Cowpox**.
  3. *What Latin word does ''vaccine'' come from?* $	o$ *Vacca*, meaning cow.
  4. *What proteins does the immune system produce in response to a vaccine?* $	o$ **Antibodies** (الأجسام المضادة).
  5. *What deadly infectious disease was completely eradicated globally by 1980?* $	o$ **Smallpox** (الجدري).', 9, true)
    RETURNING id INTO v_lesson_id;

    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'history', 'Islamic Scientific Discoveries Matching', 'Fact-matching drills for Ibn al-Haytham, Al-Razi, and Ibn Sina.', 1, true);
    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'science', 'Immunology & Vaccine Mechanisms', 'How vaccines stimulate antibody production to eradicate viral epidemics.', 2, true);
    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'Explaining the Source of ''Vaccine''', 'What is the linguistic origin of the medical word ''vaccine''?', 'It comes from the Latin word ''vacca'' meaning cow, because Jenner used cowpox.', 'Cowpox (جدري البقر) was the original inoculant.', 'easy', 1, true);
    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'Which historic disease was declared officially eradicated from the world in 1980 thanks to global vaccination?', '["Smallpox", "Cholera", "Influenza", "Diabetes"]'::jsonb, '"Smallpox"'::jsonb, 'Smallpox (مرض الجدري) was completely eradicated through vaccination.', 'easy', 1, true);
    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc2_id, v_lesson_id, 1, '# Workbook Unit 3 - Lesson 3.9: Reader 3 Practice Worksheets

## 1. Arab Scientists Discovery Matching:
Match each historical scholar with their breakthrough achievement:
1. **Ibn al-Haytham:** *proved that light rays enter the eye from external objects, revolutionizing the science of optics.*
2. **Al-Razi:** *first clinical physician to clearly distinguish between smallpox and measles; pioneer of surgical sutures.*
3. **Ibn Sina:** *authored ''The Canon of Medicine'', standardizing medical diagnosis and pharmacology for six centuries.*

## 2. History of Vaccinations Science Drills:
- Answer the scientific questions:
  1. *Who developed the first smallpox vaccine in 1796?* $	o$ **Edward Jenner**.
  2. *What milder disease did Jenner use to protect against smallpox?* $	o$ **Cowpox**.
  3. *What Latin word does ''vaccine'' come from?* $	o$ *Vacca*, meaning cow.
  4. *What proteins does the immune system produce in response to a vaccine?* $	o$ **Antibodies** (الأجسام المضادة).
  5. *What deadly infectious disease was completely eradicated globally by 1980?* $	o$ **Smallpox** (الجدري).', 'Workbook Reader 3, Ibn al-Haytham, Al-Razi, Ibn Sina, Edward Jenner, smallpox, cowpox, antibodies', 1);

    -- Unit 4: Unit 4: Workbook - Tables, flow charts and diagrams (أنشطة الجداول والمخططات والاشتقاق)
    INSERT INTO units (part_id, title, description, sort_order, is_published)
    VALUES (v_part2_id, 'Unit 4: Workbook - Tables, flow charts and diagrams (أنشطة الجداول والمخططات والاشتقاق)', 'Workbook exercises for food nutrients and balanced meals; recipe imperatives and sequencing; Yemeni agricultural case studies; technical process passive voice drills; word-formation morphology worksheets; graph and chart analysis tasks; cause and effect linkers; industrial flowchart exercises; and reader activities.', 4, true)
    RETURNING id INTO v_unit_id;

    -- Lesson 1: WB Lesson 4.1: Food and nutrition worksheets (تمارين تصنيف الأغذية والمجموعات الغذائية)
    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'WB Lesson 4.1: Food and nutrition worksheets (تمارين تصنيف الأغذية والمجموعات الغذائية)', 'To solve Workbook tasks categorizing nutrients, matching foods with primary dietary components, and identifying vitamin deficiency disorders.', '# Workbook Unit 4 - Lesson 4.1: Food and Nutrition Worksheets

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
- A balanced diet requires daily intake from all 5 food groups in appropriate proportions.', 1, true)
    RETURNING id INTO v_lesson_id;

    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'exercise', 'Nutrient Classification Table', 'Matching carbohydrate, protein, fat, vitamin, and mineral foods.', 1, true);
    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'science', 'Deficiency Disease Diagnostic Matrix', 'Scurvy (Vit C), rickets (Vit D/Calcium), and anaemia (Iron).', 2, true);
    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'Identifying Vitamin Deficiency', 'Which disease is caused by an acute lack of Vitamin C in the diet?', 'Scurvy (مرض الإسقربوط).', 'Vitamin C is essential for collagen synthesis and tissue integrity.', 'easy', 1, true);
    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'A severe deficiency of iron in the human diet leads to:', '["anaemia", "scurvy", "rickets", "malaria"]'::jsonb, '"anaemia"'::jsonb, 'Iron deficiency results in anaemia (فقر الدم).', 'easy', 1, true);
    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc2_id, v_lesson_id, 1, '# Workbook Unit 4 - Lesson 4.1: Food and Nutrition Worksheets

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
- A balanced diet requires daily intake from all 5 food groups in appropriate proportions.', 'Workbook 4.1, food and nutrition, carbohydrates, proteins, vitamins, scurvy, anaemia, rickets', 1);

    -- Lesson 2: WB Lesson 4.2: Cooking instructions and imperative drills (تمارين صياغة وصفات الطهي والأوامر)
    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'WB Lesson 4.2: Cooking instructions and imperative drills (تمارين صياغة وصفات الطهي والأوامر)', 'To practice writing culinary recipes using zero-subject imperative verbs and chronological sequence linkers (first, next, then, finally).', '# Workbook Unit 4 - Lesson 4.2: Cooking Instructions Worksheets

## 1. Sequence Connector Ordering Drills:
Put the steps for making fresh tomato soup into chronological order using: *First, Then, Next, After that, Finally*.
1. * **First**, wash the fresh tomatoes and peel the onions.*
2. * **Next**, chop the tomatoes, onions, and garlic finely with a sharp knife.*
3. * **Then**, melt butter in a saucepan and fry the onions until golden brown.*
4. * **After that**, add the chopped tomatoes, pour in two cups of vegetable stock, and simmer for fifteen minutes.*
5. * **Finally**, blend the soup until smooth, stir in a pinch of salt, and serve hot.*

## 2. Culinary Verb Collocations:
- *chop* $	o$ onions, parsley, carrots
- *peel* $	o$ potatoes, oranges, bananas
- *boil* $	o$ water, eggs, pasta
- *fry* $	o$ fish, potatoes in hot oil
- *bake* $	o$ bread, cake in the oven
- *stir* $	o$ tea, soup with a spoon', 2, true)
    RETURNING id INTO v_lesson_id;

    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'exercise', 'Chronological Recipe Formatting', 'Step-by-step sequencing of procedural food preparation tasks.', 1, true);
    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'vocabulary', 'Culinary Action Collocations', 'chop, slice, peel, grate, simmer, blend, serve.', 2, true);
    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'Using the Imperative Mood', 'Rewrite as an imperative cooking instruction: ''You must slice the cucumbers thinly.''', 'Slice the cucumbers thinly.', 'Imperatives start directly with the base verb without ''You must''.', 'easy', 1, true);
    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'In writing cooking recipes, which word correctly signals the very last operational step?', '["Finally", "First", "Next", "Secondly"]'::jsonb, '"Finally"'::jsonb, '''Finally'' signals the concluding step of a chronological sequence.', 'easy', 1, true);
    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc2_id, v_lesson_id, 1, '# Workbook Unit 4 - Lesson 4.2: Cooking Instructions Worksheets

## 1. Sequence Connector Ordering Drills:
Put the steps for making fresh tomato soup into chronological order using: *First, Then, Next, After that, Finally*.
1. * **First**, wash the fresh tomatoes and peel the onions.*
2. * **Next**, chop the tomatoes, onions, and garlic finely with a sharp knife.*
3. * **Then**, melt butter in a saucepan and fry the onions until golden brown.*
4. * **After that**, add the chopped tomatoes, pour in two cups of vegetable stock, and simmer for fifteen minutes.*
5. * **Finally**, blend the soup until smooth, stir in a pinch of salt, and serve hot.*

## 2. Culinary Verb Collocations:
- *chop* $	o$ onions, parsley, carrots
- *peel* $	o$ potatoes, oranges, bananas
- *boil* $	o$ water, eggs, pasta
- *fry* $	o$ fish, potatoes in hot oil
- *bake* $	o$ bread, cake in the oven
- *stir* $	o$ tea, soup with a spoon', 'Workbook 4.2, cooking instructions, imperatives, first then finally, chop, boil, recipe', 1);

    -- Lesson 3: WB Lesson 4.3: Agriculture in Yemen reading tasks (أنشطة قراءة الزراعة والمدرجات في اليمن)
    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'WB Lesson 4.3: Agriculture in Yemen reading tasks (أنشطة قراءة الزراعة والمدرجات في اليمن)', 'To solve reading comprehension, true/false, and vocabulary worksheets on traditional Yemeni mountain terraces, spate irrigation, and Mocha coffee.', '# Workbook Unit 4 - Lesson 4.3: Agriculture in Yemen Worksheets

## 1. Comprehension Questions:
1. *Why was ancient Yemen known to the Romans as ''Arabia Felix''?*
   - Because its fertile soil and monsoon rainfall allowed thriving agriculture, unlike the arid deserts of inner Arabia.
2. *How do mountain terraces prevent soil erosion?*
   - Their stone retaining walls hold soil in place during heavy rain and prevent rushing water from washing away fertile topsoil.
3. *What is spate irrigation?*
   - It is the diversion of seasonal floodwaters from mountain wadis onto alluvial coastal agricultural plains.
4. *Why did Yemeni coffee become world-famous under the name ''Mocha''?*
   - Because it was historically traded and shipped from the ancient Yemeni port city of Al-Makha (Mocha).

## 2. True or False Tasks:
1. *Mountain terraces are a modern invention in Yemen.* $	o$ **FALSE** (They date back thousands of years).
2. *Cotton is grown on steep mountain summits.* $	o$ **FALSE** (Cotton is cultivated on the warm coastal plains of Abyan and Tihama).
3. *Excessive well-drilling is depleting groundwater tables.* $	o$ **TRUE**.', 3, true)
    RETURNING id INTO v_lesson_id;

    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'reading', 'Agrarian Heritage Comprehension', 'Detailed factual responses regarding traditional terracing, spate diversion, and crop geography.', 1, true);
    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'exercise', 'True/False Environmental Audit', 'Analyzing sustainable versus unsustainable water management practices in Yemen.', 2, true);
    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'Explaining Historical Coffee Trade', 'From which historical port was authentic Yemeni coffee exported to the world?', 'The port of Mocha (Al-Makha).', 'Gave rise to the global term ''Mocha coffee''.', 'easy', 1, true);
    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'Stone retaining walls built along steep mountain slopes to trap water and stop soil erosion are called:', '["terraces", "trenches", "dams", "canals"]'::jsonb, '"terraces"'::jsonb, 'Terraces (المدرجات الجبلية) prevent mountain soil erosion.', 'easy', 1, true);
    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc2_id, v_lesson_id, 1, '# Workbook Unit 4 - Lesson 4.3: Agriculture in Yemen Worksheets

## 1. Comprehension Questions:
1. *Why was ancient Yemen known to the Romans as ''Arabia Felix''?*
   - Because its fertile soil and monsoon rainfall allowed thriving agriculture, unlike the arid deserts of inner Arabia.
2. *How do mountain terraces prevent soil erosion?*
   - Their stone retaining walls hold soil in place during heavy rain and prevent rushing water from washing away fertile topsoil.
3. *What is spate irrigation?*
   - It is the diversion of seasonal floodwaters from mountain wadis onto alluvial coastal agricultural plains.
4. *Why did Yemeni coffee become world-famous under the name ''Mocha''?*
   - Because it was historically traded and shipped from the ancient Yemeni port city of Al-Makha (Mocha).

## 2. True or False Tasks:
1. *Mountain terraces are a modern invention in Yemen.* $	o$ **FALSE** (They date back thousands of years).
2. *Cotton is grown on steep mountain summits.* $	o$ **FALSE** (Cotton is cultivated on the warm coastal plains of Abyan and Tihama).
3. *Excessive well-drilling is depleting groundwater tables.* $	o$ **TRUE**.', 'Workbook 4.3, Agriculture in Yemen, mountain terraces, spate irrigation, Mocha coffee, soil erosion', 1);

    -- Lesson 4: WB Lesson 4.4: Passive voice in processes drills (تمارين المبني للمجهول في العمليات)
    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'WB Lesson 4.4: Passive voice in processes drills (تمارين المبني للمجهول في العمليات)', 'To solve Workbook drills transforming active procedural descriptions into the passive voice (is/are + V3) across industrial and agricultural workflows.', '# Workbook Unit 4 - Lesson 4.4: Passive Voice in Processes Drills

## 1. Transforming Active Sentences into Present Passive:
Rewrite the sentences in the passive voice:
1. *Farmers pick the ripe coffee berries by hand.*
   - $	o$ *The ripe coffee berries **are picked** by hand.*
2. *Machines sort the olives according to size.*
   - $	o$ *The olives **are sorted** according to size.*
3. *Workers wash the fresh tea leaves in cold water.*
   - $	o$ *The fresh tea leaves **are washed** in cold water.*
4. *Technicians inspect every car engine before delivery.*
   - $	o$ *Every car engine **is inspected** before delivery.*
5. *They pack the dates into airtight cardboard boxes.*
   - $	o$ *The dates **are packed** into airtight cardboard boxes.*

## 2. Modal Passive Drills:
Complete using *must be / should be / can be + Past Participle*:
1. *The fresh milk (pasteurize) before bottling.*
   - $	o$ *The fresh milk **must be pasteurized** before bottling.*
2. *The chemical waste (not / dump) into the river.*
   - $	o$ *The chemical waste **must not be dumped** into the river.*
3. *Glass bottles (recycle) to save energy.*
   - $	o$ *Glass bottles **can be recycled** to save energy.*', 4, true)
    RETURNING id INTO v_lesson_id;

    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'grammar', 'Present Simple Passive Drills', 'Conversions from active to passive in manufacturing, harvesting, and packaging.', 1, true);
    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'grammar', 'Modal Passive Operational Rules', 'must be done, should be checked, can be stored.', 2, true);
    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'Converting Active Process', 'Change to passive: ''They harvest the wheat in early summer.''', 'The wheat is harvested in early summer.', 'Singular uncountable subject ''The wheat'' takes ''is'' + past participle ''harvested''.', 'easy', 1, true);
    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'In modern factories, the empty bottles _______ by automated laser sensors before filling.', '["are inspected", "is inspected", "inspect", "inspected"]'::jsonb, '"are inspected"'::jsonb, 'Plural subject ''the empty bottles'' requires ''are inspected'' in the present passive.', 'easy', 1, true);
    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc2_id, v_lesson_id, 1, '# Workbook Unit 4 - Lesson 4.4: Passive Voice in Processes Drills

## 1. Transforming Active Sentences into Present Passive:
Rewrite the sentences in the passive voice:
1. *Farmers pick the ripe coffee berries by hand.*
   - $	o$ *The ripe coffee berries **are picked** by hand.*
2. *Machines sort the olives according to size.*
   - $	o$ *The olives **are sorted** according to size.*
3. *Workers wash the fresh tea leaves in cold water.*
   - $	o$ *The fresh tea leaves **are washed** in cold water.*
4. *Technicians inspect every car engine before delivery.*
   - $	o$ *Every car engine **is inspected** before delivery.*
5. *They pack the dates into airtight cardboard boxes.*
   - $	o$ *The dates **are packed** into airtight cardboard boxes.*

## 2. Modal Passive Drills:
Complete using *must be / should be / can be + Past Participle*:
1. *The fresh milk (pasteurize) before bottling.*
   - $	o$ *The fresh milk **must be pasteurized** before bottling.*
2. *The chemical waste (not / dump) into the river.*
   - $	o$ *The chemical waste **must not be dumped** into the river.*
3. *Glass bottles (recycle) to save energy.*
   - $	o$ *Glass bottles **can be recycled** to save energy.*', 'Workbook Language review 7, passive voice drills, is harvested, are washed, must be pasteurized', 1);

    -- Lesson 5: WB Lesson 4.5: Word formation worksheets (أوراق عمل اشتقاق الكلمات والسوابق واللواحق)
    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'WB Lesson 4.5: Word formation worksheets (أوراق عمل اشتقاق الكلمات والسوابق واللواحق)', 'To solve Workbook tasks adding negative prefixes (un-, dis-, im-, in-) and nominal/adjectival suffixes (-tion, -ment, -able, -ful) to root words.', '# Workbook Unit 4 - Lesson 4.5: Word Formation Worksheets

## 1. Prefix Gap-Filling Exercises:
Add the correct negative prefix (*un-, dis-, im-, in-, il-, ir-*) to form antonyms:
1. *patient* $	o$ **impatient** (غير صبور)
2. *polite* $	o$ **impolite** (غير مهذب)
3. *possible* $	o$ **impossible** (مستحيل)
4. *tidy* $	o$ **untidy** (غير مرتب)
5. *certain* $	o$ **uncertain** (غير مؤكد)
6. *agree* $	o$ **disagree** (يعترض / لا يوافق)
7. *appear* $	o$ **disappear** (يختفي)
8. *legal* $	o$ **illegal** (غير قانوني)
9. *regular* $	o$ **irregular** (غير منتظم)
10. *accurate* $	o$ **inaccurate** (غير دقيق)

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
| wash | -able | **washable** (adj) |', 5, true)
    RETURNING id INTO v_lesson_id;

    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'vocabulary', 'Negative Prefix Application Drills', 'Pairing root words with un-, dis-, im-, in-, il-, and ir-.', 1, true);
    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'vocabulary', 'Derivational Suffix Synthesis', 'Constructing nouns and adjectives using -tion, -ment, -ness, and -able.', 2, true);
    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'Forming Opposites with Prefixes', 'What is the opposite of ''responsible'' using a negative prefix?', 'irresponsible (غير مسؤول).', 'Words beginning with ''r'' take the prefix ''ir-''.', 'easy', 1, true);
    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'The correct negative form of the adjective ''patient'' is:', '["impatient", "unpatient", "dispatient", "inpatient"]'::jsonb, '"impatient"'::jsonb, 'Words starting with ''p'' generally take the prefix ''im-''.', 'easy', 1, true);
    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc2_id, v_lesson_id, 1, '# Workbook Unit 4 - Lesson 4.5: Word Formation Worksheets

## 1. Prefix Gap-Filling Exercises:
Add the correct negative prefix (*un-, dis-, im-, in-, il-, ir-*) to form antonyms:
1. *patient* $	o$ **impatient** (غير صبور)
2. *polite* $	o$ **impolite** (غير مهذب)
3. *possible* $	o$ **impossible** (مستحيل)
4. *tidy* $	o$ **untidy** (غير مرتب)
5. *certain* $	o$ **uncertain** (غير مؤكد)
6. *agree* $	o$ **disagree** (يعترض / لا يوافق)
7. *appear* $	o$ **disappear** (يختفي)
8. *legal* $	o$ **illegal** (غير قانوني)
9. *regular* $	o$ **irregular** (غير منتظم)
10. *accurate* $	o$ **inaccurate** (غير دقيق)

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
| wash | -able | **washable** (adj) |', 'Workbook 4.5, word formation, prefixes, suffixes, impatient, pollution, development, irregular', 1);

    -- Lesson 6: WB Lesson 4.6: Charts and diagrams analysis worksheets (تمارين تحليل الرسوم البيانية والجداول)
    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'WB Lesson 4.6: Charts and diagrams analysis worksheets (تمارين تحليل الرسوم البيانية والجداول)', 'To practice writing statistical descriptions of graphs and charts, using trend vocabulary (rose, dropped, fluctuated, reached a peak).', '# Workbook Unit 4 - Lesson 4.6: Charts and Diagrams Analysis Worksheets

## 1. Graph Description Vocabulary Drill:
Match the graph trend line with its descriptive sentence:
1. **Line going steeply upwards:** *Oil production **rose sharply** between May and August.*
2. **Line going steeply downwards:** *The price of cotton **dropped dramatically**.*
3. **Line reaching highest mountain shape:** *The temperature **reached a peak of 42 °C** in July.*
4. **Horizontal flat line:** *Sales **remained steady / leveled off** for six months.*
5. **Zigzag wave line:** *Groundwater levels **fluctuated** depending on rainfall.*

## 2. Reading a Table of Agricultural Exports:
Analyze the data table and answer the queries:
- *In which year was coffee export the highest?* $	o$ 2024.
- *What happened to cotton production between 2020 and 2022?* $	o$ It fell steadily from 50,000 tons to 32,000 tons.
- *Which crop generated the most revenue?* $	o$ Mocha coffee.', 6, true)
    RETURNING id INTO v_lesson_id;

    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'exercise', 'Trend Vocabulary Matching', 'rose sharply, dropped dramatically, peaked, stayed steady, fluctuated.', 1, true);
    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'reading', 'Table Data Extraction', 'Answering statistical questions based on agricultural export figures.', 2, true);
    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'Describing a Sharp Drop', 'Write a sentence describing rainfall falling from 600 mm to 100 mm in one year.', 'Annual rainfall dropped sharply from 600 mm to 100 mm.', '''Dropped sharply'' reflects a dramatic downward trend.', 'easy', 1, true);
    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'When statistical figures on a chart remain flat without rising or falling, they are said to:', '["remain steady", "peak", "plunge", "rocket"]'::jsonb, '"remain steady"'::jsonb, '''Remain steady'' means staying unchanged over time.', 'easy', 1, true);
    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc2_id, v_lesson_id, 1, '# Workbook Unit 4 - Lesson 4.6: Charts and Diagrams Analysis Worksheets

## 1. Graph Description Vocabulary Drill:
Match the graph trend line with its descriptive sentence:
1. **Line going steeply upwards:** *Oil production **rose sharply** between May and August.*
2. **Line going steeply downwards:** *The price of cotton **dropped dramatically**.*
3. **Line reaching highest mountain shape:** *The temperature **reached a peak of 42 °C** in July.*
4. **Horizontal flat line:** *Sales **remained steady / leveled off** for six months.*
5. **Zigzag wave line:** *Groundwater levels **fluctuated** depending on rainfall.*

## 2. Reading a Table of Agricultural Exports:
Analyze the data table and answer the queries:
- *In which year was coffee export the highest?* $	o$ 2024.
- *What happened to cotton production between 2020 and 2022?* $	o$ It fell steadily from 50,000 tons to 32,000 tons.
- *Which crop generated the most revenue?* $	o$ Mocha coffee.', 'Workbook 4.6, charts and diagrams, rose sharply, dropped, peak, remain steady, trend vocabulary', 1);

    -- Lesson 7: WB Lesson 4.7: Cause and effect sentence combining drills (تمارين ربط جمل السبب والنتيجة)
    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'WB Lesson 4.7: Cause and effect sentence combining drills (تمارين ربط جمل السبب والنتيجة)', 'To solve Workbook sentence combination drills converting between ''because'' (clause) and ''because of / due to'' (noun phrase), and using ''therefore''.', '# Workbook Unit 4 - Lesson 4.7: Cause and Effect Combining Drills

## 1. Converting ''because'' to ''because of / due to'':
Rewrite the sentence using *because of* or *due to*:
1. *The match was cancelled because it rained heavily.*
   - $	o$ *The match was cancelled **because of heavy rain**.*
2. *He failed his driving test because he was nervous.*
   - $	o$ *He failed his driving test **due to his nervousness**.*
3. *The road was blocked because a boulder fell.*
   - $	o$ *The road was blocked **owing to a fallen boulder**.*
4. *They arrived late because the traffic was congested.*
   - $	o$ *They arrived late **because of traffic congestion**.*

## 2. Using ''therefore'' and ''consequently'':
Join the sentences using *therefore*:
1. *Tariq trained diligently every day. He won the national running medal.*
   - $	o$ *Tariq trained diligently every day; **therefore**, he won the national running medal.*
2. *Water was extremely scarce in the village. Farmers had to reduce their crop acreage.*
   - $	o$ *Water was extremely scarce in the village. **Consequently**, farmers had to reduce their crop acreage.*', 7, true)
    RETURNING id INTO v_lesson_id;

    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'grammar', 'Nominalization Transformation Drills', 'Converting subordinate because-clauses into noun phrases after because of and due to.', 1, true);
    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'exercise', 'Consecutive Result Linking', 'Practice connecting independent clauses with therefore, consequently, and as a result.', 2, true);
    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'Transforming Causal Clauses', 'Rewrite using ''due to'': ''The airport was closed because the weather was stormy.''', 'The airport was closed due to the stormy weather.', '''the weather was stormy'' converts to the noun phrase ''the stormy weather''.', 'medium', 1, true);
    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'The mountain pass was closed for three days _______ the severe snowstorm.', '["due to", "because", "since", "as"]'::jsonb, '"due to"'::jsonb, '''the severe snowstorm'' is a noun phrase, requiring ''due to'' (not ''because'').', 'easy', 1, true);
    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc2_id, v_lesson_id, 1, '# Workbook Unit 4 - Lesson 4.7: Cause and Effect Combining Drills

## 1. Converting ''because'' to ''because of / due to'':
Rewrite the sentence using *because of* or *due to*:
1. *The match was cancelled because it rained heavily.*
   - $	o$ *The match was cancelled **because of heavy rain**.*
2. *He failed his driving test because he was nervous.*
   - $	o$ *He failed his driving test **due to his nervousness**.*
3. *The road was blocked because a boulder fell.*
   - $	o$ *The road was blocked **owing to a fallen boulder**.*
4. *They arrived late because the traffic was congested.*
   - $	o$ *They arrived late **because of traffic congestion**.*

## 2. Using ''therefore'' and ''consequently'':
Join the sentences using *therefore*:
1. *Tariq trained diligently every day. He won the national running medal.*
   - $	o$ *Tariq trained diligently every day; **therefore**, he won the national running medal.*
2. *Water was extremely scarce in the village. Farmers had to reduce their crop acreage.*
   - $	o$ *Water was extremely scarce in the village. **Consequently**, farmers had to reduce their crop acreage.*', 'Workbook Language review 8, cause and effect drills, due to, because of, therefore, nominalization', 1);

    -- Lesson 8: WB Lesson 4.8: Frozen peas flowchart worksheets (أنشطة مخطط تجميد البازلاء صناعياً)
    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'WB Lesson 4.8: Frozen peas flowchart worksheets (أنشطة مخطط تجميد البازلاء صناعياً)', 'To analyze the multi-stage industrial food freezing flowchart, sequence the manufacturing stages, and answer technical comprehension questions.', '# Workbook Unit 4 - Lesson 4.8: Frozen Peas Flowchart Worksheets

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
  - Natural plant enzymes would remain active, causing discoloration, sour taste, and nutritional breakdown.', 8, true)
    RETURNING id INTO v_lesson_id;

    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'exercise', 'Flowchart Procedural Sequencing', 'Arranging the 7 discrete manufacturing and freezing stages in logical chronological order.', 1, true);
    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'science', 'Biochemical Food Preservation Mechanics', 'Enzyme denaturation, thermal shock, and IQF crystallization dynamics.', 2, true);
    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'Identifying Freezing Temperature', 'At what temperature are individual peas flash-frozen in the IQF blast tunnel?', 'At -30 °C.', 'Cryogenic air at -30 °C freezes individual peas within minutes.', 'easy', 1, true);
    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'What is the biological reason for blanching green peas in steam before freezing?', '["To destroy enzymes that spoil flavor and color", "To make them grow bigger", "To add sugar to the peas", "To turn them blue"]'::jsonb, '"To destroy enzymes that spoil flavor and color"'::jsonb, 'Blanching inactivates spoilage enzymes.', 'easy', 1, true);
    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc2_id, v_lesson_id, 1, '# Workbook Unit 4 - Lesson 4.8: Frozen Peas Flowchart Worksheets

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
  - Natural plant enzymes would remain active, causing discoloration, sour taste, and nutritional breakdown.', 'Workbook 4.8, frozen peas, flowchart, blanching, IQF, -30 C, destroy enzymes', 1);

    -- Lesson 9: WB Lesson 4.9: Reader 4 practice worksheets: Calligraphy & Combustion (أنشطة القراءة الإثرائية: الخط العربي ومحرك السيارة)
    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'WB Lesson 4.9: Reader 4 practice worksheets: Calligraphy & Combustion (أنشطة القراءة الإثرائية: الخط العربي ومحرك السيارة)', 'To solve Workbook tasks classifying Islamic calligraphic scripts and identifying the four strokes of the internal combustion engine.', '# Workbook Unit 4 - Lesson 4.9: Reader 4 Practice Worksheets

## 1. Calligraphic Scripts Matching Drills:
Match the script with its historical aesthetic characteristics:
1. **Kufic:** *ancient, geometric, angular script with straight horizontal and vertical lines.*
2. **Naskh:** *rounded, elegant, highly legible script standard for the Holy Qur''an and modern printing.*
3. **Thuluth:** *monumental, flowing script with large proportions, used for mosque inscriptions.*
4. **Ruq''ah:** *concise, rapid cursive script designed for everyday personal correspondence.*

## 2. Four-Stroke Engine Cycle Matching:
Match the stroke name with the piston action:
1. **Intake Stroke:** *piston moves down; intake valve opens; air-fuel vapor enters cylinder.*
2. **Compression Stroke:** *both valves close; piston moves up; compresses air-fuel mixture.*
3. **Power Stroke:** *spark plug fires; burning gas expands violently; forces piston down.*
4. **Exhaust Stroke:** *exhaust valve opens; piston moves up; expels burned exhaust fumes.*', 9, true)
    RETURNING id INTO v_lesson_id;

    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'art', 'Calligraphic Script Taxonomy', 'Matching aesthetic features of Kufic, Naskh, Thuluth, and Ruq''ah.', 1, true);
    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'science', 'Thermodynamic Stroke Sequencing', 'Mechanical actions of pistons, valves, and spark plugs across the 4-stroke cycle.', 2, true);
    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'Valve Positions during Compression', 'Are the intake and exhaust valves open or closed during the compression stroke?', 'Both valves are tightly closed.', 'Both valves must be sealed so the piston can compress the fuel mixture.', 'medium', 1, true);
    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'In a four-stroke internal combustion engine, the explosive power that drives the vehicle forward is generated during the:', '["Power stroke", "Intake stroke", "Compression stroke", "Exhaust stroke"]'::jsonb, '"Power stroke"'::jsonb, 'The power stroke (شوط القدرة) provides the driving energy.', 'easy', 1, true);
    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc2_id, v_lesson_id, 1, '# Workbook Unit 4 - Lesson 4.9: Reader 4 Practice Worksheets

## 1. Calligraphic Scripts Matching Drills:
Match the script with its historical aesthetic characteristics:
1. **Kufic:** *ancient, geometric, angular script with straight horizontal and vertical lines.*
2. **Naskh:** *rounded, elegant, highly legible script standard for the Holy Qur''an and modern printing.*
3. **Thuluth:** *monumental, flowing script with large proportions, used for mosque inscriptions.*
4. **Ruq''ah:** *concise, rapid cursive script designed for everyday personal correspondence.*

## 2. Four-Stroke Engine Cycle Matching:
Match the stroke name with the piston action:
1. **Intake Stroke:** *piston moves down; intake valve opens; air-fuel vapor enters cylinder.*
2. **Compression Stroke:** *both valves close; piston moves up; compresses air-fuel mixture.*
3. **Power Stroke:** *spark plug fires; burning gas expands violently; forces piston down.*
4. **Exhaust Stroke:** *exhaust valve opens; piston moves up; expels burned exhaust fumes.*', 'Workbook Reader 4, Arabic calligraphy, Kufic, Naskh, internal combustion engine, power stroke, compression stroke', 1);

    -- Unit 5: Unit 5: Workbook - Working things out (أنشطة وتمارين الاستنتاج وحل الألغاز)
    INSERT INTO units (part_id, title, description, sort_order, is_published)
    VALUES (v_part2_id, 'Unit 5: Workbook - Working things out (أنشطة وتمارين الاستنتاج وحل الألغاز)', 'Workbook exercises for semantic sets and odd-one-out categorization; present deduction modals (must, can''t, might); logic puzzle worksheets; past deduction drills (must have, can''t have); Mary Celeste mystery worksheets; Third Conditional practice; and forensic tracking exercises.', 5, true)
    RETURNING id INTO v_unit_id;

    -- Lesson 1: WB Lesson 5.1: Word sets and odd-one-out drills (تمارين مجموعات الكلمات والكلمة الشاذة)
    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'WB Lesson 5.1: Word sets and odd-one-out drills (تمارين مجموعات الكلمات والكلمة الشاذة)', 'To solve Workbook tasks categorizing words into semantic families and identifying the odd word out with logical justifications.', '# Workbook Unit 5 - Lesson 5.1: Word Sets and Odd-One-Out Drills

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
- *apple, banana, grape, fig* $	o$ **Fruit**
- *car, bus, train, bicycle* $	o$ **Vehicles / Transport**
- *emerald, ruby, diamond, sapphire* $	o$ **Precious Stones / Gems**
- *cotton, silk, wool, linen* $	o$ **Fabrics / Textiles**', 1, true)
    RETURNING id INTO v_lesson_id;

    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'exercise', 'Odd-One-Out Analytical Drills', '10 categorization tasks requiring explicit semantic justifications.', 1, true);
    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'vocabulary', 'Superordinate Categorization Gloss', 'Classifying lexical items under superordinate conceptual headers.', 2, true);
    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'Justifying the Odd Word', 'Which word is the odd one out: ''fork, spoon, knife, book''? Why?', 'Book. Because fork, spoon, and knife are eating utensils, while a book is for reading.', 'Functional categorization distinguishes utensils from reading material.', 'easy', 1, true);
    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'Which of the following is the odd one out: ''gold, silver, plastic, platinum''?', '["plastic", "gold", "silver", "platinum"]'::jsonb, '"plastic"'::jsonb, 'Plastic is a synthetic polymer, while gold, silver, and platinum are precious metals.', 'easy', 1, true);
    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc2_id, v_lesson_id, 1, '# Workbook Unit 5 - Lesson 5.1: Word Sets and Odd-One-Out Drills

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
- *apple, banana, grape, fig* $	o$ **Fruit**
- *car, bus, train, bicycle* $	o$ **Vehicles / Transport**
- *emerald, ruby, diamond, sapphire* $	o$ **Precious Stones / Gems**
- *cotton, silk, wool, linen* $	o$ **Fabrics / Textiles**', 'Workbook 5.1, word sets, odd one out, semantic classification, superordinate, category', 1);

    -- Lesson 2: WB Lesson 5.2: Present deduction modal worksheets (تمارين الاستنتاج في المضارع)
    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'WB Lesson 5.2: Present deduction modal worksheets (تمارين الاستنتاج في المضارع)', 'To solve Workbook sentence completion drills using ''must'', ''can''t'', and ''might'' to express logical deduction in present contexts.', '# Workbook Unit 5 - Lesson 5.2: Present Deduction Modal Worksheets

## 1. Choosing Between ''must'', ''can''t'', and ''might'':
Fill in the blanks with *must*, *can''t*, or *might*:
1. *That man is shivering and his teeth are chattering. He **must** be freezing cold.*
2. *Ahmed has lived in London for twenty years. He **must** speak fluent English.*
3. *That woman **can''t** be Bilal''s grandmother; she looks about twenty-five years old!*
4. *Look at that ancient Greek coin. It is in museum condition; it **must** be very valuable.*
5. *Where are my house keys? - I am not sure; they **might** be on the kitchen table, or they **could** be in your jacket pocket.*
6. *He only earns $50 a month, so he **can''t** afford to buy a brand-new Mercedes.*

## 2. Ministerial Rule Reminder:
- Never use *mustn''t* for negative deduction!
- Always choose **can''t** for logical impossibility in English exams.', 2, true)
    RETURNING id INTO v_lesson_id;

    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'grammar', 'Present Epistemic Modality Practice', 'Drills evaluating positive certainty (must), negative certainty (can''t), and uncertainty (might).', 1, true);
    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'exercise', 'Contextual Deduction Inferences', 'Analyzing real-world circumstantial evidence to reach valid modal deductions.', 2, true);
    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'Expressing Impossible Deduction', 'Ali has broken both his legs. Choose must/can''t: ''He _______ play in tomorrow''s football final.''', 'He **can''t** play in tomorrow''s football final.', 'Two broken legs make playing football logically impossible.', 'easy', 1, true);
    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'Hassan has been working in the desert sun without water for 6 hours. He _______ be extremely thirsty.', '["must", "can''t", "mightn''t", "shouldn''t"]'::jsonb, '"must"'::jsonb, '''Must'' expresses logical certainty based on obvious physical conditions.', 'easy', 1, true);
    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc2_id, v_lesson_id, 1, '# Workbook Unit 5 - Lesson 5.2: Present Deduction Modal Worksheets

## 1. Choosing Between ''must'', ''can''t'', and ''might'':
Fill in the blanks with *must*, *can''t*, or *might*:
1. *That man is shivering and his teeth are chattering. He **must** be freezing cold.*
2. *Ahmed has lived in London for twenty years. He **must** speak fluent English.*
3. *That woman **can''t** be Bilal''s grandmother; she looks about twenty-five years old!*
4. *Look at that ancient Greek coin. It is in museum condition; it **must** be very valuable.*
5. *Where are my house keys? - I am not sure; they **might** be on the kitchen table, or they **could** be in your jacket pocket.*
6. *He only earns $50 a month, so he **can''t** afford to buy a brand-new Mercedes.*

## 2. Ministerial Rule Reminder:
- Never use *mustn''t* for negative deduction!
- Always choose **can''t** for logical impossibility in English exams.', 'Workbook 5.2, modals of deduction, must be, can''t be, might be, logical certainty, present deduction', 1);

    -- Lesson 3: WB Lesson 5.3: Logic puzzles and riddles worksheets (أنشطة حل الألغاز المنطقية)
    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'WB Lesson 5.3: Logic puzzles and riddles worksheets (أنشطة حل الألغاز المنطقية)', 'To solve matrix logic grids, eliminate false assumptions, and formulate step-by-step deductive proofs in English.', '# Workbook Unit 5 - Lesson 5.3: Logic Puzzles and Riddles Worksheets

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
- *Riddle:* What becomes wetter the more it dries? $	o$ **A towel**.
- *Riddle:* What has an eye but cannot see anything? $	o$ **A needle** (or a hurricane).', 3, true)
    RETURNING id INTO v_lesson_id;

    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'exercise', 'Grid Elimination Method', 'Step-by-step deductive matrix resolving three-variable logic dilemmas.', 1, true);
    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'vocabulary', 'Language of Logical Proof', 'if and only if, by elimination, leads to the conclusion, consistent with.', 2, true);
    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'Solving a Word Riddle', 'What runs all day long but never walks, has a mouth but never talks?', 'A river.', 'A river has a current that ''runs'' and an opening called a ''mouth''.', 'easy', 1, true);
    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'In the Three Doctors logic puzzle, who is the pediatrician working on the 1st floor?', '["Dr. Khalid", "Dr. Saleh", "Dr. Mona", "Dr. Ahmed"]'::jsonb, '"Dr. Khalid"'::jsonb, 'By logical elimination, Dr. Khalid works as pediatrician on the 1st floor.', 'medium', 1, true);
    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc2_id, v_lesson_id, 1, '# Workbook Unit 5 - Lesson 5.3: Logic Puzzles and Riddles Worksheets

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
- *Riddle:* What becomes wetter the more it dries? $	o$ **A towel**.
- *Riddle:* What has an eye but cannot see anything? $	o$ **A needle** (or a hurricane).', 'Workbook 5.3, logic puzzles, riddles, three doctors, elimination method, deduction matrix', 1);

    -- Lesson 4: WB Lesson 5.4: Past deduction modal drills (تمارين الاستنتاج في الماضي)
    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'WB Lesson 5.4: Past deduction modal drills (تمارين الاستنتاج في الماضي)', 'To solve Workbook sentence completion and transformation drills using ''must have + V3'', ''can''t have + V3'', and ''might have + V3''.', '# Workbook Unit 5 - Lesson 5.4: Past Deduction Modal Drills

## 1. Past Deduction Drills:
Complete using *must have*, *can''t have*, or *might have* + past participle:
1. *The kitchen window was smashed from the outside. The burglar **must have broken** (break) in through it.*
2. *Ali was in Sana''a all day yesterday. You **can''t have seen** (see) him in Aden!*
3. *She did not answer my call last night. She **might have been** (be) asleep, or she **could have forgotten** her phone at work.*
4. *The ancient temple was built from giant 50-ton granite blocks. The builders **must have used** (use) ingenious engineering systems.*
5. *He drove 1,000 km across the desert without resting. He **must have been** (be) exhausted when he arrived.*
6. *The letter arrived in my mailbox without a postmark stamp. Someone **must have delivered** (deliver) it by hand.*

## 2. Transformation Drills:
- *I am sure he worked hard.* $	o$ *He **must have worked** hard.*
- *It is impossible that they stole the car.* $	o$ *They **can''t have stolen** the car.*
- *Perhaps she missed the bus.* $	o$ *She **might have missed** the bus.*', 4, true)
    RETURNING id INTO v_lesson_id;

    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'grammar', 'Past Modals of Deduction Formation', 'Formulaic structures: must have V3 (certain +), can''t have V3 (certain -), might have V3 (possible).', 1, true);
    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'exercise', 'Certainty Transformation Tasks', 'Converting ''I am sure / It is impossible / Perhaps'' into corresponding modal auxiliaries.', 2, true);
    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'Converting Certainty to Past Modal', 'Rewrite: ''I am certain that the fire was started by an electrical short circuit.''', 'The fire must have been started by an electrical short circuit.', '''I am certain'' + past event converts to ''must have been''.', 'medium', 1, true);
    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'The streets are covered in white snow this morning. It _______ heavily during the night.', '["must have snowed", "can''t have snowed", "should snow", "might not snow"]'::jsonb, '"must have snowed"'::jsonb, 'Visible snow on the ground provides clear proof that it ''must have snowed''.', 'easy', 1, true);
    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc2_id, v_lesson_id, 1, '# Workbook Unit 5 - Lesson 5.4: Past Deduction Modal Drills

## 1. Past Deduction Drills:
Complete using *must have*, *can''t have*, or *might have* + past participle:
1. *The kitchen window was smashed from the outside. The burglar **must have broken** (break) in through it.*
2. *Ali was in Sana''a all day yesterday. You **can''t have seen** (see) him in Aden!*
3. *She did not answer my call last night. She **might have been** (be) asleep, or she **could have forgotten** her phone at work.*
4. *The ancient temple was built from giant 50-ton granite blocks. The builders **must have used** (use) ingenious engineering systems.*
5. *He drove 1,000 km across the desert without resting. He **must have been** (be) exhausted when he arrived.*
6. *The letter arrived in my mailbox without a postmark stamp. Someone **must have delivered** (deliver) it by hand.*

## 2. Transformation Drills:
- *I am sure he worked hard.* $	o$ *He **must have worked** hard.*
- *It is impossible that they stole the car.* $	o$ *They **can''t have stolen** the car.*
- *Perhaps she missed the bus.* $	o$ *She **might have missed** the bus.*', 'Workbook Language review 9, must have been, can''t have seen, might have left, past deduction drills', 1);

    -- Lesson 5: WB Lesson 5.5: Mary Celeste evidence worksheets (أنشطة فحص أدلة سفينة ماري سيلست)
    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'WB Lesson 5.5: Mary Celeste evidence worksheets (أنشطة فحص أدلة سفينة ماري سيلست)', 'To review the physical clues found aboard the abandoned ship Mary Celeste, classify facts from rumors, and complete reading charts.', '# Workbook Unit 5 - Lesson 5.5: Mary Celeste Evidence Worksheets

## 1. Classifying Facts vs Myths:
Mark each statement as **FACT** (documented by Dei Gratia boarding crew) or **MYTH**:
1. *The ship was completely deserted when found on Dec 4, 1872.* $	o$ **FACT**.
2. *Cups of hot tea and warm food were still on the cabin table.* $	o$ **MYTH** (Invented later in fictional stories; food was raw in storage).
3. *The cargo of 1,701 barrels of alcohol was intact, but 9 were empty.* $	o$ **FACT**.
4. *The ship''s lifeboat and navigation instruments were missing.* $	o$ **FACT**.
5. *There were bloodstains on the captain''s bed.* $	o$ **MYTH** (The ship was in orderly condition with no sign of violence).
6. *The last logbook entry was dated Nov 25, 1872.* $	o$ **FACT**.

## 2. Evidence Synthesis:
- If food and water for 6 months remained, why leave?
- If the ship was not sinking, why abandon it in a small lifeboat?', 5, true)
    RETURNING id INTO v_lesson_id;

    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'reading', 'Forensic Historical Fact Verification', 'Separating genuine naval court testimony from sensational literary legends.', 1, true);
    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'exercise', 'Maritime Evidence Matrix', 'Categorizing physical findings: cargo, logbook, galley, rigging, and lifeboat.', 2, true);
    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'Identifying Fictional Embellishments', 'Is the popular story about warm food on the table of the Mary Celeste historical fact?', 'No, it is a fictional myth; official naval records prove all food was stored away uncooked.', 'Sir Arthur Conan Doyle and journalists popularized fictional additions.', 'medium', 1, true);
    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'What critical survival craft was missing from the Mary Celeste when it was found drifting?', '["Its single lifeboat", "The ship''s anchor", "The main mast", "The cargo crane"]'::jsonb, '"Its single lifeboat"'::jsonb, 'The ship''s single lifeboat was gone, proving the crew abandoned ship intentionally.', 'easy', 1, true);
    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc2_id, v_lesson_id, 1, '# Workbook Unit 5 - Lesson 5.5: Mary Celeste Evidence Worksheets

## 1. Classifying Facts vs Myths:
Mark each statement as **FACT** (documented by Dei Gratia boarding crew) or **MYTH**:
1. *The ship was completely deserted when found on Dec 4, 1872.* $	o$ **FACT**.
2. *Cups of hot tea and warm food were still on the cabin table.* $	o$ **MYTH** (Invented later in fictional stories; food was raw in storage).
3. *The cargo of 1,701 barrels of alcohol was intact, but 9 were empty.* $	o$ **FACT**.
4. *The ship''s lifeboat and navigation instruments were missing.* $	o$ **FACT**.
5. *There were bloodstains on the captain''s bed.* $	o$ **MYTH** (The ship was in orderly condition with no sign of violence).
6. *The last logbook entry was dated Nov 25, 1872.* $	o$ **FACT**.

## 2. Evidence Synthesis:
- If food and water for 6 months remained, why leave?
- If the ship was not sinking, why abandon it in a small lifeboat?', 'Workbook 5.5, Mary Celeste evidence, fact vs myth, 1701 barrels, missing lifeboat, logbook', 1);

    -- Lesson 6: WB Lesson 5.6: Hypotheses and deduction essays (ورشة صياغة الفرضيات الاستنتاجية)
    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'WB Lesson 5.6: Hypotheses and deduction essays (ورشة صياغة الفرضيات الاستنتاجية)', 'To formulate structured deductive arguments explaining the Mary Celeste enigma using ''must have'', ''might have'', and ''could have''.', '# Workbook Unit 5 - Lesson 5.6: Hypotheses and Deduction Essays

## 1. Structuring an Explanatory Deductive Argument:
Write a paragraph evaluating the **Alcohol Vapor Explosion Theory**:
- *Opening Claim:* The most scientifically plausible explanation involves the cargo of industrial alcohol.
- *Evidence:* Nine barrels were found empty in the hold.
- *Deduction 1:* Fumes from the leaking barrels **must have accumulated** in the poorly ventilated hold during warm weather.
- *Deduction 2:* A friction spark or pressure build-up **might have caused** a harmless chemical rumble that blew the hatch covers off.
- *Deduction 3:* Captain Briggs **must have panicked**, fearing the whole ship was about to explode into flames.
- *Deduction 4:* He **must have ordered** his family and crew into the lifeboat, intending to trail behind the ship on a long rope until the danger passed.
- *Conclusion:* A sudden ocean squall **could have broken** the rope, separating the lifeboat from the drifting vessel.', 6, true)
    RETURNING id INTO v_lesson_id;

    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'writing', 'Deductive Essay Framework', 'Integrating observational evidence with modal deduction auxiliaries to support a historical thesis.', 1, true);
    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'grammar', 'Logical Cause-and-Effect Linkers', 'This suggests that, Consequently, This strongly implies, Therefore.', 2, true);
    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'Refuting the Piracy Theory', 'Write two sentences refuting the theory that pirates attacked the Mary Celeste.', 'Pirates can''t have attacked the Mary Celeste because nothing was stolen from the cargo or personal cabins. Furthermore, there were no signs of fighting or bloodshed.', 'Uses ''can''t have attacked'' with physical evidence.', 'medium', 1, true);
    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'Which sentence correctly explains why mutiny was ruled out in the Mary Celeste case?', '["Mutiny can''t have occurred because Captain Briggs was known as a fair and respected leader.", "Mutiny must have occurred because all crew members were pirates.", "Mutiny should happen on every ship.", "Mutiny will occur tomorrow."]'::jsonb, '"Mutiny can''t have occurred because Captain Briggs was known as a fair and respected leader."'::jsonb, 'Logical deduction ruling out mutiny based on character evidence.', 'medium', 1, true);
    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc2_id, v_lesson_id, 1, '# Workbook Unit 5 - Lesson 5.6: Hypotheses and Deduction Essays

## 1. Structuring an Explanatory Deductive Argument:
Write a paragraph evaluating the **Alcohol Vapor Explosion Theory**:
- *Opening Claim:* The most scientifically plausible explanation involves the cargo of industrial alcohol.
- *Evidence:* Nine barrels were found empty in the hold.
- *Deduction 1:* Fumes from the leaking barrels **must have accumulated** in the poorly ventilated hold during warm weather.
- *Deduction 2:* A friction spark or pressure build-up **might have caused** a harmless chemical rumble that blew the hatch covers off.
- *Deduction 3:* Captain Briggs **must have panicked**, fearing the whole ship was about to explode into flames.
- *Deduction 4:* He **must have ordered** his family and crew into the lifeboat, intending to trail behind the ship on a long rope until the danger passed.
- *Conclusion:* A sudden ocean squall **could have broken** the rope, separating the lifeboat from the drifting vessel.', 'Workbook 5.6, hypotheses, alcohol vapor explosion, must have panicked, broken towline, deduction essay', 1);

    -- Lesson 7: WB Lesson 5.7: Third conditional sentence drills (تمارين النوع الشرطي الثالث)
    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'WB Lesson 5.7: Third conditional sentence drills (تمارين النوع الشرطي الثالث)', 'To solve Workbook drills completing and transforming Third Conditional sentences (`If + had + V3, would have + V3`) for past counterfactual situations.', '# Workbook Unit 5 - Lesson 5.7: Third Conditional Sentence Drills

## 1. Third Conditional Gap-Filling Exercises:
Put the verbs in brackets into the correct Third Conditional form:
1. *If the towline **had not broken** (not / break), the crew **would have boarded** (board) the ship again safely.*
2. *If Captain Briggs **had known** (know) the alcohol would not burn, he **would not have abandoned** (not / abandon) his ship.*
3. *If Ahmed **had studied** (study) harder last semester, he **would have passed** (pass) his mathematics test.*
4. *We **would have arrived** (arrive) on time if our flight **had not been** (not / be) delayed by fog.*
5. *If you **had told** (tell) me about the meeting yesterday, I **would have attended** (attend).*

## 2. Inverting Third Conditionals (Eliminating ''If''):
In formal literary English, ''Had'' can be fronted without ''if'':
- *If he had known the danger...* $	o$ ***Had he known** the danger, he would have stayed.*
- *If they had received help...* $	o$ ***Had they received** help, they would have survived.*', 7, true)
    RETURNING id INTO v_lesson_id;

    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'grammar', 'Past Counterfactual Clause Completion', 'Formulaic pairing of past perfect (had + V3) and conditional perfect (would have + V3).', 1, true);
    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'grammar', 'Literary Inversion with ''Had'' Sentence-Initial', 'Replacing ''If + subject + had'' with ''Had + subject + V3''.', 2, true);
    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'Third Conditional Inversion', 'Invert without ''if'': ''If the doctor had arrived earlier, the patient would have survived.''', 'Had the doctor arrived earlier, the patient would have survived.', 'Fronting ''Had'' eliminates ''if'' in formal registers.', 'hard', 1, true);
    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'If the weather _______ so stormy that fateful night, the lifeboat would have reached the Azores islands.', '["had not been", "was not", "is not", "would not be"]'::jsonb, '"had not been"'::jsonb, 'The main clause has ''would have reached'', requiring Past Perfect ''had not been'' in the if-clause.', 'hard', 1, true);
    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc2_id, v_lesson_id, 1, '# Workbook Unit 5 - Lesson 5.7: Third Conditional Sentence Drills

## 1. Third Conditional Gap-Filling Exercises:
Put the verbs in brackets into the correct Third Conditional form:
1. *If the towline **had not broken** (not / break), the crew **would have boarded** (board) the ship again safely.*
2. *If Captain Briggs **had known** (know) the alcohol would not burn, he **would not have abandoned** (not / abandon) his ship.*
3. *If Ahmed **had studied** (study) harder last semester, he **would have passed** (pass) his mathematics test.*
4. *We **would have arrived** (arrive) on time if our flight **had not been** (not / be) delayed by fog.*
5. *If you **had told** (tell) me about the meeting yesterday, I **would have attended** (attend).*

## 2. Inverting Third Conditionals (Eliminating ''If''):
In formal literary English, ''Had'' can be fronted without ''if'':
- *If he had known the danger...* $	o$ ***Had he known** the danger, he would have stayed.*
- *If they had received help...* $	o$ ***Had they received** help, they would have survived.*', 'Workbook Language review 10, Third conditional drills, had studied, would have passed, had he known', 1);

    -- Lesson 8: WB Lesson 5.8: Forensic tracking reasoning worksheets (تمارين الاستدلال على الآثار)
    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'WB Lesson 5.8: Forensic tracking reasoning worksheets (تمارين الاستدلال على الآثار)', 'To deduce chronological events, speeds, weights, and physical actions from footprint and wheel track diagrams in Workbook 5.8.', '# Workbook Unit 5 - Lesson 5.8: Forensic Tracking Reasoning Worksheets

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
  - *He **can''t have been** riding slowly because of the sharp skid marks.*', 8, true)
    RETURNING id INTO v_lesson_id;

    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'exercise', 'Forensic Print Identification', 'Deducing walking vs running, carrying burdens, and movement directions from diagrams.', 1, true);
    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'grammar', 'Investigative Past Deduction Integration', 'Writing coherent forensic conclusions using must have, could have, and can''t have.', 2, true);
    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'Deducing Pace from Tracks', 'What evidence in footprint tracks proves that a person suddenly changed from walking to running?', 'The stride length widened significantly and the toe impressions became much deeper.', 'Running lengthens the stride and concentrates weight on the toes.', 'easy', 1, true);
    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'Very deep footprint indentations with short strides in soft sand typically prove that the walker was:', '["carrying a heavy burden", "running very fast", "riding a bicycle", "jumping in the air"]'::jsonb, '"carrying a heavy burden"'::jsonb, 'A heavy burden presses the feet deep into the sand without lengthening the stride.', 'easy', 1, true);
    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc2_id, v_lesson_id, 1, '# Workbook Unit 5 - Lesson 5.8: Forensic Tracking Reasoning Worksheets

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
  - *He **can''t have been** riding slowly because of the sharp skid marks.*', 'Workbook 5.8, tracks in the sand, forensic tracking, stride length, deep impressions, running', 1);

    -- Lesson 9: WB Lesson 5.9: Reader 5 practice worksheets: Moon & Radiation (أنشطة القراءة الإثرائية: القمر والإشعاع)
    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'WB Lesson 5.9: Reader 5 practice worksheets: Moon & Radiation (أنشطة القراءة الإثرائية: القمر والإشعاع)', 'To solve Workbook tasks on poetic devices (metaphor, simile, personification) and physics questions on lunar gravity and radioactivity types.', '# Workbook Unit 5 - Lesson 5.9: Reader 5 Practice Worksheets

## 1. Poetic Devices Matching:
Match each poetic technique with its definition:
1. **Simile:** *comparing two different things using ''like'' or ''as'' (e.g., ''He fought like a lion'').*
2. **Metaphor:** *describing something as though it were something else directly without ''like'' (e.g., ''The snow was a white blanket over the hill'').*
3. **Personification:** *attributing human feelings or traits to animals, objects, or nature (e.g., ''The cruel sea swallowed the ship'').*
4. **Alliteration:** *repetition of the initial consonant sound in adjacent words (e.g., ''sweet birds sing'').*

## 2. Science of the Moon and Radioactivity Exercises:
- True or False Scientific Statements:
  1. *An astronaut''s mass changes when traveling to the Moon.* $	o$ **FALSE** (Mass is constant; weight changes due to gravity).
  2. *The Moon has violent windstorms.* $	o$ **FALSE** (No atmosphere means no wind).
  3. *Alpha particles can penetrate a thick concrete wall.* $	o$ **FALSE** (Alpha particles are stopped by a sheet of paper).
  4. *Gamma rays are high-energy electromagnetic waves.* $	o$ **TRUE**.
  5. *Radioactive decay occurs randomly in unstable atomic nuclei.* $	o$ **TRUE**.', 9, true)
    RETURNING id INTO v_lesson_id;

    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'literature', 'Poetic Figurative Devices', 'Identification drills for similes, metaphors, personification, and alliteration.', 1, true);
    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'science', 'Nuclear Radiation & Lunar Physics Validation', 'Penetrating power of alpha, beta, and gamma radiation, alongside lunar environmental facts.', 2, true);
    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'Identifying Personification', 'Which literary device is used in: ''The howling wind banged against the wooden door''?', 'Personification.', 'Attributing the human/animal action of ''howling'' to the wind.', 'easy', 1, true);
    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'Which type of nuclear radiation has the highest penetrating ability and requires thick lead or concrete shielding to stop?', '["Gamma rays", "Alpha particles", "Beta particles", "Sound waves"]'::jsonb, '"Gamma rays"'::jsonb, 'Gamma rays are high-energy photons with maximum penetration.', 'easy', 1, true);
    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc2_id, v_lesson_id, 1, '# Workbook Unit 5 - Lesson 5.9: Reader 5 Practice Worksheets

## 1. Poetic Devices Matching:
Match each poetic technique with its definition:
1. **Simile:** *comparing two different things using ''like'' or ''as'' (e.g., ''He fought like a lion'').*
2. **Metaphor:** *describing something as though it were something else directly without ''like'' (e.g., ''The snow was a white blanket over the hill'').*
3. **Personification:** *attributing human feelings or traits to animals, objects, or nature (e.g., ''The cruel sea swallowed the ship'').*
4. **Alliteration:** *repetition of the initial consonant sound in adjacent words (e.g., ''sweet birds sing'').*

## 2. Science of the Moon and Radioactivity Exercises:
- True or False Scientific Statements:
  1. *An astronaut''s mass changes when traveling to the Moon.* $	o$ **FALSE** (Mass is constant; weight changes due to gravity).
  2. *The Moon has violent windstorms.* $	o$ **FALSE** (No atmosphere means no wind).
  3. *Alpha particles can penetrate a thick concrete wall.* $	o$ **FALSE** (Alpha particles are stopped by a sheet of paper).
  4. *Gamma rays are high-energy electromagnetic waves.* $	o$ **TRUE**.
  5. *Radioactive decay occurs randomly in unstable atomic nuclei.* $	o$ **TRUE**.', 'Workbook Reader 5, metaphor, simile, personification, the Moon, gamma rays, alpha particles, penetration', 1);

    -- Unit 6: Unit 6: Workbook - Looking back and Revision (أنشطة الطوارئ ومراجعة المنهج الشاملة)
    INSERT INTO units (part_id, title, description, sort_order, is_published)
    VALUES (v_part2_id, 'Unit 6: Workbook - Looking back and Revision (أنشطة الطوارئ ومراجعة المنهج الشاملة)', 'Workbook exercises for emergency services and first aid; narrative suspense writing workshops; mountain rescue case studies; hospital departments worksheets; public service careers; historical healthcare improvements; ancient Yemeni civilization worksheets; and comprehensive secondary exam revision drills.', 6, true)
    RETURNING id INTO v_unit_id;

    -- Lesson 1: WB Lesson 6.1: Emergency call communication tasks (تمارين الاتصال والإبلاغ عن الطوارئ)
    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'WB Lesson 6.1: Emergency call communication tasks (تمارين الاتصال والإبلاغ عن الطوارئ)', 'To practice drafting and performing realistic emergency telephone dialogues (police, fire, ambulance), communicating location, casualties, and hazards.', '# Workbook Unit 6 - Lesson 6.1: Emergency Call Communication Tasks

## 1. Emergency Dispatch Dialogue Simulation:
Complete the dispatcher-caller dialogue:
- **Operator:** *«Emergency. Which service do you require: Fire, Police, or Ambulance?»*
- **Caller:** *«**Ambulance**, please! It''s urgent!»*
- **Operator:** *«Connecting you to Ambulance Control. What is your exact location?»*
- **Caller:** *«We are on the **Al-Sabeen road near the central fountain in Sana''a**.»*
- **Operator:** *«Can you tell me what has happened?»*
- **Caller:** *«A car has collided with a lamp post. Two passengers are **trapped inside** and one of them is unconscious.»*
- **Operator:** *«Stay calm. An ambulance with paramedics is on its way. Do not move the injured person unless there is immediate danger of fire.»*

## 2. Emergency Information Checklist:
1. Exact address or prominent landmarks.
2. Number of vehicles and casualties involved.
3. Patient condition (conscious, breathing, severe bleeding).
4. Potential hazards (leaking petrol, fallen electrical wires).', 1, true)
    RETURNING id INTO v_lesson_id;

    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'dialogue', 'Emergency Call Dispatch Script', 'Authentic operational telephone protocol for reporting road traffic collisions.', 1, true);
    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'exercise', 'Critical Hazard Assessment', 'Identifying site dangers and prioritizing paramedic interventions.', 2, true);
    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'Communicating Vital Location Details', 'Why is giving landmarks vital when reporting an accident on rural mountain highways?', 'Because rural roads often lack street numbers, so landmarks (bridges, towers, wadis) guide ambulances quickly.', 'Accelerates emergency response time.', 'easy', 1, true);
    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'What is the very first question an emergency telephone operator asks a caller?', '["«Which service do you require?»", "«How old are you?»", "«What is your name?»", "«Where did you go to school?»"]'::jsonb, '"«Which service do you require?»"'::jsonb, 'Ensures immediate routing to Police, Fire, or Ambulance dispatchers.', 'easy', 1, true);
    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc2_id, v_lesson_id, 1, '# Workbook Unit 6 - Lesson 6.1: Emergency Call Communication Tasks

## 1. Emergency Dispatch Dialogue Simulation:
Complete the dispatcher-caller dialogue:
- **Operator:** *«Emergency. Which service do you require: Fire, Police, or Ambulance?»*
- **Caller:** *«**Ambulance**, please! It''s urgent!»*
- **Operator:** *«Connecting you to Ambulance Control. What is your exact location?»*
- **Caller:** *«We are on the **Al-Sabeen road near the central fountain in Sana''a**.»*
- **Operator:** *«Can you tell me what has happened?»*
- **Caller:** *«A car has collided with a lamp post. Two passengers are **trapped inside** and one of them is unconscious.»*
- **Operator:** *«Stay calm. An ambulance with paramedics is on its way. Do not move the injured person unless there is immediate danger of fire.»*

## 2. Emergency Information Checklist:
1. Exact address or prominent landmarks.
2. Number of vehicles and casualties involved.
3. Patient condition (conscious, breathing, severe bleeding).
4. Potential hazards (leaking petrol, fallen electrical wires).', 'Workbook 6.1, emergency call, dispatcher, ambulance, location, casualties, trapped', 1);

    -- Lesson 2: WB Lesson 6.2: Narrative tenses writing workshop (ورشة كتابة القصة والسرد المشوق)
    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'WB Lesson 6.2: Narrative tenses writing workshop (ورشة كتابة القصة والسرد المشوق)', 'To compose a 120-word dramatic narrative integrating Past Continuous, Past Simple, and Past Perfect to tell a survival story from Workbook 6.2.', '# Workbook Unit 6 - Lesson 6.2: Narrative Tenses Writing Workshop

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
- Use variety in reporting verbs (*scrambled, roared, echoed, submerged*).', 2, true)
    RETURNING id INTO v_lesson_id;

    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'writing', 'Dramatic Narrative Essay Model', 'Complete model essay featuring wadi flash flood survival with tense integration.', 1, true);
    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'grammar', 'Pacing & Transition Markers', 'Suddenly, Seconds earlier, Fortunately, By that time, Shivering with cold.', 2, true);
    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'Using Past Perfect in Suspense', 'Why is ''had broken'' used in: ''A flash flood had broken through the dam''?', 'Because the dam wall broke before the hikers heard the roaring sound.', 'Past Perfect establishes anteriority before the main narrative action.', 'medium', 1, true);
    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'In narrative essay writing, which tense is primarily used to set the background atmospheric scene?', '["Past Continuous", "Present Simple", "Future Simple", "Past Perfect"]'::jsonb, '"Past Continuous"'::jsonb, 'The Past Continuous (was/were + -ing) establishes ongoing background scenes.', 'easy', 1, true);
    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc2_id, v_lesson_id, 1, '# Workbook Unit 6 - Lesson 6.2: Narrative Tenses Writing Workshop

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
- Use variety in reporting verbs (*scrambled, roared, echoed, submerged*).', 'Workbook 6.2, narrative writing workshop, flash flood, Past Continuous, Past Perfect, suspense', 1);

    -- Lesson 3: WB Lesson 6.3: Mountain rescue case study worksheets (أنشطة الإنقاذ في جبل كبير)
    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'WB Lesson 6.3: Mountain rescue case study worksheets (أنشطة الإنقاذ في جبل كبير)', 'To solve reading analysis questions, sequence rescue helicopter operations, and evaluate alpine safety measures from Workbook 6.3.', '# Workbook Unit 6 - Lesson 6.3: Mountain Rescue Case Study Worksheets

## 1. Chronological Sequence of the Jebel Kebir Rescue:
1. *Two hikers, Fuad and Hisham, lost their way in thick mountain fog during their descent.*
2. *Fuad slipped on loose stones and fractured his leg on a steep ledge.*
3. *Hisham called emergency mountain rescue on his mobile phone and stayed with his injured friend.*
4. *Mountain rescue alerted the search-and-rescue helicopter squadron.*
5. *The helicopter crew spotted the hikers using thermal imaging infrared cameras in the dark.*
6. *A winchman paramedic was lowered down, immobilized Fuad''s leg in a splint, and strapped him to a stretcher.*
7. *Both hikers were winched up into the aircraft and flown directly to the emergency trauma hospital.*

## 2. Mountain Safety Rules:
- Never hike alone; always go with an experienced guide.
- Check weather forecasts for sudden mountain fog.
- Carry warm thermal clothing, a whistle, a flashlight, and a charged phone.
- If injured, stay where you are; do not try to walk on a fractured limb.', 3, true)
    RETURNING id INTO v_lesson_id;

    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'reading', 'Alpine Evacuation Sequence', 'Step-by-step chronology of search, thermal detection, winching, splinting, and air transport.', 1, true);
    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'vocabulary', 'High-Altitude Safety Principles', 'Guidelines for preventing disorientation, hypothermia, and falls in mountain terrain.', 2, true);
    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'Function of Thermal Imaging', 'How did the rescue helicopter locate the hikers on the dark mountain face?', 'By using thermal imaging cameras that detect body heat in total darkness.', 'Infrared cameras detect human heat signatures against cold rocks.', 'easy', 1, true);
    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'During the mountain rescue at Jebel Kebir, what specialized device was used to immobilize Fuad''s fractured bone?', '["A splint", "A rope", "A compass", "A flashlight"]'::jsonb, '"A splint"'::jsonb, 'A splint (جبيرة) prevents movement of fractured bones.', 'easy', 1, true);
    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc2_id, v_lesson_id, 1, '# Workbook Unit 6 - Lesson 6.3: Mountain Rescue Case Study Worksheets

## 1. Chronological Sequence of the Jebel Kebir Rescue:
1. *Two hikers, Fuad and Hisham, lost their way in thick mountain fog during their descent.*
2. *Fuad slipped on loose stones and fractured his leg on a steep ledge.*
3. *Hisham called emergency mountain rescue on his mobile phone and stayed with his injured friend.*
4. *Mountain rescue alerted the search-and-rescue helicopter squadron.*
5. *The helicopter crew spotted the hikers using thermal imaging infrared cameras in the dark.*
6. *A winchman paramedic was lowered down, immobilized Fuad''s leg in a splint, and strapped him to a stretcher.*
7. *Both hikers were winched up into the aircraft and flown directly to the emergency trauma hospital.*

## 2. Mountain Safety Rules:
- Never hike alone; always go with an experienced guide.
- Check weather forecasts for sudden mountain fog.
- Carry warm thermal clothing, a whistle, a flashlight, and a charged phone.
- If injured, stay where you are; do not try to walk on a fractured limb.', 'Workbook 6.3, Jebel Kebir, mountain rescue, thermal imaging, splint, helicopter winch, alpine safety', 1);

    -- Lesson 4: WB Lesson 6.4: First aid practical worksheets (تمارين الإسعافات الأولية والتطبيق العملي)
    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'WB Lesson 6.4: First aid practical worksheets (تمارين الإسعافات الأولية والتطبيق العملي)', 'To match medical emergency situations with appropriate first aid interventions (recovery position, stopping arterial bleeding, treating burns).', '# Workbook Unit 6 - Lesson 6.4: First Aid Practical Worksheets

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
- **D**anger $	o$ **R**esponse $	o$ **A**irway $	o$ **B**reathing $	o$ **C**irculation.', 4, true)
    RETURNING id INTO v_lesson_id;

    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'exercise', 'First Aid Decision Tree Matching', 'Matching trauma conditions with correct clinical response actions.', 1, true);
    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'science', 'Pathophysiology of Emergency Interventions', 'Airway maintenance, hemostasis through elevation, and thermal dissipation in burns.', 2, true);
    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'Treating a Scald Burn', 'What is the mandatory first aid treatment for a burn caused by boiling tea?', 'Cool the burn immediately under clean, running cold water for 10-20 minutes.', 'Cold water dissipates heat trapped in skin layers.', 'easy', 1, true);
    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'If a person is unconscious but breathing normally after a road accident, you must place them in the:', '["recovery position", "standing position", "sitting position", "upside-down position"]'::jsonb, '"recovery position"'::jsonb, 'The recovery position keeps the airway open and prevents choking.', 'easy', 1, true);
    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc2_id, v_lesson_id, 1, '# Workbook Unit 6 - Lesson 6.4: First Aid Practical Worksheets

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
- **D**anger $	o$ **R**esponse $	o$ **A**irway $	o$ **B**reathing $	o$ **C**irculation.', 'Workbook 6.4, first aid worksheets, recovery position, DR ABC, burns, bleeding, elevate', 1);

    -- Lesson 5: WB Lesson 6.5: Hospital departments worksheets (تمارين أقسام وموظفي المستشفى)
    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'WB Lesson 6.5: Hospital departments worksheets (تمارين أقسام وموظفي المستشفى)', 'To solve Workbook tasks matching medical departments (ICU, A&E, radiology, pharmacy) with their clinical functions and staff titles.', '# Workbook Unit 6 - Lesson 6.5: Hospital Departments Worksheets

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
- **Nurse:** administers bedside patient care, medications, and monitors vital signs.', 5, true)
    RETURNING id INTO v_lesson_id;

    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'vocabulary', 'Clinical Ward Nomenclature', 'A&E, ICU, outpatient, inpatient, radiology, pathology, pharmacy.', 1, true);
    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'exercise', 'Staff Duty Allocation Tasks', 'Matching professional titles with specific clinical duties.', 2, true);
    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'Explaining Triage in A&E', 'What is the purpose of the ''triage'' system in hospital emergency departments?', 'To assess and prioritize incoming patients so that the most critically ill receive treatment first.', 'Prevents delays in life-or-death emergencies.', 'medium', 1, true);
    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'Which hospital department uses X-ray, CT scan, and MRI technology to diagnose internal bone fractures?', '["Radiology", "Catering", "Pharmacy", "Reception"]'::jsonb, '"Radiology"'::jsonb, 'The Radiology department (قسم الأشعة) conducts medical diagnostic imaging.', 'easy', 1, true);
    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc2_id, v_lesson_id, 1, '# Workbook Unit 6 - Lesson 6.5: Hospital Departments Worksheets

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
- **Nurse:** administers bedside patient care, medications, and monitors vital signs.', 'Workbook 6.5, hospital departments, ICU, A&E, radiology, triage, outpatient, surgeon', 1);

    -- Lesson 6: WB Lesson 6.6: Public service careers worksheets (تمارين مهن الخدمة العامة والمجتمعية)
    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'WB Lesson 6.6: Public service careers worksheets (تمارين مهن الخدمة العامة والمجتمعية)', 'To complete career profile worksheets comparing public sector occupations (civil defence, police, nursing) with private corporate employment.', '# Workbook Unit 6 - Lesson 6.6: Public Service Careers Worksheets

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
| **Community Impact** | Direct civic contribution | Economic products & services |', 6, true)
    RETURNING id INTO v_lesson_id;

    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'vocabulary', 'Civil Service Vocabulary Cloze', 'Contextual placement of civil servant, pension, welfare, and civic duty.', 1, true);
    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'reading', 'Public vs Private Sector Comparative Matrix', 'Comparative evaluation of employment motives, security, and salary scales.', 2, true);
    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'Defining Public Service Ethos', 'What is the primary driving motivation for workers entering public service professions?', 'A sense of civic duty and the desire to serve and protect the community.', 'Public service prioritizes social welfare over commercial profit.', 'easy', 1, true);
    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'Services provided by the state for the benefit of all citizens, such as healthcare, education, and sanitation, belong to the:', '["public sector", "private sector", "stock market", "banking sector"]'::jsonb, '"public sector"'::jsonb, 'The public sector (القطاع العام) encompasses state and municipal citizen services.', 'easy', 1, true);
    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc2_id, v_lesson_id, 1, '# Workbook Unit 6 - Lesson 6.6: Public Service Careers Worksheets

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
| **Community Impact** | Direct civic contribution | Economic products & services |', 'Workbook 6.6, public service, civil servant, public sector, civic duty, pension, welfare', 1);

    -- Lesson 7: WB Lesson 6.7: Healthcare development reading worksheets (أنشطة تطور الرعاية الصحية والإحصاء)
    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'WB Lesson 6.7: Healthcare development reading worksheets (أنشطة تطور الرعاية الصحية والإحصاء)', 'To analyze comparative statistical tables, evaluate demographic changes, and calculate life expectancy improvements from Workbook 6.7.', '# Workbook Unit 6 - Lesson 6.7: Healthcare Development Worksheets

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

## 2. Sentence Construction with ''whereas'' and ''while'':
- *In 1950, most rural villages had no access to clean piped water, **whereas** today clean water networks reach almost all communities.*
- *While infectious diseases like malaria were once widespread, they have now been largely brought under control through modern public health programs.*', 7, true)
    RETURNING id INTO v_lesson_id;

    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'reading', 'Longitudinal Demographic Analysis', 'Comparing infant mortality, life expectancy, and hospital bed ratios across decades.', 1, true);
    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'grammar', 'Contrast Connectors in Historical Prose', 'Practicing whereas, while, in contrast to, and compared with.', 2, true);
    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'Calculating Longevity Improvement', 'By approximately how many years did life expectancy increase following healthcare expansion?', 'By approximately 27 to 30 years (from under 45 to over 72).', 'Statistical difference calculated from historical data.', 'medium', 1, true);
    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'The sharp drop in infant mortality rates worldwide over the last half-century is primarily attributed to:', '["compulsory childhood vaccination and clean drinking water", "television broadcasts", "faster airplanes", "space exploration"]'::jsonb, '"compulsory childhood vaccination and clean drinking water"'::jsonb, 'Vaccines and clean water are the two greatest factors in reducing infant deaths.', 'easy', 1, true);
    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc2_id, v_lesson_id, 1, '# Workbook Unit 6 - Lesson 6.7: Healthcare Development Worksheets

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

## 2. Sentence Construction with ''whereas'' and ''while'':
- *In 1950, most rural villages had no access to clean piped water, **whereas** today clean water networks reach almost all communities.*
- *While infectious diseases like malaria were once widespread, they have now been largely brought under control through modern public health programs.*', 'Workbook 6.7, healthcare development, life expectancy, infant mortality, whereas, vaccination', 1);

    -- Lesson 8: WB Lesson 6.8: Discovering Yemen archaeological worksheets (أنشطة استكشاف آثار وحضارة اليمن)
    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'WB Lesson 6.8: Discovering Yemen archaeological worksheets (أنشطة استكشاف آثار وحضارة اليمن)', 'To solve reading comprehension and historical matching worksheets on the Kingdom of Saba, the Great Dam of Marib, Old Sana''a, and Shibam.', '# Workbook Unit 6 - Lesson 6.8: Discovering Yemen Archaeological Worksheets

## 1. Historical Fact-Matching Tasks:
Match the Yemeni landmark with its historical fame:
1. **The Great Dam of Marib (سد مأرب العظيم):** *built in the 8th century BCE by the Sabaeans to control monsoon floods and irrigate 25,000 acres of desert farmland.*
2. **Old City of Sana''a (صنعاء القديمة):** *inhabited for over 2,500 years; famous for multi-storey tower houses with stained alabaster qamariyah windows.*
3. **Shibam Hadramawt (شبام حضرموت):** *the world''s oldest skyscraper city, built entirely of sundried mud brick rising up to eight stories.*
4. **Socotra Archipelago (أرخبيل سقطرى):** *UNESCO natural heritage island with iconic Dragon''s Blood trees and rare endemic species found nowhere else.*
5. **The Incense Route (طريق اللبان):** *ancient trading highway connecting southern Arabia to Mediterranean empires.*

## 2. Vocabulary in Context:
- *alabaster* (رخام شفاف / مرمر)
- *qamariyah* (القمريات: نوافذ جصية ملونة زجاجية)
- *mud brick* (طوب الطين المجفف بالشمس / اللِبن)
- *endemic species* (أنواع حية متوطنة وفريدة)', 8, true)
    RETURNING id INTO v_lesson_id;

    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'history', 'South Arabian Heritage Matching', 'Archaeological identification drills for Marib Dam, Old Sana''a, Shibam, and Socotra.', 1, true);
    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'vocabulary', 'Traditional Yemeni Architectural Terms', 'qamariyah, gypsum, sundried mud brick, tower house, frankincense route.', 2, true);
    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'Explaining the Qamariyah Window', 'What is a ''qamariyah'' in traditional Sana''ani architecture?', 'A semicircular stained glass and gypsum window placed above rectangular windows, named after the moon (qamar).', 'Filters multi-colored daylight into traditional tower rooms.', 'medium', 1, true);
    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'The Great Dam of Marib was constructed in ancient times by the famous civilization of:', '["Saba (Sheba)", "Rome", "Babylon", "Athens"]'::jsonb, '"Saba (Sheba)"'::jsonb, 'The Kingdom of Saba constructed the Great Dam of Marib.', 'easy', 1, true);
    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc2_id, v_lesson_id, 1, '# Workbook Unit 6 - Lesson 6.8: Discovering Yemen Archaeological Worksheets

## 1. Historical Fact-Matching Tasks:
Match the Yemeni landmark with its historical fame:
1. **The Great Dam of Marib (سد مأرب العظيم):** *built in the 8th century BCE by the Sabaeans to control monsoon floods and irrigate 25,000 acres of desert farmland.*
2. **Old City of Sana''a (صنعاء القديمة):** *inhabited for over 2,500 years; famous for multi-storey tower houses with stained alabaster qamariyah windows.*
3. **Shibam Hadramawt (شبام حضرموت):** *the world''s oldest skyscraper city, built entirely of sundried mud brick rising up to eight stories.*
4. **Socotra Archipelago (أرخبيل سقطرى):** *UNESCO natural heritage island with iconic Dragon''s Blood trees and rare endemic species found nowhere else.*
5. **The Incense Route (طريق اللبان):** *ancient trading highway connecting southern Arabia to Mediterranean empires.*

## 2. Vocabulary in Context:
- *alabaster* (رخام شفاف / مرمر)
- *qamariyah* (القمريات: نوافذ جصية ملونة زجاجية)
- *mud brick* (طوب الطين المجفف بالشمس / اللِبن)
- *endemic species* (أنواع حية متوطنة وفريدة)', 'Workbook 6.8, Discovering Yemen, Saba, Marib Dam, Old Sana''a, Shibam Hadramawt, qamariyah, Socotra', 1);

    -- Lesson 9: WB Lesson 6.9: Eco-tourism & Comprehensive course revision (السياحة البيئية والمراجعة الوزارية الشاملة)
    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'WB Lesson 6.9: Eco-tourism & Comprehensive course revision (السياحة البيئية والمراجعة الوزارية الشاملة)', 'To analyze principles of eco-tourism, and solve comprehensive ministerial exam revision questions covering all major grammar and vocabulary of Grade 12 English.', '# Workbook Unit 6 - Lesson 6.9: Eco-Tourism & Comprehensive Course Revision

## 1. Eco-Tourism Principles Worksheet:
Which actions promote **responsible eco-tourism**?
- *Littering on Socotra''s pristine beaches.* $	o$ **NO**.
- *Hiring local Yemeni guides and eating in local restaurants.* $	o$ **YES**.
- *Damaging live coral reefs while diving.* $	o$ **NO**.
- *Buying handicrafts directly from village artisans.* $	o$ **YES**.
- *Carving initials into ancient archaeological stones.* $	o$ **NO**.

## 2. Comprehensive Ministerial Exam Grammar Revision:
Review the core grammar tested in the final Grade 12 national exam:
1. **Adjective Order:** Opinion $	o$ Size $	o$ Age $	o$ Shape $	o$ Colour $	o$ Origin $	o$ Material.
2. **Comparison:** *as old as* (adj) vs *the same age as* (noun).
3. **Passive Voice:** Present (*is/are + V3*); Past (*was/were + V3*); Modal (*must be + V3*).
4. **Reported Speech:** Backshift tenses; indirect questions use affirmative order (*if / wh- + subject + verb*).
5. **Modals of Deduction:**
   - Present: *must be* (certain +), *can''t be* (certain -), *might be* (possible).
   - Past: *must have been*, *can''t have been*, *might have been*.
6. **Conditionals:**
   - Type 1: *If + Present, will + Inf*.
   - Type 2: *If + Past, would + Inf*.
   - Type 3: *If + had + V3, would have + V3*.', 9, true)
    RETURNING id INTO v_lesson_id;

    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'reading', 'Eco-Tourism Environmental Ethics', 'Guidelines for sustainable conservation travel in fragile biodiversity hotspots.', 1, true);
    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'review', 'Grand Ministerial Grammar Blueprint', 'Consolidated rules for adjective order, passives, reported speech, modals, and conditionals.', 2, true);
    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'Comprehensive Conditional Identification', 'Identify the conditional type: ''If scientists had discovered the vaccine earlier, thousands would have been saved.''', 'Third Conditional (Type 3).', '''had discovered'' + ''would have been saved'' represents past counterfactual.', 'easy', 1, true);
    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'Tourism that conserves the natural environment, respects local customs, and supports local inhabitants is called:', '["eco-tourism", "destructive tourism", "industrial tourism", "mass tourism"]'::jsonb, '"eco-tourism"'::jsonb, 'Eco-tourism (السياحة البيئية) is responsible, sustainable travel.', 'easy', 1, true);
    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc2_id, v_lesson_id, 1, '# Workbook Unit 6 - Lesson 6.9: Eco-Tourism & Comprehensive Course Revision

## 1. Eco-Tourism Principles Worksheet:
Which actions promote **responsible eco-tourism**?
- *Littering on Socotra''s pristine beaches.* $	o$ **NO**.
- *Hiring local Yemeni guides and eating in local restaurants.* $	o$ **YES**.
- *Damaging live coral reefs while diving.* $	o$ **NO**.
- *Buying handicrafts directly from village artisans.* $	o$ **YES**.
- *Carving initials into ancient archaeological stones.* $	o$ **NO**.

## 2. Comprehensive Ministerial Exam Grammar Revision:
Review the core grammar tested in the final Grade 12 national exam:
1. **Adjective Order:** Opinion $	o$ Size $	o$ Age $	o$ Shape $	o$ Colour $	o$ Origin $	o$ Material.
2. **Comparison:** *as old as* (adj) vs *the same age as* (noun).
3. **Passive Voice:** Present (*is/are + V3*); Past (*was/were + V3*); Modal (*must be + V3*).
4. **Reported Speech:** Backshift tenses; indirect questions use affirmative order (*if / wh- + subject + verb*).
5. **Modals of Deduction:**
   - Present: *must be* (certain +), *can''t be* (certain -), *might be* (possible).
   - Past: *must have been*, *can''t have been*, *might have been*.
6. **Conditionals:**
   - Type 1: *If + Present, will + Inf*.
   - Type 2: *If + Past, would + Inf*.
   - Type 3: *If + had + V3, would have + V3*.', 'Workbook 6.9, eco-tourism, comprehensive revision, adjective order, reported speech, conditionals, modals of deduction', 1);

    RAISE NOTICE 'Complete Grade 12 English Workbook (54 lessons across 6 units) finished successfully!';
END $ENG12_WB_SEED$;