-- ============================================================================
-- COMPLETE GRADE 12 ENGLISH PUPIL'S BOOK SEED (54 Lessons across 6 Units)
-- Extracted directly from official textbook 'pupils_book_12.pdf'
-- ============================================================================

DO $ENG12_PB_SEED$
DECLARE
    v_grade_id integer;
    v_subj_id integer;
    v_gs_id integer;
    v_part1_id integer;
    v_unit_id integer;
    v_lesson_id integer;
    v_doc1_id integer;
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

    -- 3. Upsert Part 1 (Pupil's Book / كتاب الحصة)
    SELECT id INTO v_part1_id FROM parts WHERE grade_subject_id = v_gs_id AND part_number = 1;
    IF v_part1_id IS NULL THEN
        INSERT INTO parts (grade_subject_id, part_number, title)
        VALUES (v_gs_id, 1, 'كتاب الحصة (Pupil''s Book 12 - Crescent 6)')
        RETURNING id INTO v_part1_id;
    ELSE
        UPDATE parts SET title = 'كتاب الحصة (Pupil''s Book 12 - Crescent 6)' WHERE id = v_part1_id;
    END IF;

    -- Clean previous units under Part 1 for clean synchronization
    DELETE FROM units WHERE part_id = v_part1_id;

    -- 4. Register curriculum document for Part 1
    SELECT id INTO v_doc1_id FROM curriculum_documents WHERE file_url = 'كتب_الصف_الثالث_الثانوي/pupils_book_12.pdf' AND part_id = v_part1_id;
    IF v_doc1_id IS NULL THEN
        INSERT INTO curriculum_documents (grade_id, subject_id, part_id, title, file_url, processed)
        VALUES (v_grade_id, v_subj_id, v_part1_id, 'كتاب الحصة إنجليزي - Crescent 6 Pupil''s Book', 'كتب_الصف_الثالث_الثانوي/pupils_book_12.pdf', true)
        RETURNING id INTO v_doc1_id;
    END IF;

    -- Unit 1: Unit 1: Describing things (وصف الأشياء والمواد والأماكن)
    INSERT INTO units (part_id, title, description, sort_order, is_published)
    VALUES (v_part1_id, 'Unit 1: Describing things (وصف الأشياء والمواد والأماكن)', 'Vocabulary for shapes, animal coverings, and materials; comparison and contrast structures (as...as, the same as, like/unlike, however, although, whereas); adjective ordering; emphasis and information focus; and descriptive writing.', 1, true)
    RETURNING id INTO v_unit_id;

    -- Lesson 1: Lesson 1.1: Shapes, coverings and materials (الأشكال والأغطية والمواد)
    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'Lesson 1.1: Shapes, coverings and materials (الأشكال والأغطية والمواد)', 'To identify and use adjectives for geometric shapes, animal coverings, and manufacturing materials, and form descriptive sentences.', '# Unit 1: Describing Things - Lesson 1.1: Shapes, Coverings and Materials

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
- Differentiate between noun and adjective forms: *rectangle* (noun) vs *rectangular* (adjective); *triangle* (noun) vs *triangular* (adjective).', 1, true)
    RETURNING id INTO v_lesson_id;

    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'vocabulary', 'Lexical Groups of Descriptions', 'Adjectives describing geometry (triangular, rectangular), biological coverings (fur, scales, wool), and physical composition (metal, glass).', 1, true);
    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'grammar', 'Descriptive Sentence Construction', 'Subject + is made of + material / Subject + has + covering / Subject + is + shape adjective.', 2, true);
    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'Describing Objects and Materials', 'Write a correct sentence describing a fork using the material ''metal'' and the shape ''straight''.', 'A fork is straight and is made of metal.', 'Use ''is + adjective'' for shape, and ''is made of + noun'' for material.', 'easy', 1, true);
    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'Fish are covered with _______ which protect their bodies in water.', '["scales", "feathers", "wool", "fur"]'::jsonb, '"scales"'::jsonb, 'Fish have scales (قشور/حراشف) as their natural body covering.', 'easy', 1, true);
    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc1_id, v_lesson_id, 1, '# Unit 1: Describing Things - Lesson 1.1: Shapes, Coverings and Materials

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
- To describe m', 'Grade 12 English, Pupil''s Book, Shapes, Coverings, Materials, scales, rectangular, made of', 1);

    -- Lesson 2: Lesson 1.2: Lost (وصف المفقودات والأشخاص التائهين)
    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'Lesson 1.2: Lost (وصف المفقودات والأشخاص التائهين)', 'To practice asking for help politely at information desks, describing lost luggage and persons using comparative adjectives and specific details.', '# Unit 1 - Lesson 1.2: Lost

## 1. Dialogue 1: Lost Luggage at Airport Information Desk
- **Passenger:** *Excuse me! Excuse me, miss!*
- **Clerk:** *Can I help you, sir?*
- **Passenger:** *Yes. I''ve just got off the plane from Paris, but my luggage hasn''t arrived yet.*
- **Clerk:** *What am I going to do? No clothes! Nothing!*
- **Clerk:** *Calm down, sir. There''s no point in getting upset. Now, can you describe your luggage?*
- **Passenger:** *Two suitcases.*
- **Clerk:** *Are they the same size?*
- **Passenger:** *No. One is bigger than the other.*
- **Clerk:** *Are they the same colour?*
- **Passenger:** *Well, they''re both green, but the smaller one is a very light green.*
- **Clerk:** *Ok. What shape are they?*
- **Passenger:** *The larger one is rectangular. The smaller one is more square-looking.*

## 2. Dialogue 2: Lost Sister at Police Station
- **Girl:** *Excuse me, officer. Can you help me, please? My name is June, and I''ve lost my sister, Kate.*
- **Officer:** *Oh, dear! How old is she?*
- **Girl:** *Ten. She''s my twin sister. She''s the same age as me.*
- **Officer:** *And does she look the same as you?*
- **Girl:** *No, not really. She''s not as tall as me. And she''s a little bit fatter. She eats a lot you see.*
- **Officer:** *Is her hair the same colour as yours?*
- **Girl:** *Yes, but mine isn''t as long as hers. Hers is much longer.*

## 3. Language Focus:
- Comparing dimensions: *bigger than*, *smaller than*, *the same size*.
- Comparing equality: *the same age as me*, *not as tall as me*.
- Hair comparison: *mine isn''t as long as hers*.', 2, true)
    RETURNING id INTO v_lesson_id;

    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'dialogue', 'Inquiring at Information Desks', 'Polite formulaic expressions: ''Excuse me, can you help me, please?'' and ''Calm down, there is no point in getting upset.''', 1, true);
    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'grammar', 'Comparative Structures in Spoken Contexts', 'Using comparative forms (bigger, lighter, longer) to distinguish between items.', 2, true);
    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'Comparing Two Lost Suitcases', 'How did the passenger describe the shape of his two green suitcases?', 'The larger suitcase is rectangular, while the smaller one is more square-looking.', 'The dialogue uses ''rectangular'' and ''more square-looking'' to differentiate between them.', 'medium', 1, true);
    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'In the dialogue ''Lost'', June says her twin sister Kate is: ''She''s not as tall as me'', which means June is _______ Kate.', '["taller than", "shorter than", "the same height as", "the tallest"]'::jsonb, '"taller than"'::jsonb, '''Not as tall as me'' implies the speaker (June) is taller than her sister.', 'medium', 1, true);
    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc1_id, v_lesson_id, 1, '# Unit 1 - Lesson 1.2: Lost

## 1. Dialogue 1: Lost Luggage at Airport Information Desk
- **Passenger:** *Excuse me! Excuse me, miss!*
- **Clerk:** *Can I help you, sir?*
- **Passenger:** *Yes. I''ve just got off the plane from Paris, but my luggage hasn''t arrived yet.*
- **Clerk:** *What am I going to do? No clothes! Nothing!*
- **Clerk:** *Calm down, sir. There''s no point in getting upset. Now, can you describe your luggage?*
- **Passenger:** *Two suitcases.*
- **Clerk:** *Are they the same size?*
- **Passenger:** *No. One is bigger than the other.*
- **Clerk:** *Are they the same colour?*
- **Passenger:** *Well, they''re both green, but the smaller one is a very light green.*
- **Clerk:** *Ok. What shape are they?*
- **Passenger:** *The larger one is rectangular. The smaller one is more square-looking.*

## 2. Dialogue 2: Lost Sister at Police Station
- **Girl:** *Excuse me, officer. Can you help me, please? My name is June, and I''ve lost my sister, Kate.*
- **Officer:** *Oh, dear! How old is she?*
- **Girl:** *Ten. She''s my twin sister. She''s the same age as me.*
- **Officer:** *And does she look the same as you?*
- **Girl:** *No, not really. She''s not as tall as me. And she''s a little bit fatter. She eats a lot you see.*
- **Officer:** *Is her hair the same colour as yours?*
- **Girl:** *Yes, but mine isn''t as long as hers. Hers is much longer.*

## 3. Language Focus:
- Comparing dimensions: *bigger than*, *smaller than*, *the same size*.
- Comparing equality: *the same ag', 'Lost luggage, describing people, twin sister, comparative adjectives, not as tall as', 1);

    -- Lesson 3: Lesson 1.3: An unusual animal: Rama - the cama (حيوان غير مألوف: الكاما)
    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'Lesson 1.3: An unusual animal: Rama - the cama (حيوان غير مألوف: الكاما)', 'To read an informative text about animal cross-breeding, understand the genetic blend between camels and llamas, and extract specific factual details.', '# Unit 1 - Lesson 1.3: An Unusual Animal - Rama the Cama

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
3. *What advantages does the cama possess?* It combines the strength and endurance of the camel with the valuable, soft wool of the llama.', 3, true)
    RETURNING id INTO v_lesson_id;

    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'reading', 'Scientific Hybridization Passage', 'Detailed article describing Rama the cama, bred in Dubai in 1998 between a camel and a llama.', 1, true);
    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'vocabulary', 'Key Animal and Geographical Terms', 'crossbreed (تهجين), hump (سنام), llama (حيوان اللاما), valuable (قيّم/ثمين), wild (برّي).', 2, true);
    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'Analyzing Hybrid Physical Traits', 'Which parent did Rama inherit his short ears and long tail from?', 'Rama inherited short ears and a long tail from his father, the camel.', 'The text explicitly states: ''Like its father, it has the short ears and the long tail of the camel.''', 'easy', 1, true);
    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'Rama the cama was born with _______ on his back.', '["no hump", "one large hump", "two small humps", "a curved hump"]'::jsonb, '"no hump"'::jsonb, 'Rama does not have a hump on his back, resembling his mother the llama.', 'easy', 1, true);
    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc1_id, v_lesson_id, 1, '# Unit 1 - Lesson 1.3: An Unusual Animal - Rama the Cama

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
3. *What advantages does the cama possess?* It combines the strength and endurance of the camel with the valuabl', 'Rama the cama, Dubai 1998, camel and llama crossbreed, no hump, valuable wool', 1);

    -- Lesson 4: Lesson 1.4: Language review 1: Comparison and Contrast (المقارنة والتناقض)
    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'Lesson 1.4: Language review 1: Comparison and Contrast (المقارنة والتناقض)', 'To master the rules of comparison (comparative/superlative, as...as, the same as, like/unlike) and contrast connectors (however, although, whereas).', '# Unit 1 - Lesson 1.4: Language Review 1 - Comparison and Contrast

## 1. Comparison Structures:
### A. Comparative and Superlative:
- One-syllable adjectives: add *-er than* / *the -est* (e.g., *tall $	o$ taller than $	o$ the tallest*).
- Multi-syllable adjectives: *more ... than* / *the most ...* (e.g., *valuable $	o$ more valuable than $	o$ the most valuable*).

### B. Equal Comparison with ''as ... as'':
- Positive equality: *My sister is as tall as me.*
- Negative (inequality): *My car is not as fast as yours.* (= My car is slower than yours).
- Rule: Always put the base adjective between *as* and *as* (NEVER comparative).

### C. ''the same (+ noun) as'':
- Must be followed by a **noun**, NOT an adjective:
  - *My sister is the same **height** as me.* (NOT the same tall).
  - *He is the same **age** as his friend.* (NOT the same old).
  - *These two colours are the same.* (at the end of a sentence).

### D. ''like'' vs ''unlike'':
- **Like** shows similarity: *Like my father, I am interested in sports.*
- **Unlike** shows difference: *Unlike my father, I am not interested in football.*
- Note: Both phrases take a comma when placed at the beginning of a sentence.

## 2. Contrast Connectors (أدوات التناقض والتعارض):
### A. ''although'' vs ''however'':
- Both express an **unexpected contrast**:
  - *Although he worked hard, he didn''t pass his exam.* (subordinate clause).
  - *He worked hard. However, he didn''t pass his exam.* (starts a new sentence followed by a comma).

### B. ''whereas'':
- Used strictly to contrast **two opposite facts or qualities**:
  - *Whereas Ahmed worked hard, his brother didn''t.*
  - *Camels live in hot deserts, whereas llamas live in cold mountains.*

## 3. Ministerial Exam Traps (فخاخ امتحانات الثانوية):
- Choosing *the same* with an adjective instead of noun: Remember: *same age* (noun) / *as old as* (adj).
- Punctuation: *However* must be preceded by a full stop or semicolon and followed by a comma.', 4, true)
    RETURNING id INTO v_lesson_id;

    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'grammar', 'Equality and Inequality Formulations', 'Rules governing ''as...as'' with base adjectives versus ''the same as'' with abstract nouns (age, height, weight, size).', 1, true);
    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'grammar', 'Conjunctions of Contrast: although, however, whereas', 'Syntactic positioning and semantic distinctions between unexpected results and direct opposite comparisons.', 2, true);
    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'Converting Adjectives to ''the same + noun''', 'Rewrite using ''the same'': ''Ali and Omar are both 18 years old.''', 'Ali is the same age as Omar.', '''old'' is an adjective, its corresponding noun is ''age''.', 'medium', 1, true);
    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'Tariq is 175 cm tall and his brother is also 175 cm. Tariq is the same _______ as his brother.', '["height", "tall", "tallest", "taller"]'::jsonb, '"height"'::jsonb, '''The same'' must be followed by a noun (''height''), not an adjective (''tall'').', 'medium', 1, true);
    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc1_id, v_lesson_id, 1, '# Unit 1 - Lesson 1.4: Language Review 1 - Comparison and Contrast

## 1. Comparison Structures:
### A. Comparative and Superlative:
- One-syllable adjectives: add *-er than* / *the -est* (e.g., *tall $	o$ taller than $	o$ the tallest*).
- Multi-syllable adjectives: *more ... than* / *the most ...* (e.g., *valuable $	o$ more valuable than $	o$ the most valuable*).

### B. Equal Comparison with ''as ... as'':
- Positive equality: *My sister is as tall as me.*
- Negative (inequality): *My car is not as fast as yours.* (= My car is slower than yours).
- Rule: Always put the base adjective between *as* and *as* (NEVER comparative).

### C. ''the same (+ noun) as'':
- Must be followed by a **noun**, NOT an adjective:
  - *My sister is the same **height** as me.* (NOT the same tall).
  - *He is the same **age** as his friend.* (NOT the same old).
  - *These two colours are the same.* (at the end of a sentence).

### D. ''like'' vs ''unlike'':
- **Like** shows similarity: *Like my father, I am interested in sports.*
- **Unlike** shows difference: *Unlike my father, I am not interested in football.*
- Note: Both phrases take a comma when placed at the beginning of a sentence.

## 2. Contrast Connectors (أدوات التناقض والتعارض):
### A. ''although'' vs ''however'':
- Both express an **unexpected contrast**:
  - *Although he worked hard, he didn''t pass his exam.* (subordinate clause).
  - *He worked hard. However, he didn''t pass his exam.* (starts a new sentence followed by a comma).

### B. ''where', 'Language review 1, comparison, as...as, the same height, although, however, whereas, unlike', 1);

    -- Lesson 5: Lesson 1.5: The countryside (الريف: الطقس والتضاريس)
    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'Lesson 1.5: The countryside (الريف: الطقس والتضاريس)', 'To acquire vocabulary for natural landscapes and weather conditions, and practice matching landscape features with visual descriptions.', '# Unit 1 - Lesson 1.5: The Countryside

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
- *winding stream* (جدول ماء متعرج)', 5, true)
    RETURNING id INTO v_lesson_id;

    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'vocabulary', 'Weather Collocations', 'rainy weather, misty morning, sunny afternoon, windy evening.', 1, true);
    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'vocabulary', 'Geographical Landscape Terminology', 'stream, mountain, farmland, river, coastline, valley, desert, hill.', 2, true);
    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'Differentiating River and Stream', 'What is the difference between a ''river'' and a ''stream'' in geographical terms?', 'A river is large and wide, whereas a stream is smaller and narrower.', 'Both carry fresh water, but scale distinguishes them.', 'easy', 1, true);
    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'A low area of land situated between two mountains or hills is called a:', '["valley", "coastline", "desert", "stream"]'::jsonb, '"valley"'::jsonb, 'A valley (وادٍ) is the low geographical land between mountains.', 'easy', 1, true);
    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc1_id, v_lesson_id, 1, '# Unit 1 - Lesson 1.5: The Countryside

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
- *winding stream* (جدول ماء متعرج)', 'Countryside, weather, misty, farmland, stream, valley, coastline, hills', 1);

    -- Lesson 6: Lesson 1.6: A drive in the countryside (رحلة بالسيارة في الريف)
    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'Lesson 1.6: A drive in the countryside (رحلة بالسيارة في الريف)', 'To read and analyze a rich descriptive passage, understand spatial organization in narrative prose, and identify the driver''s perspective.', '# Unit 1 - Lesson 1.6: A Drive in the Countryside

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
  - **Left to Right:** Farmland and sea on the left $	o$ rocky hills on the right.
  - **Near to Far:** Ploughing tractor nearby $	o$ distant sea on the horizon.
  - **Low to High:** Road at sea level $	o$ peak of the high hill.', 6, true)
    RETURNING id INTO v_lesson_id;

    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'reading', 'Wales Scenery Narrative', 'Analytical reading of the driver''s journey through coastlines, farmland, valleys, and mountain peaks.', 1, true);
    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'writing', 'Spatial Progression in Descriptive Writing', 'Techniques for ordering descriptions: near to far, left to right, bottom to top.', 2, true);
    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'Tracing Spatial Details', 'What was the farmer on the tractor doing in the field closest to the road?', 'The farmer was ploughing the field, and birds were looking for food in the newly turned-over soil.', 'Explicitly stated in paragraph 1 of the reading text.', 'medium', 1, true);
    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'As the driver drove higher up the rocky hills, the river became _______ until it was just a stream.', '["narrower and narrower", "wider and wider", "deeper and deeper", "dirtier and dirtier"]'::jsonb, '"narrower and narrower"'::jsonb, 'The text states: ''the river got narrower and narrower, until it was just a stream.''', 'easy', 1, true);
    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc1_id, v_lesson_id, 1, '# Unit 1 - Lesson 1.6: A Drive in the Countryside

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
  - **Left to Right:** Farmland and sea on the left $	o$ rocky hills on the right.
  - **Near to Far:** Ploughing tractor nearby $	o$ distant sea on the horizon.
  - **Low to High:** Road at sea level $	o$ peak of the high hill.', 'A drive in the countryside, Wales holiday, spatial organization, narrower and narrower, ploughing', 1);

    -- Lesson 7: Lesson 1.7: Language review 2: Adjective order, Emphasis and Inversion (ترتيب الصفات والتوكيد وتقديم شبه الجملة)
    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'Lesson 1.7: Language review 2: Adjective order, Emphasis and Inversion (ترتيب الصفات والتوكيد وتقديم شبه الجملة)', 'To master the official sequence of adjectives, understand emphasis through repetition, practice information focus (inversion), and use participial -ing clauses.', '# Unit 1 - Lesson 1.7: Language Review 2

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
  - Combined: *The children ran out of school, **laughing and shouting happily**.*', 7, true)
    RETURNING id INTO v_lesson_id;

    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'grammar', '7-Stage Sequence of Cumulative Adjectives', 'Opinion, Size, Age, Shape, Colour, Nationality, Material + Noun.', 1, true);
    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'grammar', 'Syntactic Inversion & Participle Clauses', 'Locative prepositions in sentence-initial position triggering inversion, and joining clauses with -ing.', 2, true);
    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'Ordering Multiple Adjectives', 'Arrange the adjectives in brackets correctly: ''She bought a (woolen / lovely / green) sweater.''', 'She bought a **lovely green woolen** sweater.', 'Lovely (Opinion) -> Green (Colour) -> Woolen (Material).', 'medium', 1, true);
    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'Which of the following phrases follows the correct English adjective order?', '["a beautiful old Yemeni dagger", "a Yemeni old beautiful dagger", "an old beautiful Yemeni dagger", "a beautiful Yemeni old dagger"]'::jsonb, '"a beautiful old Yemeni dagger"'::jsonb, 'Order: Opinion (beautiful) -> Age (old) -> Nationality (Yemeni) + Noun (dagger).', 'hard', 1, true);
    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc1_id, v_lesson_id, 1, '# Unit 1 - Lesson 1.7: Language Review 2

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
  - ', 'Language review 2, order of adjectives, opinion size age shape colour origin material, inversion, participle clauses', 1);

    -- Lesson 8: Lesson 1.8: A view from a window (مشهد من النافذة والتعبير الوصفي)
    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'Lesson 1.8: A view from a window (مشهد من النافذة والتعبير الوصفي)', 'To develop descriptive writing skills by analyzing Jane''s morning perspective from her bedroom window, identifying spatial transition words.', '# Unit 1 - Lesson 1.8: A View from a Window

## 1. Text Analysis:
Jane opens the curtains of her bedroom window at six o''clock in the morning:
- **Horizon (Far away):** A wall of white mist on the horizon that would disappear as the day grew hotter.
- **Middle Distance (A little bit nearer):** The wood she loved walking through after school, where birds were already singing early morning songs.
- **To Her Left (Nearby field):** More than twenty cows lying down and chewing the cud, accompanied by two horses (a mare and her two-week-old foal suckling milk).
- **Directly Below (Foreground):** Chickens cackling noisily, scratching in the dust with their claws and pecking for food.

## 2. Spatial Transition Phrases (عبارات الانتقال المكاني):
- *Far away on the horizon...* (في الأفق البعيد)
- *A little bit nearer was...* (أقرب قليلاً كان...)
- *In a nearby field...* (في حقل مجاور...)
- *Just below Jane''s window...* (تحت نافذة جين مباشرة...)

## 3. Sensory Details (التفاصيل الحسية):
- Visual: *wall of white mist, two-week-old foal, scratching in the dust*.
- Auditory: *birds singing early morning songs, chickens cackling noisily*.', 8, true)
    RETURNING id INTO v_lesson_id;

    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'writing', 'Scenic Depth and Spatial Planes', 'Background (horizon) -> Middle ground (woods) -> Foreground (courtyard directly below).', 1, true);
    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'vocabulary', 'Agricultural and Animal Verbs', 'chew the cud (يجتر), cackle (يقرقئ/صوت الدجاج), suckle (يرضع), scratch (ينبش).', 2, true);
    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'Identifying Direction of Description', 'Does Jane''s description move from near to far or from far to near?', 'It moves from far away (horizon) to near (the yard just below her window).', 'The text begins with ''Far away on the horizon'' and ends with ''Just below Jane''s window''.', 'easy', 1, true);
    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'In the text ''A view from a window'', what were the chickens doing directly below Jane''s window?', '["cackling noisily and scratching in the dust", "sleeping under the trees", "running towards the woods", "flying over the horizon"]'::jsonb, '"cackling noisily and scratching in the dust"'::jsonb, 'The text states: ''Just below Jane''s window a number of chickens were cackling noisily, scratching in the dust with their claws.''', 'easy', 1, true);
    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc1_id, v_lesson_id, 1, '# Unit 1 - Lesson 1.8: A View from a Window

## 1. Text Analysis:
Jane opens the curtains of her bedroom window at six o''clock in the morning:
- **Horizon (Far away):** A wall of white mist on the horizon that would disappear as the day grew hotter.
- **Middle Distance (A little bit nearer):** The wood she loved walking through after school, where birds were already singing early morning songs.
- **To Her Left (Nearby field):** More than twenty cows lying down and chewing the cud, accompanied by two horses (a mare and her two-week-old foal suckling milk).
- **Directly Below (Foreground):** Chickens cackling noisily, scratching in the dust with their claws and pecking for food.

## 2. Spatial Transition Phrases (عبارات الانتقال المكاني):
- *Far away on the horizon...* (في الأفق البعيد)
- *A little bit nearer was...* (أقرب قليلاً كان...)
- *In a nearby field...* (في حقل مجاور...)
- *Just below Jane''s window...* (تحت نافذة جين مباشرة...)

## 3. Sensory Details (التفاصيل الحسية):
- Visual: *wall of white mist, two-week-old foal, scratching in the dust*.
- Auditory: *birds singing early morning songs, chickens cackling noisily*.', 'A view from a window, spatial description, far away, cackling noisily, chew the cud', 1);

    -- Lesson 9: Lesson 1.9: Arts & Science Reader 1: Proverbs, idioms and states of matter (القراءات الإثرائية: الأمثال وحالات المادة)
    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'Lesson 1.9: Arts & Science Reader 1: Proverbs, idioms and states of matter (القراءات الإثرائية: الأمثال وحالات المادة)', 'To explore cultural idioms and proverbs in English alongside scientific principles of acids, alkalis, and states of matter.', '# Unit 1 - Lesson 1.9: Arts and Science Reader 1

## 1. Arts Reader: Proverbs and Idioms (الأمثال والتعابير الاصطلاحية):
- **A proverb** is a short, well-known traditional saying that offers advice about life.
  - *«A bird in the hand is worth two in the bush.»* (عصفور في اليد خير من عشرة على الشجرة: قدر ما تملك بدلاً من المخاطرة به).
  - *«Actions speak louder than words.»* (الأفعال أبلغ من الأقوال).
  - *«Don''t judge a book by its cover.»* (لا تحكم على الكتاب من غلافه / المظاهر خداعة).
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
  - **Neutral:** pH = 7 (pure water).', 9, true)
    RETURNING id INTO v_lesson_id;

    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'reading', 'Arts Reader: Figurative Language', 'Analysis of common English proverbs, figurative metaphors, and contextual idiomatic expressions.', 1, true);
    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'science', 'Science Reader: Chemical & Physical Concepts', 'Kinetic particle theory of solids, liquids, and gases, alongside acid-base indicators and the pH scale.', 2, true);
    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'Interpreting English Idioms', 'What does the speaker mean when saying: ''Sami and Tariq don''t see eye to eye on football''?', 'It means Sami and Tariq do not agree with each other about football.', '''To see eye to eye'' is an idiom meaning to agree.', 'medium', 1, true);
    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'The English idiom ''under the weather'' means a person is:', '["feeling slightly ill or tired", "enjoying a rainy day", "standing in the cold", "very happy and excited"]'::jsonb, '"feeling slightly ill or tired"'::jsonb, '''Under the weather'' is an idiom meaning feeling sick or unwell.', 'easy', 1, true);
    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc1_id, v_lesson_id, 1, '# Unit 1 - Lesson 1.9: Arts and Science Reader 1

## 1. Arts Reader: Proverbs and Idioms (الأمثال والتعابير الاصطلاحية):
- **A proverb** is a short, well-known traditional saying that offers advice about life.
  - *«A bird in the hand is worth two in the bush.»* (عصفور في اليد خير من عشرة على الشجرة: قدر ما تملك بدلاً من المخاطرة به).
  - *«Actions speak louder than words.»* (الأفعال أبلغ من الأقوال).
  - *«Don''t judge a book by its cover.»* (لا تحكم على الكتاب من غلافه / المظاهر خداعة).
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
  - **Alkalis (Bases):** turn red litmus paper blue, feel soapy, pH > 7 (e.g., sodium hydroxide', 'Arts reader, Science reader, proverbs and idioms, see eye to eye, acids and alkalis, states of matter', 1);

    -- Unit 2: Unit 2: Reporting events (نقل الأحداث والأخبار والتقارير الصحفية)
    INSERT INTO units (part_id, title, description, sort_order, is_published)
    VALUES (v_part1_id, 'Unit 2: Reporting events (نقل الأحداث والأخبار والتقارير الصحفية)', 'Journalistic writing, newspaper headlines and grammar conventions, past tenses in narrative news, natural disasters, direct and reported speech, and earthquake reports.', 2, true)
    RETURNING id INTO v_unit_id;

    -- Lesson 1: Lesson 2.1: Newspaper headlines (عناوين الصحف وقواعد صياغتها)
    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'Lesson 2.1: Newspaper headlines (عناوين الصحف وقواعد صياغتها)', 'To understand headline grammar (omission of auxiliary verbs and articles, use of passive voice, present tense for past events).', '# Unit 2: Reporting Events - Lesson 2.1: Newspaper Headlines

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
- Converting full sentences into headlines and vice versa.', 1, true)
    RETURNING id INTO v_lesson_id;

    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'grammar', 'Headline Telegraphic Grammar', 'Omission of grammatical function words (articles, aux verbs) and tense conventions (Present simple for past, to-infinitive for future).', 1, true);
    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'vocabulary', 'Journalistic Shorthand', 'rescued, struck, destroyed, held, talks, toll, probe, quit.', 2, true);
    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'Converting Sentence to Headline', 'Convert to a newspaper headline: ''A huge earthquake has hit northern Iran.''', 'HUGE EARTHQUAKE HITS NORTHERN IRAN', 'Drop article ''A'', auxiliary ''has'', and change past participle ''hit'' to present ''hits''.', 'medium', 1, true);
    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'In a newspaper headline, the phrase ''MINISTER TO VISIT CAIRO'' indicates an event that:', '["will happen in the future", "happened yesterday", "is happening right now", "never happens"]'::jsonb, '"will happen in the future"'::jsonb, 'In headlines, ''to + infinitive'' indicates a scheduled future event.', 'easy', 1, true);
    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc1_id, v_lesson_id, 1, '# Unit 2: Reporting Events - Lesson 2.1: Newspaper Headlines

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
- Converting full sentences into headlines and vice versa.', 'Newspaper headlines, headline grammar, to visit future, passive in headlines, reporting events', 1);

    -- Lesson 2: Lesson 2.2: Today's news (أخبار اليوم والنشرات الإخبارية)
    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'Lesson 2.2: Today''s news (أخبار اليوم والنشرات الإخبارية)', 'To practice listening and reading radio/TV news bulletins, and distinguish between past continuous for background and past simple for main events.', '# Unit 2 - Lesson 2.2: Today''s News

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
- **investigation** (تحقيق): formal examination of the facts of an event.', 2, true)
    RETURNING id INTO v_lesson_id;

    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'reading', 'News Broadcast Transcripts', 'Radio news bulletins featuring transport incidents, meteorological emergencies, and local achievements.', 1, true);
    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'grammar', 'Background versus Interruption Clauses', 'Using past continuous for scene-setting and past simple for decisive actions.', 2, true);
    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'Combining Clauses with ''while''', 'Combine: ''The ship was sailing near the reef. It struck an underwater rock.''', 'While the ship was sailing near the reef, it struck an underwater rock.', '''While'' introduces the continuous background action.', 'easy', 1, true);
    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'While the firefighters _______ to extinguish the blaze, the roof collapsed.', '["were trying", "tried", "try", "are trying"]'::jsonb, '"were trying"'::jsonb, 'Past continuous ''were trying'' expresses the ongoing background action interrupted by ''collapsed''.', 'medium', 1, true);
    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc1_id, v_lesson_id, 1, '# Unit 2 - Lesson 2.2: Today''s News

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
- **investigation** (تحقيق): formal examination of the facts of an event.', 'Today''s news, news bulletin, past continuous, past simple, while, casualty', 1);

    -- Lesson 3: Lesson 2.3: Don and Debbie: dreamers (دون وديبي: الحالمون)
    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'Lesson 2.3: Don and Debbie: dreamers (دون وديبي: الحالمون)', 'To analyze narrative character motivation, contrast romantic dreams with harsh realities, and practice past conditional structures.', '# Unit 2 - Lesson 2.3: Don and Debbie: Dreamers

## 1. Narrative Summary:
- Don and Debbie were an adventurous young couple who dreamed of escaping city routine.
- They bought an old, rusty sailing boat and planned to circumnavigate the globe.
- Despite warnings from experienced sailors regarding dangerous ocean currents and weather storms, they set sail with high hopes.
- The reality at sea proved vastly different: severe seasickness, broken navigation equipment, leaking hull, and running out of fresh water.
- Ultimately, they had to be rescued by a passing cargo ship after sending distress flare signals.

## 2. Character Analysis & Themes:
- **Idealism vs Realism:** Having romantic dreams is wonderful, but without adequate practical preparation and respect for nature, disaster ensues.
- **Vocabulary:** *circumnavigate* (يبحر حول العالم), *distress flare* (شعلة استغاثة), *cargo ship* (سفينة شحن), *hull* (هيكل السفينة).', 3, true)
    RETURNING id INTO v_lesson_id;

    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'reading', 'Narrative Account of Ocean Misadventure', 'The story of Don and Debbie, their sailing aspirations, and emergency rescue at sea.', 1, true);
    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'vocabulary', 'Nautical and Rescue Terminology', 'set sail, distress signal, life jacket, navigation, rough seas.', 2, true);
    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'Understanding Narrative Cause and Effect', 'Why did Don and Debbie need to be rescued by the cargo ship?', 'Because their boat was leaking, their navigation equipment was broken, and they had run out of fresh water.', 'Their lack of preparation resulted in multiple critical equipment failures.', 'easy', 1, true);
    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'Don and Debbie sent a _______ into the sky to call for emergency help at sea.', '["distress flare", "radio telephone", "lighthouse beam", "telegram"]'::jsonb, '"distress flare"'::jsonb, 'A distress flare (شعلة استغاثة) is fired to signal emergency at sea.', 'easy', 1, true);
    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc1_id, v_lesson_id, 1, '# Unit 2 - Lesson 2.3: Don and Debbie: Dreamers

## 1. Narrative Summary:
- Don and Debbie were an adventurous young couple who dreamed of escaping city routine.
- They bought an old, rusty sailing boat and planned to circumnavigate the globe.
- Despite warnings from experienced sailors regarding dangerous ocean currents and weather storms, they set sail with high hopes.
- The reality at sea proved vastly different: severe seasickness, broken navigation equipment, leaking hull, and running out of fresh water.
- Ultimately, they had to be rescued by a passing cargo ship after sending distress flare signals.

## 2. Character Analysis & Themes:
- **Idealism vs Realism:** Having romantic dreams is wonderful, but without adequate practical preparation and respect for nature, disaster ensues.
- **Vocabulary:** *circumnavigate* (يبحر حول العالم), *distress flare* (شعلة استغاثة), *cargo ship* (سفينة شحن), *hull* (هيكل السفينة).', 'Don and Debbie, dreamers, sailing around the world, distress flare, cargo ship rescue', 1);

    -- Lesson 4: Lesson 2.4: Language review 3: Past perfect and passive reporting (الماضي التام وصيغ المبني للمجهول)
    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'Lesson 2.4: Language review 3: Past perfect and passive reporting (الماضي التام وصيغ المبني للمجهول)', 'To master the past perfect tense (had + V3) for anteriority, and construct formal passive reporting verbs (It is reported that / He is said to).', '# Unit 2 - Lesson 2.4: Language Review 3

## 1. The Past Perfect Tense (الماضي التام):
- **Form:** `had + Past Participle (V3)`
- **Function:** Expresses an action that happened **before another action in the past**:
  $$	ext{Action 1 (Earlier) = Past Perfect} \longrightarrow 	ext{Action 2 (Later) = Past Simple}$$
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
  3. *It is believed that the storm is moving westward.*', 4, true)
    RETURNING id INTO v_lesson_id;

    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'grammar', 'Chronological Sequencing with Past Perfect', 'Rules for ''had + V3'' with after, before, by the time, as soon as, and because.', 1, true);
    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'grammar', 'Impersonal Passive Reporting Verbs', 'It is said/believed/reported that... and Subject + is said + to-infinitive.', 2, true);
    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'Sequencing Two Past Actions', 'Combine: ''She finished her degree. Then she applied for the job.'' (Use ''after'')', 'After she had finished her degree, she applied for the job.', 'Finishing the degree happened first, so it takes the past perfect ''had finished''.', 'medium', 1, true);
    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'By the time the rescue helicopter landed on the mountain, the climbers _______ a snow shelter.', '["had already built", "have already built", "already built", "were building"]'::jsonb, '"had already built"'::jsonb, '''By the time'' + past simple requires the past perfect ''had already built'' for the earlier event.', 'hard', 1, true);
    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc1_id, v_lesson_id, 1, '# Unit 2 - Lesson 2.4: Language Review 3

## 1. The Past Perfect Tense (الماضي التام):
- **Form:** `had + Past Participle (V3)`
- **Function:** Expresses an action that happened **before another action in the past**:
  $$	ext{Action 1 (Earlier) = Past Perfect} \longrightarrow 	ext{Action 2 (Later) = Past Simple}$$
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
  3. *It is believed that the storm is moving westward.*', 'Language review 3, past perfect, had + V3, by the time, after, passive reporting', 1);

    -- Lesson 5: Lesson 2.5: Natural disasters (الكوارث الطبيعية)
    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'Lesson 2.5: Natural disasters (الكوارث الطبيعية)', 'To acquire precise terminology for environmental catastrophes, explain their geological causes and human consequences, and classify safety measures.', '# Unit 2 - Lesson 2.5: Natural Disasters

## 1. Major Types of Natural Disasters:
- **Earthquake (زلزال):** Sudden violent shaking of the ground caused by movements within the earth''s crust along fault lines. Measured on the **Richter Scale**.
- **Volcanic Eruption (ثوران بركاني):** Sudden ejection of molten lava, ash, steam, and toxic gases from a vent in the earth''s crust.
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
- **aid agencies** (وكالات الإغاثة الإنسانية)', 5, true)
    RETURNING id INTO v_lesson_id;

    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'vocabulary', 'Disaster Classification & Measurement', 'Definitions of seismological, meteorological, and geological phenomena.', 1, true);
    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'reading', 'Impact of Catastrophes on Civil Infrastructure', 'Humanitarian response, emergency evacuation protocols, and emergency medical aid.', 2, true);
    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'Explaining the Richter Scale', 'What instrument and scale are used by geologists to measure earthquake intensity?', 'A seismograph measures the vibrations, and magnitude is measured on the Richter Scale.', 'Richter scale quantifies seismic energy released by earthquakes.', 'easy', 1, true);
    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'The center point on the earth''s surface directly above where an earthquake originates underground is called the:', '["epicentre", "volcano", "crater", "fault"]'::jsonb, '"epicentre"'::jsonb, 'The epicentre (المركز السطحي) is the surface point directly above the seismic focus.', 'medium', 1, true);
    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc1_id, v_lesson_id, 1, '# Unit 2 - Lesson 2.5: Natural Disasters

## 1. Major Types of Natural Disasters:
- **Earthquake (زلزال):** Sudden violent shaking of the ground caused by movements within the earth''s crust along fault lines. Measured on the **Richter Scale**.
- **Volcanic Eruption (ثوران بركاني):** Sudden ejection of molten lava, ash, steam, and toxic gases from a vent in the earth''s crust.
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
- **aid agencies** (وكالات الإغاثة الإنسانية)', 'Natural disasters, earthquake, Richter scale, epicentre, tsunami, evacuation, aid agencies', 1);

    -- Lesson 6: Lesson 2.6: A newspaper report (كتابة التقرير الصحفي وهيكلته)
    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'Lesson 2.6: A newspaper report (كتابة التقرير الصحفي وهيكلته)', 'To master the journalistic Inverted Pyramid structure, write effective lead paragraphs, and integrate eyewitness quotations with direct speech punctuation.', '# Unit 2 - Lesson 2.6: A Newspaper Report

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
- Put exact spoken words between inverted commas / quotation marks («...» or "...").
- Punctuation (comma, exclamation mark, question mark) goes **inside** the quotation marks:
  - *"We heard a deafening sound," the witness reported.*', 6, true)
    RETURNING id INTO v_lesson_id;

    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'writing', 'The 5 Ws of Journalism', 'Who, What, Where, When, and Why in constructing the lead paragraph.', 1, true);
    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'grammar', 'Punctuation of Direct Quotations', 'Exact positioning of inverted commas, capital letters, and reporting attribution clauses.', 2, true);
    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'Analyzing a Lead Paragraph', 'Identify the 5 Ws in: ''A passenger ferry carrying 150 people sank in the Red Sea yesterday morning due to severe gales.''', 'Who: Passenger ferry with 150 people; What: Sank; Where: In the Red Sea; When: Yesterday morning; Why: Severe gales.', 'Contains all 5 essential journalistic details in a single opening sentence.', 'medium', 1, true);
    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'In newspaper writing, the opening paragraph that answers Who, What, Where, When and Why is known as the:', '["lead paragraph", "headline", "byline", "editorial"]'::jsonb, '"lead paragraph"'::jsonb, 'The lead paragraph (المقدمة) summarizes the most vital facts in journalism.', 'easy', 1, true);
    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc1_id, v_lesson_id, 1, '# Unit 2 - Lesson 2.6: A Newspaper Report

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
- Put exact spoken words between inverted commas / quotation marks («...» or "...").
- Punctuation (comma, exclamation mark, question mark) goes **inside** the quotation marks:
  - *"We heard a deafening sound," the witness reported.*', 'Newspaper report, inverted pyramid, lead paragraph, 5 Ws, direct speech punctuation', 1);

    -- Lesson 7: Lesson 2.7: Language review 4: Reported speech (الكلام المنقول وغير المباشر)
    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'Lesson 2.7: Language review 4: Reported speech (الكلام المنقول وغير المباشر)', 'To master the rules of reported speech for statements, wh-questions, yes/no questions, and commands, including tense shifts and pronoun adjustments.', '# Unit 2 - Lesson 2.7: Language Review 4 - Reported Speech

## 1. Tense Shifts (تحويل الأزمنة للماضي خطوة واحدة إلى الوراء):
When the reporting verb is in the past (*said, told, asked, stated*):
- Present Simple $	o$ **Past Simple** (*like $	o$ liked*)
- Present Continuous $	o$ **Past Continuous** (*is doing $	o$ was doing*)
- Past Simple $	o$ **Past Perfect** (*bought $	o$ had bought*)
- Present Perfect $	o$ **Past Perfect** (*has seen $	o$ had seen*)
- will $	o$ **would**, can $	o$ **could**, may $	o$ **might**, must $	o$ **had to**

## 2. Reporting Statements:
- *Direct:* Ali said, «I am living in Sana''a.»
- *Reported:* Ali said (that) he **was living** in Sana''a.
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
- now $	o$ then
- today $	o$ that day
- yesterday $	o$ the day before / the previous day
- tomorrow $	o$ the following day / the next day
- here $	o$ there / this $	o$ that / these $	o$ those', 7, true)
    RETURNING id INTO v_lesson_id;

    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'grammar', 'Backshift of Tenses in Indirect Speech', 'Complete reference table for verb conversions from direct to reported speech.', 1, true);
    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'grammar', 'Indirect Questions and Affirmative Inversion', 'Elimination of do/does/did auxiliaries and word order normalization in indirect questions.', 2, true);
    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'Reporting a Wh- Question', 'Change into reported speech: Teacher: «Why were you absent yesterday, Tariq?»', 'The teacher asked Tariq why he had been absent the day before.', '''were'' shifts to ''had been'', subject ''he'' comes before verb, and ''yesterday'' becomes ''the day before''.', 'hard', 1, true);
    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'The rescue officer asked the survivor: ''Can you walk?'' -> The officer asked the survivor if he _______ walk.', '["could", "can", "could have", "was can"]'::jsonb, '"could"'::jsonb, '''Can'' shifts back to ''could'' in reported speech.', 'easy', 1, true);
    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc1_id, v_lesson_id, 1, '# Unit 2 - Lesson 2.7: Language Review 4 - Reported Speech

## 1. Tense Shifts (تحويل الأزمنة للماضي خطوة واحدة إلى الوراء):
When the reporting verb is in the past (*said, told, asked, stated*):
- Present Simple $	o$ **Past Simple** (*like $	o$ liked*)
- Present Continuous $	o$ **Past Continuous** (*is doing $	o$ was doing*)
- Past Simple $	o$ **Past Perfect** (*bought $	o$ had bought*)
- Present Perfect $	o$ **Past Perfect** (*has seen $	o$ had seen*)
- will $	o$ **would**, can $	o$ **could**, may $	o$ **might**, must $	o$ **had to**

## 2. Reporting Statements:
- *Direct:* Ali said, «I am living in Sana''a.»
- *Reported:* Ali said (that) he **was living** in Sana''a.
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
- now $	o$ then
- today $	o$ that day
- yesterday $	o$ the day before / the previous day
- tomorrow $	o$ the following day / the next day
-', 'Language review 4, reported speech, indirect questions, if whether, tense shifts, said told asked', 1);

    -- Lesson 8: Lesson 2.8: Armenia - 7, December 1988 (زلزال أرمينيا المدمر)
    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'Lesson 2.8: Armenia - 7, December 1988 (زلزال أرمينيا المدمر)', 'To read a factual historical news report on the Spitak earthquake, evaluate international rescue operations, and extract statistical information.', '# Unit 2 - Lesson 2.8: Armenia - 7, December 1988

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
- *humanitarian aid* (مساعدات إنسانية)', 8, true)
    RETURNING id INTO v_lesson_id;

    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'reading', 'Armenian Disaster Case Study', 'Detailed historical document covering the 1988 seismic disaster, construction failures, and global relief.', 1, true);
    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'vocabulary', 'Disaster Analysis Lexicon', 'Richter magnitude, freezing temperatures, structural failure, international solidarity.', 2, true);
    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'Analyzing Factors of High Casualty Toll', 'What two non-geological factors made the Armenian earthquake especially deadly?', '1. Poor, substandard concrete construction of buildings. 2. Severe freezing winter cold (-15 °C).', 'Buildings collapsed immediately and trapped survivors succumbed to hypothermia.', 'medium', 1, true);
    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'The earthquake that struck northern Armenia in December 1988 measured _______ on the Richter scale.', '["6.9", "8.9", "4.5", "9.2"]'::jsonb, '"6.9"'::jsonb, 'The text states the earthquake had a magnitude of 6.9 on the Richter Scale.', 'easy', 1, true);
    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc1_id, v_lesson_id, 1, '# Unit 2 - Lesson 2.8: Armenia - 7, December 1988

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
- *humanitarian aid* (مساعدات إنسانية)', 'Armenia 1988, Spitak earthquake, Richter scale 6.9, rubble, international aid', 1);

    -- Lesson 9: Lesson 2.9: Arts & Science Reader 2: Shakespeare and the physics of light and sound (القراءات الإثرائية: مسرح شكسبير وفيزياء الضوء والصوت)
    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'Lesson 2.9: Arts & Science Reader 2: Shakespeare and the physics of light and sound (القراءات الإثرائية: مسرح شكسبير وفيزياء الضوء والصوت)', 'To explore classical English theatrical literature through Shakespeare''s drama, alongside physical properties of light reflection, refraction, and sound waves.', '# Unit 2 - Lesson 2.9: Arts and Science Reader 2

## 1. Arts Reader: A Famous Play by Shakespeare:
- **William Shakespeare (1564-1616):** England''s greatest poet and playwright.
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
- **Echo (الصدى):** Reflection of sound waves off a hard, distant barrier.', 9, true)
    RETURNING id INTO v_lesson_id;

    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'literature', 'Dramatic Literary Conventions', 'Analysis of soliloquies, acts, stage directions, and poetic verse in Shakespearean tragedy.', 1, true);
    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'science', 'Optics and Acoustic Waves', 'Comparative speeds, reflection, refraction, medium requirements for light vs sound.', 2, true);
    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'Comparing Propagation of Light and Sound', 'Why do we see lightning before we hear thunder during a storm?', 'Because light travels at 300,000,000 m/s, whereas sound travels at only about 340 m/s in air.', 'Enormous difference between the speed of light and sound.', 'easy', 1, true);
    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'In drama, when an actor stands alone on stage speaking thoughts aloud to the audience, this is called a:', '["soliloquy", "headline", "dialogue", "proverb"]'::jsonb, '"soliloquy"'::jsonb, 'A soliloquy (مناجاة النفس) reveals a character''s internal thoughts to the audience.', 'medium', 1, true);
    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc1_id, v_lesson_id, 1, '# Unit 2 - Lesson 2.9: Arts and Science Reader 2

## 1. Arts Reader: A Famous Play by Shakespeare:
- **William Shakespeare (1564-1616):** England''s greatest poet and playwright.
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
- **Echo (الصدى):** Reflection of sound waves off a hard, distant barrier.', 'Arts reader, Shakespeare, soliloquy, Science reader, light and sound, reflection, refraction, echo', 1);

    -- Unit 3: Unit 3: Looking for a job (البحث عن وظيفة والمستقبل المهني)
    INSERT INTO units (part_id, title, description, sort_order, is_published)
    VALUES (v_part1_id, 'Unit 3: Looking for a job (البحث عن وظيفة والمستقبل المهني)', 'Work experience and career paths, future verb tenses (will, going to, present continuous), careers advice and conditionals, personal attributes, CV and job application letters, and business correspondence.', 3, true)
    RETURNING id INTO v_unit_id;

    -- Lesson 1: Lesson 3.1: Getting work experience (اكتساب الخبرة المهنية والتطبيق العملي)
    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'Lesson 3.1: Getting work experience (اكتساب الخبرة المهنية والتطبيق العملي)', 'To discuss the value of secondary school internships, interview skills, work shadowing, and workplace etiquette.', '# Unit 3: Looking for a Job - Lesson 3.1: Getting Work Experience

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
- **responsible** (مسؤول ويعتمد عليه)', 1, true)
    RETURNING id INTO v_lesson_id;

    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'reading', 'Secondary School Internship Programs', 'Student perspectives on spending vocational training periods in varied economic sectors.', 1, true);
    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'vocabulary', 'Vocational and Workplace Collocations', 'gain experience, apply for a placement, shadow a professional, meet deadlines.', 2, true);
    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'Defining Work Experience Benefits', 'State two reasons why secondary students should do work experience.', '1. To discover whether they genuinely enjoy a career. 2. To develop teamwork and communication skills.', 'Work experience bridges classroom theory with actual professional demands.', 'easy', 1, true);
    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'An employee who consistently arrives at work exactly on time is described as:', '["punctual", "punctualized", "impatient", "ambitious"]'::jsonb, '"punctual"'::jsonb, '''Punctual'' (منضبط في مواعيده) means arriving on time.', 'easy', 1, true);
    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc1_id, v_lesson_id, 1, '# Unit 3: Looking for a Job - Lesson 3.1: Getting Work Experience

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
- **responsible** (مسؤول ويعتمد عليه)', 'Work experience, looking for a job, internship, punctual, CV, supervisor', 1);

    -- Lesson 2: Lesson 3.2: Thinking about the future (التفكير في المستقبل وصيغ المستقبل)
    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'Lesson 3.2: Thinking about the future (التفكير في المستقبل وصيغ المستقبل)', 'To contrast different ways of expressing the future in English: ''will'', ''going to'', and the Present Continuous for fixed arrangements.', '# Unit 3 - Lesson 3.2: Thinking About the Future

## 1. Comparing Future Forms (صيغ التعبير عن المستقبل):

### A. ''will + Infinitive'':
- **Spontaneous decisions** made at the moment of speaking:
  - *The phone is ringing. I''ll answer it.*
- **Predictions based on opinion or belief** (often with *think, hope, believe, probably*):
  - *I think engineers will build solar cities in Yemen by 2030.*
- **Offers and promises:**
  - *I will help you write your CV tonight.*

### B. ''be going to + Infinitive'':
- **Premeditated intentions and plans** decided before the moment of speaking:
  - *I am going to study civil engineering at Sana''a University.*
- **Predictions based on clear present evidence:**
  - *Look at those dark clouds! It is going to rain.*

### C. Present Continuous (''am/is/are + -ing''):
- **Fixed arrangements** with specific times, dates, or other people:
  - *I am meeting the personnel manager tomorrow at 10:00 AM.*
  - *We are flying to Aden next Monday.*

## 2. Ministerial Exam Distinctions:
- If an appointment or booking exists $	o$ Use **Present Continuous**.
- If a prior intention exists without fixed booking $	o$ Use **be going to**.
- If decided on the spot $	o$ Use **will**.', 2, true)
    RETURNING id INTO v_lesson_id;

    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'grammar', 'Tripartite Classification of Future Forms', 'will (instant decisions/opinions) vs going to (intentions/evidence) vs present continuous (fixed plans).', 1, true);
    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'examples', 'Career Aspirations Expressions', 'Expressing long-term educational goals with going to and future predictions.', 2, true);
    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'Choosing Between ''will'' and ''going to''', 'Complete: ''Why have you bought that paint?'' - ''I _______ paint my bedroom this weekend.''', 'I **am going to paint** my bedroom this weekend.', 'Buying the paint proves prior intention and planning, so ''going to'' is required.', 'medium', 1, true);
    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'I have already booked the flight tickets. I _______ to Cairo next Friday morning.', '["am flying", "will fly", "fly", "have flown"]'::jsonb, '"am flying"'::jsonb, 'Fixed arrangements with booked tickets take the Present Continuous ''am flying''.', 'hard', 1, true);
    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc1_id, v_lesson_id, 1, '# Unit 3 - Lesson 3.2: Thinking About the Future

## 1. Comparing Future Forms (صيغ التعبير عن المستقبل):

### A. ''will + Infinitive'':
- **Spontaneous decisions** made at the moment of speaking:
  - *The phone is ringing. I''ll answer it.*
- **Predictions based on opinion or belief** (often with *think, hope, believe, probably*):
  - *I think engineers will build solar cities in Yemen by 2030.*
- **Offers and promises:**
  - *I will help you write your CV tonight.*

### B. ''be going to + Infinitive'':
- **Premeditated intentions and plans** decided before the moment of speaking:
  - *I am going to study civil engineering at Sana''a University.*
- **Predictions based on clear present evidence:**
  - *Look at those dark clouds! It is going to rain.*

### C. Present Continuous (''am/is/are + -ing''):
- **Fixed arrangements** with specific times, dates, or other people:
  - *I am meeting the personnel manager tomorrow at 10:00 AM.*
  - *We are flying to Aden next Monday.*

## 2. Ministerial Exam Distinctions:
- If an appointment or booking exists $	o$ Use **Present Continuous**.
- If a prior intention exists without fixed booking $	o$ Use **be going to**.
- If decided on the spot $	o$ Use **will**.', 'Thinking about the future, will vs going to, present continuous for arrangements, career planning', 1);

    -- Lesson 3: Lesson 3.3: Getting careers advice (استشارة التوجيه المهني)
    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'Lesson 3.3: Getting careers advice (استشارة التوجيه المهني)', 'To ask for and give career guidance using modal expressions (ought to, had better, should, why don''t you).', '# Unit 3 - Lesson 3.3: Getting Careers Advice

## 1. Dialogue between Careers Adviser and Student:
- **Adviser:** *What subjects do you enjoy most at school, Tariq?*
- **Tariq:** *I love mathematics and physics, but I don''t really enjoy biology or chemistry.*
- **Adviser:** *Have you thought about an engineering career?*
- **Tariq:** *Yes, but I am not sure which branch to choose.*
- **Adviser:** *If I were you, I would visit the engineering faculty open day. You ought to speak with practicing electrical engineers.*

## 2. Expressions for Giving Advice:
- *You should / shouldn''t + Inf* (نصيحة عامة)
- *You ought to + Inf* (واجب أو نصيحة قوية)
- *You had better (''d better) + Inf* (نصيحة مشددة مع تحذير من العواقب)
- *If I were you, I would + Inf* (لو كنت مكانك)
- *Why don''t you + Inf ...?* (اقتراح مهذب)
- *Have you considered + V-ing ...?* (هل فكرت في...)', 3, true)
    RETURNING id INTO v_lesson_id;

    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'dialogue', 'Careers Guidance Counseling Session', 'Analytical dialogue evaluating academic interests, job market trends, and technical aptitudes.', 1, true);
    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'grammar', 'Pragmatic Formulae for Advisory Functions', 'ought to, had better, should, if I were you, have you considered.', 2, true);
    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'Giving Strong Advice with ''had better''', 'Give strong advice to an applicant who has an interview tomorrow at 8:00 AM.', 'You had better go to bed early tonight so you aren''t late for your interview.', '''Had better'' expresses urgent advice with negative consequences if ignored.', 'medium', 1, true);
    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'If you want to become a commercial pilot, you _______ have excellent eyesight and mathematics skills.', '["must", "might", "can", "could"]'::jsonb, '"must"'::jsonb, '''Must'' expresses an absolute professional requirement.', 'easy', 1, true);
    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc1_id, v_lesson_id, 1, '# Unit 3 - Lesson 3.3: Getting Careers Advice

## 1. Dialogue between Careers Adviser and Student:
- **Adviser:** *What subjects do you enjoy most at school, Tariq?*
- **Tariq:** *I love mathematics and physics, but I don''t really enjoy biology or chemistry.*
- **Adviser:** *Have you thought about an engineering career?*
- **Tariq:** *Yes, but I am not sure which branch to choose.*
- **Adviser:** *If I were you, I would visit the engineering faculty open day. You ought to speak with practicing electrical engineers.*

## 2. Expressions for Giving Advice:
- *You should / shouldn''t + Inf* (نصيحة عامة)
- *You ought to + Inf* (واجب أو نصيحة قوية)
- *You had better (''d better) + Inf* (نصيحة مشددة مع تحذير من العواقب)
- *If I were you, I would + Inf* (لو كنت مكانك)
- *Why don''t you + Inf ...?* (اقتراح مهذب)
- *Have you considered + V-ing ...?* (هل فكرت في...)', 'Careers advice, guidance, ought to, had better, if I were you, career options', 1);

    -- Lesson 4: Lesson 3.4: Language review 5: Conditionals Type 1 and 2 (الجمل الشرطية: النوعان الأول والثاني)
    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'Lesson 3.4: Language review 5: Conditionals Type 1 and 2 (الجمل الشرطية: النوعان الأول والثاني)', 'To master First Conditional (real future possibilities) and Second Conditional (unreal/hypothetical situations) in career decision-making.', '# Unit 3 - Lesson 3.4: Language Review 5 - Conditionals

## 1. First Conditional (النوع الشرطي الأول - الاحتمال الواقعي في المستقبل):
- **Function:** Real, probable situations in the future.
- **Form:**
  $$	ext{If} + 	ext{Present Simple}, \dots 	ext{will / can / may} + 	ext{Infinitive}$$
- *Examples:*
  - *If I **pass** my secondary exams with distinction, I **will study** medicine.*
  - *If the company **offers** him the job, he **will move** to Aden.*

## 2. Second Conditional (النوع الشرطي الثاني - الافتراض غير الواقعي):
- **Function:** Unreal, imaginary, or highly unlikely situations in the present or future.
- **Form:**
  $$	ext{If} + 	ext{Past Simple}, \dots 	ext{would / could / might} + 	ext{Infinitive}$$
- *Examples:*
  - *If I **had** a pilot''s license, I **would fly** around the world.* (I don''t have a license).
  - *If he **spoke** fluent French, he **could apply** for the diplomatic post.*
- **Note:** *were* is traditionally used for all persons with verb *to be*:
  - *If I **were** you, I would take that computer course.*

## 3. Comparison Summary Table:
| Conditional | If-Clause | Main Clause | Meaning |
| :--- | :--- | :--- | :--- |
| **Type 1** | Present Simple (do/does) | will + Inf | Real, likely future |
| **Type 2** | Past Simple (did) | would + Inf | Imaginary, hypothetical |', 4, true)
    RETURNING id INTO v_lesson_id;

    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'grammar', 'Type 1 vs Type 2 Syntactic Architectures', 'Contrasting verb tenses across both conditional clauses and communicative intentions.', 1, true);
    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'grammar', 'The Hypothetical Subjunctive ''If I were you''', 'Usage of were across all singular subjects for advice and counterfactual assumptions.', 2, true);
    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'Transforming Conditional Types', 'Transform to Second Conditional: ''If he trains hard, he will win the scholarship.''', 'If he **trained** hard, he **would win** the scholarship.', 'Shift present simple ''trains'' to past ''trained'', and ''will'' to ''would''.', 'medium', 1, true);
    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'If you _______ a million dollars, what career would you pursue?', '["won", "win", "have won", "had won"]'::jsonb, '"won"'::jsonb, 'The result clause has ''would you pursue'' (Type 2), requiring Past Simple ''won'' in the if-clause.', 'medium', 1, true);
    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc1_id, v_lesson_id, 1, '# Unit 3 - Lesson 3.4: Language Review 5 - Conditionals

## 1. First Conditional (النوع الشرطي الأول - الاحتمال الواقعي في المستقبل):
- **Function:** Real, probable situations in the future.
- **Form:**
  $$	ext{If} + 	ext{Present Simple}, \dots 	ext{will / can / may} + 	ext{Infinitive}$$
- *Examples:*
  - *If I **pass** my secondary exams with distinction, I **will study** medicine.*
  - *If the company **offers** him the job, he **will move** to Aden.*

## 2. Second Conditional (النوع الشرطي الثاني - الافتراض غير الواقعي):
- **Function:** Unreal, imaginary, or highly unlikely situations in the present or future.
- **Form:**
  $$	ext{If} + 	ext{Past Simple}, \dots 	ext{would / could / might} + 	ext{Infinitive}$$
- *Examples:*
  - *If I **had** a pilot''s license, I **would fly** around the world.* (I don''t have a license).
  - *If he **spoke** fluent French, he **could apply** for the diplomatic post.*
- **Note:** *were* is traditionally used for all persons with verb *to be*:
  - *If I **were** you, I would take that computer course.*

## 3. Comparison Summary Table:
| Conditional | If-Clause | Main Clause | Meaning |
| :--- | :--- | :--- | :--- |
| **Type 1** | Present Simple (do/does) | will + Inf | Real, likely future |
| **Type 2** | Past Simple (did) | would + Inf | Imaginary, hypothetical |', 'Language review 5, Conditionals Type 1 and 2, if past simple would, if present simple will, hypothetical', 1);

    -- Lesson 5: Lesson 3.5: Jobs and qualities (المهن والصفات الشخصية والمهنية)
    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'Lesson 3.5: Jobs and qualities (المهن والصفات الشخصية والمهنية)', 'To match professional job titles with required personal attributes and character adjectives, expanding occupational vocabulary.', '# Unit 3 - Lesson 3.5: Jobs and Qualities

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
5. **Architect (مهندس معماري):** creative, imaginative, and mathematically precise.', 5, true)
    RETURNING id INTO v_lesson_id;

    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'vocabulary', 'Adjectives of Professional Demeanor', 'reliable, punctual, ambitious, decisive, patient, cooperative, resourceful.', 1, true);
    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'reading', 'Occupational Profiles and Job Person Specifications', 'Analyzing personnel requirements across medicine, engineering, education, and finance.', 2, true);
    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'Defining Professional Qualities', 'Which adjective describes an employee who can make rapid and firm decisions in emergencies?', 'Decisive (حاسم).', '''Decisive'' means having the ability to decide firmly and quickly.', 'easy', 1, true);
    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'An accountant needs to be extremely _______ because any mistake in figures can cause massive financial losses.', '["accurate", "impatient", "careless", "noisy"]'::jsonb, '"accurate"'::jsonb, 'An accountant must be ''accurate'' (دقيق للغاية) when dealing with financial figures.', 'easy', 1, true);
    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc1_id, v_lesson_id, 1, '# Unit 3 - Lesson 3.5: Jobs and Qualities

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
5. **Architect (مهندس معماري):** creative, imaginative, and mathematically precise.', 'Jobs and qualities, reliable, punctual, ambitious, decisive, patient, accurate', 1);

    -- Lesson 6: Lesson 3.6: Applying for a job: The CV and Cover Letter (التقدم لوظيفة: السيرة الذاتية ورسالة التغطية)
    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'Lesson 3.6: Applying for a job: The CV and Cover Letter (التقدم لوظيفة: السيرة الذاتية ورسالة التغطية)', 'To understand the standardized structure of a Curriculum Vitae (CV) and draft a professional job application cover letter.', '# Unit 3 - Lesson 3.6: Applying for a Job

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
- Closing: *«I enclose my Curriculum Vitae for your consideration. I am available for an interview at any convenient time.»*', 6, true)
    RETURNING id INTO v_lesson_id;

    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'writing', 'Standard CV Modular Architecture', 'Step-by-step layout of personal information, education, work history, and referees.', 1, true);
    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'writing', 'Application Cover Letter Formal Phrasing', 'Formulaic opening and closing conventions for professional recruitment correspondence.', 2, true);
    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'Drafting Cover Letter Opening', 'Write the standard formal opening sentence for a job application letter for a technician post.', 'I am writing to apply for the position of lab technician advertised in the Yemen Observer on 15th October.', 'States the post, source of advertisement, and date precisely.', 'medium', 1, true);
    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'In a CV, people who can provide a professional reference regarding your character and work ability are called:', '["referees", "supervisors", "trainees", "applicants"]'::jsonb, '"referees"'::jsonb, 'Referees (المُعرّفون) are individuals listed on a CV to verify competence and integrity.', 'easy', 1, true);
    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc1_id, v_lesson_id, 1, '# Unit 3 - Lesson 3.6: Applying for a Job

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
- Closing: *«I enclose my Curriculum Vitae for your consideration. I am available for an interview at any convenient time.»*', 'Applying for a job, CV, curriculum vitae, cover letter, referees, personal profile', 1);

    -- Lesson 7: Lesson 3.7: Language review 6: Modals of obligation and formal correspondence (أفعال الإلزام والمراسلات الرسمية)
    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'Lesson 3.7: Language review 6: Modals of obligation and formal correspondence (أفعال الإلزام والمراسلات الرسمية)', 'To differentiate degrees of obligation (must, have to, should, need to) and master formal letter conventions.', '# Unit 3 - Lesson 3.7: Language Review 6

## 1. Modals of Obligation and Necessity (أفعال الإلزام والضرورة):
- **must (إلزام قوي نابع من المتكلم أو قانون حاسم):**
  - *Applicants **must** submit their applications before 1st December.*
  - *You **must not** smoke in the laboratory.* (نهي قاطع / حظر).
- **have to / has to (إلزام مفروض بقواعد أو لوائح خارجية):**
  - *Doctors **have to** work night shifts.*
  - *I **had to** wear a suit for the interview.* (past obligation).
- **don''t have to / doesn''t have to (انعدام الضرورة):**
  - *You **don''t have to** pay for the brochure; it is free.* (ليس من الضروري).
- **should / ought to (نصيحة وتوجيه أخلاقي):**
  - *You **should** prepare some questions to ask the interviewer.*

## 2. Formal Letter Conventions:
- **Salutation and Sign-off Pairing (قواعد افتتاح وختام الرسالة الرسمية):**
  - If you know the recipient''s name:
    *Dear Mr. Al-Qadi $\longrightarrow$ **Yours sincerely**,*
  - If you do NOT know the recipient''s name:
    *Dear Sir or Madam $\longrightarrow$ **Yours faithfully**,*
- **Forbidden in Formal Letters:**
  - Contractions (*I am*, NOT *I''m*; *I cannot*, NOT *I can''t*).
  - Slang and informal colloquialisms.', 7, true)
    RETURNING id INTO v_lesson_id;

    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'grammar', 'Hierarchy of Modal Verbs of Obligation', 'must, have to, don''t have to, should, mustn''t (prohibition vs absence of obligation).', 1, true);
    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'writing', 'Epistolary Salutations and Sign-Offs', 'Strict matching between Dear Sir/Madam + Yours faithfully, and Dear Mr/Ms + Yours sincerely.', 2, true);
    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'Distinguishing ''mustn''t'' from ''don''t have to''', 'Fill in the blank with ''mustn''t'' or ''don''t have to'': ''You _______ touch those live electric wires; it is deadly.''', 'You **must not (mustn''t)** touch those live electric wires.', '''Mustn''t'' indicates strict danger and prohibition, whereas ''don''t have to'' means lack of obligation.', 'medium', 1, true);
    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'If you begin a formal business letter with ''Dear Sir or Madam'', you must conclude it with:', '["Yours faithfully", "Yours sincerely", "Best wishes", "Yours truly"]'::jsonb, '"Yours faithfully"'::jsonb, '''Dear Sir or Madam'' must strictly pair with ''Yours faithfully'' in formal English.', 'easy', 1, true);
    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc1_id, v_lesson_id, 1, '# Unit 3 - Lesson 3.7: Language Review 6

## 1. Modals of Obligation and Necessity (أفعال الإلزام والضرورة):
- **must (إلزام قوي نابع من المتكلم أو قانون حاسم):**
  - *Applicants **must** submit their applications before 1st December.*
  - *You **must not** smoke in the laboratory.* (نهي قاطع / حظر).
- **have to / has to (إلزام مفروض بقواعد أو لوائح خارجية):**
  - *Doctors **have to** work night shifts.*
  - *I **had to** wear a suit for the interview.* (past obligation).
- **don''t have to / doesn''t have to (انعدام الضرورة):**
  - *You **don''t have to** pay for the brochure; it is free.* (ليس من الضروري).
- **should / ought to (نصيحة وتوجيه أخلاقي):**
  - *You **should** prepare some questions to ask the interviewer.*

## 2. Formal Letter Conventions:
- **Salutation and Sign-off Pairing (قواعد افتتاح وختام الرسالة الرسمية):**
  - If you know the recipient''s name:
    *Dear Mr. Al-Qadi $\longrightarrow$ **Yours sincerely**,*
  - If you do NOT know the recipient''s name:
    *Dear Sir or Madam $\longrightarrow$ **Yours faithfully**,*
- **Forbidden in Formal Letters:**
  - Contractions (*I am*, NOT *I''m*; *I cannot*, NOT *I can''t*).
  - Slang and informal colloquialisms.', 'Language review 6, modals of obligation, must have to, Yours faithfully, Yours sincerely, formal letter', 1);

    -- Lesson 8: Lesson 3.8: A business letter (الرسالة التجارية والرسمية)
    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'Lesson 3.8: A business letter (الرسالة التجارية والرسمية)', 'To understand the full-block layout of formal business letters, formatting dates, addresses, subject lines, and professional sign-offs.', '# Unit 3 - Lesson 3.8: A Business Letter

## 1. Standard Full-Block Business Letter Layout:
1. **Sender''s Address:** Top right or top left (no recipient name here).
2. **Date:** Below sender address (e.g., *14th November 2026* or *November 14, 2026*).
3. **Recipient''s Name, Title & Address:** Left margin (e.g., *The Personnel Director, Yemen Gas Company, Sana''a*).
4. **Salutation:** *Dear Mr. Kassem,* or *Dear Sir or Madam,*
5. **Subject Heading (Re:):** Underlined or bold (e.g., **Re: Application for Position of Junior Accountant**).
6. **Opening Paragraph:** Reason for writing.
7. **Body Paragraph(s):** Supporting information, qualifications, and response to specific requirements.
8. **Action Call / Closing Paragraph:** Stating what next step is expected.
9. **Complimentary Close:** *Yours sincerely,* / *Yours faithfully,*
10. **Signature and Typed Name:** Hand-written signature followed by printed full name and job title below.

## 2. Ministerial Exam Writing Sample:
- Practicing full layout reproduction with zero margin and punctuation mistakes.', 8, true)
    RETURNING id INTO v_lesson_id;

    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'writing', 'Anatomy of the Formal Business Letter', '10-point checklist covering sender address, date format, inside address, subject line, and sign-offs.', 1, true);
    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'writing', 'Communicative Business Phrasing', 'I look forward to hearing from you, Please find enclosed, Further to your advertisement.', 2, true);
    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'Formatting the Date in Formal Letters', 'Which is the standard, unambiguous British English format for writing dates in formal business letters?', '15th October 2026 (or 15 October 2026).', 'Avoid numerical ambiguity like 10/11/2026 which differs between US and UK systems.', 'easy', 1, true);
    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'In a business letter, the abbreviation ''Re:'' preceding the subject line stands for:', '["Regarding / Reference", "Reply immediately", "Receiver address", "Return email"]'::jsonb, '"Regarding / Reference"'::jsonb, '''Re:'' stands for ''Regarding'' or ''Reference'' (بخصوص / بالإشارة إلى).', 'easy', 1, true);
    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc1_id, v_lesson_id, 1, '# Unit 3 - Lesson 3.8: A Business Letter

## 1. Standard Full-Block Business Letter Layout:
1. **Sender''s Address:** Top right or top left (no recipient name here).
2. **Date:** Below sender address (e.g., *14th November 2026* or *November 14, 2026*).
3. **Recipient''s Name, Title & Address:** Left margin (e.g., *The Personnel Director, Yemen Gas Company, Sana''a*).
4. **Salutation:** *Dear Mr. Kassem,* or *Dear Sir or Madam,*
5. **Subject Heading (Re:):** Underlined or bold (e.g., **Re: Application for Position of Junior Accountant**).
6. **Opening Paragraph:** Reason for writing.
7. **Body Paragraph(s):** Supporting information, qualifications, and response to specific requirements.
8. **Action Call / Closing Paragraph:** Stating what next step is expected.
9. **Complimentary Close:** *Yours sincerely,* / *Yours faithfully,*
10. **Signature and Typed Name:** Hand-written signature followed by printed full name and job title below.

## 2. Ministerial Exam Writing Sample:
- Practicing full layout reproduction with zero margin and punctuation mistakes.', 'A business letter, layout, full-block, sender address, subject line Re, Yours sincerely', 1);

    -- Lesson 9: Lesson 3.9: Arts & Science Reader 3: Arab scientists and vaccinations (القراءات الإثرائية: علماء العرب واللقاحات)
    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'Lesson 3.9: Arts & Science Reader 3: Arab scientists and vaccinations (القراءات الإثرائية: علماء العرب واللقاحات)', 'To celebrate historical Arab contributions to science and medicine, and analyze Edward Jenner''s discovery of vaccination and the immune system.', '# Unit 3 - Lesson 3.9: Arts and Science Reader 3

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
  - Eradicated smallpox globally and dramatically reduced polio and measles worldwide.', 9, true)
    RETURNING id INTO v_lesson_id;

    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'history', 'Golden Age of Islamic Science', 'Contributions of Ibn al-Haytham (optics), Al-Razi (medicine), and Ibn Sina (canon of medicine).', 1, true);
    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'science', 'Immunology & Disease Eradication', 'Edward Jenner''s cowpox hypothesis, antibody generation, and public health immunization programs.', 2, true);
    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'Ibn al-Haytham''s Discovery', 'What fundamental breakthrough did Ibn al-Haytham make concerning the mechanism of human vision?', 'He demonstrated scientifically that vision occurs because light rays reflect from objects into the eye, not vice versa.', 'Overturned centuries of Greek misconceptions.', 'medium', 1, true);
    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'The English physician who developed the first successful smallpox vaccine in 1796 was:', '["Edward Jenner", "Alexander Fleming", "Louis Pasteur", "Ibn Sina"]'::jsonb, '"Edward Jenner"'::jsonb, 'Edward Jenner developed the smallpox vaccine using cowpox in 1796.', 'easy', 1, true);
    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc1_id, v_lesson_id, 1, '# Unit 3 - Lesson 3.9: Arts and Science Reader 3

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
  - Eradicated smallpox globally and dramatically reduced polio and measles worldwide.', 'Arts reader, Arab scientists, Ibn al-Haytham, Al-Razi, Ibn Sina, vaccination, Edward Jenner, smallpox', 1);

    -- Unit 4: Unit 4: Tables, flow charts and diagrams (الجداول والمخططات والرسوم البيانية)
    INSERT INTO units (part_id, title, description, sort_order, is_published)
    VALUES (v_part1_id, 'Unit 4: Tables, flow charts and diagrams (الجداول والمخططات والرسوم البيانية)', 'Vocabulary for nutrition and cooking; agricultural traditions and cash crops in Yemen; passive voice in technical processes; word formation (prefixes and suffixes); interpreting charts and graphs; expressing cause and effect; and industrial flowcharts.', 4, true)
    RETURNING id INTO v_unit_id;

    -- Lesson 1: Lesson 4.1: Food and nutrition (الغذاء والتغذية الصحية المتوازنة)
    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'Lesson 4.1: Food and nutrition (الغذاء والتغذية الصحية المتوازنة)', 'To identify the major nutritional categories (proteins, carbohydrates, fats, vitamins, minerals, water, and fibre) and explain balanced dietary needs.', '# Unit 4: Tables, Flow Charts and Diagrams - Lesson 4.1: Food and Nutrition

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
A healthy diet contains the correct proportions of all seven essential food components without excessive fat or sugar.', 1, true)
    RETURNING id INTO v_lesson_id;

    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'vocabulary', 'Nutrient Classification Lexicon', 'carbohydrates, proteins, fats, vitamins, minerals, fibre, balanced diet.', 1, true);
    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'science', 'Biological Roles of Nutrients', 'Energy provision, cellular regeneration, enzyme cofactors, and skeletal fortification.', 2, true);
    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'Identifying Mineral Functions', 'Which mineral found in dairy products works with Vitamin D to build strong bones and teeth?', 'Calcium (الكالسيوم).', 'Calcium is the mineral responsible for bone density and dental structure.', 'easy', 1, true);
    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'Which food group is primarily responsible for the growth of new cells and the repair of damaged body tissues?', '["Proteins", "Carbohydrates", "Fibre", "Sugars"]'::jsonb, '"Proteins"'::jsonb, 'Proteins are the essential structural building blocks required for bodily growth and repair.', 'easy', 1, true);
    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc1_id, v_lesson_id, 1, '# Unit 4: Tables, Flow Charts and Diagrams - Lesson 4.1: Food and Nutrition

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
A healthy diet contains the correct proportions of all seven essential food components without excessive fat or sugar.', 'Food, nutrition, proteins, carbohydrates, vitamins, minerals, balanced diet, calcium, iron', 1);

    -- Lesson 2: Lesson 4.2: Learning to cook (تعلم الطهي وصيغ التعليمات والأوامر)
    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'Lesson 4.2: Learning to cook (تعلم الطهي وصيغ التعليمات والأوامر)', 'To use imperative verbs and chronological sequence connectors (first, then, next, after that, finally) in cooking recipes and procedural instructions.', '# Unit 4 - Lesson 4.2: Learning to Cook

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
- Instructions use the **Imperative Mood** (base verb without subject): *Wash, Stir, Do not boil*.', 2, true)
    RETURNING id INTO v_lesson_id;

    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'vocabulary', 'Kitchen & Food Preparation Verbs', 'chop, slice, peel, boil, fry, bake, stir, pour, simmer.', 1, true);
    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'grammar', 'Instructional Imperatives and Sequence Linkers', 'First, next, then, after that, finally with zero-subject imperative verbs.', 2, true);
    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'Using Sequence Connectors', 'Arrange the steps: ''Then add salt. First boil the water. Finally serve the soup.''', 'First, boil the water. Then, add salt. Finally, serve the soup.', 'Chronological order: First -> Then -> Finally.', 'easy', 1, true);
    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'To cut vegetables like onions or parsley into very small pieces with a sharp knife is to _______ them.', '["chop", "boil", "pour", "bake"]'::jsonb, '"chop"'::jsonb, '''Chop'' (يفرّم) means cutting into small pieces.', 'easy', 1, true);
    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc1_id, v_lesson_id, 1, '# Unit 4 - Lesson 4.2: Learning to Cook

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
- Instructions use the **Imperative Mood** (base verb without subject): *Wash, Stir, Do not boil*.', 'Learning to cook, sequence connectors, first, then, after that, finally, imperative verbs, chop, boil', 1);

    -- Lesson 3: Lesson 4.3: Agriculture in Yemen (الزراعة في اليمن والمدرجات الجبلية)
    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'Lesson 4.3: Agriculture in Yemen (الزراعة في اليمن والمدرجات الجبلية)', 'To read and understand an informative text on Yemeni agricultural history, mountain terraces, spate irrigation, cash crops, and water management.', '# Unit 4 - Lesson 4.3: Agriculture in Yemen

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
- **Fruits and Vegetables:** Grapes (Al-Rawda, Sana''a), pomegranates (Sa''adah), mangoes, bananas, tomatoes.

## 3. Modern Challenges:
- Ground-water depletion through excessive well drilling.
- Competition from qat farming at the expense of vital food grains.', 3, true)
    RETURNING id INTO v_lesson_id;

    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'reading', 'Agrarian Heritage of Yemen', 'Analysis of mountain terracing engineering, ancient dams, and traditional spate irrigation networks.', 1, true);
    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'vocabulary', 'Agricultural and Economic Terminology', 'terraces, spate irrigation, soil erosion, cash crop, Mocha coffee, sorghum.', 2, true);
    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'Understanding the Function of Terraces', 'What is the primary ecological purpose of building stone terraces on Yemeni mountains?', 'To prevent soil erosion from seasonal monsoon rains and trap moisture for farming.', 'Terraces retain precious topsoil and rainwater on steep slopes.', 'medium', 1, true);
    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'Historically, world-famous Yemeni coffee was exported to Europe and the world through the port of:', '["Mocha", "Aden", "Hodeidah", "Mukalla"]'::jsonb, '"Mocha"'::jsonb, 'Yemeni coffee was exported through the historic port of Mocha (Al-Makha).', 'easy', 1, true);
    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc1_id, v_lesson_id, 1, '# Unit 4 - Lesson 4.3: Agriculture in Yemen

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
- **Fruits and Vegetables:** Grapes (Al-Rawda, Sana''a), pomegranates (Sa''adah), mangoes, bananas, tomatoes.

## 3. Modern Challenges:
- Ground-water depletion through excessive well drilling.
- Competition from qat farming at the expense of vital food grains.', 'Agriculture in Yemen, mountain terraces, spate irrigation, Mocha coffee, cash crops, soil erosion', 1);

    -- Lesson 4: Lesson 4.4: Language review 7: Passive voice in processes (المبني للمجهول في العمليات والتعليمات)
    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'Lesson 4.4: Language review 7: Passive voice in processes (المبني للمجهول في العمليات والتعليمات)', 'To master the construction of the passive voice across present and modal structures to describe industrial, scientific, and agricultural processes.', '# Unit 4 - Lesson 4.4: Language Review 7 - Passive Voice in Processes

## 1. Why Use the Passive in Technical Descriptions?
In technical descriptions and manufacturing flow charts:
- The **process / action** is significant, while the human agent is irrelevant, obvious, or unknown.
- *Active:* Workers pick the coffee cherries by hand.
- *Passive:* The coffee cherries **are picked** by hand.

## 2. Formation of Present Passive:
$$	ext{Subject (Object of active)} + \mathbf{am / is / are} + \mathbf{Past Participle (V3)}$$
- *Singular:* Cotton **is grown** in Abyan.
- *Plural:* Coffee beans **are dried** in the sun for two weeks.

## 3. Modal Passive in Procedures:
$$	ext{Modal (must, should, can, will)} + \mathbf{be} + \mathbf{Past Participle (V3)}$$
- *Perishable foods **must be kept** in a refrigerator.*
- *The tea leaves **should be harvested** early in the morning.*
- *The seeds **can be stored** for up to two years in dry conditions.*

## 4. Full Process Chain Example (Coffee Production):
1. Ripe red berries **are picked**.
2. The outer pulp **is removed** by machines.
3. The beans **are washed** and fermented in water tanks.
4. The beans **are spread** out on flat roofs to dry in the sun.
5. The dried coffee beans **are roasted** and ground into powder.', 4, true)
    RETURNING id INTO v_lesson_id;

    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'grammar', 'Present Simple Passive Mechanics', 'am/is/are + V3 with singular and plural subjects in non-personal scientific registers.', 1, true);
    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'grammar', 'Modal Auxiliary Passive Formations', 'must be done, should be checked, can be preserved.', 2, true);
    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'Converting Active Process into Passive', 'Change to passive: ''Farmers irrigate the crops twice a week.''', 'The crops are irrigated twice a week.', 'Plural subject ''The crops'' + ''are'' + regular past participle ''irrigated''.', 'easy', 1, true);
    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'In Yemen, sorghum seeds _______ in fertile soil at the onset of the rainy season.', '["are planted", "is planted", "plants", "were planting"]'::jsonb, '"are planted"'::jsonb, 'Plural subject ''sorghum seeds'' in general present passive takes ''are planted''.', 'easy', 1, true);
    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc1_id, v_lesson_id, 1, '# Unit 4 - Lesson 4.4: Language Review 7 - Passive Voice in Processes

## 1. Why Use the Passive in Technical Descriptions?
In technical descriptions and manufacturing flow charts:
- The **process / action** is significant, while the human agent is irrelevant, obvious, or unknown.
- *Active:* Workers pick the coffee cherries by hand.
- *Passive:* The coffee cherries **are picked** by hand.

## 2. Formation of Present Passive:
$$	ext{Subject (Object of active)} + \mathbf{am / is / are} + \mathbf{Past Participle (V3)}$$
- *Singular:* Cotton **is grown** in Abyan.
- *Plural:* Coffee beans **are dried** in the sun for two weeks.

## 3. Modal Passive in Procedures:
$$	ext{Modal (must, should, can, will)} + \mathbf{be} + \mathbf{Past Participle (V3)}$$
- *Perishable foods **must be kept** in a refrigerator.*
- *The tea leaves **should be harvested** early in the morning.*
- *The seeds **can be stored** for up to two years in dry conditions.*

## 4. Full Process Chain Example (Coffee Production):
1. Ripe red berries **are picked**.
2. The outer pulp **is removed** by machines.
3. The beans **are washed** and fermented in water tanks.
4. The beans **are spread** out on flat roofs to dry in the sun.
5. The dried coffee beans **are roasted** and ground into powder.', 'Language review 7, passive voice, processes, is grown, are harvested, modal passive, must be kept', 1);

    -- Lesson 5: Lesson 4.5: Words and more words: Word formation (اشتقاق الكلمات: السوابق واللواحق)
    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'Lesson 4.5: Words and more words: Word formation (اشتقاق الكلمات: السوابق واللواحق)', 'To understand morphological processes: forming antonyms using negative prefixes (un-, dis-, im-, in-) and deriving nouns/adjectives via suffixes (-tion, -ment, -able).', '# Unit 4 - Lesson 4.5: Words and More Words - Word Formation

## 1. Negative Prefixes (سوابق النفي والعكس):
A prefix is a group of letters added to the **beginning** of a root word to reverse its meaning:
- **un-:** *happy $	o$ unhappy, usual $	o$ unusual, certain $	o$ uncertain, lucky $	o$ unlucky*
- **dis-:** *agree $	o$ disagree, appear $	o$ disappear, like $	o$ dislike, obey $	o$ disobey*
- **im-** (usually before words starting with m or p): *patient $	o$ impatient, possible $	o$ impossible, polite $	o$ impolite*
- **in-:** *accurate $	o$ inaccurate, direct $	o$ indirect, complete $	o$ incomplete*
- **il-** (before l): *legal $	o$ illegal, literate $	o$ illiterate*
- **ir-** (before r): *regular $	o$ irregular, responsible $	o$ irresponsible*

## 2. Derivational Suffixes (لواحق الاشتقاق لتكوين الأسماء والصفات):
A suffix is added to the **end** of a word to alter its grammatical part of speech:

### A. Noun-forming Suffixes:
- **-tion / -ation:** *pollute $	o$ pollution, educate $	o$ education, irrigate $	o$ irrigation*
- **-ment:** *develop $	o$ development, govern $	o$ government, arrange $	o$ arrangement*
- **-ness:** *dark $	o$ darkness, illness, kindness, weakness*
- **-er / -or (Agent nouns):** *farm $	o$ farmer, inspect $	o$ inspector, conduct $	o$ conductor*

### B. Adjective-forming Suffixes:
- **-able / -ible (capable of being):** *wash $	o$ washable, accept $	o$ acceptable, digest $	o$ digestible*
- **-ful (full of):** *care $	o$ careful, help $	o$ helpful, beauty $	o$ beautiful*
- **-less (without):** *care $	o$ careless, home $	o$ homeless, cloud $	o$ cloudless*

## 3. Ministerial Exam Table:
| Verb | Noun | Adjective |
| :--- | :--- | :--- |
| decide | decision | decisive |
| rely | reliance | reliable |
| pollute | pollution | polluted |', 5, true)
    RETURNING id INTO v_lesson_id;

    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'vocabulary', 'Prefix Morphology Matrix', 'Rules for un-, dis-, im-, in-, il-, and ir- with phonetic harmony constraints.', 1, true);
    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'vocabulary', 'Suffix Derivations for Nominalization', 'Conversion of verbs and adjectives to abstract and agent nouns (-tion, -ment, -ness, -er).', 2, true);
    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'Forming Opposites with Prefixes', 'What is the correct negative prefix for the adjective ''polite''?', 'impolite (unpolite is incorrect).', 'Words starting with ''p'' generally take the prefix ''im-''.', 'easy', 1, true);
    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'The noun form derived from the verb ''pollute'' is:', '["pollution", "pollutement", "pollutness", "pollutable"]'::jsonb, '"pollution"'::jsonb, 'The suffix ''-tion'' attaches to ''pollute'' to form the noun ''pollution''.', 'easy', 1, true);
    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc1_id, v_lesson_id, 1, '# Unit 4 - Lesson 4.5: Words and More Words - Word Formation

## 1. Negative Prefixes (سوابق النفي والعكس):
A prefix is a group of letters added to the **beginning** of a root word to reverse its meaning:
- **un-:** *happy $	o$ unhappy, usual $	o$ unusual, certain $	o$ uncertain, lucky $	o$ unlucky*
- **dis-:** *agree $	o$ disagree, appear $	o$ disappear, like $	o$ dislike, obey $	o$ disobey*
- **im-** (usually before words starting with m or p): *patient $	o$ impatient, possible $	o$ impossible, polite $	o$ impolite*
- **in-:** *accurate $	o$ inaccurate, direct $	o$ indirect, complete $	o$ incomplete*
- **il-** (before l): *legal $	o$ illegal, literate $	o$ illiterate*
- **ir-** (before r): *regular $	o$ irregular, responsible $	o$ irresponsible*

## 2. Derivational Suffixes (لواحق الاشتقاق لتكوين الأسماء والصفات):
A suffix is added to the **end** of a word to alter its grammatical part of speech:

### A. Noun-forming Suffixes:
- **-tion / -ation:** *pollute $	o$ pollution, educate $	o$ education, irrigate $	o$ irrigation*
- **-ment:** *develop $	o$ development, govern $	o$ government, arrange $	o$ arrangement*
- **-ness:** *dark $	o$ darkness, illness, kindness, weakness*
- **-er / -or (Agent nouns):** *farm $	o$ farmer, inspect $	o$ inspector, conduct $	o$ conductor*

### B. Adjective-forming Suffixes:
- **-able / -ible (capable of being):** *wash $	o$ washable, accept $	o$ acceptable, digest $	o$ digestible*
- **-ful (full of):** *care $	o$ careful, help $	o$ helpful, bea', 'Word formation, prefixes, suffixes, negative prefixes, un-, dis-, im-, -tion, -ment, -able', 1);

    -- Lesson 6: Lesson 4.6: Investigating the world around us: Charts and diagrams (قراءة الجداول والرسوم البيانية)
    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'Lesson 4.6: Investigating the world around us: Charts and diagrams (قراءة الجداول والرسوم البيانية)', 'To interpret statistical data from line graphs, bar charts, and pie charts, using trend vocabulary (increase, drop, peak, fluctuate, steady).', '# Unit 4 - Lesson 4.6: Investigating the World Around Us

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
- *There was a sharp decline in groundwater levels last decade.*', 6, true)
    RETURNING id INTO v_lesson_id;

    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'reading', 'Data Graphic Typology', 'Comparative characteristics of bar charts, line graphs, and proportional pie charts.', 1, true);
    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'vocabulary', 'Trend Description Verbs and Adverbs', 'increase, drop, peak, sharp, gradual, steady.', 2, true);
    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'Describing a Rapid Rise', 'Write a sentence describing an oil price jump from $40 to $120 in two months.', 'Oil prices rose dramatically in two months.', '''Rose dramatically'' expresses an intense, rapid increase.', 'easy', 1, true);
    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'When a curve on a line graph reaches its highest point before beginning to fall, it has reached its:', '["peak", "bottom", "plateau", "baseline"]'::jsonb, '"peak"'::jsonb, 'A ''peak'' (قمة / ذروة) is the maximum statistical value reached.', 'easy', 1, true);
    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc1_id, v_lesson_id, 1, '# Unit 4 - Lesson 4.6: Investigating the World Around Us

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
- *There was a sharp decline in groundwater levels last decade.*', 'Charts and diagrams, bar chart, line graph, pie chart, increase, decrease, peak, trend', 1);

    -- Lesson 7: Lesson 4.7: Language review 8: Cause, reason and effect (التعبير عن السبب والنتيجة)
    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'Lesson 4.7: Language review 8: Cause, reason and effect (التعبير عن السبب والنتيجة)', 'To master cause and effect connectors: ''because / since / as'' (+ clause) vs ''because of / due to / owing to'' (+ noun phrase) vs ''therefore / consequently''.', '# Unit 4 - Lesson 4.7: Language Review 8 - Cause and Effect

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
- *Because + clause* $\longrightarrow$ *Because of + Noun Phrase*:
  - *Because the weather was bad $	o$ Because of the bad weather.*
  - *Because he was ill $	o$ Because of his illness.*', 7, true)
    RETURNING id INTO v_lesson_id;

    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'grammar', 'Causal Conjunctions: Clause versus Nominal Complements', 'Distinction between because/as/since (finite clauses) and because of/due to (noun phrases).', 1, true);
    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'grammar', 'Consecutive Adverbs of Result', 'Syntactic positioning of therefore, consequently, as a result, and so.', 2, true);
    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'Converting ''because'' to ''because of''', 'Rewrite using ''due to'': ''The ferry could not sail because the sea was rough.''', 'The ferry could not sail due to the rough sea.', '''the sea was rough'' (clause) converts to ''the rough sea'' (noun phrase) after ''due to''.', 'medium', 1, true);
    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'The national highway was completely blocked _______ a massive rockslide.', '["because of", "because", "since", "as"]'::jsonb, '"because of"'::jsonb, '''a massive rockslide'' is a noun phrase, requiring ''because of'' (not ''because'').', 'easy', 1, true);
    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc1_id, v_lesson_id, 1, '# Unit 4 - Lesson 4.7: Language Review 8 - Cause and Effect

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
- *Because + clause* $\longrightarrow$ *Because of + Noun Phrase*:
  - *Because the weather was bad $	o$ Because of the bad weather.*
  - *Because he was ill $	o$ Because of his illness.*', 'Language review 8, cause and effect, because, because of, due to, therefore, consequently', 1);

    -- Lesson 8: Lesson 4.8: Frozen peas: An industrial flowchart (البازلاء المجمدة: مخطط تدفق صناعي)
    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'Lesson 4.8: Frozen peas: An industrial flowchart (البازلاء المجمدة: مخطط تدفق صناعي)', 'To analyze a multi-stage industrial food preservation flowchart, trace each step from harvesting to cryogenic freezing, and write passive descriptions.', '# Unit 4 - Lesson 4.8: Frozen Peas - An Industrial Flowchart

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
8. **Packaging and Cold Storage (التعبئة والتخزين):** Sealed into plastic bags, boxed, and stored at **-18 °C** ready for distribution to supermarkets worldwide.', 8, true)
    RETURNING id INTO v_lesson_id;

    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'reading', 'Cryogenic Food Technology', 'Analytical breakdown of the IQF industrial freezing process within strict 2-3 hour preservation deadlines.', 1, true);
    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'science', 'Enzymatic Inactivation via Blanching', 'Biochemical role of steam blanching in neutralizing degradative plant enzymes.', 2, true);
    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'Explaining the Blanching Stage', 'Why are freshly shelled peas blanched in boiling water before freezing?', 'To destroy enzymes that would otherwise cause decay, loss of flavor, and nutrient deterioration.', 'Blanching inactivates cellular enzymes without cooking the vegetable fully.', 'medium', 1, true);
    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'In the frozen pea industry, fresh peas must be processed and frozen within _______ of harvesting to retain their natural sugar.', '["2 to 3 hours", "2 to 3 days", "24 hours", "a week"]'::jsonb, '"2 to 3 hours"'::jsonb, 'The text states that peas must be frozen within 2 to 3 hours of picking.', 'easy', 1, true);
    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc1_id, v_lesson_id, 1, '# Unit 4 - Lesson 4.8: Frozen Peas - An Industrial Flowchart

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
8. **Packaging and Cold Storage (التعبئة والتخزين):** Sealed into plastic bags, boxed, and stored', 'Frozen peas, industrial flowchart, blanching, IQF, flash freezing, destroy enzymes, harvesting', 1);

    -- Lesson 9: Lesson 4.9: Arts & Science Reader 4: Calligraphy and the internal combustion engine (القراءات الإثرائية: الخط العربي ومحرك الاحتراق)
    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'Lesson 4.9: Arts & Science Reader 4: Calligraphy and the internal combustion engine (القراءات الإثرائية: الخط العربي ومحرك الاحتراق)', 'To appreciate Islamic Arabic calligraphy as a revered artistic tradition, alongside the mechanical operation of the four-stroke internal combustion engine.', '# Unit 4 - Lesson 4.9: Arts and Science Reader 4

## 1. Arts Reader: Arabic Calligraphy (فن الخط العربي):
- Calligraphy (from Greek *kallos* ''beauty'' + *graphein* ''to write'') is regarded as the highest visual art in the Islamic world because of its role in copying the Holy Qur''an.
- **Traditional Instruments:**
  - **Qalam (قلم القصب):** reed pen dried and trimmed with a slanted nib.
  - **Ink (حبر):** carbon soot mixed with gum arabic.
- **Classic Calligraphic Scripts (أشهر الخطوط):**
  - **Kufic (الخط الكوفي):** ancient, geometric, angular script used on monuments and early Qur''anic manuscripts.
  - **Naskh (خط النسخ):** clear, balanced, readable script used for printing books and the Qur''an today.
  - **Thuluth (خط الثلث):** majestic, sweeping, monumental script used on mosque domes and titles.
  - **Ruq''ah (خط الرقعة):** swift, simplified script used for daily handwriting.

## 2. Science Reader: The Internal Combustion Engine (محرك الاحتراق الداخلي):
Most cars operate on a **four-stroke petrol engine (دورة الأشواط الأربعة)**:
1. **Intake Stroke (شوط السحب):** Piston moves down; intake valve opens; air-fuel mixture is sucked into the cylinder.
2. **Compression Stroke (شوط الضغط):** Both valves close; piston moves up; mixture is compressed into small combustion chamber.
3. **Power Stroke (شوط القدرة / الاشتعال):** Spark plug fires; spark ignites fuel; explosive burning forces piston violently down; generates car''s driving power.
4. **Exhaust Stroke (شوط العادم):** Exhaust valve opens; piston moves up; expelled burned exhaust gases leave cylinder through tailpipe.', 9, true)
    RETURNING id INTO v_lesson_id;

    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'art', 'History of Islamic Calligraphy', 'Kufic, Naskh, Thuluth, and Ruq''ah scripts, reed qalam crafting, and architectural ornamentation.', 1, true);
    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'science', 'Thermodynamics of Four-Stroke Cycle', 'Intake, compression, power, and exhaust strokes in four-cylinder automotive engines.', 2, true);
    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'Identifying the Power Stroke', 'During which of the four strokes does the spark plug ignite the compressed air-fuel mixture?', 'During the Power Stroke (شوط القدرة).', 'The spark ignites the mixture, creating the explosion that drives the piston down.', 'easy', 1, true);
    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'The elegant, geometric Arabic calligraphic script historically used for early Qur''anic manuscripts and architectural carvings is:', '["Kufic", "Naskh", "Ruq''ah", "Diwani"]'::jsonb, '"Kufic"'::jsonb, 'Kufic (الخط الكوفي) is the oldest angular geometric Arabic script.', 'easy', 1, true);
    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc1_id, v_lesson_id, 1, '# Unit 4 - Lesson 4.9: Arts and Science Reader 4

## 1. Arts Reader: Arabic Calligraphy (فن الخط العربي):
- Calligraphy (from Greek *kallos* ''beauty'' + *graphein* ''to write'') is regarded as the highest visual art in the Islamic world because of its role in copying the Holy Qur''an.
- **Traditional Instruments:**
  - **Qalam (قلم القصب):** reed pen dried and trimmed with a slanted nib.
  - **Ink (حبر):** carbon soot mixed with gum arabic.
- **Classic Calligraphic Scripts (أشهر الخطوط):**
  - **Kufic (الخط الكوفي):** ancient, geometric, angular script used on monuments and early Qur''anic manuscripts.
  - **Naskh (خط النسخ):** clear, balanced, readable script used for printing books and the Qur''an today.
  - **Thuluth (خط الثلث):** majestic, sweeping, monumental script used on mosque domes and titles.
  - **Ruq''ah (خط الرقعة):** swift, simplified script used for daily handwriting.

## 2. Science Reader: The Internal Combustion Engine (محرك الاحتراق الداخلي):
Most cars operate on a **four-stroke petrol engine (دورة الأشواط الأربعة)**:
1. **Intake Stroke (شوط السحب):** Piston moves down; intake valve opens; air-fuel mixture is sucked into the cylinder.
2. **Compression Stroke (شوط الضغط):** Both valves close; piston moves up; mixture is compressed into small combustion chamber.
3. **Power Stroke (شوط القدرة / الاشتعال):** Spark plug fires; spark ignites fuel; explosive burning forces piston violently down; generates car''s driving power.
4. **Exhaust Stroke (شوط العادم):** Exhaust v', 'Arts reader, Arabic calligraphy, Kufic, Naskh, Thuluth, Science reader, internal combustion engine, four-stroke cycle, spark plug', 1);

    -- Unit 5: Unit 5: Working things out (الاستنتاج وحل المشكلات والألغاز)
    INSERT INTO units (part_id, title, description, sort_order, is_published)
    VALUES (v_part1_id, 'Unit 5: Working things out (الاستنتاج وحل المشكلات والألغاز)', 'Semantic word sets and classifications; modal verbs of deduction in present and past (must be, can''t be, might have been, must have been); logical riddles; the mystery of the Mary Celeste; Third Conditional; and forensic deductive reasoning.', 5, true)
    RETURNING id INTO v_unit_id;

    -- Lesson 1: Lesson 5.1: Word sets and semantic classification (مجموعات الكلمات والتصنيف الدلالي)
    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'Lesson 5.1: Word sets and semantic classification (مجموعات الكلمات والتصنيف الدلالي)', 'To organize vocabulary into conceptual semantic fields, identify superordinate categories, and perform odd-one-out lexical analyses.', '# Unit 5: Working Things Out - Lesson 5.1: Word Sets

## 1. What is a Word Set?
A word set is a group of words sharing a common thematic or categorical feature:
- **Hyponyms (ألفاظ نوعية):** specific members of a group (e.g., *apple, orange, banana, grape*).
- **Superordinate (اللفظ الشامل / التصنيف الرئيسي):** the overarching category name (e.g., *Fruit*).

## 2. Examples of Categorical Sets:
- **Vehicles:** car, lorry, bicycle, bus, motorcycle, train.
- **Precious Metals / Gems:** gold, silver, platinum, diamond, emerald, ruby.
- **Fabrics / Textiles:** cotton, silk, wool, linen, nylon, polyester.
- **Containers:** bottle, jar, box, tin, carton, basket, vase.

## 3. ''Odd-One-Out'' Analytical Thinking:
In secondary exams, students identify the word that does NOT belong to the set:
- *Example:* `camel, sheep, goat, eagle` $	o$ **eagle** (bird, whereas others are four-legged mammals).
- *Example:* `square, triangle, red, circle` $	o$ **red** (colour, whereas others are geometric shapes).', 1, true)
    RETURNING id INTO v_lesson_id;

    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'vocabulary', 'Semantic Network Taxonomies', 'Hierarchical classification of English vocabulary through superordinate and hyponymic relations.', 1, true);
    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'reading', 'Analytical Odd-One-Out Exercises', 'Categorization puzzles testing categorical boundaries and shared semantic properties.', 2, true);
    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'Identifying the Odd Word Out', 'Which word is the odd one out: ''copper, wood, iron, aluminium''?', 'Wood.', 'Wood is an organic plant material, while copper, iron, and aluminium are metals.', 'easy', 1, true);
    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'Identify the word that does NOT belong to the category of ''Natural Disasters'':', '["traffic jam", "earthquake", "hurricane", "flood"]'::jsonb, '"traffic jam"'::jsonb, 'A traffic jam is a human transport issue, not a natural disaster.', 'easy', 1, true);
    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc1_id, v_lesson_id, 1, '# Unit 5: Working Things Out - Lesson 5.1: Word Sets

## 1. What is a Word Set?
A word set is a group of words sharing a common thematic or categorical feature:
- **Hyponyms (ألفاظ نوعية):** specific members of a group (e.g., *apple, orange, banana, grape*).
- **Superordinate (اللفظ الشامل / التصنيف الرئيسي):** the overarching category name (e.g., *Fruit*).

## 2. Examples of Categorical Sets:
- **Vehicles:** car, lorry, bicycle, bus, motorcycle, train.
- **Precious Metals / Gems:** gold, silver, platinum, diamond, emerald, ruby.
- **Fabrics / Textiles:** cotton, silk, wool, linen, nylon, polyester.
- **Containers:** bottle, jar, box, tin, carton, basket, vase.

## 3. ''Odd-One-Out'' Analytical Thinking:
In secondary exams, students identify the word that does NOT belong to the set:
- *Example:* `camel, sheep, goat, eagle` $	o$ **eagle** (bird, whereas others are four-legged mammals).
- *Example:* `square, triangle, red, circle` $	o$ **red** (colour, whereas others are geometric shapes).', 'Word sets, semantic fields, superordinate, odd one out, categorization, vehicles, metals', 1);

    -- Lesson 2: Lesson 5.2: Possibilities and deduction in the present (الاحتمال والاستنتاج في الحاضر)
    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'Lesson 5.2: Possibilities and deduction in the present (الاحتمال والاستنتاج في الحاضر)', 'To use modal verbs of deduction (must, can''t, might, could) to express varying degrees of certainty about present situations.', '# Unit 5 - Lesson 5.2: Possibilities and Deduction

## 1. Modals of Deduction in the Present (أفعال الاستنتاج في المضارع):
$$\mathbf{must / can''t / might / could} + \mathbf{Infinitive (base verb)}$$

### A. 100% Certain Positive: ''must be'':
- You are virtually certain that something is true based on clear evidence:
  - *He has been running for two hours in the sun; he **must be** exhausted.*
  - *Her lights are on and her car is outside; she **must be** at home.*

### B. 100% Certain Negative: ''can''t be'' (NEVER ''mustn''t be''!):
- You are virtually certain that something is impossible based on clear facts:
  - *Ali is in London today; that **can''t be** him walking down the street in Sana''a!*
  - *This jacket **can''t be** leather; it only cost three dollars.*

### C. 50% Uncertain / Possible: ''might / could / may'':
- Something is possible, but you are not sure:
  - *Where is Mona? - She **might be** in the library, or she **could be** having lunch.*

## 2. Ministerial Exam Golden Rule:
- Certain positive $	o$ **must**
- Certain negative $	o$ **can''t** (NEVER choose *mustn''t* for deduction!)
- Possibility $	o$ **might / could**', 2, true)
    RETURNING id INTO v_lesson_id;

    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'grammar', 'Spectrum of Epistemic Modality', 'Certainty (must / can''t) versus possibility (might / could) in present deductions.', 1, true);
    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'examples', 'Contextual Deduction Scenarios', 'Deriving necessary conclusions from observational empirical clues.', 2, true);
    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'Deduction from Physical Clues', 'Tariq has not eaten since yesterday morning. Choose ''must'' or ''can''t'': ''He _______ be very hungry.''', 'He **must** be very hungry.', 'Not eating for over 24 hours provides logical certainty that he is hungry.', 'easy', 1, true);
    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'Look at that car driving at 180 km/h! The driver _______ be crazy to drive so fast on this winding road.', '["must", "can''t", "mightn''t", "shouldn''t"]'::jsonb, '"must"'::jsonb, '''Must'' expresses a logical conclusion based on evident reckless behavior.', 'easy', 1, true);
    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc1_id, v_lesson_id, 1, '# Unit 5 - Lesson 5.2: Possibilities and Deduction

## 1. Modals of Deduction in the Present (أفعال الاستنتاج في المضارع):
$$\mathbf{must / can''t / might / could} + \mathbf{Infinitive (base verb)}$$

### A. 100% Certain Positive: ''must be'':
- You are virtually certain that something is true based on clear evidence:
  - *He has been running for two hours in the sun; he **must be** exhausted.*
  - *Her lights are on and her car is outside; she **must be** at home.*

### B. 100% Certain Negative: ''can''t be'' (NEVER ''mustn''t be''!):
- You are virtually certain that something is impossible based on clear facts:
  - *Ali is in London today; that **can''t be** him walking down the street in Sana''a!*
  - *This jacket **can''t be** leather; it only cost three dollars.*

### C. 50% Uncertain / Possible: ''might / could / may'':
- Something is possible, but you are not sure:
  - *Where is Mona? - She **might be** in the library, or she **could be** having lunch.*

## 2. Ministerial Exam Golden Rule:
- Certain positive $	o$ **must**
- Certain negative $	o$ **can''t** (NEVER choose *mustn''t* for deduction!)
- Possibility $	o$ **might / could**', 'Possibilities, modals of deduction, must be, can''t be, might be, certainty, logical deduction', 1);

    -- Lesson 3: Lesson 5.3: Puzzles and riddles (الألغاز وحل المشكلات الذهنية)
    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'Lesson 5.3: Puzzles and riddles (الألغاز وحل المشكلات الذهنية)', 'To solve logical riddles and deductive problems in English by combining clues, eliminating impossibilities, and drawing valid conclusions.', '# Unit 5 - Lesson 5.3: Puzzles and Riddles

## 1. The Art of Deduction:
Solving puzzles requires reading clues carefully, identifying constraints, and ruling out what is impossible until only the truth remains:
- *«When you have eliminated the impossible, whatever remains, however improbable, must be the truth.»* - Sherlock Holmes.

## 2. Sample Classic Riddle:
- **Riddle:** *«A father and son were in a car accident. The father died instantly. The boy was rushed to hospital. In the operating room, the surgeon looked at the boy and gasped: ''I can''t operate on him; he is my son!'' How is this possible?»*
- **Solution:** The surgeon is the boy''s **mother**! (Or his second father).
- **Deductive Lesson:** Overcoming stereotyping assumptions.

## 3. Grid Logic Puzzles:
- Three friends (Ahmed, Bilal, Fuad) live in different cities (Sana''a, Taiz, Aden) and drive different colored cars (red, blue, white):
  - Clue 1: Ahmed does not live in Sana''a and his car is not white.
  - Clue 2: The person in Taiz drives a blue car.
  - Clue 3: Bilal drives a red car.
  - *Deduction:* Bilal drives the red car, so he cannot be in Taiz (blue). Therefore, Bilal must live in Sana''a!', 3, true)
    RETURNING id INTO v_lesson_id;

    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'reading', 'Logic Puzzle Methodology', 'Deductive matrices, elimination tables, and hypothesis testing in English problem solving.', 1, true);
    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'vocabulary', 'Reasoning Connectors', 'since, therefore, implies, rule out, deduce, evidence.', 2, true);
    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'Solving a Logic Clue', 'If John is taller than Peter, and Peter is taller than Sam, who is the shortest?', 'Sam is the shortest.', 'John > Peter > Sam.', 'easy', 1, true);
    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'What has hands and a face, but cannot hold anything or smile?', '["A clock", "A mirror", "A painting", "A statue"]'::jsonb, '"A clock"'::jsonb, 'A traditional clock has ''hands'' (عقارب) and a ''face'' (ميناء الساعة).', 'easy', 1, true);
    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc1_id, v_lesson_id, 1, '# Unit 5 - Lesson 5.3: Puzzles and Riddles

## 1. The Art of Deduction:
Solving puzzles requires reading clues carefully, identifying constraints, and ruling out what is impossible until only the truth remains:
- *«When you have eliminated the impossible, whatever remains, however improbable, must be the truth.»* - Sherlock Holmes.

## 2. Sample Classic Riddle:
- **Riddle:** *«A father and son were in a car accident. The father died instantly. The boy was rushed to hospital. In the operating room, the surgeon looked at the boy and gasped: ''I can''t operate on him; he is my son!'' How is this possible?»*
- **Solution:** The surgeon is the boy''s **mother**! (Or his second father).
- **Deductive Lesson:** Overcoming stereotyping assumptions.

## 3. Grid Logic Puzzles:
- Three friends (Ahmed, Bilal, Fuad) live in different cities (Sana''a, Taiz, Aden) and drive different colored cars (red, blue, white):
  - Clue 1: Ahmed does not live in Sana''a and his car is not white.
  - Clue 2: The person in Taiz drives a blue car.
  - Clue 3: Bilal drives a red car.
  - *Deduction:* Bilal drives the red car, so he cannot be in Taiz (blue). Therefore, Bilal must live in Sana''a!', 'Puzzles and riddles, logic deduction, elimination, clues, problem solving', 1);

    -- Lesson 4: Lesson 5.4: Language review 9: Modals of deduction in present and past (الاستنتاج في الماضي والحاضر)
    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'Lesson 5.4: Language review 9: Modals of deduction in present and past (الاستنتاج في الماضي والحاضر)', 'To master modals of deduction in the past: ''must have + V3'', ''can''t have + V3'', ''might have + V3'', comparing them with present forms.', '# Unit 5 - Lesson 5.4: Language Review 9

## 1. Modals of Deduction in the Past (الاستنتاج عن أحداث في الماضي):
$$\mathbf{must / can''t / might / could} + \mathbf{have} + \mathbf{Past Participle (V3)}$$

### A. 100% Certain Positive in the Past: ''must have + V3'':
- Logical certainty that something happened:
  - *The ground is soaking wet everywhere; it **must have rained** during the night.*
  - *Ali passed his driving test with zero faults; he **must have practiced** very hard.*

### B. 100% Certain Negative in the Past: ''can''t have + V3'' / ''couldn''t have + V3'':
- Logical certainty that something was impossible:
  - *The thief **can''t have entered** through the window; it was bolted from the inside.*
  - *He **couldn''t have stolen** the money because he was in hospital under sedation.*

### C. Possibility in the Past: ''might have + V3'' / ''could have + V3'':
- An event was possible, but you are not sure:
  - *Where is my passport? - You **might have left** it on the check-in desk at the airport.*

## 2. Summary Table of Deductions:
| Time Frame | Certain Positive | Certain Negative | Possibility |
| :--- | :--- | :--- | :--- |
| **Present** | must + Inf | can''t + Inf | might / could + Inf |
| **Past** | must have + V3 | can''t have + V3 | might have + V3 |', 4, true)
    RETURNING id INTO v_lesson_id;

    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'grammar', 'Aspectual Shifts in Epistemic Modality', 'Comparing modal + base infinitive (present) with modal + perfect infinitive have + V3 (past).', 1, true);
    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'examples', 'Investigative Past Clues', 'Reconstructing past historical or criminal occurrences based on remaining physical traces.', 2, true);
    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'Deduction from Past Evidence', 'Choose: ''The ancient castle walls collapsed completely. There (must have been / can''t have been) a violent earthquake.''', 'There **must have been** a violent earthquake.', 'The total collapse of fortified walls provides compelling historical evidence.', 'medium', 1, true);
    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'Fatima''s coat is still hanging in the hall. She _______ left the house yet.', '["can''t have", "must have", "should have", "might have"]'::jsonb, '"can''t have"'::jsonb, 'Her coat is still in the hall in cold weather, so she logically cannot have departed.', 'hard', 1, true);
    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc1_id, v_lesson_id, 1, '# Unit 5 - Lesson 5.4: Language Review 9

## 1. Modals of Deduction in the Past (الاستنتاج عن أحداث في الماضي):
$$\mathbf{must / can''t / might / could} + \mathbf{have} + \mathbf{Past Participle (V3)}$$

### A. 100% Certain Positive in the Past: ''must have + V3'':
- Logical certainty that something happened:
  - *The ground is soaking wet everywhere; it **must have rained** during the night.*
  - *Ali passed his driving test with zero faults; he **must have practiced** very hard.*

### B. 100% Certain Negative in the Past: ''can''t have + V3'' / ''couldn''t have + V3'':
- Logical certainty that something was impossible:
  - *The thief **can''t have entered** through the window; it was bolted from the inside.*
  - *He **couldn''t have stolen** the money because he was in hospital under sedation.*

### C. Possibility in the Past: ''might have + V3'' / ''could have + V3'':
- An event was possible, but you are not sure:
  - *Where is my passport? - You **might have left** it on the check-in desk at the airport.*

## 2. Summary Table of Deductions:
| Time Frame | Certain Positive | Certain Negative | Possibility |
| :--- | :--- | :--- | :--- |
| **Present** | must + Inf | can''t + Inf | might / could + Inf |
| **Past** | must have + V3 | can''t have + V3 | might have + V3 |', 'Language review 9, must have V3, can''t have V3, might have V3, past deduction, epistemic modality', 1);

    -- Lesson 5: Lesson 5.5: The mystery of the Mary Celeste (لغز السفينة ماري سيلست)
    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'Lesson 5.5: The mystery of the Mary Celeste (لغز السفينة ماري سيلست)', 'To read an authentic maritime mystery text, examine factual evidence found on the abandoned ship Mary Celeste, and analyze historical theories.', '# Unit 5 - Lesson 5.5: The Mystery of the Mary Celeste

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
- Personal belongings, valuables, and sailors'' dry clothes were untouched in their cabins.
- **Missing Items:** The ship''s single lifeboat, the chronometer, the sextant, and the navigation papers (except the logbook).
- The last logbook entry was dated November 25, nine days earlier and 370 miles away!

## 3. Why Did They Abandon Ship?
- No sign of violence or piracy.
- What caused an experienced sea captain to abandon a perfectly sound ship with his family?', 5, true)
    RETURNING id INTO v_lesson_id;

    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'reading', 'The Ghost Ship of the Atlantic', 'Factual documentary narrative detailing the December 1872 discovery of the Mary Celeste by Dei Gratia.', 1, true);
    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'vocabulary', 'Maritime & Nautical Terminology', 'brigantine, seaworthy, hold, cargo, alcohol barrels, abandoned, sextant, logbook.', 2, true);
    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'Evaluating Maritime Clues', 'State two pieces of evidence showing that pirates did NOT attack the Mary Celeste.', '1. Valuable personal belongings were untouched. 2. There were no signs of fighting or bloodshed aboard.', 'Pirates would have looted the valuables and cargo.', 'medium', 1, true);
    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'What was the cargo being transported by the Mary Celeste from New York to Genoa?', '["1,701 barrels of industrial alcohol", "cases of gold coins", "wheat and cotton", "tea and spices"]'::jsonb, '"1,701 barrels of industrial alcohol"'::jsonb, 'The ship carried 1,701 barrels of commercial denatured alcohol.', 'easy', 1, true);
    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc1_id, v_lesson_id, 1, '# Unit 5 - Lesson 5.5: The Mystery of the Mary Celeste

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
- Personal belongings, valuables, and sailors'' dry clothes were untouched in their cabins.
- **Missing Items:** The ship''s single lifeboat, the chronometer, the sextant, and the navigation papers (except the logbook).
- The last logbook entry was dated November 25, nine days earlier and 370 miles away!

## 3. Why Did They Abandon Ship?
- No sign of violence or piracy.
- What caused an experienced sea captain to abandon a perfectly sound ship with his family?', 'Mary Celeste, ghost ship, 1872, Dei Gratia, industrial alcohol, deserted ship, Atlantic Ocean', 1);

    -- Lesson 6: Lesson 5.6: What could have happened? (ماذا يمكن أن يكون قد حدث؟)
    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'Lesson 5.6: What could have happened? (ماذا يمكن أن يكون قد حدث؟)', 'To formulate hypotheses about the Mary Celeste mystery using past modals of deduction (must have, could have, can''t have).', '# Unit 5 - Lesson 5.6: What Could Have Happened?

## 1. Scientific and Historical Hypotheses:

### Theory A: Alcohol Fumes Explosion:
- **Hypothesis:** Some alcohol barrels leaked. Volatile alcoholic fumes built up in the warm hold. A spark caused a loud rumble or minor explosion that blew the hatch covers off without causing a fire.
- **Deduction:** *Captain Briggs **must have feared** a catastrophic fire. He **must have ordered** everyone into the lifeboat temporarily, tethering it to the ship with a rope.*
- *A sudden squall or sea swell **could have snapped** the towline, and the Mary Celeste sailed away while the lifeboat was lost in the open ocean.*

### Theory B: Seaquake / Sudden Water Leakage:
- **Hypothesis:** An undersea earthquake caused violent shaking and water to rush into the pumps.
- **Deduction:** *The captain **might have believed** the ship was sinking rapidly.*

### Disproven Theories:
- *Pirates **can''t have attacked** them because no cargo was taken.*
- *Mutiny **couldn''t have taken place** because Captain Briggs was respected and known as a fair, religious man.*', 6, true)
    RETURNING id INTO v_lesson_id;

    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'analysis', 'Evaluating Competing Hypotheses', 'Weighing evidence for the alcohol vapor explosion theory versus mutiny and piracy.', 1, true);
    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'grammar', 'Expressing Degrees of Historical Plausibility', 'Synthesizing must have, could have, and couldn''t have in explanatory essays.', 2, true);
    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'Formulating a Past Deduction', 'Write a sentence with ''must have'' explaining why the captain left the ship in a hurry.', 'The captain must have believed that the alcohol cargo was about to explode.', 'Explains the urgent abandonment of a seaworthy vessel.', 'medium', 1, true);
    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'The most widely accepted scientific theory suggests the crew of the Mary Celeste abandoned ship because they _______ an alcohol vapor explosion.', '["must have feared", "can''t have feared", "would never fear", "should fear"]'::jsonb, '"must have feared"'::jsonb, 'Leaking alcohol fumes provide the most plausible physical explanation for their sudden panic.', 'easy', 1, true);
    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc1_id, v_lesson_id, 1, '# Unit 5 - Lesson 5.6: What Could Have Happened?

## 1. Scientific and Historical Hypotheses:

### Theory A: Alcohol Fumes Explosion:
- **Hypothesis:** Some alcohol barrels leaked. Volatile alcoholic fumes built up in the warm hold. A spark caused a loud rumble or minor explosion that blew the hatch covers off without causing a fire.
- **Deduction:** *Captain Briggs **must have feared** a catastrophic fire. He **must have ordered** everyone into the lifeboat temporarily, tethering it to the ship with a rope.*
- *A sudden squall or sea swell **could have snapped** the towline, and the Mary Celeste sailed away while the lifeboat was lost in the open ocean.*

### Theory B: Seaquake / Sudden Water Leakage:
- **Hypothesis:** An undersea earthquake caused violent shaking and water to rush into the pumps.
- **Deduction:** *The captain **might have believed** the ship was sinking rapidly.*

### Disproven Theories:
- *Pirates **can''t have attacked** them because no cargo was taken.*
- *Mutiny **couldn''t have taken place** because Captain Briggs was respected and known as a fair, religious man.*', 'What could have happened, Mary Celeste theories, alcohol explosion, must have feared, snapped towline', 1);

    -- Lesson 7: Lesson 5.7: Language review 10: Third conditional (النوع الشرطي الثالث والندم على الماضي)
    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'Lesson 5.7: Language review 10: Third conditional (النوع الشرطي الثالث والندم على الماضي)', 'To master the Third Conditional structure (`If + Past Perfect, ... would have + V3`) to discuss past counterfactuals, regrets, and hypothetical outcomes.', '# Unit 5 - Lesson 5.7: Language Review 10 - Third Conditional

## 1. Function of the Third Conditional:
- Used to imagine a **different past**: an event that **did NOT happen**, and its imagined outcome.
- Frequently expresses **regret, relief, or historical counterfactual speculation**.

## 2. Structure:
$$	ext{If} + \mathbf{Past Perfect (had + V3)}, \dots \mathbf{would / could / might + have + Past Participle (V3)}$$

### Examples:
- *If Captain Briggs **had not panicked**, he **would have stayed** safely on the Mary Celeste.*
  - (Reality: He panicked, and he abandoned the ship).
- *If they **had checked** the weather forecast, they **would not have set** sail in the storm.*
  - (Reality: They didn''t check it, and they set sail).
- *If the towline **had not broken**, the lifeboat **might have returned** to the ship.*

## 3. Comparison of All Three Conditionals:
| Type | If-Clause | Main Clause | Time & Reality |
| :--- | :--- | :--- | :--- |
| **First** | Present Simple | will + Inf | Future / Real possibility |
| **Second** | Past Simple | would + Inf | Present or Future / Unreal hypothesis |
| **Third** | Past Perfect (had + V3) | would have + V3 | Past / Completely impossible to alter |', 7, true)
    RETURNING id INTO v_lesson_id;

    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'grammar', 'Third Conditional Mechanics', 'If + had + V3 paired with would/could/might have + V3 in counterfactual contexts.', 1, true);
    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'examples', 'Expressing Past Regret & Counterfactuals', 'Reflecting on missed opportunities and historical turning points.', 2, true);
    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'Forming the Third Conditional', 'Complete: ''If Salim (study) harder last month, he (pass) his exams.''', 'If Salim **had studied** harder last month, he **would have passed** his exams.', 'Past time clue ''last month'' requires Third Conditional had studied $	o$ would have passed.', 'medium', 1, true);
    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'If the rescue team _______ thirty minutes earlier, they would have saved all the passengers.', '["had arrived", "arrived", "have arrived", "would arrive"]'::jsonb, '"had arrived"'::jsonb, 'The main clause has ''would have saved'' (Third Conditional), requiring ''had arrived'' in the if-clause.', 'hard', 1, true);
    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc1_id, v_lesson_id, 1, '# Unit 5 - Lesson 5.7: Language Review 10 - Third Conditional

## 1. Function of the Third Conditional:
- Used to imagine a **different past**: an event that **did NOT happen**, and its imagined outcome.
- Frequently expresses **regret, relief, or historical counterfactual speculation**.

## 2. Structure:
$$	ext{If} + \mathbf{Past Perfect (had + V3)}, \dots \mathbf{would / could / might + have + Past Participle (V3)}$$

### Examples:
- *If Captain Briggs **had not panicked**, he **would have stayed** safely on the Mary Celeste.*
  - (Reality: He panicked, and he abandoned the ship).
- *If they **had checked** the weather forecast, they **would not have set** sail in the storm.*
  - (Reality: They didn''t check it, and they set sail).
- *If the towline **had not broken**, the lifeboat **might have returned** to the ship.*

## 3. Comparison of All Three Conditionals:
| Type | If-Clause | Main Clause | Time & Reality |
| :--- | :--- | :--- | :--- |
| **First** | Present Simple | will + Inf | Future / Real possibility |
| **Second** | Past Simple | would + Inf | Present or Future / Unreal hypothesis |
| **Third** | Past Perfect (had + V3) | would have + V3 | Past / Completely impossible to alter |', 'Language review 10, Third conditional, had + V3, would have + V3, unreal past, regrets', 1);

    -- Lesson 8: Lesson 5.8: Tracks in the sand: Forensic reasoning (آثار الأقدام في الرمال والاستدلال الجنائي)
    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'Lesson 5.8: Tracks in the sand: Forensic reasoning (آثار الأقدام في الرمال والاستدلال الجنائي)', 'To examine physical track prints (footprints, tyre treads, animal marks) and construct logical deductions about what took place.', '# Unit 5 - Lesson 5.8: Tracks in the Sand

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
  - *Deduction: The person **must have seen** something frightening and started running in panic.*', 8, true)
    RETURNING id INTO v_lesson_id;

    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'reading', 'Forensic Track Print Interpretation', 'Analytical breakdown of stride length, print depth, and tyre tread marks.', 1, true);
    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'grammar', 'Deductive Reconstruction in Narrative', 'Using past modals to explain physical trace anomalies.', 2, true);
    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'Deducing Movement from Footprints', 'What does a long stride with deep toe indentations indicate about a person''s gait?', 'It indicates that the person was running fast.', 'Running shifts weight forward onto the toes and widens the stride length.', 'easy', 1, true);
    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'Deep footprint impressions in sand with wide gaps between steps prove that the person was:', '["running fast", "crawling slowly", "standing still", "sleeping"]'::jsonb, '"running fast"'::jsonb, 'Wide gaps (long stride) and deep toe prints are characteristic of sprinting.', 'easy', 1, true);
    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc1_id, v_lesson_id, 1, '# Unit 5 - Lesson 5.8: Tracks in the Sand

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
  - *Deduction: The person **must have seen** something frightening and started running in panic.*', 'Tracks in the sand, forensic reasoning, footprints, bicycle tracks, stride length, deduction', 1);

    -- Lesson 9: Lesson 5.9: Arts & Science Reader 5: Literature, the Moon and radioactivity (القراءات الإثرائية: الأدب والقمر والنشاط الإشعاعي)
    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'Lesson 5.9: Arts & Science Reader 5: Literature, the Moon and radioactivity (القراءات الإثرائية: الأدب والقمر والنشاط الإشعاعي)', 'To analyze poetic imagery in English verse, alongside astronomical features of the Moon and the physics of radioactivity and nuclear decay.', '# Unit 5 - Lesson 5.9: Arts and Science Reader 5

## 1. Arts Reader: Poetic Analysis and Symbolism:
- **Poetry** uses rhythm, meter, rhyme, and imagery (metaphors, similes, personification) to evoke emotional resonance.
- *Rhyme scheme:* Patterns like AABB or ABAB.
- *Personification:* Giving human qualities to non-human objects (e.g., *«The wind whispered through the trees»*).

## 2. Science Reader: The Moon and Radioactivity:
### A. The Moon (القمر):
- Earth''s only natural satellite, orbiting at an average distance of 384,400 km.
- **Gravity:** Surface gravity is only **one-sixth (1/6)** of Earth''s gravity.
- **No Atmosphere:** Because of weak gravity, the Moon cannot hold an atmosphere. Consequently:
  - No weather, no wind, no liquid water, and no sound (silence in vacuum).
  - Extreme temperature swings: +120 °C during lunar day to -130 °C during lunar night.
  - Footprints left by Apollo astronauts will remain intact for millions of years.
- **Tides:** The gravitational pull of the Moon causes oceanic tides on Earth.

### B. Radioactivity (النشاط الإشعاعي):
- Discovered by Henri Becquerel (1896) and investigated by Marie and Pierre Curie.
- Spontaneous disintegration of unstable atomic nuclei, emitting three types of radiation:
  1. **Alpha ($lpha$) particles:** Helium nuclei; stopped by a sheet of paper.
  2. **Beta ($eta$) particles:** High-speed electrons; stopped by aluminium foil.
  3. **Gamma ($\gamma$) rays:** High-energy electromagnetic waves; require thick lead or concrete to block.', 9, true)
    RETURNING id INTO v_lesson_id;

    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'literature', 'Poetic Stanzaic Structures', 'Rhyme schemes, metaphorical imagery, and personification in modern English verse.', 1, true);
    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'science', 'Lunar Physics and Nuclear Radiation', 'Atmospheric absence, gravitational coefficient 1/6, and alpha, beta, gamma decay.', 2, true);
    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'Calculating Weight on the Moon', 'If an astronaut weighs 600 N on Earth, what is his weight on the Moon?', 'Weight on Moon = 600 / 6 = 100 N.', 'Lunar gravity is one-sixth of terrestrial gravity.', 'easy', 1, true);
    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'Why will footprints left by astronauts on the surface of the Moon remain preserved for millions of years?', '["Because the Moon has no atmosphere, wind, or rain to erode them", "Because lunar rocks are made of diamond", "Because the surface is permanently frozen", "Because astronauts covered them with cement"]'::jsonb, '"Because the Moon has no atmosphere, wind, or rain to erode them"'::jsonb, 'Without atmosphere or water cycle, zero physical erosion occurs on the Moon.', 'easy', 1, true);
    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc1_id, v_lesson_id, 1, '# Unit 5 - Lesson 5.9: Arts and Science Reader 5

## 1. Arts Reader: Poetic Analysis and Symbolism:
- **Poetry** uses rhythm, meter, rhyme, and imagery (metaphors, similes, personification) to evoke emotional resonance.
- *Rhyme scheme:* Patterns like AABB or ABAB.
- *Personification:* Giving human qualities to non-human objects (e.g., *«The wind whispered through the trees»*).

## 2. Science Reader: The Moon and Radioactivity:
### A. The Moon (القمر):
- Earth''s only natural satellite, orbiting at an average distance of 384,400 km.
- **Gravity:** Surface gravity is only **one-sixth (1/6)** of Earth''s gravity.
- **No Atmosphere:** Because of weak gravity, the Moon cannot hold an atmosphere. Consequently:
  - No weather, no wind, no liquid water, and no sound (silence in vacuum).
  - Extreme temperature swings: +120 °C during lunar day to -130 °C during lunar night.
  - Footprints left by Apollo astronauts will remain intact for millions of years.
- **Tides:** The gravitational pull of the Moon causes oceanic tides on Earth.

### B. Radioactivity (النشاط الإشعاعي):
- Discovered by Henri Becquerel (1896) and investigated by Marie and Pierre Curie.
- Spontaneous disintegration of unstable atomic nuclei, emitting three types of radiation:
  1. **Alpha ($lpha$) particles:** Helium nuclei; stopped by a sheet of paper.
  2. **Beta ($eta$) particles:** High-speed electrons; stopped by aluminium foil.
  3. **Gamma ($\gamma$) rays:** High-energy electromagnetic waves; require thick le', 'Arts reader, poetry, personification, Science reader, the Moon, 1/6 gravity, radioactivity, alpha beta gamma', 1);

    -- Unit 6: Unit 6: Looking back (مراجعة واستذكار - الطوارئ والسياحة واليمن)
    INSERT INTO units (part_id, title, description, sort_order, is_published)
    VALUES (v_part1_id, 'Unit 6: Looking back (مراجعة واستذكار - الطوارئ والسياحة واليمن)', 'Emergency services and rescue missions; narrative past tenses; first aid and hospital operations; civil service careers; public health development; historical exploration of Yemen; and eco-tourism.', 6, true)
    RETURNING id INTO v_unit_id;

    -- Lesson 1: Lesson 6.1: Emergencies in the news (أخبار الطوارئ وخدمات الإنقاذ)
    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'Lesson 6.1: Emergencies in the news (أخبار الطوارئ وخدمات الإنقاذ)', 'To learn the protocols of emergency services (police, ambulance, fire service, coastguard) and communicate critical information during crises.', '# Unit 6: Looking Back - Lesson 6.1: Emergencies in the News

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
4. Stay calm and stay on the line until the operator confirms dispatch.', 1, true)
    RETURNING id INTO v_lesson_id;

    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'vocabulary', 'Emergency Dispatch Terminology', 'paramedic, ambulance, fire engine, coastguard, critical condition, hotline.', 1, true);
    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'dialogue', 'Simulated Emergency Telephone Dispatch', 'Standardized operator-caller communication scripts during urgent accident reports.', 2, true);
    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'Essential Emergency Call Information', 'What are the three most vital pieces of information an emergency caller must provide?', '1. Exact location of the incident. 2. Nature of the emergency. 3. Number of injured victims.', 'Ensures appropriate emergency vehicles and medical resources are dispatched.', 'easy', 1, true);
    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'Healthcare professionals who administer life-saving medical treatment in ambulances before arriving at the hospital are called:', '["paramedics", "receptionists", "pharmacists", "opticians"]'::jsonb, '"paramedics"'::jsonb, 'Paramedics (المسعفون) provide emergency pre-hospital medical care.', 'easy', 1, true);
    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc1_id, v_lesson_id, 1, '# Unit 6: Looking Back - Lesson 6.1: Emergencies in the News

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
4. Stay calm and stay on the line until the operator confirms dispatch.', 'Emergencies in the news, emergency services, paramedic, ambulance, police, fire brigade', 1);

    -- Lesson 2: Lesson 6.2: A lucky escape (النجاة بأعجوبة وسرد الأحداث)
    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'Lesson 6.2: A lucky escape (النجاة بأعجوبة وسرد الأحداث)', 'To integrate narrative past tenses (Past Simple, Past Continuous, Past Perfect) in constructing dramatic personal survival stories.', '# Unit 6 - Lesson 6.2: A Lucky Escape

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
- *Just in the nick of time...* (في اللحظة الأخيرة تماماً).', 2, true)
    RETURNING id INTO v_lesson_id;

    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'grammar', 'Tripartite Narrative Tense Integration', 'Synthesizing scene setting (past continuous), plot points (past simple), and backstory (past perfect).', 1, true);
    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'writing', 'Suspense and Pacing Devices', 'Dramatic adverbs and transition phrases in dramatic prose.', 2, true);
    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'Sequencing Narrative Tenses', 'Fill in the correct past forms: ''While I (walk) along the cliff, I realized that I (lose) my compass.''', 'While I **was walking** along the cliff, I realized that I **had lost** my compass.', 'Background: was walking; main action: realized; prior event: had lost.', 'medium', 1, true);
    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'The climber was saved ''in the nick of time'', which means he was rescued:', '["at the very last possible moment", "too late", "hours ahead of time", "with no effort"]'::jsonb, '"at the very last possible moment"'::jsonb, '''In the nick of time'' is an idiom meaning just before it is too late.', 'easy', 1, true);
    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc1_id, v_lesson_id, 1, '# Unit 6 - Lesson 6.2: A Lucky Escape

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
- *Just in the nick of time...* (في اللحظة الأخيرة تماماً).', 'A lucky escape, narrative tenses, past continuous, past perfect, suspense, in the nick of time', 1);

    -- Lesson 3: Lesson 6.3: Accident at Jebel Kebir (حادث في جبل كبير وعملية الإنقاذ)
    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'Lesson 6.3: Accident at Jebel Kebir (حادث في جبل كبير وعملية الإنقاذ)', 'To read a dramatic mountain rescue text, identify mountaineering safety hazards, and follow the sequence of a mountain rescue operation.', '# Unit 6 - Lesson 6.3: Accident at Jebel Kebir

## 1. The Incident:
- Two teenage hikers, Hisham and Fuad, set out to climb the steep summit of Jebel Kebir.
- Despite sunny weather at the base, thick mountain fog rolled in rapidly during their descent.
- Fuad lost his footing on loose gravel, slipped over a ledge, and fractured his leg on a rocky outcrop below.
- Trapped on a narrow cliff face as night fell and temperatures plummeted, Hisham used his mobile phone to call mountain rescue.

## 2. Mountain Rescue Operation:
- Volunteer mountain rescue team members mobilized with stretchers, climbing ropes, and emergency medical kits.
- A search and rescue helicopter located the hikers using thermal imaging cameras.
- A paramedic was winched down from the helicopter, immobilized Fuad''s fractured leg with a splint, and winched both hikers safely up into the aircraft.', 3, true)
    RETURNING id INTO v_lesson_id;

    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'reading', 'Alpine Search and Rescue Case Study', 'Detailed chronicle of the Jebel Kebir rescue mission under adverse meteorological conditions.', 1, true);
    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'vocabulary', 'Mountaineering and Trauma Lexicon', 'fracture, winch, stretcher, splint, thermal imaging, descent, summit.', 2, true);
    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'Explaining the Helicopter Winch', 'Why did the helicopter winch the paramedic down instead of landing on Jebel Kebir?', 'Because the terrain was too steep, rocky, and narrow for a helicopter to land safely.', 'Winching is the standard helicopter protocol on sheer cliffs.', 'medium', 1, true);
    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'To prevent further bone damage, the paramedic immobilized Fuad''s fractured leg with a:', '["splint", "whistle", "rope", "compass"]'::jsonb, '"splint"'::jsonb, 'A splint (جبيرة) is used to immobilize broken bones.', 'easy', 1, true);
    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc1_id, v_lesson_id, 1, '# Unit 6 - Lesson 6.3: Accident at Jebel Kebir

## 1. The Incident:
- Two teenage hikers, Hisham and Fuad, set out to climb the steep summit of Jebel Kebir.
- Despite sunny weather at the base, thick mountain fog rolled in rapidly during their descent.
- Fuad lost his footing on loose gravel, slipped over a ledge, and fractured his leg on a rocky outcrop below.
- Trapped on a narrow cliff face as night fell and temperatures plummeted, Hisham used his mobile phone to call mountain rescue.

## 2. Mountain Rescue Operation:
- Volunteer mountain rescue team members mobilized with stretchers, climbing ropes, and emergency medical kits.
- A search and rescue helicopter located the hikers using thermal imaging cameras.
- A paramedic was winched down from the helicopter, immobilized Fuad''s fractured leg with a splint, and winched both hikers safely up into the aircraft.', 'Accident at Jebel Kebir, mountain rescue, helicopter winch, splint, fracture, search and rescue', 1);

    -- Lesson 4: Lesson 6.4: Saving Anwar: First aid in action (إنقاذ أنور: الإسعافات الأولية)
    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'Lesson 6.4: Saving Anwar: First aid in action (إنقاذ أنور: الإسعافات الأولية)', 'To learn life-saving first aid procedures (recovery position, treating burns, stopping severe bleeding, and CPR basics).', '# Unit 6 - Lesson 6.4: Saving Anwar - First Aid in Action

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
- Elevate the injured limb above heart level to reduce blood flow.', 4, true)
    RETURNING id INTO v_lesson_id;

    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'vocabulary', 'Medical First Aid Terminology', 'recovery position, sterile dressing, unconscious, elevate, tilt head, airway.', 1, true);
    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'practical', 'Step-by-Step Recovery Position Procedure', 'Instructional protocol for securing an unconscious breathing patient safely.', 2, true);
    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'Action for Unconscious Breathing Patient', 'What should you do immediately if an injured person is unconscious but breathing normally?', 'Place them in the recovery position on their side and keep their airway open.', 'Prevents airway obstruction and asphyxiation.', 'easy', 1, true);
    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'When treating severe bleeding from an arm wound, you should apply direct pressure and _______ the arm above the level of the heart.', '["elevate", "lower", "shake", "cool"]'::jsonb, '"elevate"'::jsonb, 'Elevating (رفع) the bleeding limb reduces blood pressure at the wound site.', 'easy', 1, true);
    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc1_id, v_lesson_id, 1, '# Unit 6 - Lesson 6.4: Saving Anwar - First Aid in Action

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
- Elevate the injured limb above heart level to reduce blood flow.', 'Saving Anwar, first aid, recovery position, DR ABC, unconscious, bleeding, elevate', 1);

    -- Lesson 5: Lesson 6.5: How a hospital works (كيف يعمل المستشفى وأقسامه)
    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'Lesson 6.5: How a hospital works (كيف يعمل المستشفى وأقسامه)', 'To understand hospital organizational architecture, medical departments, and specialized staff roles (consultants, nurses, radiographers, pharmacists).', '# Unit 6 - Lesson 6.5: How a Hospital Works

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
- **Radiographer:** Technician operating X-ray and scan machinery.', 5, true)
    RETURNING id INTO v_lesson_id;

    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'vocabulary', 'Hospital Nomenclature Matrix', 'inpatient, outpatient, A&E, ICU, triage, radiology, pharmacy, consultant.', 1, true);
    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'reading', 'Hospital Patient Flow Logistics', 'Tracer analysis of emergency admission, diagnostic radiography, surgical intervention, and post-operative ward care.', 2, true);
    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'Differentiating Inpatient and Outpatient', 'What is the difference between an ''inpatient'' and an ''outpatient''?', 'An inpatient stays overnight in a hospital bed, whereas an outpatient visits for treatment and returns home the same day.', 'Overnight admission distinguishes inpatients.', 'easy', 1, true);
    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'The hospital department responsible for continuous, intensive monitoring of critically ill patients is the:', '["ICU", "Outpatient clinic", "Catering", "Waiting room"]'::jsonb, '"ICU"'::jsonb, 'ICU stands for Intensive Care Unit (وحدة العناية المركزة).', 'easy', 1, true);
    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc1_id, v_lesson_id, 1, '# Unit 6 - Lesson 6.5: How a Hospital Works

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
- **Radiographer:** Technician operating X-ray and scan machinery.', 'How a hospital works, A&E, ICU, inpatient, outpatient, triage, radiology, consultant', 1);

    -- Lesson 6: Lesson 6.6: Working in public service (العمل في الخدمة العامة والمجتمعية)
    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'Lesson 6.6: Working in public service (العمل في الخدمة العامة والمجتمعية)', 'To explore public sector professions, civic duties, and motivations for pursuing public interest careers over private sector profit.', '# Unit 6 - Lesson 6.6: Working in Public Service

## 1. What is Public Service?
- **Public service (الخدمة العامة):** Services provided by government agencies or municipal bodies for the benefit of all citizens:
  - Healthcare, education, waste sanitation, public transport, social welfare, law enforcement.
- **Key Public Servants:**
  - Teachers, police officers, doctors, nurses, civil defense personnel, postal workers, municipal cleaners.

## 2. Motivations and Challenges:
- **Core Motivations:**
  - A sense of civic duty and community contribution.
  - Making a real difference in people''s daily lives.
  - Job stability and pension security.
- **Challenges:**
  - Often lower salaries than the private corporate sector.
  - High stress, long hours, and demanding workloads.

## 3. Collocations:
- *serve the community* (يخدم المجتمع)
- *public welfare* (المصلحة العامة)
- *civil servant* (موظف حكومي / مدني)', 6, true)
    RETURNING id INTO v_lesson_id;

    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'reading', 'Civic Responsibility and Public Sector Careers', 'Comparative analysis of private corporate profits versus public welfare ethos.', 1, true);
    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'vocabulary', 'Public Administration Vocabulary', 'civil servant, public sector, municipal, welfare, civic duty, sanitation.', 2, true);
    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'Identifying Public Sector Occupations', 'Give two examples of vital public service jobs.', '1. Municipal sanitation workers. 2. Public hospital nurses.', 'Both directly maintain public health and safety for all citizens.', 'easy', 1, true);
    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'A person employed in the government administration to serve the public is called a:', '["civil servant", "freelancer", "shareholder", "commercial trader"]'::jsonb, '"civil servant"'::jsonb, 'A civil servant (موظف مدني) works in the public sector.', 'easy', 1, true);
    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc1_id, v_lesson_id, 1, '# Unit 6 - Lesson 6.6: Working in Public Service

## 1. What is Public Service?
- **Public service (الخدمة العامة):** Services provided by government agencies or municipal bodies for the benefit of all citizens:
  - Healthcare, education, waste sanitation, public transport, social welfare, law enforcement.
- **Key Public Servants:**
  - Teachers, police officers, doctors, nurses, civil defense personnel, postal workers, municipal cleaners.

## 2. Motivations and Challenges:
- **Core Motivations:**
  - A sense of civic duty and community contribution.
  - Making a real difference in people''s daily lives.
  - Job stability and pension security.
- **Challenges:**
  - Often lower salaries than the private corporate sector.
  - High stress, long hours, and demanding workloads.

## 3. Collocations:
- *serve the community* (يخدم المجتمع)
- *public welfare* (المصلحة العامة)
- *civil servant* (موظف حكومي / مدني)', 'Working in public service, civil servant, public sector, civic duty, welfare, community', 1);

    -- Lesson 7: Lesson 6.7: Huge changes in Libyan health care (تطور الرعاية الصحية في ليبيا)
    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'Lesson 6.7: Huge changes in Libyan health care (تطور الرعاية الصحية في ليبيا)', 'To read a comparative historical development text, analyze health statistical improvements, and practice expressing historical contrasts.', '# Unit 6 - Lesson 6.7: Huge Changes in Libyan Health Care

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
- *Health care has improved **dramatically** over the past five decades.*', 7, true)
    RETURNING id INTO v_lesson_id;

    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'reading', 'Health Infrastructure Evolution', 'Longitudinal analysis of Libyan healthcare indices from 1950 to modern times.', 1, true);
    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'vocabulary', 'Demographic & Health Metrics', 'life expectancy, infant mortality, compulsory vaccination, eradicate, infectious disease.', 2, true);
    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'Analyzing Life Expectancy Trends', 'What happened to life expectancy in Libya after major healthcare investments?', 'It increased dramatically from under 45 years to over 72 years.', 'Attributable to clean water, vaccinations, and modern hospitals.', 'medium', 1, true);
    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'The average number of years a person is expected to live based on statistical health data is termed:', '["life expectancy", "infant mortality", "population census", "birth rate"]'::jsonb, '"life expectancy"'::jsonb, 'Life expectancy (متوسط العمر المتوقع) measures average human lifespan.', 'easy', 1, true);
    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc1_id, v_lesson_id, 1, '# Unit 6 - Lesson 6.7: Huge Changes in Libyan Health Care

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
- *Health care has improved **dramatically** over the past five decades.*', 'Libyan health care, life expectancy, infant mortality, vaccination, historical contrast', 1);

    -- Lesson 8: Lesson 6.8: Discovering Yemen (استكشاف اليمن وحضاراته العريقة)
    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'Lesson 6.8: Discovering Yemen (استكشاف اليمن وحضاراته العريقة)', 'To explore the glorious archaeological history of ancient Yemen (Saba, Hadramawt, Qataban), the Great Dam of Marib, and Old Sana''a architecture.', '# Unit 6 - Lesson 6.8: Discovering Yemen

## 1. Ancient Yemeni Civilizations:
- Yemen is an ancient cradle of human civilization, renowned for wealthy kingdoms along the historic **Incense Route (طريق اللبان والبخور)**:
  - **The Kingdom of Saba (سبأ):** Celebrated for Queen Bilqis and the magnificent **Great Dam of Marib (سد مأرب العظيم)** built in the 8th century BCE to irrigate 25,000 acres of fertile farmland.
  - **Hadramawt and Qataban:** Masters of the frankincense trade connecting Arabia with Egypt, Greece, and Rome.

## 2. World Heritage Architecture:
- **Old City of Sana''a (صنعاء القديمة):**
  - Inhabited for more than 2,500 years.
  - Multi-storey tower houses built from burnt brick and stone, decorated with geometric white gypsum friezes and stained alabaster windows (**qamariyah - القمريات**).
- **Shibam Hadramawt (شبام حضرموت):**
  - The «Manhattan of the Desert» - ancient mud-brick skyscrapers rising up to eight stories, dating back over 500 years.
- **Socotra Island (جزيرة سقطرى):**
  - UNESCO World Natural Heritage site famous for the iconic **Dragon''s Blood Tree (شجرة دم الأخوين)** and unique flora and fauna found nowhere else on earth.', 8, true)
    RETURNING id INTO v_lesson_id;

    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'history', 'Chronicles of Ancient South Arabia', 'The Sabaean Kingdom, Marib Dam engineering, and the incense trade monopoly.', 1, true);
    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'architecture', 'Yemeni Architectural Masterpieces', 'Multi-storey tower houses of Old Sana''a, Shibam mud skyscrapers, and Socotra biodiversity.', 2, true);
    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'The Purpose of the Great Marib Dam', 'What was the historical function of the Great Dam of Marib in the Kingdom of Saba?', 'To capture and store torrential seasonal monsoon rains to irrigate vast agricultural lands in the desert.', 'It transformed Marib into an oasis supporting a prosperous civilization.', 'medium', 1, true);
    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'The ancient walled city in Yemen famous worldwide as the ''Manhattan of the Desert'' due to its mud-brick high-rise towers is:', '["Shibam", "Taiz", "Zabid", "Aden"]'::jsonb, '"Shibam"'::jsonb, 'Shibam in Hadramawt is world-renowned as the Manhattan of the Desert.', 'easy', 1, true);
    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc1_id, v_lesson_id, 1, '# Unit 6 - Lesson 6.8: Discovering Yemen

## 1. Ancient Yemeni Civilizations:
- Yemen is an ancient cradle of human civilization, renowned for wealthy kingdoms along the historic **Incense Route (طريق اللبان والبخور)**:
  - **The Kingdom of Saba (سبأ):** Celebrated for Queen Bilqis and the magnificent **Great Dam of Marib (سد مأرب العظيم)** built in the 8th century BCE to irrigate 25,000 acres of fertile farmland.
  - **Hadramawt and Qataban:** Masters of the frankincense trade connecting Arabia with Egypt, Greece, and Rome.

## 2. World Heritage Architecture:
- **Old City of Sana''a (صنعاء القديمة):**
  - Inhabited for more than 2,500 years.
  - Multi-storey tower houses built from burnt brick and stone, decorated with geometric white gypsum friezes and stained alabaster windows (**qamariyah - القمريات**).
- **Shibam Hadramawt (شبام حضرموت):**
  - The «Manhattan of the Desert» - ancient mud-brick skyscrapers rising up to eight stories, dating back over 500 years.
- **Socotra Island (جزيرة سقطرى):**
  - UNESCO World Natural Heritage site famous for the iconic **Dragon''s Blood Tree (شجرة دم الأخوين)** and unique flora and fauna found nowhere else on earth.', 'Discovering Yemen, Saba, Marib Dam, Old Sana''a, Shibam Hadramawt, Socotra, Dragon''s Blood Tree', 1);

    -- Lesson 9: Lesson 6.9: Tourism and the future (السياحة البيئية ومستقبل اليمن)
    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'Lesson 6.9: Tourism and the future (السياحة البيئية ومستقبل اليمن)', 'To discuss sustainable eco-tourism, cultural preservation, environmental protection, and economic diversification in Yemen''s future.', '# Unit 6 - Lesson 6.9: Tourism and the Future

## 1. What is Eco-Tourism (السياحة البيئية المستدامة)?:
- Responsible travel to natural areas that conserves the environment, respects local cultural traditions, and sustains the well-being of local residents.
- **Key Principles:**
  1. Minimizing physical and environmental impact (zero littering, protecting coral reefs and rare trees).
  2. Employing local guides and supporting local handicraft artisans.
  3. Fostering intercultural respect and historical understanding.

## 2. Yemen''s Unique Tourism Assets:
- UNESCO World Heritage cultural sites: Sana''a, Shibam, Zabid.
- Breathtaking mountain landscapes: Haraz, Jebel Saber, Shaharah''s historic stone arch bridge.
- Pristine Red Sea and Arabian Sea coastlines with vibrant coral reefs.
- Socotra: World capital of botanical and ornithological endemism.

## 3. Developing Future Tourism:
- Investment in transport infrastructure, comfortable eco-lodges, clean energy, and multilingual tourist services.', 9, true)
    RETURNING id INTO v_lesson_id;

    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'reading', 'Sustainable Eco-Tourism Paradigms', 'Balancing foreign currency earnings with environmental and cultural heritage conservation.', 1, true);
    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'vocabulary', 'Eco-Tourism & Conservation Lexicon', 'eco-tourism, sustainable, heritage, artisan, coral reef, endemic species.', 2, true);
    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'Defining Eco-Tourism', 'How does eco-tourism differ from ordinary mass commercial tourism?', 'Eco-tourism focuses on conserving the environment and benefiting local communities without harming nature or culture.', 'Sustainability and environmental preservation are core tenets of eco-tourism.', 'easy', 1, true);
    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'Tourism that respects the natural environment, avoids pollution, and supports local inhabitants is termed:', '["eco-tourism", "mass tourism", "space tourism", "package tourism"]'::jsonb, '"eco-tourism"'::jsonb, 'Eco-tourism (السياحة البيئية) is responsible, sustainable travel.', 'easy', 1, true);
    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc1_id, v_lesson_id, 1, '# Unit 6 - Lesson 6.9: Tourism and the Future

## 1. What is Eco-Tourism (السياحة البيئية المستدامة)?:
- Responsible travel to natural areas that conserves the environment, respects local cultural traditions, and sustains the well-being of local residents.
- **Key Principles:**
  1. Minimizing physical and environmental impact (zero littering, protecting coral reefs and rare trees).
  2. Employing local guides and supporting local handicraft artisans.
  3. Fostering intercultural respect and historical understanding.

## 2. Yemen''s Unique Tourism Assets:
- UNESCO World Heritage cultural sites: Sana''a, Shibam, Zabid.
- Breathtaking mountain landscapes: Haraz, Jebel Saber, Shaharah''s historic stone arch bridge.
- Pristine Red Sea and Arabian Sea coastlines with vibrant coral reefs.
- Socotra: World capital of botanical and ornithological endemism.

## 3. Developing Future Tourism:
- Investment in transport infrastructure, comfortable eco-lodges, clean energy, and multilingual tourist services.', 'Tourism and the future, eco-tourism, sustainable, Socotra, cultural heritage, Old Sana''a, conservation', 1);

    RAISE NOTICE 'Complete Grade 12 English Pupil''s Book (54 lessons across 6 units) finished successfully!';
END $ENG12_PB_SEED$;