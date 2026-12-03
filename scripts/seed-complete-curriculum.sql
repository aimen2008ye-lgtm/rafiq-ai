\encoding UTF8
-- Complete Master Seed Script for Rafiq AI Yemeni Curriculum
-- Safe, Idempotent, and Transactional against disconnections
BEGIN;

-- ==========================================================
-- 1. Register All Subjects Idempotently
-- ==========================================================

DO $$
BEGIN
    IF NOT EXISTS (SELECT 1 FROM subjects WHERE code = 'arabic') THEN
        INSERT INTO subjects (name, code, sort_order)
        VALUES ('اللغة العربية', 'arabic', 6);
    ELSE
        UPDATE subjects SET name = 'اللغة العربية', sort_order = 6 WHERE code = 'arabic';
    END IF;
END $$;

DO $$
BEGIN
    IF NOT EXISTS (SELECT 1 FROM subjects WHERE code = 'english') THEN
        INSERT INTO subjects (name, code, sort_order)
        VALUES ('اللغة الإنجليزية', 'english', 7);
    ELSE
        UPDATE subjects SET name = 'اللغة الإنجليزية', sort_order = 7 WHERE code = 'english';
    END IF;
END $$;

DO $$
BEGIN
    IF NOT EXISTS (SELECT 1 FROM subjects WHERE code = 'quran') THEN
        INSERT INTO subjects (name, code, sort_order)
        VALUES ('القرآن الكريم وعلومه', 'quran', 8);
    ELSE
        UPDATE subjects SET name = 'القرآن الكريم وعلومه', sort_order = 8 WHERE code = 'quran';
    END IF;
END $$;

DO $$
BEGIN
    IF NOT EXISTS (SELECT 1 FROM subjects WHERE code = 'islamic') THEN
        INSERT INTO subjects (name, code, sort_order)
        VALUES ('التربية الإسلامية', 'islamic', 9);
    ELSE
        UPDATE subjects SET name = 'التربية الإسلامية', sort_order = 9 WHERE code = 'islamic';
    END IF;
END $$;

DO $$
BEGIN
    IF NOT EXISTS (SELECT 1 FROM subjects WHERE code = 'history') THEN
        INSERT INTO subjects (name, code, sort_order)
        VALUES ('التاريخ', 'history', 10);
    ELSE
        UPDATE subjects SET name = 'التاريخ', sort_order = 10 WHERE code = 'history';
    END IF;
END $$;

DO $$
BEGIN
    IF NOT EXISTS (SELECT 1 FROM subjects WHERE code = 'geography') THEN
        INSERT INTO subjects (name, code, sort_order)
        VALUES ('الجغرافيا', 'geography', 11);
    ELSE
        UPDATE subjects SET name = 'الجغرافيا', sort_order = 11 WHERE code = 'geography';
    END IF;
END $$;

DO $$
BEGIN
    IF NOT EXISTS (SELECT 1 FROM subjects WHERE code = 'national_edu') THEN
        INSERT INTO subjects (name, code, sort_order)
        VALUES ('التربية الوطنية', 'national_edu', 12);
    ELSE
        UPDATE subjects SET name = 'التربية الوطنية', sort_order = 12 WHERE code = 'national_edu';
    END IF;
END $$;

DO $$
BEGIN
    IF NOT EXISTS (SELECT 1 FROM subjects WHERE code = 'eiman') THEN
        INSERT INTO subjects (name, code, sort_order)
        VALUES ('الإيمان', 'eiman', 13);
    ELSE
        UPDATE subjects SET name = 'الإيمان', sort_order = 13 WHERE code = 'eiman';
    END IF;
END $$;

DO $$
BEGIN
    IF NOT EXISTS (SELECT 1 FROM subjects WHERE code = 'hadith') THEN
        INSERT INTO subjects (name, code, sort_order)
        VALUES ('الحديث الشريف', 'hadith', 14);
    ELSE
        UPDATE subjects SET name = 'الحديث الشريف', sort_order = 14 WHERE code = 'hadith';
    END IF;
END $$;

DO $$
BEGIN
    IF NOT EXISTS (SELECT 1 FROM subjects WHERE code = 'fikh') THEN
        INSERT INTO subjects (name, code, sort_order)
        VALUES ('الفقه الإسلامي', 'fikh', 15);
    ELSE
        UPDATE subjects SET name = 'الفقه الإسلامي', sort_order = 15 WHERE code = 'fikh';
    END IF;
END $$;

DO $$
BEGIN
    IF NOT EXISTS (SELECT 1 FROM subjects WHERE code = 'sira') THEN
        INSERT INTO subjects (name, code, sort_order)
        VALUES ('السيرة النبوية', 'sira', 16);
    ELSE
        UPDATE subjects SET name = 'السيرة النبوية', sort_order = 16 WHERE code = 'sira';
    END IF;
END $$;

DO $$
BEGIN
    IF NOT EXISTS (SELECT 1 FROM subjects WHERE code = 'nahw') THEN
        INSERT INTO subjects (name, code, sort_order)
        VALUES ('النحو والصرف', 'nahw', 17);
    ELSE
        UPDATE subjects SET name = 'النحو والصرف', sort_order = 17 WHERE code = 'nahw';
    END IF;
END $$;

DO $$
BEGIN
    IF NOT EXISTS (SELECT 1 FROM subjects WHERE code = 'nosos') THEN
        INSERT INTO subjects (name, code, sort_order)
        VALUES ('الأدب والنصوص', 'nosos', 18);
    ELSE
        UPDATE subjects SET name = 'الأدب والنصوص', sort_order = 18 WHERE code = 'nosos';
    END IF;
END $$;

DO $$
BEGIN
    IF NOT EXISTS (SELECT 1 FROM subjects WHERE code = 'reading') THEN
        INSERT INTO subjects (name, code, sort_order)
        VALUES ('القراءة والمطالعة', 'reading', 19);
    ELSE
        UPDATE subjects SET name = 'القراءة والمطالعة', sort_order = 19 WHERE code = 'reading';
    END IF;
END $$;

-- ==========================================================
-- 2. Populate Curriculum Trees (Grades, Subjects, Parts, Units, Lessons)
-- ==========================================================


-- ----------------------------------------------------------
-- Grade 9 | Subject arabic | Part 1 (الجزء الأول)
-- ----------------------------------------------------------
DO $$
DECLARE
    v_grade_id integer;
    v_subject_id integer;
    v_grade_subject_id integer;
    v_part_id integer;
    v_unit_id integer;
    v_lesson_id integer;
    v_doc_id integer;
BEGIN
    SELECT id INTO v_grade_id FROM grades WHERE sort_order = 9;
    SELECT id INTO v_subject_id FROM subjects WHERE code = 'arabic';
    
    IF v_grade_id IS NOT NULL AND v_subject_id IS NOT NULL THEN
        -- Link grade_subject
        SELECT id INTO v_grade_subject_id FROM grade_subjects WHERE grade_id = v_grade_id AND subject_id = v_subject_id;
        IF v_grade_subject_id IS NULL THEN
            INSERT INTO grade_subjects (grade_id, subject_id)
            VALUES (v_grade_id, v_subject_id)
            RETURNING id INTO v_grade_subject_id;
        END IF;

        -- Link part
        SELECT id INTO v_part_id FROM parts WHERE grade_subject_id = v_grade_subject_id AND part_number = 1;
        IF v_part_id IS NULL THEN
            INSERT INTO parts (grade_subject_id, part_number, title)
            VALUES (v_grade_subject_id, 1, 'الجزء الأول')
            RETURNING id INTO v_part_id;
        ELSE
            UPDATE parts SET title = 'الجزء الأول' WHERE id = v_part_id;
        END IF;

        -- Register in curriculum_documents if file provided
        IF 'arabic_part1_9th.pdf' <> '' THEN
            SELECT id INTO v_doc_id FROM curriculum_documents WHERE file_url = 'بقية_المنهج/arabic_part1_9th.pdf';
            IF v_doc_id IS NULL THEN
                INSERT INTO curriculum_documents (grade_id, subject_id, part_id, title, file_url, processed)
                VALUES (v_grade_id, v_subject_id, v_part_id, 'الجزء الأول', 'بقية_المنهج/arabic_part1_9th.pdf', true)
                RETURNING id INTO v_doc_id;
            ELSE
                UPDATE curriculum_documents SET grade_id = v_grade_id, subject_id = v_subject_id, part_id = v_part_id, processed = true WHERE id = v_doc_id;
            END IF;
        END IF;


        -- Unit 1: الوحدة الأولى: قضايا وطنية وقومية
        SELECT id INTO v_unit_id FROM units WHERE part_id = v_part_id AND sort_order = 1;
        IF v_unit_id IS NULL THEN
            INSERT INTO units (part_id, title, description, sort_order, is_published)
            VALUES (v_part_id, 'الوحدة الأولى: قضايا وطنية وقومية', 'نصوص وقراءة في حب الوطن وقواعد النحو والإملاء الأساسية.', 1, true)
            RETURNING id INTO v_unit_id;
        ELSE
            UPDATE units SET title = 'الوحدة الأولى: قضايا وطنية وقومية', description = 'نصوص وقراءة في حب الوطن وقواعد النحو والإملاء الأساسية.', is_published = true WHERE id = v_unit_id;
        END IF;


        -- Lesson 1: موطني والولاء والانتماء
        SELECT id INTO v_lesson_id FROM lessons WHERE unit_id = v_unit_id AND sort_order = 1;
        IF v_lesson_id IS NULL THEN
            INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
            VALUES (v_unit_id, 'موطني والولاء والانتماء', 'أن يتعرف الطالب على معاني النص وأفكاره الرئيسة وقيم التضحية من أجل الوطن والاعتزاز بالهوية اليمانية.', '# موطني والولاء والانتماء

## 1. الفكرة العامة للنص:
الوطن ليس مجرد بقعة جغرافية نعيش عليها، بل هو هوية وتاريخ ومستقبل. حب الوطن من الإيمان، والولاء لليمن أرضاً وشعباً واجب ديني ووطني مقدس.

## 2. معاني المفردات اللغوية:
- **الموطن:** مسقط الرأس ومستقر الإنسان.
- **السؤدد:** المجد والشرف والرفعة.
- **الذّود:** الدفاع والحماية، يقال: ذاد عن وطنه أي دافع عنه ببسالة.
- **التليد:** القديم الأصيل المتوارث عبر الأجيال.

## 3. الأفكار الرئيسة:
1. منزلة الوطن في وجدان الإنسان اليمني.
2. واجب الشباب في بناء الوطن وحمايته من الأخطار.
3. التمسك بالهوية الإيمانية والحضارية لليمن.', 1, true)
            RETURNING id INTO v_lesson_id;
        ELSE
            UPDATE lessons SET title = 'موطني والولاء والانتماء', learning_objectives = 'أن يتعرف الطالب على معاني النص وأفكاره الرئيسة وقيم التضحية من أجل الوطن والاعتزاز بالهوية اليمانية.', content = '# موطني والولاء والانتماء

## 1. الفكرة العامة للنص:
الوطن ليس مجرد بقعة جغرافية نعيش عليها، بل هو هوية وتاريخ ومستقبل. حب الوطن من الإيمان، والولاء لليمن أرضاً وشعباً واجب ديني ووطني مقدس.

## 2. معاني المفردات اللغوية:
- **الموطن:** مسقط الرأس ومستقر الإنسان.
- **السؤدد:** المجد والشرف والرفعة.
- **الذّود:** الدفاع والحماية، يقال: ذاد عن وطنه أي دافع عنه ببسالة.
- **التليد:** القديم الأصيل المتوارث عبر الأجيال.

## 3. الأفكار الرئيسة:
1. منزلة الوطن في وجدان الإنسان اليمني.
2. واجب الشباب في بناء الوطن وحمايته من الأخطار.
3. التمسك بالهوية الإيمانية والحضارية لليمن.', is_published = true WHERE id = v_lesson_id;
        END IF;

        -- Clean child records for lesson
        DELETE FROM lesson_sections WHERE lesson_id = v_lesson_id;
        DELETE FROM lesson_examples WHERE lesson_id = v_lesson_id;
        DELETE FROM lesson_exercises WHERE lesson_id = v_lesson_id;
        DELETE FROM curriculum_chunks WHERE lesson_id = v_lesson_id;

        INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published) VALUES (v_lesson_id, 'concept', 'مفهوم حب الوطن', 'حب الوطن غريزة فطرية تجعل الإنسان مرتبطاً بتراب وطنه، معتزاً بتاريخه وتراثه.', 1, true);
        INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published) VALUES (v_lesson_id, 'analysis', 'التحليل الأدبي والجمالي', 'استخدم الشاعر تشبيهات بليغة وأساليب نداء وتوكيد تعبر عن عمق العاطفة الصادقة نحو اليمن.', 2, true);
        INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published) VALUES (v_lesson_id, 'استخراج الجماليات اللغوية', 'ما الجمال في قول الشاعر: «اليمن مهد الحضارات ونور الهدى»؟', 'شبه اليمن بالمهد الذي ولدت فيه الحضارة، وبالنور الذي يهدي السائرين، وهو تعبير يدل على أصالة التاريخ اليمني ودوره الحضاري.', 'التشبيه البليغ يعطي المعنى قوة ويوضح الفكرة في صورة محسوسة مؤثرة.', 'medium', 1, true);
        INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active) VALUES (v_lesson_id, 'multiple_choice', 'ما معنى كلمة (الذّود) في سياق: الذود عن حياض الوطن؟', '["الدفاع والحماية", "السفر والترحال", "البناء والتعمير", "التأمل والتفكير"]'::jsonb, '"الدفاع والحماية"'::jsonb, 'الذود في المعاجم العربية يعني الدفاع والحماية ودفع العدوان.', 'easy', 1, true);
        INSERT INTO curriculum_chunks (lesson_id, chunk_index, content, keywords) VALUES (v_lesson_id, 1, 'الدرس: موطني والولاء والانتماء\nالأهداف: أن يتعرف الطالب على معاني النص وأفكاره الرئيسة وقيم التضحية من أجل الوطن والاعتزاز بالهوية اليمانية.\nالمحتوى: # موطني والولاء والانتماء

## 1. الفكرة العامة للنص:
الوطن ليس مجرد بقعة جغرافية نعيش عليها، بل هو هوية وتاريخ ومستقبل. حب الوطن من الإيمان، والولاء لليمن أرضاً وشعباً واجب ديني ووطني مقدس.

## 2. معاني المفردات اللغوية:
- **الموطن:** مسقط الرأس ومستقر الإنسان.
- **السؤدد:** المجد والشرف والرفعة.
- **الذّود:** الدفاع والحماية، يقال: ذاد عن وطنه أي دافع عنه ببسالة.
- **التليد:** القديم الأصيل المتوارث عبر الأجيال.

## 3. الأفكار الرئيسة:
1. منزلة الوطن في وجدان الإنسان اليمني.
2. واجب الشباب في بناء الوطن وحمايته من الأخطار.
3. التمسك بالهوية الإيمانية والحضارية لليمن.', 'اللغة العربية, الصف التاسع, قضايا وطنية, موطني, الذود, الهوية اليمانية');

        -- Lesson 2: قواعد النحو: المعرب والمبني من الأسماء والأفعال
        SELECT id INTO v_lesson_id FROM lessons WHERE unit_id = v_unit_id AND sort_order = 2;
        IF v_lesson_id IS NULL THEN
            INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
            VALUES (v_unit_id, 'قواعد النحو: المعرب والمبني من الأسماء والأفعال', 'أن يميز الطالب بين الاسم المعرب والمبني، ويتعرف على حالات البناء وعلامات الإعراب الأصلية والفرعية.', '# المعرب والمبني من الأسماء والأفعال

## 1. التعريف:
- **المعرب:** ما يتغير آخره بتغير موقعه الإعرابي في الجملة (مثل: جاءَ زيدٌ، رأيتُ زيداً، مررتُ بزيدٍ).
- **المبني:** ما يلزم آخره حالة واحدة مهما تغير موقعه في الجملة (مثل: هؤلاءِ، الذي، حيثُ).

## 2. الأسماء المبنية:
1. الضمائر كلها (أنا، نحن، أنتَ، هو...).
2. أسماء الإشارة (هذا، هذه، هؤلاء) ما عدا هذين وهاتين.
3. الأسماء الموصولة (الذي، التي، الذين) ما عدا اللذين واللتين.
4. أسماء الاستفهام والشرط وبعض الظروف (حيثُ، الآنَ، أمسِ).

## 3. الأفعال المبنية:
- الفعل الماضي مبني دائماً.
- فعل الأمر مبني دائماً.
- الفعل المضارع يبنى في حالتين: إذا اتصلت به نون النسوة (يبنى على السكون)، أو نون التوكيد المباشرة (يبنى على الفتح).', 2, true)
            RETURNING id INTO v_lesson_id;
        ELSE
            UPDATE lessons SET title = 'قواعد النحو: المعرب والمبني من الأسماء والأفعال', learning_objectives = 'أن يميز الطالب بين الاسم المعرب والمبني، ويتعرف على حالات البناء وعلامات الإعراب الأصلية والفرعية.', content = '# المعرب والمبني من الأسماء والأفعال

## 1. التعريف:
- **المعرب:** ما يتغير آخره بتغير موقعه الإعرابي في الجملة (مثل: جاءَ زيدٌ، رأيتُ زيداً، مررتُ بزيدٍ).
- **المبني:** ما يلزم آخره حالة واحدة مهما تغير موقعه في الجملة (مثل: هؤلاءِ، الذي، حيثُ).

## 2. الأسماء المبنية:
1. الضمائر كلها (أنا، نحن، أنتَ، هو...).
2. أسماء الإشارة (هذا، هذه، هؤلاء) ما عدا هذين وهاتين.
3. الأسماء الموصولة (الذي، التي، الذين) ما عدا اللذين واللتين.
4. أسماء الاستفهام والشرط وبعض الظروف (حيثُ، الآنَ، أمسِ).

## 3. الأفعال المبنية:
- الفعل الماضي مبني دائماً.
- فعل الأمر مبني دائماً.
- الفعل المضارع يبنى في حالتين: إذا اتصلت به نون النسوة (يبنى على السكون)، أو نون التوكيد المباشرة (يبنى على الفتح).', is_published = true WHERE id = v_lesson_id;
        END IF;

        -- Clean child records for lesson
        DELETE FROM lesson_sections WHERE lesson_id = v_lesson_id;
        DELETE FROM lesson_examples WHERE lesson_id = v_lesson_id;
        DELETE FROM lesson_exercises WHERE lesson_id = v_lesson_id;
        DELETE FROM curriculum_chunks WHERE lesson_id = v_lesson_id;

        INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published) VALUES (v_lesson_id, 'rule', 'قاعدة الإعراب والبناء', 'الأصل في الأسماء الإعراب والبناء فرع، والأصل في الأفعال البناء والإعراب خاص بالمضارع المجرد من النونين.', 1, true);
        INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published) VALUES (v_lesson_id, 'examples_table', 'جدول علامات البناء', 'الضمير (هو) مبني على الفتح، اسم الإشارة (هؤلاء) مبني على الكسر، اسم الموصول (الذي) مبني على السكون.', 2, true);
        INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published) VALUES (v_lesson_id, 'إعراب الاسم المبني', 'أعرب ما تحته خط: «نجح **هؤلاءِ** الطلابُ».', 'هؤلاءِ: اسم إشارة مبني على الكسر في محل رفع فاعل.', 'الاسم المبني لا تظهر عليه علامات الإعراب الأصلية بل يأخذ محلاً إعرابياً بحسب موقعه.', 'medium', 1, true);
        INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active) VALUES (v_lesson_id, 'multiple_choice', 'أي من الكلمات التالية اسم مبني دائماً؟', '["هؤلاءِ", "الطالبُ", "المدرسةَ", "المعلمون"]'::jsonb, '"هؤلاءِ"'::jsonb, 'هؤلاء اسم إشارة وهو مبني دائماً على الكسر في محل رفع أو نصب أو جر.', 'easy', 1, true);
        INSERT INTO curriculum_chunks (lesson_id, chunk_index, content, keywords) VALUES (v_lesson_id, 1, 'الدرس: قواعد النحو: المعرب والمبني من الأسماء والأفعال\nالأهداف: أن يميز الطالب بين الاسم المعرب والمبني، ويتعرف على حالات البناء وعلامات الإعراب الأصلية والفرعية.\nالمحتوى: # المعرب والمبني من الأسماء والأفعال

## 1. التعريف:
- **المعرب:** ما يتغير آخره بتغير موقعه الإعرابي في الجملة (مثل: جاءَ زيدٌ، رأيتُ زيداً، مررتُ بزيدٍ).
- **المبني:** ما يلزم آخره حالة واحدة مهما تغير موقعه في الجملة (مثل: هؤلاءِ، الذي، حيثُ).

## 2. الأسماء المبنية:
1. الضمائر كلها (أنا، نحن، أنتَ، هو...).
2. أسماء الإشارة (هذا، هذه، هؤلاء) ما عدا هذين وهاتين.
3. الأسماء الموصولة (الذي، التي، الذين) ما عدا اللذين واللتين.
4. أسماء الاستفهام والشرط وبعض الظروف (حيثُ، الآنَ، أمسِ).

## 3. الأفعال المبنية:
- الفعل الماضي مبني دائماً.
- فعل الأمر مبني دائماً.
- الفعل المضارع يبنى في حالتين: إذا اتصلت به نون النسوة (يبنى على السكون)، أو نون التوكيد المباشرة (يبنى على الفتح).', 'قواعد النحو, المعرب والمبني, الأسماء المبنية, الأفعال المبنية, إعراب هؤلاء');

        -- Unit 2: الوحدة الثانية: قيم ومثل عليا
        SELECT id INTO v_unit_id FROM units WHERE part_id = v_part_id AND sort_order = 2;
        IF v_unit_id IS NULL THEN
            INSERT INTO units (part_id, title, description, sort_order, is_published)
            VALUES (v_part_id, 'الوحدة الثانية: قيم ومثل عليا', 'دراسة القيم الأخلاقية وقواعد المثنى والجموع وملحقاتها.', 2, true)
            RETURNING id INTO v_unit_id;
        ELSE
            UPDATE units SET title = 'الوحدة الثانية: قيم ومثل عليا', description = 'دراسة القيم الأخلاقية وقواعد المثنى والجموع وملحقاتها.', is_published = true WHERE id = v_unit_id;
        END IF;


        -- Lesson 1: من أخلاق الإسلام وقيم التسامح
        SELECT id INTO v_lesson_id FROM lessons WHERE unit_id = v_unit_id AND sort_order = 1;
        IF v_lesson_id IS NULL THEN
            INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
            VALUES (v_unit_id, 'من أخلاق الإسلام وقيم التسامح', 'أن يستوعب الطالب القيم الإنسانية النبيلة كالتسامح والوفاء والصدق وأثرها في تماسك المجتمع.', '# من أخلاق الإسلام وقيم التسامح

## 1. مكانة الأخلاق في الشريعة:
الأخلاق ركيزة أساسية في الإسلام، قال رسول الله صلى الله عليه وسلم: «إنما بعثت لأتمم مكارم الأخلاق». التسامح والعفو عند المقدرة من شيم الكرام ودلائل قوة الإيمان.

## 2. معاني الكلمات:
- **المروءة:** كمال الرجولة والحرص على مكارم الأخلاق.
- **الصفح:** العفو والتجاوز عن الإساءة والخطأ.
- **الغِل:** الحقد الكامن في الصدر.

## 3. الدروس والعبر المستفادة:
- سلامة الصدر من الأحقاد مفتاح الطمأنينة النفسية.
- الوفاء بالعهود يحفظ الثقة بين أفراد المجتمع.', 1, true)
            RETURNING id INTO v_lesson_id;
        ELSE
            UPDATE lessons SET title = 'من أخلاق الإسلام وقيم التسامح', learning_objectives = 'أن يستوعب الطالب القيم الإنسانية النبيلة كالتسامح والوفاء والصدق وأثرها في تماسك المجتمع.', content = '# من أخلاق الإسلام وقيم التسامح

## 1. مكانة الأخلاق في الشريعة:
الأخلاق ركيزة أساسية في الإسلام، قال رسول الله صلى الله عليه وسلم: «إنما بعثت لأتمم مكارم الأخلاق». التسامح والعفو عند المقدرة من شيم الكرام ودلائل قوة الإيمان.

## 2. معاني الكلمات:
- **المروءة:** كمال الرجولة والحرص على مكارم الأخلاق.
- **الصفح:** العفو والتجاوز عن الإساءة والخطأ.
- **الغِل:** الحقد الكامن في الصدر.

## 3. الدروس والعبر المستفادة:
- سلامة الصدر من الأحقاد مفتاح الطمأنينة النفسية.
- الوفاء بالعهود يحفظ الثقة بين أفراد المجتمع.', is_published = true WHERE id = v_lesson_id;
        END IF;

        -- Clean child records for lesson
        DELETE FROM lesson_sections WHERE lesson_id = v_lesson_id;
        DELETE FROM lesson_examples WHERE lesson_id = v_lesson_id;
        DELETE FROM lesson_exercises WHERE lesson_id = v_lesson_id;
        DELETE FROM curriculum_chunks WHERE lesson_id = v_lesson_id;

        INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published) VALUES (v_lesson_id, 'concept', 'التسامح وأثره الاجتماعي', 'التسامح ينشر المحبة وينهي الخلافات ويوحد أبناء الشعب الواحد.', 1, true);
        INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published) VALUES (v_lesson_id, 'دلالة الألفاظ', 'ما الفرق بين العفو والصفح؟', 'العفو: إسقاط العقوبة عن المخطئ، والصفح: إزالة أثر الإساءة من النفس تماماً وعدم معاتبته، وهو أعلى درجة من العفو.', 'الصفح الجميل لا عتاب فيه ولا لوم.', 'medium', 1, true);
        INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active) VALUES (v_lesson_id, 'multiple_choice', 'ما المعنى الدقيق لكلمة (الصفح الجميل)؟', '["العفو دون عتاب أو ضغينة", "المعاقبة بالمثل", "السكوت مع الحقد", "الانتصار للنفس"]'::jsonb, '"العفو دون عتاب أو ضغينة"'::jsonb, 'الصفح الجميل هو العفو مع إزالة أي لوم أو ضغينة من القلب.', 'easy', 1, true);
        INSERT INTO curriculum_chunks (lesson_id, chunk_index, content, keywords) VALUES (v_lesson_id, 1, 'الدرس: من أخلاق الإسلام وقيم التسامح\nالأهداف: أن يستوعب الطالب القيم الإنسانية النبيلة كالتسامح والوفاء والصدق وأثرها في تماسك المجتمع.\nالمحتوى: # من أخلاق الإسلام وقيم التسامح

## 1. مكانة الأخلاق في الشريعة:
الأخلاق ركيزة أساسية في الإسلام، قال رسول الله صلى الله عليه وسلم: «إنما بعثت لأتمم مكارم الأخلاق». التسامح والعفو عند المقدرة من شيم الكرام ودلائل قوة الإيمان.

## 2. معاني الكلمات:
- **المروءة:** كمال الرجولة والحرص على مكارم الأخلاق.
- **الصفح:** العفو والتجاوز عن الإساءة والخطأ.
- **الغِل:** الحقد الكامن في الصدر.

## 3. الدروس والعبر المستفادة:
- سلامة الصدر من الأحقاد مفتاح الطمأنينة النفسية.
- الوفاء بالعهود يحفظ الثقة بين أفراد المجتمع.', 'اللغة العربية, الصف التاسع, قيم إسلامية, التسامح, الصفح, مكارم الأخلاق');

        -- Lesson 2: قواعد النحو: المثنى وجمع المذكر السالم وملحقاتهما
        SELECT id INTO v_lesson_id FROM lessons WHERE unit_id = v_unit_id AND sort_order = 2;
        IF v_lesson_id IS NULL THEN
            INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
            VALUES (v_unit_id, 'قواعد النحو: المثنى وجمع المذكر السالم وملحقاتهما', 'أن يتعرف الطالب على صياغة المثنى وجمع المذكر السالم وعلامات إعرابهما الفرعية والملحقات بهما.', '# المثنى وجمع المذكر السالم وملحقاتهما

## 1. المثنى:
- ما دل على اثنين أو اثنتين بزيادة ألف ونون في حالة الرفع، أو ياء ونون في حالتي النصب والجر.
- **علامات إعرابه:** يرفع بالألف، وينصب ويجر بالياء.
- **الملحق بالمثنى:** كلمات تعرب إعراب المثنى ولا مفرد لها من لفظها (اثنان، اثنتان، كِلا وكِلتا مضافتين لضمير).

## 2. جمع المذكر السالم:
- ما دل على أكثر من اثنين بزيادة واو ونون في حالة الرفع، أو ياء ونون في حالتي النصب والجر.
- **علامات إعرابه:** يرفع بالواو، وينصب ويجر بالياء.
- **الملحق بجمع المذكر السالم:** (أولو، بنون، عالمون، أهلون، سنون، ألفاظ العقود من 20 إلى 90).

## 3. تحذير هام:
تحذف نون المثنى ونون جمع المذكر السالم عند الإضافة (مثل: حضر معلما المدرسةِ، مهندسو المشروعِ).', 2, true)
            RETURNING id INTO v_lesson_id;
        ELSE
            UPDATE lessons SET title = 'قواعد النحو: المثنى وجمع المذكر السالم وملحقاتهما', learning_objectives = 'أن يتعرف الطالب على صياغة المثنى وجمع المذكر السالم وعلامات إعرابهما الفرعية والملحقات بهما.', content = '# المثنى وجمع المذكر السالم وملحقاتهما

## 1. المثنى:
- ما دل على اثنين أو اثنتين بزيادة ألف ونون في حالة الرفع، أو ياء ونون في حالتي النصب والجر.
- **علامات إعرابه:** يرفع بالألف، وينصب ويجر بالياء.
- **الملحق بالمثنى:** كلمات تعرب إعراب المثنى ولا مفرد لها من لفظها (اثنان، اثنتان، كِلا وكِلتا مضافتين لضمير).

## 2. جمع المذكر السالم:
- ما دل على أكثر من اثنين بزيادة واو ونون في حالة الرفع، أو ياء ونون في حالتي النصب والجر.
- **علامات إعرابه:** يرفع بالواو، وينصب ويجر بالياء.
- **الملحق بجمع المذكر السالم:** (أولو، بنون، عالمون، أهلون، سنون، ألفاظ العقود من 20 إلى 90).

## 3. تحذير هام:
تحذف نون المثنى ونون جمع المذكر السالم عند الإضافة (مثل: حضر معلما المدرسةِ، مهندسو المشروعِ).', is_published = true WHERE id = v_lesson_id;
        END IF;

        -- Clean child records for lesson
        DELETE FROM lesson_sections WHERE lesson_id = v_lesson_id;
        DELETE FROM lesson_examples WHERE lesson_id = v_lesson_id;
        DELETE FROM lesson_exercises WHERE lesson_id = v_lesson_id;
        DELETE FROM curriculum_chunks WHERE lesson_id = v_lesson_id;

        INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published) VALUES (v_lesson_id, 'rule', 'حذف النون عند الإضافة', 'تحذف النون وجوباً من المثنى وجمع المذكر السالم إذا جاء بعدهما مضاف إليه.', 1, true);
        INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published) VALUES (v_lesson_id, 'إعراب الملحق بجمع المذكر السالم', 'أعرب: «حضر **عشرونَ** طالباً».', 'عشرونَ: فاعل مرفوع وعلامة رفعه الواو لأنه ملحق بجمع المذكر السالم.', 'ألفاظ العقود تعرب إعراب جمع المذكر السالم بالواو رفعاً وبالياء نصباً وجراً.', 'medium', 1, true);
        INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active) VALUES (v_lesson_id, 'multiple_choice', 'ما علامة نصب جمع المذكر السالم؟', '["الياء", "الفتحة", "الواو", "الكسرة"]'::jsonb, '"الياء"'::jsonb, 'جمع المذكر السالم يرفع بالواو وينصب ويجر بالياء.', 'easy', 1, true);
        INSERT INTO curriculum_chunks (lesson_id, chunk_index, content, keywords) VALUES (v_lesson_id, 1, 'الدرس: قواعد النحو: المثنى وجمع المذكر السالم وملحقاتهما\nالأهداف: أن يتعرف الطالب على صياغة المثنى وجمع المذكر السالم وعلامات إعرابهما الفرعية والملحقات بهما.\nالمحتوى: # المثنى وجمع المذكر السالم وملحقاتهما

## 1. المثنى:
- ما دل على اثنين أو اثنتين بزيادة ألف ونون في حالة الرفع، أو ياء ونون في حالتي النصب والجر.
- **علامات إعرابه:** يرفع بالألف، وينصب ويجر بالياء.
- **الملحق بالمثنى:** كلمات تعرب إعراب المثنى ولا مفرد لها من لفظها (اثنان، اثنتان، كِلا وكِلتا مضافتين لضمير).

## 2. جمع المذكر السالم:
- ما دل على أكثر من اثنين بزيادة واو ونون في حالة الرفع، أو ياء ونون في حالتي النصب والجر.
- **علامات إعرابه:** يرفع بالواو، وينصب ويجر بالياء.
- **الملحق بجمع المذكر السالم:** (أولو، بنون، عالمون، أهلون، سنون، ألفاظ العقود من 20 إلى 90).

## 3. تحذير هام:
تحذف نون المثنى ونون جمع المذكر السالم عند الإضافة (مثل: حضر معلما المدرسةِ، مهندسو المشروعِ).', 'النحو, المثنى, جمع المذكر السالم, ملحقات المثنى, ألفاظ العقود, حذف النون للإضافة');

        -- Unit 3: الوحدة الثالثة: العلم والحضارة
        SELECT id INTO v_unit_id FROM units WHERE part_id = v_part_id AND sort_order = 3;
        IF v_unit_id IS NULL THEN
            INSERT INTO units (part_id, title, description, sort_order, is_published)
            VALUES (v_part_id, 'الوحدة الثالثة: العلم والحضارة', 'نصوص في طلب العلم وقواعد الأسماء والأفعال الخمسة.', 3, true)
            RETURNING id INTO v_unit_id;
        ELSE
            UPDATE units SET title = 'الوحدة الثالثة: العلم والحضارة', description = 'نصوص في طلب العلم وقواعد الأسماء والأفعال الخمسة.', is_published = true WHERE id = v_unit_id;
        END IF;


        -- Lesson 1: فضل العلم والعلماء
        SELECT id INTO v_lesson_id FROM lessons WHERE unit_id = v_unit_id AND sort_order = 1;
        IF v_lesson_id IS NULL THEN
            INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
            VALUES (v_unit_id, 'فضل العلم والعلماء', 'أن يقدر الطالب مكانة العلماء وأهمية البحث العلمي والتفكير النقدي في نهضة الأمم.', '# فضل العلم والعلماء

العلم نور يبدد ظلمات الجهل، والعلماء ورثة الأنبياء. لا تبنى حضارة ولا تزدهر أمة إلا بسواعد علمائها ومفكريها ومبدعيها. قال تعالى: ﴿قُلْ هَلْ يَسْتَوِي الَّذِينَ يَعْلَمُونَ وَالَّذِينَ لَا يَعْلَمُونَ﴾.', 1, true)
            RETURNING id INTO v_lesson_id;
        ELSE
            UPDATE lessons SET title = 'فضل العلم والعلماء', learning_objectives = 'أن يقدر الطالب مكانة العلماء وأهمية البحث العلمي والتفكير النقدي في نهضة الأمم.', content = '# فضل العلم والعلماء

العلم نور يبدد ظلمات الجهل، والعلماء ورثة الأنبياء. لا تبنى حضارة ولا تزدهر أمة إلا بسواعد علمائها ومفكريها ومبدعيها. قال تعالى: ﴿قُلْ هَلْ يَسْتَوِي الَّذِينَ يَعْلَمُونَ وَالَّذِينَ لَا يَعْلَمُونَ﴾.', is_published = true WHERE id = v_lesson_id;
        END IF;

        -- Clean child records for lesson
        DELETE FROM lesson_sections WHERE lesson_id = v_lesson_id;
        DELETE FROM lesson_examples WHERE lesson_id = v_lesson_id;
        DELETE FROM lesson_exercises WHERE lesson_id = v_lesson_id;
        DELETE FROM curriculum_chunks WHERE lesson_id = v_lesson_id;

        INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published) VALUES (v_lesson_id, 'concept', 'دور العلم في البناء', 'الأمم المتقدمة هي التي تستثمر في التعليم والابتكار والمعرفة.', 1, true);
        INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published) VALUES (v_lesson_id, 'شرح المعنى', 'لماذا شبه العلم بالنور والجهل بالظلام؟', 'لأن العلم يكشف الحقائق ويهدي إلى الصواب كما يضيء النور الدرب.', 'تشبيه دال على أثر المعرفة في حياة الفرد والمجتمع.', 'easy', 1, true);
        INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active) VALUES (v_lesson_id, 'multiple_choice', 'ما الآية التي تدل على رفعة أهل العلم؟', '["يرفع الله الذين آمنوا منكم والذين أوتوا العلم درجات", "إن مع العسر يسرا", "والعصر إن الإنسان لفي خسر", "قل هو الله أحد"]'::jsonb, '"يرفع الله الذين آمنوا منكم والذين أوتوا العلم درجات"'::jsonb, 'هذه الآية الكريمة تبين علو شأن أهل العلم.', 'easy', 1, true);
        INSERT INTO curriculum_chunks (lesson_id, chunk_index, content, keywords) VALUES (v_lesson_id, 1, 'الدرس: فضل العلم والعلماء\nالأهداف: أن يقدر الطالب مكانة العلماء وأهمية البحث العلمي والتفكير النقدي في نهضة الأمم.\nالمحتوى: # فضل العلم والعلماء

العلم نور يبدد ظلمات الجهل، والعلماء ورثة الأنبياء. لا تبنى حضارة ولا تزدهر أمة إلا بسواعد علمائها ومفكريها ومبدعيها. قال تعالى: ﴿قُلْ هَلْ يَسْتَوِي الَّذِينَ يَعْلَمُونَ وَالَّذِينَ لَا يَعْلَمُونَ﴾.', 'العلم, فضل العلماء, الحضارة, آيات العلم');

        -- Lesson 2: قواعد النحو: الأسماء الخمسة والأفعال الخمسة
        SELECT id INTO v_lesson_id FROM lessons WHERE unit_id = v_unit_id AND sort_order = 2;
        IF v_lesson_id IS NULL THEN
            INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
            VALUES (v_unit_id, 'قواعد النحو: الأسماء الخمسة والأفعال الخمسة', 'أن يفرق الطالب بين الأسماء الخمسة والأفعال الخمسة وعلامات إعراب كل منهما.', '# الأسماء الخمسة والأفعال الخمسة

## 1. الأسماء الخمسة:
- هي: (أب، أخ، حم، فو، ذو بمعنى صاحب).
- **شروط إعرابها بالحروف:** أن تكون مفردة، مضافة إلى غير ياء المتكلم.
- **علامات الإعراب:** ترفع بالواو (جاء أبوك)، تنصب بالألف (رأيت أباك)، تجر بالياء (مررت بأبيك).

## 2. الأفعال الخمسة:
- كل فعل مضارع اتصلت به ألف الاثنين، أو واو الجماعة، أو ياء المخاطبة.
- **علامات الإعراب:** ترفع بثبوت النون (يعملون)، وتنصب وتجزم بحذف النون (لن يعملوا، لم يعملوا).', 2, true)
            RETURNING id INTO v_lesson_id;
        ELSE
            UPDATE lessons SET title = 'قواعد النحو: الأسماء الخمسة والأفعال الخمسة', learning_objectives = 'أن يفرق الطالب بين الأسماء الخمسة والأفعال الخمسة وعلامات إعراب كل منهما.', content = '# الأسماء الخمسة والأفعال الخمسة

## 1. الأسماء الخمسة:
- هي: (أب، أخ، حم، فو، ذو بمعنى صاحب).
- **شروط إعرابها بالحروف:** أن تكون مفردة، مضافة إلى غير ياء المتكلم.
- **علامات الإعراب:** ترفع بالواو (جاء أبوك)، تنصب بالألف (رأيت أباك)، تجر بالياء (مررت بأبيك).

## 2. الأفعال الخمسة:
- كل فعل مضارع اتصلت به ألف الاثنين، أو واو الجماعة، أو ياء المخاطبة.
- **علامات الإعراب:** ترفع بثبوت النون (يعملون)، وتنصب وتجزم بحذف النون (لن يعملوا، لم يعملوا).', is_published = true WHERE id = v_lesson_id;
        END IF;

        -- Clean child records for lesson
        DELETE FROM lesson_sections WHERE lesson_id = v_lesson_id;
        DELETE FROM lesson_examples WHERE lesson_id = v_lesson_id;
        DELETE FROM lesson_exercises WHERE lesson_id = v_lesson_id;
        DELETE FROM curriculum_chunks WHERE lesson_id = v_lesson_id;

        INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published) VALUES (v_lesson_id, 'rule', 'مقارنة حاسمة', 'الأسماء الخمسة أسماء وترفع بالواو وتنصب بالألف وتجر بالياء. الأفعال الخمسة أفعال مضارعة وترفع بثبوت النون وتنصب وتجزم بحذفها.', 1, true);
        INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published) VALUES (v_lesson_id, 'إعراب الفعل المضارع من الأفعال الخمسة', 'أعرب: «الطلابُ **لم يقصروا** في دراستهم».', 'يقصروا: فعل مضارع مجزوم بلم وعلامة جزمه حذف النون لأنه من الأفعال الخمسة، وواو الجماعة ضمير متصل في محل رفع فاعل.', 'الأفعال الخمسة تجزم بحذف النون.', 'medium', 1, true);
        INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active) VALUES (v_lesson_id, 'multiple_choice', 'ما علامة جزم الأفعال الخمسة؟', '["حذف النون", "السكون", "حذف حرف العلة", "الفتحة"]'::jsonb, '"حذف النون"'::jsonb, 'الأفعال الخمسة ترفع بثبوت النون وتنصب وتجزم بحذف النون.', 'easy', 1, true);
        INSERT INTO curriculum_chunks (lesson_id, chunk_index, content, keywords) VALUES (v_lesson_id, 1, 'الدرس: قواعد النحو: الأسماء الخمسة والأفعال الخمسة\nالأهداف: أن يفرق الطالب بين الأسماء الخمسة والأفعال الخمسة وعلامات إعراب كل منهما.\nالمحتوى: # الأسماء الخمسة والأفعال الخمسة

## 1. الأسماء الخمسة:
- هي: (أب، أخ، حم، فو، ذو بمعنى صاحب).
- **شروط إعرابها بالحروف:** أن تكون مفردة، مضافة إلى غير ياء المتكلم.
- **علامات الإعراب:** ترفع بالواو (جاء أبوك)، تنصب بالألف (رأيت أباك)، تجر بالياء (مررت بأبيك).

## 2. الأفعال الخمسة:
- كل فعل مضارع اتصلت به ألف الاثنين، أو واو الجماعة، أو ياء المخاطبة.
- **علامات الإعراب:** ترفع بثبوت النون (يعملون)، وتنصب وتجزم بحذف النون (لن يعملوا، لم يعملوا).', 'الأسماء الخمسة, الأفعال الخمسة, ثبوت النون, حذف النون, علامات الإعراب الفرعية');

        -- Unit 4: الوحدة الرابعة: من تاريخ اليمن وحضارته
        SELECT id INTO v_unit_id FROM units WHERE part_id = v_part_id AND sort_order = 4;
        IF v_unit_id IS NULL THEN
            INSERT INTO units (part_id, title, description, sort_order, is_published)
            VALUES (v_part_id, 'الوحدة الرابعة: من تاريخ اليمن وحضارته', 'نصوص من الموروث اليمني والأفعال المتعدية لمفعولين وقواعد الإملاء.', 4, true)
            RETURNING id INTO v_unit_id;
        ELSE
            UPDATE units SET title = 'الوحدة الرابعة: من تاريخ اليمن وحضارته', description = 'نصوص من الموروث اليمني والأفعال المتعدية لمفعولين وقواعد الإملاء.', is_published = true WHERE id = v_unit_id;
        END IF;


        -- Lesson 1: مآثر يمانية وقلاع المجد
        SELECT id INTO v_lesson_id FROM lessons WHERE unit_id = v_unit_id AND sort_order = 1;
        IF v_lesson_id IS NULL THEN
            INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
            VALUES (v_unit_id, 'مآثر يمانية وقلاع المجد', 'أن يتعرف الطالب على الشواهد التاريخية والحصون والمعالم اليمنية كقصر غمدان وسد مأرب التاريخي.', '# مآثر يمانية وقلاع المجد

اليمن أصل العروبة ومهد الحضارات السامية، شهدت أرضه قيام ممالك عظيمة كمملكة سبأ ومعين وحمير وحضرموت وقِتبان. ومن مآثرها الخالدة هندسة سد مأرب العظيم، وشبكات الري الصخرية، والمعمار اليمني الفريد في صنعاء القديمة وشبام حضرموت وكوكبان.', 1, true)
            RETURNING id INTO v_lesson_id;
        ELSE
            UPDATE lessons SET title = 'مآثر يمانية وقلاع المجد', learning_objectives = 'أن يتعرف الطالب على الشواهد التاريخية والحصون والمعالم اليمنية كقصر غمدان وسد مأرب التاريخي.', content = '# مآثر يمانية وقلاع المجد

اليمن أصل العروبة ومهد الحضارات السامية، شهدت أرضه قيام ممالك عظيمة كمملكة سبأ ومعين وحمير وحضرموت وقِتبان. ومن مآثرها الخالدة هندسة سد مأرب العظيم، وشبكات الري الصخرية، والمعمار اليمني الفريد في صنعاء القديمة وشبام حضرموت وكوكبان.', is_published = true WHERE id = v_lesson_id;
        END IF;

        -- Clean child records for lesson
        DELETE FROM lesson_sections WHERE lesson_id = v_lesson_id;
        DELETE FROM lesson_examples WHERE lesson_id = v_lesson_id;
        DELETE FROM lesson_exercises WHERE lesson_id = v_lesson_id;
        DELETE FROM curriculum_chunks WHERE lesson_id = v_lesson_id;

        INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published) VALUES (v_lesson_id, 'concept', 'عظمة المعمار اليمني', 'ناطحات السحاب الطينية في شبام حضرموت وقصور صنعاء تشهد على عبقرية المعماري اليمني القديم.', 1, true);
        INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published) VALUES (v_lesson_id, 'دلالة المأثرة', 'ما الذي يعبر عنه بناء سد مأرب القديم؟', 'يدل على التقدم الهندسي والزراعي الفائق والقدرة على التحكم في مياه السيول وتنظيم الزراعة الموسمية.', 'الحضارة السبئية قامت على الزراعة المتقدمة وإدارة المياه.', 'easy', 1, true);
        INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active) VALUES (v_lesson_id, 'multiple_choice', 'ما المدينة التاريخية اليمنية المشهورة بلقب (مانهاتن الصحراء) بفضل ناطحات السحاب الطينية؟', '["شبام حضرموت", "صنعاء القديمة", "زبيد", "ظفار"]'::jsonb, '"شبام حضرموت"'::jsonb, 'شبام حضرموت هي أول مدينة في التاريخ بنيت فيها ناطحات سحاب طينية شاهقة.', 'easy', 1, true);
        INSERT INTO curriculum_chunks (lesson_id, chunk_index, content, keywords) VALUES (v_lesson_id, 1, 'الدرس: مآثر يمانية وقلاع المجد\nالأهداف: أن يتعرف الطالب على الشواهد التاريخية والحصون والمعالم اليمنية كقصر غمدان وسد مأرب التاريخي.\nالمحتوى: # مآثر يمانية وقلاع المجد

اليمن أصل العروبة ومهد الحضارات السامية، شهدت أرضه قيام ممالك عظيمة كمملكة سبأ ومعين وحمير وحضرموت وقِتبان. ومن مآثرها الخالدة هندسة سد مأرب العظيم، وشبكات الري الصخرية، والمعمار اليمني الفريد في صنعاء القديمة وشبام حضرموت وكوكبان.', 'مآثر يمانية, سد مأرب, شبام حضرموت, تاريخ اليمن القديم, سبأ وحمير');

        -- Lesson 2: قواعد النحو: الأفعال المتعدية لمفعولين أصلهما المبتدأ والخبر
        SELECT id INTO v_lesson_id FROM lessons WHERE unit_id = v_unit_id AND sort_order = 2;
        IF v_lesson_id IS NULL THEN
            INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
            VALUES (v_unit_id, 'قواعد النحو: الأفعال المتعدية لمفعولين أصلهما المبتدأ والخبر', 'أن يميز الطالب أفعال الرجحان واليقين والتحويل وتطبيق إعراب المفعولين.', '# الأفعال المتعدية لمفعولين أصلهما المبتدأ والخبر (ظن وأخواتها)

## 1. أقسام أفعال القلوب والتحويل:
- **أفعال الرجحان (الشك):** ظنَّ، خالَ، حسِبَ، زعَمَ.
- **أفعال اليقين:** رأى (القلبية)، علِمَ، وجدَ، ألْفى.
- **أفعال التحويل والصيرورة:** صيَّرَ، جعَلَ، اتّخذَ، ردَّ.

## 2. العمل الإعرابي:
تدخل هذه الأفعال على الجملة الاسمية فتنصب المبتدأ مفعولاً به أول، وتنصب الخبر مفعولاً به ثانٍ.
- مثال: «العلمُ نورٌ» -> «علمتُ العلمَ نوراً».', 2, true)
            RETURNING id INTO v_lesson_id;
        ELSE
            UPDATE lessons SET title = 'قواعد النحو: الأفعال المتعدية لمفعولين أصلهما المبتدأ والخبر', learning_objectives = 'أن يميز الطالب أفعال الرجحان واليقين والتحويل وتطبيق إعراب المفعولين.', content = '# الأفعال المتعدية لمفعولين أصلهما المبتدأ والخبر (ظن وأخواتها)

## 1. أقسام أفعال القلوب والتحويل:
- **أفعال الرجحان (الشك):** ظنَّ، خالَ، حسِبَ، زعَمَ.
- **أفعال اليقين:** رأى (القلبية)، علِمَ، وجدَ، ألْفى.
- **أفعال التحويل والصيرورة:** صيَّرَ، جعَلَ، اتّخذَ، ردَّ.

## 2. العمل الإعرابي:
تدخل هذه الأفعال على الجملة الاسمية فتنصب المبتدأ مفعولاً به أول، وتنصب الخبر مفعولاً به ثانٍ.
- مثال: «العلمُ نورٌ» -> «علمتُ العلمَ نوراً».', is_published = true WHERE id = v_lesson_id;
        END IF;

        -- Clean child records for lesson
        DELETE FROM lesson_sections WHERE lesson_id = v_lesson_id;
        DELETE FROM lesson_examples WHERE lesson_id = v_lesson_id;
        DELETE FROM lesson_exercises WHERE lesson_id = v_lesson_id;
        DELETE FROM curriculum_chunks WHERE lesson_id = v_lesson_id;

        INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published) VALUES (v_lesson_id, 'rule', 'الفرق بين رأى البصرية والقلبية', 'رأى البصرية (بالعين) تتعدى لمفعول واحد وتأتي بعدها حال (رأيتُ القمرَ مضيئاً). أما رأى القلبية (بمعنى اعتقد وأيقن) فتتعدى لمفعولين (رأيتُ الصدقَ منجياً).', 1, true);
        INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published) VALUES (v_lesson_id, 'إعراب المفعولين', 'أعرب: «ظننتُ الامتحانَ **سهلاً**».', 'الامتحانَ: مفعول به أول منصوب بالفتحة. سهلاً: مفعول به ثانٍ منصوب وعلامة نصبه الفتحة الظاهرة.', 'الفعل ظن ينصب مفعولين أصلهما المبتدأ والخبر.', 'medium', 1, true);
        INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active) VALUES (v_lesson_id, 'multiple_choice', 'أي من الأفعال التالية من أفعال اليقين التي تنصب مفعولين؟', '["علمَ", "ظنَّ", "حسِبَ", "جعلَ"]'::jsonb, '"علمَ"'::jsonb, 'علم ووجد ورأى (القلبية) من أفعال اليقين.', 'easy', 1, true);
        INSERT INTO curriculum_chunks (lesson_id, chunk_index, content, keywords) VALUES (v_lesson_id, 1, 'الدرس: قواعد النحو: الأفعال المتعدية لمفعولين أصلهما المبتدأ والخبر\nالأهداف: أن يميز الطالب أفعال الرجحان واليقين والتحويل وتطبيق إعراب المفعولين.\nالمحتوى: # الأفعال المتعدية لمفعولين أصلهما المبتدأ والخبر (ظن وأخواتها)

## 1. أقسام أفعال القلوب والتحويل:
- **أفعال الرجحان (الشك):** ظنَّ، خالَ، حسِبَ، زعَمَ.
- **أفعال اليقين:** رأى (القلبية)، علِمَ، وجدَ، ألْفى.
- **أفعال التحويل والصيرورة:** صيَّرَ، جعَلَ، اتّخذَ، ردَّ.

## 2. العمل الإعرابي:
تدخل هذه الأفعال على الجملة الاسمية فتنصب المبتدأ مفعولاً به أول، وتنصب الخبر مفعولاً به ثانٍ.
- مثال: «العلمُ نورٌ» -> «علمتُ العلمَ نوراً».', 'ظن وأخواتها, أفعال اليقين, أفعال الرجحان, المفعول به الأول والثاني');

    END IF;
END $$;


-- ----------------------------------------------------------
-- Grade 9 | Subject arabic | Part 2 (الجزء الثاني)
-- ----------------------------------------------------------
DO $$
DECLARE
    v_grade_id integer;
    v_subject_id integer;
    v_grade_subject_id integer;
    v_part_id integer;
    v_unit_id integer;
    v_lesson_id integer;
    v_doc_id integer;
BEGIN
    SELECT id INTO v_grade_id FROM grades WHERE sort_order = 9;
    SELECT id INTO v_subject_id FROM subjects WHERE code = 'arabic';
    
    IF v_grade_id IS NOT NULL AND v_subject_id IS NOT NULL THEN
        -- Link grade_subject
        SELECT id INTO v_grade_subject_id FROM grade_subjects WHERE grade_id = v_grade_id AND subject_id = v_subject_id;
        IF v_grade_subject_id IS NULL THEN
            INSERT INTO grade_subjects (grade_id, subject_id)
            VALUES (v_grade_id, v_subject_id)
            RETURNING id INTO v_grade_subject_id;
        END IF;

        -- Link part
        SELECT id INTO v_part_id FROM parts WHERE grade_subject_id = v_grade_subject_id AND part_number = 2;
        IF v_part_id IS NULL THEN
            INSERT INTO parts (grade_subject_id, part_number, title)
            VALUES (v_grade_subject_id, 2, 'الجزء الثاني')
            RETURNING id INTO v_part_id;
        ELSE
            UPDATE parts SET title = 'الجزء الثاني' WHERE id = v_part_id;
        END IF;

        -- Register in curriculum_documents if file provided
        IF 'arabic_part2_9th.pdf' <> '' THEN
            SELECT id INTO v_doc_id FROM curriculum_documents WHERE file_url = 'بقية_المنهج/arabic_part2_9th.pdf';
            IF v_doc_id IS NULL THEN
                INSERT INTO curriculum_documents (grade_id, subject_id, part_id, title, file_url, processed)
                VALUES (v_grade_id, v_subject_id, v_part_id, 'الجزء الثاني', 'بقية_المنهج/arabic_part2_9th.pdf', true)
                RETURNING id INTO v_doc_id;
            ELSE
                UPDATE curriculum_documents SET grade_id = v_grade_id, subject_id = v_subject_id, part_id = v_part_id, processed = true WHERE id = v_doc_id;
            END IF;
        END IF;


        -- Unit 5: الوحدة الخامسة: أدب الطبيعة والبيئة
        SELECT id INTO v_unit_id FROM units WHERE part_id = v_part_id AND sort_order = 5;
        IF v_unit_id IS NULL THEN
            INSERT INTO units (part_id, title, description, sort_order, is_published)
            VALUES (v_part_id, 'الوحدة الخامسة: أدب الطبيعة والبيئة', 'روائع وصف الطبيعة وقواعد التوابع: النعت الحقيقي والسببي.', 5, true)
            RETURNING id INTO v_unit_id;
        ELSE
            UPDATE units SET title = 'الوحدة الخامسة: أدب الطبيعة والبيئة', description = 'روائع وصف الطبيعة وقواعد التوابع: النعت الحقيقي والسببي.', is_published = true WHERE id = v_unit_id;
        END IF;


        -- Lesson 1: جمال الطبيعة اليمنية في الشعر والأدب
        SELECT id INTO v_lesson_id FROM lessons WHERE unit_id = v_unit_id AND sort_order = 1;
        IF v_lesson_id IS NULL THEN
            INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
            VALUES (v_unit_id, 'جمال الطبيعة اليمنية في الشعر والأدب', 'أن يتذوق الطالب الصور الجمالية في وصف الروابي والوديان والغيوم في سماء اليمن.', '# جمال الطبيعة اليمنية في الشعر والأدب

تتميز الطبيعة اليمنية بتنوع تضاريسي مذهل يجمع بين خضرة المدرجات الجبلية في إب وريمة وعتمة، وبين صفاء السهول الساحلية وأودية حضرموت والمهارة. تجلت هذه اللوحة الربانية في قصائد الشعراء اليمنيين عبر العصور.', 1, true)
            RETURNING id INTO v_lesson_id;
        ELSE
            UPDATE lessons SET title = 'جمال الطبيعة اليمنية في الشعر والأدب', learning_objectives = 'أن يتذوق الطالب الصور الجمالية في وصف الروابي والوديان والغيوم في سماء اليمن.', content = '# جمال الطبيعة اليمنية في الشعر والأدب

تتميز الطبيعة اليمنية بتنوع تضاريسي مذهل يجمع بين خضرة المدرجات الجبلية في إب وريمة وعتمة، وبين صفاء السهول الساحلية وأودية حضرموت والمهارة. تجلت هذه اللوحة الربانية في قصائد الشعراء اليمنيين عبر العصور.', is_published = true WHERE id = v_lesson_id;
        END IF;

        -- Clean child records for lesson
        DELETE FROM lesson_sections WHERE lesson_id = v_lesson_id;
        DELETE FROM lesson_examples WHERE lesson_id = v_lesson_id;
        DELETE FROM lesson_exercises WHERE lesson_id = v_lesson_id;
        DELETE FROM curriculum_chunks WHERE lesson_id = v_lesson_id;

        INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published) VALUES (v_lesson_id, 'concept', 'المدرجات الزراعية اليمنية', 'تعد المدرجات الجبلية ابتكاراً بيانياً وزراعياً فريداً حول الجبال إلى بساط أخضر بديع.', 1, true);
        INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published) VALUES (v_lesson_id, 'الصورة الفنية', 'وضح الصورة في قول الأديب: «ارتدت الجبال حلة سندسية خضراء مع هطول المطر»', 'شبه الجبال المكسوة بالزرع بإنسان يرتدي ثوباً حريرياً أخضر جميلاً.', 'استعارة مكنية تبرز نضارة الأرض وجمالها.', 'medium', 1, true);
        INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active) VALUES (v_lesson_id, 'multiple_choice', 'ما المحافظة اليمنية المشهورة بلقب (اللواء الأخضر) لجمال طبيعتها ووفرة أمطارها؟', '["محافظة إب", "محافظة الحديدة", "محافظة مأرب", "محافظة شبوة"]'::jsonb, '"محافظة إب"'::jsonb, 'محافظة إب تشتهر باللواء الأخضر لكثافة الغطاء النباتي والمدرجات الساحرة.', 'easy', 1, true);
        INSERT INTO curriculum_chunks (lesson_id, chunk_index, content, keywords) VALUES (v_lesson_id, 1, 'الدرس: جمال الطبيعة اليمنية في الشعر والأدب\nالأهداف: أن يتذوق الطالب الصور الجمالية في وصف الروابي والوديان والغيوم في سماء اليمن.\nالمحتوى: # جمال الطبيعة اليمنية في الشعر والأدب

تتميز الطبيعة اليمنية بتنوع تضاريسي مذهل يجمع بين خضرة المدرجات الجبلية في إب وريمة وعتمة، وبين صفاء السهول الساحلية وأودية حضرموت والمهارة. تجلت هذه اللوحة الربانية في قصائد الشعراء اليمنيين عبر العصور.', 'اللغة العربية, أدب الطبيعة, اللواء الأخضر, إب, التشبيه والاستعارة');

        -- Lesson 2: قواعد النحو: النعت الحقيقي وتطبيقاته
        SELECT id INTO v_lesson_id FROM lessons WHERE unit_id = v_unit_id AND sort_order = 2;
        IF v_lesson_id IS NULL THEN
            INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
            VALUES (v_unit_id, 'قواعد النحو: النعت الحقيقي وتطبيقاته', 'أن يتعرف الطالب على النعت وأقسامه (مفرد، جملة، شبه جملة) وشروط مطابقة النعت للمنعوت.', '# النعت (الصفة)

## 1. تعريف النعت الحقيقي:
تابع يذكر لبيان صفة في متبوعه (المنعوت)، ويتبعه في الإعراب.
- مثال: «قرأتُ كتاباً **مفيداً**».

## 2. أوجه المطابقة في النعت المفرد:
يطابق النعت منعوته في أربعة أمور من عشرة:
1. الإعراب (الرفع، النصب، الجر).
2. التعيين (التعريف، التنكير).
3. النوع (التذكير، التأنيث).
4. العدد (الإفراد، التثنية، الجمع).

## 3. أنواع النعت:
- نعت مفرد: «هذا طالبٌ **مجتهدٌ**».
- نعت جملة (اسمية أو فعلية): والجمل بعد النكرات صفات، مثل: «سكنتُ في بيتٍ **أشجاره باسقة**»، «سمعتُ طائراً **يغرد**».
- نعت شبه جملة (ظرف أو جار ومجرور): «أبصرتُ هلالاً **بين السحاب**».', 2, true)
            RETURNING id INTO v_lesson_id;
        ELSE
            UPDATE lessons SET title = 'قواعد النحو: النعت الحقيقي وتطبيقاته', learning_objectives = 'أن يتعرف الطالب على النعت وأقسامه (مفرد، جملة، شبه جملة) وشروط مطابقة النعت للمنعوت.', content = '# النعت (الصفة)

## 1. تعريف النعت الحقيقي:
تابع يذكر لبيان صفة في متبوعه (المنعوت)، ويتبعه في الإعراب.
- مثال: «قرأتُ كتاباً **مفيداً**».

## 2. أوجه المطابقة في النعت المفرد:
يطابق النعت منعوته في أربعة أمور من عشرة:
1. الإعراب (الرفع، النصب، الجر).
2. التعيين (التعريف، التنكير).
3. النوع (التذكير، التأنيث).
4. العدد (الإفراد، التثنية، الجمع).

## 3. أنواع النعت:
- نعت مفرد: «هذا طالبٌ **مجتهدٌ**».
- نعت جملة (اسمية أو فعلية): والجمل بعد النكرات صفات، مثل: «سكنتُ في بيتٍ **أشجاره باسقة**»، «سمعتُ طائراً **يغرد**».
- نعت شبه جملة (ظرف أو جار ومجرور): «أبصرتُ هلالاً **بين السحاب**».', is_published = true WHERE id = v_lesson_id;
        END IF;

        -- Clean child records for lesson
        DELETE FROM lesson_sections WHERE lesson_id = v_lesson_id;
        DELETE FROM lesson_examples WHERE lesson_id = v_lesson_id;
        DELETE FROM lesson_exercises WHERE lesson_id = v_lesson_id;
        DELETE FROM curriculum_chunks WHERE lesson_id = v_lesson_id;

        INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published) VALUES (v_lesson_id, 'rule', 'القاعدة الذهبية', 'الجمل وأشباه الجمل بعد النكرات صفات، وبعد المعارف أحوال.', 1, true);
        INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published) VALUES (v_lesson_id, 'إعراب جملة النعت', 'أعرب جملة (يغردُ) في: «شاهدتُ عصفوراً **يغردُ**».', 'يغردُ: فعل مضارع مرفوع بالضمة والفاعل ضمير مستتر تقديره هو، والجملة الفعلية (يغرد) في محل نصب نعت لعصفور.', 'عصفور نكرة منصوبة، والجملة بعد النكرة صفة وتتبع المنعوت في محله الإعرابي.', 'medium', 1, true);
        INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active) VALUES (v_lesson_id, 'multiple_choice', 'ما القاعدة النحوية للجمل بعد الكلمات النكرة؟', '["الجمل بعد النكرات صفات", "الجمل بعد النكرات أحوال", "الجمل بعد النكرات أخبار", "الجمل بعد النكرات مضاف إليه"]'::jsonb, '"الجمل بعد النكرات صفات"'::jsonb, 'القاعدة المشهورة: الجمل وأشباه الجمل بعد النكرات صفات، وبعد المعارف أحوال.', 'easy', 1, true);
        INSERT INTO curriculum_chunks (lesson_id, chunk_index, content, keywords) VALUES (v_lesson_id, 1, 'الدرس: قواعد النحو: النعت الحقيقي وتطبيقاته\nالأهداف: أن يتعرف الطالب على النعت وأقسامه (مفرد، جملة، شبه جملة) وشروط مطابقة النعت للمنعوت.\nالمحتوى: # النعت (الصفة)

## 1. تعريف النعت الحقيقي:
تابع يذكر لبيان صفة في متبوعه (المنعوت)، ويتبعه في الإعراب.
- مثال: «قرأتُ كتاباً **مفيداً**».

## 2. أوجه المطابقة في النعت المفرد:
يطابق النعت منعوته في أربعة أمور من عشرة:
1. الإعراب (الرفع، النصب، الجر).
2. التعيين (التعريف، التنكير).
3. النوع (التذكير، التأنيث).
4. العدد (الإفراد، التثنية، الجمع).

## 3. أنواع النعت:
- نعت مفرد: «هذا طالبٌ **مجتهدٌ**».
- نعت جملة (اسمية أو فعلية): والجمل بعد النكرات صفات، مثل: «سكنتُ في بيتٍ **أشجاره باسقة**»، «سمعتُ طائراً **يغرد**».
- نعت شبه جملة (ظرف أو جار ومجرور): «أبصرتُ هلالاً **بين السحاب**».', 'النعت, التوابع, النعت المفرد, نعت الجملة, الجمل بعد النكرات صفات');

        -- Unit 6: الوحدة السادسة: الشعر الوجداني والتوابع
        SELECT id INTO v_unit_id FROM units WHERE part_id = v_part_id AND sort_order = 6;
        IF v_unit_id IS NULL THEN
            INSERT INTO units (part_id, title, description, sort_order, is_published)
            VALUES (v_part_id, 'الوحدة السادسة: الشعر الوجداني والتوابع', 'دراسة العطف والتوكيد والبدل في اللغة العربية.', 6, true)
            RETURNING id INTO v_unit_id;
        ELSE
            UPDATE units SET title = 'الوحدة السادسة: الشعر الوجداني والتوابع', description = 'دراسة العطف والتوكيد والبدل في اللغة العربية.', is_published = true WHERE id = v_unit_id;
        END IF;


        -- Lesson 1: همسة في أذن الشباب
        SELECT id INTO v_lesson_id FROM lessons WHERE unit_id = v_unit_id AND sort_order = 1;
        IF v_lesson_id IS NULL THEN
            INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
            VALUES (v_unit_id, 'همسة في أذن الشباب', 'أن يستخلص الطالب نصائح الشاعر للشباب حول العمل والاجتهاد والتحلي بالإرادة والعزيمة.', '# همسة في أذن الشباب

الشباب هم عماد النهضة وطاقة الأمة المتدفقة. في هذه القصيدة يوجه الشاعر رسالة صادقة لشباب اليمن يحثهم فيها على استثمار أوقاتهم، والتسلح بالعلم، والترفع عن سفاسف الأمور، ليكونوا قادة الغد وصناع المستقبل المشرق.', 1, true)
            RETURNING id INTO v_lesson_id;
        ELSE
            UPDATE lessons SET title = 'همسة في أذن الشباب', learning_objectives = 'أن يستخلص الطالب نصائح الشاعر للشباب حول العمل والاجتهاد والتحلي بالإرادة والعزيمة.', content = '# همسة في أذن الشباب

الشباب هم عماد النهضة وطاقة الأمة المتدفقة. في هذه القصيدة يوجه الشاعر رسالة صادقة لشباب اليمن يحثهم فيها على استثمار أوقاتهم، والتسلح بالعلم، والترفع عن سفاسف الأمور، ليكونوا قادة الغد وصناع المستقبل المشرق.', is_published = true WHERE id = v_lesson_id;
        END IF;

        -- Clean child records for lesson
        DELETE FROM lesson_sections WHERE lesson_id = v_lesson_id;
        DELETE FROM lesson_examples WHERE lesson_id = v_lesson_id;
        DELETE FROM lesson_exercises WHERE lesson_id = v_lesson_id;
        DELETE FROM curriculum_chunks WHERE lesson_id = v_lesson_id;

        INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published) VALUES (v_lesson_id, 'concept', 'مسؤولية الشباب', 'الوطن يبنى بتكاتف شبابه وبسواعدهم الفتية وعقولهم النيرة.', 1, true);
        INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published) VALUES (v_lesson_id, 'الأثر البلاغي', 'ما الغرض من أسلوب الأمر في قول الشاعر: «اصعد إلى قمم المعالي»؟', 'النصح والإرشاد والحث على الهمة العالية والتميز.', 'فعل الأمر الموجه من ناصح يفيد النصح والإرشاد.', 'easy', 1, true);
        INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active) VALUES (v_lesson_id, 'multiple_choice', 'ما الفكرة الأساسية في خطاب الشاعر للشباب؟', '["استثمار الطاقات في العلم وبناء الوطن", "الراحة والتواكل", "الهجرة وترك الديار", "التنافس في المظاهر"]'::jsonb, '"استثمار الطاقات في العلم وبناء الوطن"'::jsonb, 'الشاعر يدعو الشباب للجد والاجتهاد وبناء وطنهم بالعلم والمعرفة.', 'easy', 1, true);
        INSERT INTO curriculum_chunks (lesson_id, chunk_index, content, keywords) VALUES (v_lesson_id, 1, 'الدرس: همسة في أذن الشباب\nالأهداف: أن يستخلص الطالب نصائح الشاعر للشباب حول العمل والاجتهاد والتحلي بالإرادة والعزيمة.\nالمحتوى: # همسة في أذن الشباب

الشباب هم عماد النهضة وطاقة الأمة المتدفقة. في هذه القصيدة يوجه الشاعر رسالة صادقة لشباب اليمن يحثهم فيها على استثمار أوقاتهم، والتسلح بالعلم، والترفع عن سفاسف الأمور، ليكونوا قادة الغد وصناع المستقبل المشرق.', 'همسة في أذن الشباب, الشعر الوجداني, النصح والإرشاد, بلاغة الأمر');

        -- Lesson 2: قواعد النحو: العطف والتوكيد والبدل
        SELECT id INTO v_lesson_id FROM lessons WHERE unit_id = v_unit_id AND sort_order = 2;
        IF v_lesson_id IS NULL THEN
            INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
            VALUES (v_unit_id, 'قواعد النحو: العطف والتوكيد والبدل', 'أن يتقن الطالب أحكام حروف العطف، ونوعي التوكيد (اللفظي والمعنوي)، وأنواع البدل الثلاثة.', '# التوابع: العطف والتوكيد والبدل

## 1. العطف:
- هو ربط كلمة بأخرى بواسطة حرف عطف.
- **أشهر حروف العطف:** الواو (لمطلق الجمع)، الفاء (للترتيب والتعقيب)، ثُمَّ (للترتيب والتراخي)، أو (للتخيير أو الشك).

## 2. التوكيد:
- **توكيد لفظي:** بتكرار اللفظ بعينه (اسم، فعل، حرف، جملة) مثل: «الاجتهادَ **الاجتهادَ**».
- **توكيد معنوي:** بألفاظ محددة تتصل بضمير يعود على المؤكَّد: (نفس، عين، كل، جميع، كلا، كلتا) مثل: «نجح الطلابُ **كلُّهم**».

## 3. البدل:
- تابع مقصود بالحكم بلا واسطة.
- **أنواعه:**
  1. بدل مطابق (كل من كل): مثل: «قال الخليفةُ **عمرُ**».
  2. بدل بعض من كل: مثل: «قرأتُ الكتابَ **نصفَهُ**».
  3. بدل اشتمال: مثل: «أعجبني الطالبُ **خلقُهُ**».', 2, true)
            RETURNING id INTO v_lesson_id;
        ELSE
            UPDATE lessons SET title = 'قواعد النحو: العطف والتوكيد والبدل', learning_objectives = 'أن يتقن الطالب أحكام حروف العطف، ونوعي التوكيد (اللفظي والمعنوي)، وأنواع البدل الثلاثة.', content = '# التوابع: العطف والتوكيد والبدل

## 1. العطف:
- هو ربط كلمة بأخرى بواسطة حرف عطف.
- **أشهر حروف العطف:** الواو (لمطلق الجمع)، الفاء (للترتيب والتعقيب)، ثُمَّ (للترتيب والتراخي)، أو (للتخيير أو الشك).

## 2. التوكيد:
- **توكيد لفظي:** بتكرار اللفظ بعينه (اسم، فعل، حرف، جملة) مثل: «الاجتهادَ **الاجتهادَ**».
- **توكيد معنوي:** بألفاظ محددة تتصل بضمير يعود على المؤكَّد: (نفس، عين، كل، جميع، كلا، كلتا) مثل: «نجح الطلابُ **كلُّهم**».

## 3. البدل:
- تابع مقصود بالحكم بلا واسطة.
- **أنواعه:**
  1. بدل مطابق (كل من كل): مثل: «قال الخليفةُ **عمرُ**».
  2. بدل بعض من كل: مثل: «قرأتُ الكتابَ **نصفَهُ**».
  3. بدل اشتمال: مثل: «أعجبني الطالبُ **خلقُهُ**».', is_published = true WHERE id = v_lesson_id;
        END IF;

        -- Clean child records for lesson
        DELETE FROM lesson_sections WHERE lesson_id = v_lesson_id;
        DELETE FROM lesson_examples WHERE lesson_id = v_lesson_id;
        DELETE FROM lesson_exercises WHERE lesson_id = v_lesson_id;
        DELETE FROM curriculum_chunks WHERE lesson_id = v_lesson_id;

        INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published) VALUES (v_lesson_id, 'rule', 'أنواع البدل', 'في بدل البعض من كل وبدل الاشتمال يجب أن يتصل البدل بضمير يعود على المبدل منه ويطابقه.', 1, true);
        INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published) VALUES (v_lesson_id, 'إعراب البدل', 'أعرب كلمة (عمرُ) في: «عدلَ الفاروقُ **عمرُ**».', 'عمرُ: بدل مطابق مرفوع وعلامة رفعه الضمة الظاهرة على آخره.', 'اللقب إذا جاء بعده اسم صاحب اللقب يعرب الاسم بدلاً مطابقاً مرفوعاً.', 'medium', 1, true);
        INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active) VALUES (v_lesson_id, 'multiple_choice', 'ما نوع التوكيد في جملة: «حضر الوزيرُ نفسُهُ»؟', '["توكيد معنوي", "توكيد لفظي", "بدل مطابق", "نعت حقيقي"]'::jsonb, '"توكيد معنوي"'::jsonb, 'كلمة (نفس) المتصلة بضمير يعود على المؤكد هي توكيد معنوي.', 'easy', 1, true);
        INSERT INTO curriculum_chunks (lesson_id, chunk_index, content, keywords) VALUES (v_lesson_id, 1, 'الدرس: قواعد النحو: العطف والتوكيد والبدل\nالأهداف: أن يتقن الطالب أحكام حروف العطف، ونوعي التوكيد (اللفظي والمعنوي)، وأنواع البدل الثلاثة.\nالمحتوى: # التوابع: العطف والتوكيد والبدل

## 1. العطف:
- هو ربط كلمة بأخرى بواسطة حرف عطف.
- **أشهر حروف العطف:** الواو (لمطلق الجمع)، الفاء (للترتيب والتعقيب)، ثُمَّ (للترتيب والتراخي)، أو (للتخيير أو الشك).

## 2. التوكيد:
- **توكيد لفظي:** بتكرار اللفظ بعينه (اسم، فعل، حرف، جملة) مثل: «الاجتهادَ **الاجتهادَ**».
- **توكيد معنوي:** بألفاظ محددة تتصل بضمير يعود على المؤكَّد: (نفس، عين، كل، جميع، كلا، كلتا) مثل: «نجح الطلابُ **كلُّهم**».

## 3. البدل:
- تابع مقصود بالحكم بلا واسطة.
- **أنواعه:**
  1. بدل مطابق (كل من كل): مثل: «قال الخليفةُ **عمرُ**».
  2. بدل بعض من كل: مثل: «قرأتُ الكتابَ **نصفَهُ**».
  3. بدل اشتمال: مثل: «أعجبني الطالبُ **خلقُهُ**».', 'التوابع, العطف, التوكيد اللفظي والمعنوي, البدل المطابق, بدل الاشتمال');

        -- Unit 7: الوحدة السابعة: التراث العربي والممنوع من الصرف
        SELECT id INTO v_unit_id FROM units WHERE part_id = v_part_id AND sort_order = 7;
        IF v_unit_id IS NULL THEN
            INSERT INTO units (part_id, title, description, sort_order, is_published)
            VALUES (v_part_id, 'الوحدة السابعة: التراث العربي والممنوع من الصرف', 'قواعد الممنوع من الصرف لعلة واحدة ولعلتين وصياغة الألف اللينة.', 7, true)
            RETURNING id INTO v_unit_id;
        ELSE
            UPDATE units SET title = 'الوحدة السابعة: التراث العربي والممنوع من الصرف', description = 'قواعد الممنوع من الصرف لعلة واحدة ولعلتين وصياغة الألف اللينة.', is_published = true WHERE id = v_unit_id;
        END IF;


        -- Lesson 1: قواعد النحو: الممنوع من الصرف وعلامات إعرابه
        SELECT id INTO v_lesson_id FROM lessons WHERE unit_id = v_unit_id AND sort_order = 1;
        IF v_lesson_id IS NULL THEN
            INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
            VALUES (v_unit_id, 'قواعد النحو: الممنوع من الصرف وعلامات إعرابه', 'أن يتعرف الطالب على الممنوع من الصرف وحالات جره بالفتحة نيابة عن الكسرة وشروط جره بالكسرة.', '# الممنوع من الصرف

## 1. التعريف:
هو الاسم المعرب الذي لا يلحقه تنوين، ويجر بالفتحة نيابة عن الكسرة.

## 2. الممنوع من الصرف لعلة واحدة:
1. صيغة منتهى الجموع (مساجد، مصابيح، قناديل).
2. الاسم المختوم بألف التأنيث المقصورة (ذكرى، كبرى).
3. الاسم المختوم بألف التأنيث الممدودة (صحراء، علماء).

## 3. الممنوع من الصرف لعلتين:
- **العلمية مع:** التأنيث (فاطمة)، العجمة (إبراهيم)، التركيب المزجي (حضرموت)، زيادة الألف والنون (عثمان)، وزن الفعل (أحمد، يزيد)، وزن فُعَل (عُمَر).
- **الوصفية مع:** وزن فَعْلان ومؤنثه فَعْلى (عطشان، غضبان)، وزن أَفْعَل ومؤنثه فَعْلاء (أحمر، أفضل)، أعداد على وزن فُعال ومَفْعَل (مَثنى، ثُلاث).

## 4. متى يجر الممنوع من الصرف بالكسرة؟
يجر بالكسرة الأصلية في حالتين:
1. إذا عُرِّف بـ (أل): مثل: «صليتُ في **المساجدِ** الأثريةِ».
2. إذا أُضيف: مثل: «صليتُ في **مساجدِ** صنعاءَ القديمةِ».', 1, true)
            RETURNING id INTO v_lesson_id;
        ELSE
            UPDATE lessons SET title = 'قواعد النحو: الممنوع من الصرف وعلامات إعرابه', learning_objectives = 'أن يتعرف الطالب على الممنوع من الصرف وحالات جره بالفتحة نيابة عن الكسرة وشروط جره بالكسرة.', content = '# الممنوع من الصرف

## 1. التعريف:
هو الاسم المعرب الذي لا يلحقه تنوين، ويجر بالفتحة نيابة عن الكسرة.

## 2. الممنوع من الصرف لعلة واحدة:
1. صيغة منتهى الجموع (مساجد، مصابيح، قناديل).
2. الاسم المختوم بألف التأنيث المقصورة (ذكرى، كبرى).
3. الاسم المختوم بألف التأنيث الممدودة (صحراء، علماء).

## 3. الممنوع من الصرف لعلتين:
- **العلمية مع:** التأنيث (فاطمة)، العجمة (إبراهيم)، التركيب المزجي (حضرموت)، زيادة الألف والنون (عثمان)، وزن الفعل (أحمد، يزيد)، وزن فُعَل (عُمَر).
- **الوصفية مع:** وزن فَعْلان ومؤنثه فَعْلى (عطشان، غضبان)، وزن أَفْعَل ومؤنثه فَعْلاء (أحمر، أفضل)، أعداد على وزن فُعال ومَفْعَل (مَثنى، ثُلاث).

## 4. متى يجر الممنوع من الصرف بالكسرة؟
يجر بالكسرة الأصلية في حالتين:
1. إذا عُرِّف بـ (أل): مثل: «صليتُ في **المساجدِ** الأثريةِ».
2. إذا أُضيف: مثل: «صليتُ في **مساجدِ** صنعاءَ القديمةِ».', is_published = true WHERE id = v_lesson_id;
        END IF;

        -- Clean child records for lesson
        DELETE FROM lesson_sections WHERE lesson_id = v_lesson_id;
        DELETE FROM lesson_examples WHERE lesson_id = v_lesson_id;
        DELETE FROM lesson_exercises WHERE lesson_id = v_lesson_id;
        DELETE FROM curriculum_chunks WHERE lesson_id = v_lesson_id;

        INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published) VALUES (v_lesson_id, 'rule', 'شرط الجر بالفتحة', 'يشترط لجر الممنوع من الصرف بالفتحة أن يكون مجرداً من (أل) ومن الإضافة.', 1, true);
        INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published) VALUES (v_lesson_id, 'إعراب صيغة منتهى الجموع', 'أعرب كلمة (مساجد) في: «مررتُ **بمساجدَ** كثيرةٍ».', 'بمساجدَ: الباء حرف جر، مساجد: اسم مجرور وعلامة جره الفتحة نيابة عن الكسرة لأنه ممنوع من الصرف (صيغة منتهى الجموع).', 'لأن الكلمة مجردة من أل والإضافة.', 'medium', 1, true);
        INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active) VALUES (v_lesson_id, 'multiple_choice', 'متى يجر الاسم الممنوع من الصرف بالكسرة بدلاً من الفتحة؟', '["إذا اقترن بأل أو أضيف", "إذا كان جمع مذكر سالم", "إذا سبق بحرف نداء", "إذا كان في أول الجملة"]'::jsonb, '"إذا اقترن بأل أو أضيف"'::jsonb, 'يرجع الممنوع من الصرف إلى الجر بالكسرة إذا اقترن بأل التعريف أو جاء بعده مضاف إليه.', 'easy', 1, true);
        INSERT INTO curriculum_chunks (lesson_id, chunk_index, content, keywords) VALUES (v_lesson_id, 1, 'الدرس: قواعد النحو: الممنوع من الصرف وعلامات إعرابه\nالأهداف: أن يتعرف الطالب على الممنوع من الصرف وحالات جره بالفتحة نيابة عن الكسرة وشروط جره بالكسرة.\nالمحتوى: # الممنوع من الصرف

## 1. التعريف:
هو الاسم المعرب الذي لا يلحقه تنوين، ويجر بالفتحة نيابة عن الكسرة.

## 2. الممنوع من الصرف لعلة واحدة:
1. صيغة منتهى الجموع (مساجد، مصابيح، قناديل).
2. الاسم المختوم بألف التأنيث المقصورة (ذكرى، كبرى).
3. الاسم المختوم بألف التأنيث الممدودة (صحراء، علماء).

## 3. الممنوع من الصرف لعلتين:
- **العلمية مع:** التأنيث (فاطمة)، العجمة (إبراهيم)، التركيب المزجي (حضرموت)، زيادة الألف والنون (عثمان)، وزن الفعل (أحمد، يزيد)، وزن فُعَل (عُمَر).
- **الوصفية مع:** وزن فَعْلان ومؤنثه فَعْلى (عطشان، غضبان)، وزن أَفْعَل ومؤنثه فَعْلاء (أحمر، أفضل)، أعداد على وزن فُعال ومَفْعَل (مَثنى، ثُلاث).

## 4. متى يجر الممنوع من الصرف بالكسرة؟
يجر بالكسرة الأصلية في حالتين:
1. إذا عُرِّف بـ (أل): مثل: «صليتُ في **المساجدِ** الأثريةِ».
2. إذا أُضيف: مثل: «صليتُ في **مساجدِ** صنعاءَ القديمةِ».', 'الممنوع من الصرف, صيغة منتهى الجموع, الجر بالفتحة, شروط الصرف');

    END IF;
END $$;


-- ----------------------------------------------------------
-- Grade 9 | Subject english | Part 1 (Pupil''s Book (كتاب التلميذ))
-- ----------------------------------------------------------
DO $$
DECLARE
    v_grade_id integer;
    v_subject_id integer;
    v_grade_subject_id integer;
    v_part_id integer;
    v_unit_id integer;
    v_lesson_id integer;
    v_doc_id integer;
BEGIN
    SELECT id INTO v_grade_id FROM grades WHERE sort_order = 9;
    SELECT id INTO v_subject_id FROM subjects WHERE code = 'english';
    
    IF v_grade_id IS NOT NULL AND v_subject_id IS NOT NULL THEN
        -- Link grade_subject
        SELECT id INTO v_grade_subject_id FROM grade_subjects WHERE grade_id = v_grade_id AND subject_id = v_subject_id;
        IF v_grade_subject_id IS NULL THEN
            INSERT INTO grade_subjects (grade_id, subject_id)
            VALUES (v_grade_id, v_subject_id)
            RETURNING id INTO v_grade_subject_id;
        END IF;

        -- Link part
        SELECT id INTO v_part_id FROM parts WHERE grade_subject_id = v_grade_subject_id AND part_number = 1;
        IF v_part_id IS NULL THEN
            INSERT INTO parts (grade_subject_id, part_number, title)
            VALUES (v_grade_subject_id, 1, 'Pupil''s Book (كتاب التلميذ)')
            RETURNING id INTO v_part_id;
        ELSE
            UPDATE parts SET title = 'Pupil''s Book (كتاب التلميذ)' WHERE id = v_part_id;
        END IF;

        -- Register in curriculum_documents if file provided
        IF 'english_pubils_9th.pdf' <> '' THEN
            SELECT id INTO v_doc_id FROM curriculum_documents WHERE file_url = 'بقية_المنهج/english_pubils_9th.pdf';
            IF v_doc_id IS NULL THEN
                INSERT INTO curriculum_documents (grade_id, subject_id, part_id, title, file_url, processed)
                VALUES (v_grade_id, v_subject_id, v_part_id, 'Pupil''s Book (كتاب التلميذ)', 'بقية_المنهج/english_pubils_9th.pdf', true)
                RETURNING id INTO v_doc_id;
            ELSE
                UPDATE curriculum_documents SET grade_id = v_grade_id, subject_id = v_subject_id, part_id = v_part_id, processed = true WHERE id = v_doc_id;
            END IF;
        END IF;


        -- Unit 1: Unit 1: Revision & Holidays
        SELECT id INTO v_unit_id FROM units WHERE part_id = v_part_id AND sort_order = 1;
        IF v_unit_id IS NULL THEN
            INSERT INTO units (part_id, title, description, sort_order, is_published)
            VALUES (v_part_id, 'Unit 1: Revision & Holidays', 'Revision of past simple, descriptions, postcards, and daily routines.', 1, true)
            RETURNING id INTO v_unit_id;
        ELSE
            UPDATE units SET title = 'Unit 1: Revision & Holidays', description = 'Revision of past simple, descriptions, postcards, and daily routines.', is_published = true WHERE id = v_unit_id;
        END IF;


        -- Lesson 1: Presents from London & Holiday Postcards
        SELECT id INTO v_lesson_id FROM lessons WHERE unit_id = v_unit_id AND sort_order = 1;
        IF v_lesson_id IS NULL THEN
            INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
            VALUES (v_unit_id, 'Presents from London & Holiday Postcards', 'To practice writing postcards, using the past simple tense, and describing holiday experiences.', '# Presents from London & Holiday Postcards

## 1. Past Simple Tense Review:
We use the Past Simple to talk about completed actions in the past.
- **Regular verbs:** add -ed (visited, stayed, arrived).
- **Irregular verbs:** (went, bought, saw, took, had).

## 2. Key Vocabulary:
- **Postcard:** A card with a picture on one side sent by mail without an envelope.
- **Souvenir / Present:** Something you buy to remind yourself or others of a holiday.
- **Sightseeing:** Visiting interesting places in a city or town.

## 3. Writing a Postcard Template:
- Start with: `Dear [Name],`
- Say where you are: `Greetings from London! I am having a wonderful time here.`
- Talk about what you did: `Yesterday we visited the British Museum and Big Ben.`
- Close with: `Wish you were here. Best wishes, [Your Name]`', 1, true)
            RETURNING id INTO v_lesson_id;
        ELSE
            UPDATE lessons SET title = 'Presents from London & Holiday Postcards', learning_objectives = 'To practice writing postcards, using the past simple tense, and describing holiday experiences.', content = '# Presents from London & Holiday Postcards

## 1. Past Simple Tense Review:
We use the Past Simple to talk about completed actions in the past.
- **Regular verbs:** add -ed (visited, stayed, arrived).
- **Irregular verbs:** (went, bought, saw, took, had).

## 2. Key Vocabulary:
- **Postcard:** A card with a picture on one side sent by mail without an envelope.
- **Souvenir / Present:** Something you buy to remind yourself or others of a holiday.
- **Sightseeing:** Visiting interesting places in a city or town.

## 3. Writing a Postcard Template:
- Start with: `Dear [Name],`
- Say where you are: `Greetings from London! I am having a wonderful time here.`
- Talk about what you did: `Yesterday we visited the British Museum and Big Ben.`
- Close with: `Wish you were here. Best wishes, [Your Name]`', is_published = true WHERE id = v_lesson_id;
        END IF;

        -- Clean child records for lesson
        DELETE FROM lesson_sections WHERE lesson_id = v_lesson_id;
        DELETE FROM lesson_examples WHERE lesson_id = v_lesson_id;
        DELETE FROM lesson_exercises WHERE lesson_id = v_lesson_id;
        DELETE FROM curriculum_chunks WHERE lesson_id = v_lesson_id;

        INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published) VALUES (v_lesson_id, 'grammar', 'Past Simple Form & Use', 'Subject + Verb(past) + Object. Negative: didn''t + infinitive. Question: Did + Subject + infinitive?', 1, true);
        INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published) VALUES (v_lesson_id, 'vocabulary', 'London Sights & Travel Words', 'Flight, airport, passport, tourist, museum, souvenir.', 2, true);
        INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published) VALUES (v_lesson_id, 'Correcting Verb Forms', 'Correct the verb: «Last week Fuad (buy) some presents from London.»', 'Last week Fuad **bought** some presents from London.', 'Buy is an irregular verb. Its past simple form is ''bought''.', 'easy', 1, true);
        INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active) VALUES (v_lesson_id, 'multiple_choice', 'What is the past simple of the verb ''go''?', '["went", "goed", "gone", "going"]'::jsonb, '"went"'::jsonb, 'Go is an irregular verb: go -> went -> gone.', 'easy', 1, true);
        INSERT INTO curriculum_chunks (lesson_id, chunk_index, content, keywords) VALUES (v_lesson_id, 1, 'الدرس: Presents from London & Holiday Postcards\nالأهداف: To practice writing postcards, using the past simple tense, and describing holiday experiences.\nالمحتوى: # Presents from London & Holiday Postcards

## 1. Past Simple Tense Review:
We use the Past Simple to talk about completed actions in the past.
- **Regular verbs:** add -ed (visited, stayed, arrived).
- **Irregular verbs:** (went, bought, saw, took, had).

## 2. Key Vocabulary:
- **Postcard:** A card with a picture on one side sent by mail without an envelope.
- **Souvenir / Present:** Something you buy to remind yourself or others of a holiday.
- **Sightseeing:** Visiting interesting places in a city or town.

## 3. Writing a Postcard Template:
- Start with: `Dear [Name],`
- Say where you are: `Greetings from London! I am having a wonderful time here.`
- Talk about what you did: `Yesterday we visited the British Museum and Big Ben.`
- Close with: `Wish you were here. Best wishes, [Your Name]`', 'English 9th, Crescent 3, Unit 1, Past Simple, Postcards, London presents');

        -- Unit 2: Unit 2: Describing People & Making Plans
        SELECT id INTO v_unit_id FROM units WHERE part_id = v_part_id AND sort_order = 2;
        IF v_unit_id IS NULL THEN
            INSERT INTO units (part_id, title, description, sort_order, is_published)
            VALUES (v_part_id, 'Unit 2: Describing People & Making Plans', 'Describing appearances, personality traits, and using ''going to'' for future plans.', 2, true)
            RETURNING id INTO v_unit_id;
        ELSE
            UPDATE units SET title = 'Unit 2: Describing People & Making Plans', description = 'Describing appearances, personality traits, and using ''going to'' for future plans.', is_published = true WHERE id = v_unit_id;
        END IF;


        -- Lesson 1: Describing Appearances & Future Plans (Going to)
        SELECT id INTO v_lesson_id FROM lessons WHERE unit_id = v_unit_id AND sort_order = 1;
        IF v_lesson_id IS NULL THEN
            INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
            VALUES (v_unit_id, 'Describing Appearances & Future Plans (Going to)', 'To describe people''s physical features and express future intentions with ''be going to''.', '# Describing Appearances & Future Plans

## 1. Physical Descriptions:
- **Height & Build:** tall, short, slim, well-built.
- **Hair:** long, short, curly, straight, dark, fair.
- **Facial features:** glasses, beard, moustache.

## 2. Grammar: Future with (Going to):
We use `am/is/are + going to + verb` to talk about planned intentions in the future.
- *Example:* «I am going to visit my grandparents in Taiz tomorrow.»
- *Question:* «What are you going to do during the weekend?»', 1, true)
            RETURNING id INTO v_lesson_id;
        ELSE
            UPDATE lessons SET title = 'Describing Appearances & Future Plans (Going to)', learning_objectives = 'To describe people''s physical features and express future intentions with ''be going to''.', content = '# Describing Appearances & Future Plans

## 1. Physical Descriptions:
- **Height & Build:** tall, short, slim, well-built.
- **Hair:** long, short, curly, straight, dark, fair.
- **Facial features:** glasses, beard, moustache.

## 2. Grammar: Future with (Going to):
We use `am/is/are + going to + verb` to talk about planned intentions in the future.
- *Example:* «I am going to visit my grandparents in Taiz tomorrow.»
- *Question:* «What are you going to do during the weekend?»', is_published = true WHERE id = v_lesson_id;
        END IF;

        -- Clean child records for lesson
        DELETE FROM lesson_sections WHERE lesson_id = v_lesson_id;
        DELETE FROM lesson_examples WHERE lesson_id = v_lesson_id;
        DELETE FROM lesson_exercises WHERE lesson_id = v_lesson_id;
        DELETE FROM curriculum_chunks WHERE lesson_id = v_lesson_id;

        INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published) VALUES (v_lesson_id, 'grammar', 'Going to vs Will', 'Going to expresses prior plans and intentions, while will is used for spontaneous decisions and promises.', 1, true);
        INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published) VALUES (v_lesson_id, 'Making a Future Sentence', 'Form a sentence: (They / visit / Sana''a museum next Friday)', 'They are going to visit Sana''a museum next Friday.', 'Subject ''They'' takes ''are going to'' followed by base verb ''visit''.', 'easy', 1, true);
        INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active) VALUES (v_lesson_id, 'multiple_choice', 'Which sentence correctly expresses a planned future action?', '["He is going to study medicine next year.", "He study medicine next year.", "He going to medicine.", "He is study medicine next year."]'::jsonb, '"He is going to study medicine next year."'::jsonb, 'The correct structure is: Subject + is/are/am + going to + infinitive verb.', 'easy', 1, true);
        INSERT INTO curriculum_chunks (lesson_id, chunk_index, content, keywords) VALUES (v_lesson_id, 1, 'الدرس: Describing Appearances & Future Plans (Going to)\nالأهداف: To describe people''''s physical features and express future intentions with ''''be going to''''.\nالمحتوى: # Describing Appearances & Future Plans

## 1. Physical Descriptions:
- **Height & Build:** tall, short, slim, well-built.
- **Hair:** long, short, curly, straight, dark, fair.
- **Facial features:** glasses, beard, moustache.

## 2. Grammar: Future with (Going to):
We use `am/is/are + going to + verb` to talk about planned intentions in the future.
- *Example:* «I am going to visit my grandparents in Taiz tomorrow.»
- *Question:* «What are you going to do during the weekend?»', 'English 9th, Describing people, Future plans, Going to, Crescent 3');

        -- Unit 3: Unit 3: Other Countries & The Weather
        SELECT id INTO v_unit_id FROM units WHERE part_id = v_part_id AND sort_order = 3;
        IF v_unit_id IS NULL THEN
            INSERT INTO units (part_id, title, description, sort_order, is_published)
            VALUES (v_part_id, 'Unit 3: Other Countries & The Weather', 'Comparing countries, weather patterns in Yemen and abroad, and comparative adjectives.', 3, true)
            RETURNING id INTO v_unit_id;
        ELSE
            UPDATE units SET title = 'Unit 3: Other Countries & The Weather', description = 'Comparing countries, weather patterns in Yemen and abroad, and comparative adjectives.', is_published = true WHERE id = v_unit_id;
        END IF;


        -- Lesson 1: Comparative & Superlative Adjectives & Weather
        SELECT id INTO v_lesson_id FROM lessons WHERE unit_id = v_unit_id AND sort_order = 1;
        IF v_lesson_id IS NULL THEN
            INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
            VALUES (v_unit_id, 'Comparative & Superlative Adjectives & Weather', 'To compare two or more places using comparative and superlative forms.', '# Comparative & Superlative Adjectives

## 1. Short Adjectives:
- Comparative: add `-er + than` (cold -> colder than, hot -> hotter than).
- Superlative: add `the + -est` (the coldest, the hottest).

## 2. Long Adjectives (2+ syllables):
- Comparative: `more + adjective + than` (more beautiful than).
- Superlative: `the most + adjective` (the most famous).

## 3. Weather in Yemen:
- Coastal areas (Aden, Hodeidah) are hot and humid in summer.
- Highlands (Sana''a, Dhamar) are mild in summer and cold in winter.', 1, true)
            RETURNING id INTO v_lesson_id;
        ELSE
            UPDATE lessons SET title = 'Comparative & Superlative Adjectives & Weather', learning_objectives = 'To compare two or more places using comparative and superlative forms.', content = '# Comparative & Superlative Adjectives

## 1. Short Adjectives:
- Comparative: add `-er + than` (cold -> colder than, hot -> hotter than).
- Superlative: add `the + -est` (the coldest, the hottest).

## 2. Long Adjectives (2+ syllables):
- Comparative: `more + adjective + than` (more beautiful than).
- Superlative: `the most + adjective` (the most famous).

## 3. Weather in Yemen:
- Coastal areas (Aden, Hodeidah) are hot and humid in summer.
- Highlands (Sana''a, Dhamar) are mild in summer and cold in winter.', is_published = true WHERE id = v_lesson_id;
        END IF;

        -- Clean child records for lesson
        DELETE FROM lesson_sections WHERE lesson_id = v_lesson_id;
        DELETE FROM lesson_examples WHERE lesson_id = v_lesson_id;
        DELETE FROM lesson_exercises WHERE lesson_id = v_lesson_id;
        DELETE FROM curriculum_chunks WHERE lesson_id = v_lesson_id;

        INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published) VALUES (v_lesson_id, 'rule', 'Spelling rules for comparatives', 'Double final consonant after short vowel (big -> bigger). Change y to i (sunny -> sunnier).', 1, true);
        INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published) VALUES (v_lesson_id, 'Comparing Cities', 'Make comparison: (Sana''a / cold / Aden in winter)', 'Sana''a is colder than Aden in winter.', 'Cold is a one-syllable adjective so we add -er + than.', 'easy', 1, true);
        INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active) VALUES (v_lesson_id, 'multiple_choice', 'Mount Everest is _______ mountain in the world.', '["the highest", "higher than", "high", "most high"]'::jsonb, '"the highest"'::jsonb, 'Superlative form of short adjective ''high'' is ''the highest''.', 'easy', 1, true);
        INSERT INTO curriculum_chunks (lesson_id, chunk_index, content, keywords) VALUES (v_lesson_id, 1, 'الدرس: Comparative & Superlative Adjectives & Weather\nالأهداف: To compare two or more places using comparative and superlative forms.\nالمحتوى: # Comparative & Superlative Adjectives

## 1. Short Adjectives:
- Comparative: add `-er + than` (cold -> colder than, hot -> hotter than).
- Superlative: add `the + -est` (the coldest, the hottest).

## 2. Long Adjectives (2+ syllables):
- Comparative: `more + adjective + than` (more beautiful than).
- Superlative: `the most + adjective` (the most famous).

## 3. Weather in Yemen:
- Coastal areas (Aden, Hodeidah) are hot and humid in summer.
- Highlands (Sana''''a, Dhamar) are mild in summer and cold in winter.', 'Comparative, Superlative, Weather in Yemen, English 9th, Crescent 3');

        -- Unit 5: Unit 5: Safety & Giving Advice
        SELECT id INTO v_unit_id FROM units WHERE part_id = v_part_id AND sort_order = 5;
        IF v_unit_id IS NULL THEN
            INSERT INTO units (part_id, title, description, sort_order, is_published)
            VALUES (v_part_id, 'Unit 5: Safety & Giving Advice', 'Safety rules on roads and at sea, imperative warnings, giving advice with should/shouldn''t.', 5, true)
            RETURNING id INTO v_unit_id;
        ELSE
            UPDATE units SET title = 'Unit 5: Safety & Giving Advice', description = 'Safety rules on roads and at sea, imperative warnings, giving advice with should/shouldn''t.', is_published = true WHERE id = v_unit_id;
        END IF;


        -- Lesson 1: Road & Water Safety (Should / Shouldn''t & Imperatives)
        SELECT id INTO v_lesson_id FROM lessons WHERE unit_id = v_unit_id AND sort_order = 1;
        IF v_lesson_id IS NULL THEN
            INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
            VALUES (v_unit_id, 'Road & Water Safety (Should / Shouldn''t & Imperatives)', 'To understand warning signs and give safety advice using modal verbs.', '# Safety & Giving Advice

## 1. Modal Verbs for Advice:
- **Should:** used for good advice («You should wear a seatbelt.»)
- **Shouldn''t:** used to advise against something dangerous («You shouldn''t cross the road when the light is red.»)

## 2. Imperatives for Warnings:
- Positive: `Wear a life jacket when you go fishing!`
- Negative: `Don''t play with matches!`

## 3. Road Safety Rules:
1. Look left, right, and left again before crossing.
2. Always walk on the pavement or sidewalk.
3. Never run across busy streets.', 1, true)
            RETURNING id INTO v_lesson_id;
        ELSE
            UPDATE lessons SET title = 'Road & Water Safety (Should / Shouldn''t & Imperatives)', learning_objectives = 'To understand warning signs and give safety advice using modal verbs.', content = '# Safety & Giving Advice

## 1. Modal Verbs for Advice:
- **Should:** used for good advice («You should wear a seatbelt.»)
- **Shouldn''t:** used to advise against something dangerous («You shouldn''t cross the road when the light is red.»)

## 2. Imperatives for Warnings:
- Positive: `Wear a life jacket when you go fishing!`
- Negative: `Don''t play with matches!`

## 3. Road Safety Rules:
1. Look left, right, and left again before crossing.
2. Always walk on the pavement or sidewalk.
3. Never run across busy streets.', is_published = true WHERE id = v_lesson_id;
        END IF;

        -- Clean child records for lesson
        DELETE FROM lesson_sections WHERE lesson_id = v_lesson_id;
        DELETE FROM lesson_examples WHERE lesson_id = v_lesson_id;
        DELETE FROM lesson_exercises WHERE lesson_id = v_lesson_id;
        DELETE FROM curriculum_chunks WHERE lesson_id = v_lesson_id;

        INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published) VALUES (v_lesson_id, 'safety_rules', 'Crucial Life Safety Guidelines', 'Always tell someone where you are going when hiking or boating in Yemen''s rugged terrain.', 1, true);
        INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published) VALUES (v_lesson_id, 'Giving Advice', 'Give advice to a friend who is driving too fast in the rain.', 'You shouldn''t drive fast when the road is wet and slippery.', 'Shouldn''t is the appropriate modal verb for negative safety advice.', 'easy', 1, true);
        INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active) VALUES (v_lesson_id, 'multiple_choice', 'Children _______ play with sharp knives or fire.', '["shouldn''t", "should", "must", "can"]'::jsonb, '"shouldn''t"'::jsonb, 'Shouldn''t expresses strong safety advice against dangerous actions.', 'easy', 1, true);
        INSERT INTO curriculum_chunks (lesson_id, chunk_index, content, keywords) VALUES (v_lesson_id, 1, 'الدرس: Road & Water Safety (Should / Shouldn''''t & Imperatives)\nالأهداف: To understand warning signs and give safety advice using modal verbs.\nالمحتوى: # Safety & Giving Advice

## 1. Modal Verbs for Advice:
- **Should:** used for good advice («You should wear a seatbelt.»)
- **Shouldn''''t:** used to advise against something dangerous («You shouldn''''t cross the road when the light is red.»)

## 2. Imperatives for Warnings:
- Positive: `Wear a life jacket when you go fishing!`
- Negative: `Don''''t play with matches!`

## 3. Road Safety Rules:
1. Look left, right, and left again before crossing.
2. Always walk on the pavement or sidewalk.
3. Never run across busy streets.', 'Safety rules, Should, Shouldn''t, Road safety, English Crescent 3');

    END IF;
END $$;


-- ----------------------------------------------------------
-- Grade 9 | Subject quran | Part 1 (القرآن الكريم وعلومه)
-- ----------------------------------------------------------
DO $$
DECLARE
    v_grade_id integer;
    v_subject_id integer;
    v_grade_subject_id integer;
    v_part_id integer;
    v_unit_id integer;
    v_lesson_id integer;
    v_doc_id integer;
BEGIN
    SELECT id INTO v_grade_id FROM grades WHERE sort_order = 9;
    SELECT id INTO v_subject_id FROM subjects WHERE code = 'quran';
    
    IF v_grade_id IS NOT NULL AND v_subject_id IS NOT NULL THEN
        -- Link grade_subject
        SELECT id INTO v_grade_subject_id FROM grade_subjects WHERE grade_id = v_grade_id AND subject_id = v_subject_id;
        IF v_grade_subject_id IS NULL THEN
            INSERT INTO grade_subjects (grade_id, subject_id)
            VALUES (v_grade_id, v_subject_id)
            RETURNING id INTO v_grade_subject_id;
        END IF;

        -- Link part
        SELECT id INTO v_part_id FROM parts WHERE grade_subject_id = v_grade_subject_id AND part_number = 1;
        IF v_part_id IS NULL THEN
            INSERT INTO parts (grade_subject_id, part_number, title)
            VALUES (v_grade_subject_id, 1, 'القرآن الكريم وعلومه')
            RETURNING id INTO v_part_id;
        ELSE
            UPDATE parts SET title = 'القرآن الكريم وعلومه' WHERE id = v_part_id;
        END IF;

        -- Register in curriculum_documents if file provided
        IF 'quran_9th.pdf' <> '' THEN
            SELECT id INTO v_doc_id FROM curriculum_documents WHERE file_url = 'بقية_المنهج/quran_9th.pdf';
            IF v_doc_id IS NULL THEN
                INSERT INTO curriculum_documents (grade_id, subject_id, part_id, title, file_url, processed)
                VALUES (v_grade_id, v_subject_id, v_part_id, 'القرآن الكريم وعلومه', 'بقية_المنهج/quran_9th.pdf', true)
                RETURNING id INTO v_doc_id;
            ELSE
                UPDATE curriculum_documents SET grade_id = v_grade_id, subject_id = v_subject_id, part_id = v_part_id, processed = true WHERE id = v_doc_id;
            END IF;
        END IF;


        -- Unit 1: الوحدة الأولى: أحكام التلاوة والتجويد
        SELECT id INTO v_unit_id FROM units WHERE part_id = v_part_id AND sort_order = 1;
        IF v_unit_id IS NULL THEN
            INSERT INTO units (part_id, title, description, sort_order, is_published)
            VALUES (v_part_id, 'الوحدة الأولى: أحكام التلاوة والتجويد', 'دراسة أحكام الميم الساكنة وأحكام المد الأصلي والفرعي.', 1, true)
            RETURNING id INTO v_unit_id;
        ELSE
            UPDATE units SET title = 'الوحدة الأولى: أحكام التلاوة والتجويد', description = 'دراسة أحكام الميم الساكنة وأحكام المد الأصلي والفرعي.', is_published = true WHERE id = v_unit_id;
        END IF;


        -- Lesson 1: أحكام الميم الساكنة: الإخفاء والإدغام والإظهار
        SELECT id INTO v_lesson_id FROM lessons WHERE unit_id = v_unit_id AND sort_order = 1;
        IF v_lesson_id IS NULL THEN
            INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
            VALUES (v_unit_id, 'أحكام الميم الساكنة: الإخفاء والإدغام والإظهار', 'أن يتعرف الطالب على الأحكام الثلاثة للميم الساكنة وتطبيقها في تلاوة الآيات القرآنية.', '# أحكام الميم الساكنة

الميم الساكنة هي الميم الخالية من الحركة، ولها عند حروف الهجاء ثلاثة أحكام:

## 1. الإخفاء الشفوي:
- إذا وقع بعد الميم الساكنة حرف **(الباء)** فقط.
- يصحبه غنة بمقدار حركتين.
- مثال: ﴿تَرْمِيهِم **بِـ**حِجَارَةٍ﴾.

## 2. الإدغام الشفوي (إدغام المتماثلين الصغير):
- إذا وقع بعد الميم الساكنة حرف **(الميم)**.
- تدغم الميم الأولى في الثانية مع غنة بمقدار حركتين.
- مثال: ﴿لَهُم **مَّـ**ا يَشَاءُونَ﴾.

## 3. الإظهار الشفوي:
- إذا وقع بعد الميم الساكنة أي حرف من بقية الحروف الهجائية الـ (26).
- تظهر الميم واضحة بدون غنة زائدة.
- **تنبيه:** أشد ما يكون الإظهار عند حرفي (الواو والفاء) لاتحادهما وقربهما في المخرج مع الميم، مثل: ﴿عَلَيْهِمْ وَلَا﴾.', 1, true)
            RETURNING id INTO v_lesson_id;
        ELSE
            UPDATE lessons SET title = 'أحكام الميم الساكنة: الإخفاء والإدغام والإظهار', learning_objectives = 'أن يتعرف الطالب على الأحكام الثلاثة للميم الساكنة وتطبيقها في تلاوة الآيات القرآنية.', content = '# أحكام الميم الساكنة

الميم الساكنة هي الميم الخالية من الحركة، ولها عند حروف الهجاء ثلاثة أحكام:

## 1. الإخفاء الشفوي:
- إذا وقع بعد الميم الساكنة حرف **(الباء)** فقط.
- يصحبه غنة بمقدار حركتين.
- مثال: ﴿تَرْمِيهِم **بِـ**حِجَارَةٍ﴾.

## 2. الإدغام الشفوي (إدغام المتماثلين الصغير):
- إذا وقع بعد الميم الساكنة حرف **(الميم)**.
- تدغم الميم الأولى في الثانية مع غنة بمقدار حركتين.
- مثال: ﴿لَهُم **مَّـ**ا يَشَاءُونَ﴾.

## 3. الإظهار الشفوي:
- إذا وقع بعد الميم الساكنة أي حرف من بقية الحروف الهجائية الـ (26).
- تظهر الميم واضحة بدون غنة زائدة.
- **تنبيه:** أشد ما يكون الإظهار عند حرفي (الواو والفاء) لاتحادهما وقربهما في المخرج مع الميم، مثل: ﴿عَلَيْهِمْ وَلَا﴾.', is_published = true WHERE id = v_lesson_id;
        END IF;

        -- Clean child records for lesson
        DELETE FROM lesson_sections WHERE lesson_id = v_lesson_id;
        DELETE FROM lesson_examples WHERE lesson_id = v_lesson_id;
        DELETE FROM lesson_exercises WHERE lesson_id = v_lesson_id;
        DELETE FROM curriculum_chunks WHERE lesson_id = v_lesson_id;

        INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published) VALUES (v_lesson_id, 'rule', 'جدول أحكام الميم الساكنة', 'الباء: إخفاء شفوي، الميم: إدغام شفوي، بقية الـ 26 حرفاً: إظهار شفوي.', 1, true);
        INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published) VALUES (v_lesson_id, 'تطبيق حكم التجويد', 'ما حكم الميم الساكنة في قوله تعالى: ﴿يَعْتَصِم **بِاللَّهِ**﴾؟', 'إخفاء شفوي مع الغنة، لوقوع حرف الباء بعد الميم الساكنة.', 'الباء هو الحرف الوحيد للإخفاء الشفوي.', 'easy', 1, true);
        INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active) VALUES (v_lesson_id, 'multiple_choice', 'كم عدد أحرف الإخفاء الشفوي للميم الساكنة؟', '["حرف واحد وهو الباء", "حرفان الميم والباء", "ستة أحرف", "خمسة عشر حرفاً"]'::jsonb, '"حرف واحد وهو الباء"'::jsonb, 'حرف الباء هو الحرف الوحيد للإخفاء الشفوي للميم الساكنة.', 'easy', 1, true);
        INSERT INTO curriculum_chunks (lesson_id, chunk_index, content, keywords) VALUES (v_lesson_id, 1, 'الدرس: أحكام الميم الساكنة: الإخفاء والإدغام والإظهار\nالأهداف: أن يتعرف الطالب على الأحكام الثلاثة للميم الساكنة وتطبيقها في تلاوة الآيات القرآنية.\nالمحتوى: # أحكام الميم الساكنة

الميم الساكنة هي الميم الخالية من الحركة، ولها عند حروف الهجاء ثلاثة أحكام:

## 1. الإخفاء الشفوي:
- إذا وقع بعد الميم الساكنة حرف **(الباء)** فقط.
- يصحبه غنة بمقدار حركتين.
- مثال: ﴿تَرْمِيهِم **بِـ**حِجَارَةٍ﴾.

## 2. الإدغام الشفوي (إدغام المتماثلين الصغير):
- إذا وقع بعد الميم الساكنة حرف **(الميم)**.
- تدغم الميم الأولى في الثانية مع غنة بمقدار حركتين.
- مثال: ﴿لَهُم **مَّـ**ا يَشَاءُونَ﴾.

## 3. الإظهار الشفوي:
- إذا وقع بعد الميم الساكنة أي حرف من بقية الحروف الهجائية الـ (26).
- تظهر الميم واضحة بدون غنة زائدة.
- **تنبيه:** أشد ما يكون الإظهار عند حرفي (الواو والفاء) لاتحادهما وقربهما في المخرج مع الميم، مثل: ﴿عَلَيْهِمْ وَلَا﴾.', 'أحكام الميم الساكنة, الإخفاء الشفوي, الإدغام الشفوي, الإظهار الشفوي, تجويد القرآن');

        -- Unit 2: الوحدة الثانية: سورة النور - الآداب الأسرية والاجتماعية
        SELECT id INTO v_unit_id FROM units WHERE part_id = v_part_id AND sort_order = 2;
        IF v_unit_id IS NULL THEN
            INSERT INTO units (part_id, title, description, sort_order, is_published)
            VALUES (v_part_id, 'الوحدة الثانية: سورة النور - الآداب الأسرية والاجتماعية', 'تفسير آيات سورة النور في حفظ الأعراض والاستئذان وغض البصر.', 2, true)
            RETURNING id INTO v_unit_id;
        ELSE
            UPDATE units SET title = 'الوحدة الثانية: سورة النور - الآداب الأسرية والاجتماعية', description = 'تفسير آيات سورة النور في حفظ الأعراض والاستئذان وغض البصر.', is_published = true WHERE id = v_unit_id;
        END IF;


        -- Lesson 1: آداب الاستئذان وغض البصر في سورة النور
        SELECT id INTO v_lesson_id FROM lessons WHERE unit_id = v_unit_id AND sort_order = 1;
        IF v_lesson_id IS NULL THEN
            INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
            VALUES (v_unit_id, 'آداب الاستئذان وغض البصر في سورة النور', 'أن يستنبط الطالب الأحكام والآداب الإسلامية لحماية خصوصية البيوت وطهارة المجتمع.', '# آداب الاستئذان وغض البصر في سورة النور

## 1. الاستئذان حرمة للبيوت:
قال تعالى: ﴿يَا أَيُّهَا الَّذِينَ آمَنُوا لَا تَدْخُلُوا بُيُوتًا غَيْرَ بُيُوتِكُمْ حَتَّىٰ تَسْتَأْنِسُوا وَتُسَلِّمُوا عَلَىٰ أَهْلِهَا﴾. شرع الاستئذان من أجل البصر وحفظ عورات المسلمين وخصوصياتهم.

## 2. الأمر بغض البصر:
قال تعالى: ﴿قُل لِّلْمُؤْمِنِينَ يَغُضُّوا مِنْ أَبْصَارِهِمْ وَيَحْفَظُوا فُرُوجَهُمْ ۚ ذَٰلِكَ أَزْكَىٰ لَهُمْ﴾. غض البصر يورث حلاوة الإيمان ونقاء القلب ويمنع الفتن والفساد الأخلاقي.', 1, true)
            RETURNING id INTO v_lesson_id;
        ELSE
            UPDATE lessons SET title = 'آداب الاستئذان وغض البصر في سورة النور', learning_objectives = 'أن يستنبط الطالب الأحكام والآداب الإسلامية لحماية خصوصية البيوت وطهارة المجتمع.', content = '# آداب الاستئذان وغض البصر في سورة النور

## 1. الاستئذان حرمة للبيوت:
قال تعالى: ﴿يَا أَيُّهَا الَّذِينَ آمَنُوا لَا تَدْخُلُوا بُيُوتًا غَيْرَ بُيُوتِكُمْ حَتَّىٰ تَسْتَأْنِسُوا وَتُسَلِّمُوا عَلَىٰ أَهْلِهَا﴾. شرع الاستئذان من أجل البصر وحفظ عورات المسلمين وخصوصياتهم.

## 2. الأمر بغض البصر:
قال تعالى: ﴿قُل لِّلْمُؤْمِنِينَ يَغُضُّوا مِنْ أَبْصَارِهِمْ وَيَحْفَظُوا فُرُوجَهُمْ ۚ ذَٰلِكَ أَزْكَىٰ لَهُمْ﴾. غض البصر يورث حلاوة الإيمان ونقاء القلب ويمنع الفتن والفساد الأخلاقي.', is_published = true WHERE id = v_lesson_id;
        END IF;

        -- Clean child records for lesson
        DELETE FROM lesson_sections WHERE lesson_id = v_lesson_id;
        DELETE FROM lesson_examples WHERE lesson_id = v_lesson_id;
        DELETE FROM lesson_exercises WHERE lesson_id = v_lesson_id;
        DELETE FROM curriculum_chunks WHERE lesson_id = v_lesson_id;

        INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published) VALUES (v_lesson_id, 'morals', 'الحكمة التشريعية', 'الاستئذان ثلاثاً، فإن أذن له وإلا فليرجع ولا يغضب إذا قيل له ارجع.', 1, true);
        INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published) VALUES (v_lesson_id, 'استنباط الحكم', 'ما الحكمة الأساسية من تشريع الاستئذان قبل دخول البيوت؟', 'صيانة خصوصية أهل البيت وحفظ عوراتهم من أن تقع عليها الأعين بغير رضاهم.', 'قال النبي صلى الله عليه وسلم: «إنما جعل الاستئذان من أجل البصر».', 'easy', 1, true);
        INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active) VALUES (v_lesson_id, 'multiple_choice', 'كم عدد مرات الاستئذان المشروعة قبل الانصراف؟', '["ثلاث مرات", "مرة واحدة", "خمس مرات", "سبع مرات"]'::jsonb, '"ثلاث مرات"'::jsonb, 'الاستئذان ثلاثاً، فإن أذن لك وإلا فارجع.', 'easy', 1, true);
        INSERT INTO curriculum_chunks (lesson_id, chunk_index, content, keywords) VALUES (v_lesson_id, 1, 'الدرس: آداب الاستئذان وغض البصر في سورة النور\nالأهداف: أن يستنبط الطالب الأحكام والآداب الإسلامية لحماية خصوصية البيوت وطهارة المجتمع.\nالمحتوى: # آداب الاستئذان وغض البصر في سورة النور

## 1. الاستئذان حرمة للبيوت:
قال تعالى: ﴿يَا أَيُّهَا الَّذِينَ آمَنُوا لَا تَدْخُلُوا بُيُوتًا غَيْرَ بُيُوتِكُمْ حَتَّىٰ تَسْتَأْنِسُوا وَتُسَلِّمُوا عَلَىٰ أَهْلِهَا﴾. شرع الاستئذان من أجل البصر وحفظ عورات المسلمين وخصوصياتهم.

## 2. الأمر بغض البصر:
قال تعالى: ﴿قُل لِّلْمُؤْمِنِينَ يَغُضُّوا مِنْ أَبْصَارِهِمْ وَيَحْفَظُوا فُرُوجَهُمْ ۚ ذَٰلِكَ أَزْكَىٰ لَهُمْ﴾. غض البصر يورث حلاوة الإيمان ونقاء القلب ويمنع الفتن والفساد الأخلاقي.', 'سورة النور, آداب الاستئذان, غض البصر, حفظ الفروج, التربية الأسرية');

    END IF;
END $$;


-- ----------------------------------------------------------
-- Grade 9 | Subject islamic | Part 1 (التربية الإسلامية - الجزء الأول)
-- ----------------------------------------------------------
DO $$
DECLARE
    v_grade_id integer;
    v_subject_id integer;
    v_grade_subject_id integer;
    v_part_id integer;
    v_unit_id integer;
    v_lesson_id integer;
    v_doc_id integer;
BEGIN
    SELECT id INTO v_grade_id FROM grades WHERE sort_order = 9;
    SELECT id INTO v_subject_id FROM subjects WHERE code = 'islamic';
    
    IF v_grade_id IS NOT NULL AND v_subject_id IS NOT NULL THEN
        -- Link grade_subject
        SELECT id INTO v_grade_subject_id FROM grade_subjects WHERE grade_id = v_grade_id AND subject_id = v_subject_id;
        IF v_grade_subject_id IS NULL THEN
            INSERT INTO grade_subjects (grade_id, subject_id)
            VALUES (v_grade_id, v_subject_id)
            RETURNING id INTO v_grade_subject_id;
        END IF;

        -- Link part
        SELECT id INTO v_part_id FROM parts WHERE grade_subject_id = v_grade_subject_id AND part_number = 1;
        IF v_part_id IS NULL THEN
            INSERT INTO parts (grade_subject_id, part_number, title)
            VALUES (v_grade_subject_id, 1, 'التربية الإسلامية - الجزء الأول')
            RETURNING id INTO v_part_id;
        ELSE
            UPDATE parts SET title = 'التربية الإسلامية - الجزء الأول' WHERE id = v_part_id;
        END IF;

        -- Register in curriculum_documents if file provided
        IF 'islamic_part1_9th.pdf' <> '' THEN
            SELECT id INTO v_doc_id FROM curriculum_documents WHERE file_url = 'بقية_المنهج/islamic_part1_9th.pdf';
            IF v_doc_id IS NULL THEN
                INSERT INTO curriculum_documents (grade_id, subject_id, part_id, title, file_url, processed)
                VALUES (v_grade_id, v_subject_id, v_part_id, 'التربية الإسلامية - الجزء الأول', 'بقية_المنهج/islamic_part1_9th.pdf', true)
                RETURNING id INTO v_doc_id;
            ELSE
                UPDATE curriculum_documents SET grade_id = v_grade_id, subject_id = v_subject_id, part_id = v_part_id, processed = true WHERE id = v_doc_id;
            END IF;
        END IF;


        -- Unit 1: الوحدة الأولى: العقيدة الإسلامية والإيمان باليوم الآخر
        SELECT id INTO v_unit_id FROM units WHERE part_id = v_part_id AND sort_order = 1;
        IF v_unit_id IS NULL THEN
            INSERT INTO units (part_id, title, description, sort_order, is_published)
            VALUES (v_part_id, 'الوحدة الأولى: العقيدة الإسلامية والإيمان باليوم الآخر', 'أركان الإيمان، دلائل البعث، ومشاهد اليوم الآخر والجزاء العادل.', 1, true)
            RETURNING id INTO v_unit_id;
        ELSE
            UPDATE units SET title = 'الوحدة الأولى: العقيدة الإسلامية والإيمان باليوم الآخر', description = 'أركان الإيمان، دلائل البعث، ومشاهد اليوم الآخر والجزاء العادل.', is_published = true WHERE id = v_unit_id;
        END IF;


        -- Lesson 1: الإيمان باليوم الآخر وأثره في سلوك المسلم
        SELECT id INTO v_lesson_id FROM lessons WHERE unit_id = v_unit_id AND sort_order = 1;
        IF v_lesson_id IS NULL THEN
            INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
            VALUES (v_unit_id, 'الإيمان باليوم الآخر وأثره في سلوك المسلم', 'أن يدرك الطالب حقيقة اليوم الآخر وأثره الإيجابي في الاستقامة ومحاسبة النفس وعمارة الأرض بالخير.', '# الإيمان باليوم الآخر وأثره في السلوك

## 1. مكانة الإيمان باليوم الآخر:
هو الركن الخامس من أركان الإيمان الستة، ولا يصح إيمان عبد بدونه. قال تعالى: ﴿وَبِالْآخِرَةِ هُمْ يُوقِنُونَ﴾.

## 2. مراحل اليوم الآخر:
- البعث والنشور: إحياء الموتى وخروجهم من القبور.
- الحشر: جمع الخلائق في أرض المحشر للحساب.
- الحساب والميزان وتطاير الصحف: ينال كل إنسان جزاء ما قدم.
- الصراط: الجسر المنصوب على متن جهنم.
- الجنة والنار: المستقر الأبدي للمؤمنين الصالحين والكافرين الظالمين.

## 3. أثر الإيمان باليوم الآخر في الحياة:
1. يدفع المسلم للعمل الصالح ومراقبة الله في السر والعلن.
2. يمنع من الظلم وأكل أموال الناس بالباطل.
3. يبعث الطمأنينة والصبر عند الشدائد والمصائب لعلمه أن الحقوق ستوفى عند الله.', 1, true)
            RETURNING id INTO v_lesson_id;
        ELSE
            UPDATE lessons SET title = 'الإيمان باليوم الآخر وأثره في سلوك المسلم', learning_objectives = 'أن يدرك الطالب حقيقة اليوم الآخر وأثره الإيجابي في الاستقامة ومحاسبة النفس وعمارة الأرض بالخير.', content = '# الإيمان باليوم الآخر وأثره في السلوك

## 1. مكانة الإيمان باليوم الآخر:
هو الركن الخامس من أركان الإيمان الستة، ولا يصح إيمان عبد بدونه. قال تعالى: ﴿وَبِالْآخِرَةِ هُمْ يُوقِنُونَ﴾.

## 2. مراحل اليوم الآخر:
- البعث والنشور: إحياء الموتى وخروجهم من القبور.
- الحشر: جمع الخلائق في أرض المحشر للحساب.
- الحساب والميزان وتطاير الصحف: ينال كل إنسان جزاء ما قدم.
- الصراط: الجسر المنصوب على متن جهنم.
- الجنة والنار: المستقر الأبدي للمؤمنين الصالحين والكافرين الظالمين.

## 3. أثر الإيمان باليوم الآخر في الحياة:
1. يدفع المسلم للعمل الصالح ومراقبة الله في السر والعلن.
2. يمنع من الظلم وأكل أموال الناس بالباطل.
3. يبعث الطمأنينة والصبر عند الشدائد والمصائب لعلمه أن الحقوق ستوفى عند الله.', is_published = true WHERE id = v_lesson_id;
        END IF;

        -- Clean child records for lesson
        DELETE FROM lesson_sections WHERE lesson_id = v_lesson_id;
        DELETE FROM lesson_examples WHERE lesson_id = v_lesson_id;
        DELETE FROM lesson_exercises WHERE lesson_id = v_lesson_id;
        DELETE FROM curriculum_chunks WHERE lesson_id = v_lesson_id;

        INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published) VALUES (v_lesson_id, 'concept', 'العدالة الإلهية المطلقة', 'اليوم الآخر هو يوم إنصاف المظلومين ومجازاة المحسنين وإقامة ميزان القسط الأبدي.', 1, true);
        INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published) VALUES (v_lesson_id, 'الأثر السلوكي', 'كيف يؤثر الإيمان باليوم الآخر على نزاهة الموظف وأمانته؟', 'يجعله يستشعر رقابة الله في عمله ويمتنع عن الرشوة والتقصير لعلمه بأنه سيحاسب على كل صغيرة وكبيرة أمام الله.', 'الوازع الديني أقوى حافز للنزاهة والإخلاص.', 'easy', 1, true);
        INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active) VALUES (v_lesson_id, 'multiple_choice', 'ما الركن الخامس من أركان الإيمان الستة؟', '["الإيمان باليوم الآخر", "الإيمان بالملائكة", "الإيمان بالقدر", "الإيمان بالكتب"]'::jsonb, '"الإيمان باليوم الآخر"'::jsonb, 'أركان الإيمان: الإيمان بالله وملائكته وكتبه ورسله واليوم الآخر وبالقدر خيره وشره.', 'easy', 1, true);
        INSERT INTO curriculum_chunks (lesson_id, chunk_index, content, keywords) VALUES (v_lesson_id, 1, 'الدرس: الإيمان باليوم الآخر وأثره في سلوك المسلم\nالأهداف: أن يدرك الطالب حقيقة اليوم الآخر وأثره الإيجابي في الاستقامة ومحاسبة النفس وعمارة الأرض بالخير.\nالمحتوى: # الإيمان باليوم الآخر وأثره في السلوك

## 1. مكانة الإيمان باليوم الآخر:
هو الركن الخامس من أركان الإيمان الستة، ولا يصح إيمان عبد بدونه. قال تعالى: ﴿وَبِالْآخِرَةِ هُمْ يُوقِنُونَ﴾.

## 2. مراحل اليوم الآخر:
- البعث والنشور: إحياء الموتى وخروجهم من القبور.
- الحشر: جمع الخلائق في أرض المحشر للحساب.
- الحساب والميزان وتطاير الصحف: ينال كل إنسان جزاء ما قدم.
- الصراط: الجسر المنصوب على متن جهنم.
- الجنة والنار: المستقر الأبدي للمؤمنين الصالحين والكافرين الظالمين.

## 3. أثر الإيمان باليوم الآخر في الحياة:
1. يدفع المسلم للعمل الصالح ومراقبة الله في السر والعلن.
2. يمنع من الظلم وأكل أموال الناس بالباطل.
3. يبعث الطمأنينة والصبر عند الشدائد والمصائب لعلمه أن الحقوق ستوفى عند الله.', 'التربية الإسلامية, الإيمان باليوم الآخر, البعث والحساب, أثر الإيمان في السلوك');

        -- Unit 2: الوحدة الثانية: السيرة النبوية والفتوحات
        SELECT id INTO v_unit_id FROM units WHERE part_id = v_part_id AND sort_order = 2;
        IF v_unit_id IS NULL THEN
            INSERT INTO units (part_id, title, description, sort_order, is_published)
            VALUES (v_part_id, 'الوحدة الثانية: السيرة النبوية والفتوحات', 'غزوة مؤتة وفتح مكة وتطهير البيت الحرام والدروس العقدية والقيادية.', 2, true)
            RETURNING id INTO v_unit_id;
        ELSE
            UPDATE units SET title = 'الوحدة الثانية: السيرة النبوية والفتوحات', description = 'غزوة مؤتة وفتح مكة وتطهير البيت الحرام والدروس العقدية والقيادية.', is_published = true WHERE id = v_unit_id;
        END IF;


        -- Lesson 1: فتح مكة الأعظم (السنة الثامنة للهجرة)
        SELECT id INTO v_lesson_id FROM lessons WHERE unit_id = v_unit_id AND sort_order = 1;
        IF v_lesson_id IS NULL THEN
            INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
            VALUES (v_unit_id, 'فتح مكة الأعظم (السنة الثامنة للهجرة)', 'أن يستخلص الطالب مبادئ العفو عند المقدرة والتواضع لله تعالى وتطهير الكعبة من الأوثان.', '# فتح مكة الأعظم (8 هـ)

## 1. سبب الفتح:
نقض قريش لصلح الحديبية بإعانتهم قبيلة بني بكر ضد قبيلة خزاعة حليفة المسلمين.

## 2. المسير والفتح المبين:
جهز النبي صلى الله عليه وسلم جيشاً قوامه عشرة آلاف مقاتل، ودخل مكة فاتحاً مطأطئ الرأس تواضعاً لله رب العالمين.

## 3. العفو النبوي الخالد:
وقف أهل مكة يترقبون حكم النبي فيهم بعد سنوات من التعذيب والتهجير، فقال لهم: «ما تظنون أني فاعل بكم؟» قالوا: خيراً، أخ كريم وابن أخ كريم. فقال كلمته الخالدة: «اذهبوا فأنتم الطلقاء».', 1, true)
            RETURNING id INTO v_lesson_id;
        ELSE
            UPDATE lessons SET title = 'فتح مكة الأعظم (السنة الثامنة للهجرة)', learning_objectives = 'أن يستخلص الطالب مبادئ العفو عند المقدرة والتواضع لله تعالى وتطهير الكعبة من الأوثان.', content = '# فتح مكة الأعظم (8 هـ)

## 1. سبب الفتح:
نقض قريش لصلح الحديبية بإعانتهم قبيلة بني بكر ضد قبيلة خزاعة حليفة المسلمين.

## 2. المسير والفتح المبين:
جهز النبي صلى الله عليه وسلم جيشاً قوامه عشرة آلاف مقاتل، ودخل مكة فاتحاً مطأطئ الرأس تواضعاً لله رب العالمين.

## 3. العفو النبوي الخالد:
وقف أهل مكة يترقبون حكم النبي فيهم بعد سنوات من التعذيب والتهجير، فقال لهم: «ما تظنون أني فاعل بكم؟» قالوا: خيراً، أخ كريم وابن أخ كريم. فقال كلمته الخالدة: «اذهبوا فأنتم الطلقاء».', is_published = true WHERE id = v_lesson_id;
        END IF;

        -- Clean child records for lesson
        DELETE FROM lesson_sections WHERE lesson_id = v_lesson_id;
        DELETE FROM lesson_examples WHERE lesson_id = v_lesson_id;
        DELETE FROM lesson_exercises WHERE lesson_id = v_lesson_id;
        DELETE FROM curriculum_chunks WHERE lesson_id = v_lesson_id;

        INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published) VALUES (v_lesson_id, 'leadership', 'مبادئ القيادة النبوية', 'العفو عند المقدرة وتأليف القلوب هو الذي دخل به الناس في دين الله أفواجاً.', 1, true);
        INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published) VALUES (v_lesson_id, 'تطبيق العفو عند المقدرة', 'ماذا قال النبي صلى الله عليه وسلم لأهل مكة يوم الفتح؟', '«اذهبوا فأنتم الطلقاء»، ضارباً أروع أمثلة التسامح في تاريخ البشرية.', 'انتصار المبادئ الأخلاقية على رغبة الانتقام الشخصي.', 'easy', 1, true);
        INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active) VALUES (v_lesson_id, 'multiple_choice', 'في أي سنة هجرية تم فتح مكة المكرمة؟', '["السنة الثامنة للهجرة (8 هـ)", "السنة الثانية للهجرة (2 هـ)", "السنة الخامسة للهجرة (5 هـ)", "السنة العاشرة للهجرة (10 هـ)"]'::jsonb, '"السنة الثامنة للهجرة (8 هـ)"'::jsonb, 'فتح مكة كان في شهر رمضان من السنة الثامنة للهجرة.', 'easy', 1, true);
        INSERT INTO curriculum_chunks (lesson_id, chunk_index, content, keywords) VALUES (v_lesson_id, 1, 'الدرس: فتح مكة الأعظم (السنة الثامنة للهجرة)\nالأهداف: أن يستخلص الطالب مبادئ العفو عند المقدرة والتواضع لله تعالى وتطهير الكعبة من الأوثان.\nالمحتوى: # فتح مكة الأعظم (8 هـ)

## 1. سبب الفتح:
نقض قريش لصلح الحديبية بإعانتهم قبيلة بني بكر ضد قبيلة خزاعة حليفة المسلمين.

## 2. المسير والفتح المبين:
جهز النبي صلى الله عليه وسلم جيشاً قوامه عشرة آلاف مقاتل، ودخل مكة فاتحاً مطأطئ الرأس تواضعاً لله رب العالمين.

## 3. العفو النبوي الخالد:
وقف أهل مكة يترقبون حكم النبي فيهم بعد سنوات من التعذيب والتهجير، فقال لهم: «ما تظنون أني فاعل بكم؟» قالوا: خيراً، أخ كريم وابن أخ كريم. فقال كلمته الخالدة: «اذهبوا فأنتم الطلقاء».', 'فتح مكة, السيرة النبوية, اذهبوا فأنتم الطلقاء, صلح الحديبية, 8 هـ');

    END IF;
END $$;


-- ----------------------------------------------------------
-- Grade 9 | Subject history | Part 1 (التاريخ)
-- ----------------------------------------------------------
DO $$
DECLARE
    v_grade_id integer;
    v_subject_id integer;
    v_grade_subject_id integer;
    v_part_id integer;
    v_unit_id integer;
    v_lesson_id integer;
    v_doc_id integer;
BEGIN
    SELECT id INTO v_grade_id FROM grades WHERE sort_order = 9;
    SELECT id INTO v_subject_id FROM subjects WHERE code = 'history';
    
    IF v_grade_id IS NOT NULL AND v_subject_id IS NOT NULL THEN
        -- Link grade_subject
        SELECT id INTO v_grade_subject_id FROM grade_subjects WHERE grade_id = v_grade_id AND subject_id = v_subject_id;
        IF v_grade_subject_id IS NULL THEN
            INSERT INTO grade_subjects (grade_id, subject_id)
            VALUES (v_grade_id, v_subject_id)
            RETURNING id INTO v_grade_subject_id;
        END IF;

        -- Link part
        SELECT id INTO v_part_id FROM parts WHERE grade_subject_id = v_grade_subject_id AND part_number = 1;
        IF v_part_id IS NULL THEN
            INSERT INTO parts (grade_subject_id, part_number, title)
            VALUES (v_grade_subject_id, 1, 'التاريخ')
            RETURNING id INTO v_part_id;
        ELSE
            UPDATE parts SET title = 'التاريخ' WHERE id = v_part_id;
        END IF;

        -- Register in curriculum_documents if file provided
        IF 'history_part1_9th.pdf' <> '' THEN
            SELECT id INTO v_doc_id FROM curriculum_documents WHERE file_url = 'بقية_المنهج/history_part1_9th.pdf';
            IF v_doc_id IS NULL THEN
                INSERT INTO curriculum_documents (grade_id, subject_id, part_id, title, file_url, processed)
                VALUES (v_grade_id, v_subject_id, v_part_id, 'التاريخ', 'بقية_المنهج/history_part1_9th.pdf', true)
                RETURNING id INTO v_doc_id;
            ELSE
                UPDATE curriculum_documents SET grade_id = v_grade_id, subject_id = v_subject_id, part_id = v_part_id, processed = true WHERE id = v_doc_id;
            END IF;
        END IF;


        -- Unit 1: الوحدة الأولى: الدويلات المستقلة في اليمن في العصر الإسلامي
        SELECT id INTO v_unit_id FROM units WHERE part_id = v_part_id AND sort_order = 1;
        IF v_unit_id IS NULL THEN
            INSERT INTO units (part_id, title, description, sort_order, is_published)
            VALUES (v_part_id, 'الوحدة الأولى: الدويلات المستقلة في اليمن في العصر الإسلامي', 'قيام الدويلات اليمنية المستقلة: الزيادية واليعفرية والنجاحية والصليحية والرسولية.', 1, true)
            RETURNING id INTO v_unit_id;
        ELSE
            UPDATE units SET title = 'الوحدة الأولى: الدويلات المستقلة في اليمن في العصر الإسلامي', description = 'قيام الدويلات اليمنية المستقلة: الزيادية واليعفرية والنجاحية والصليحية والرسولية.', is_published = true WHERE id = v_unit_id;
        END IF;


        -- Lesson 1: الدولة الصليحية ودور الملكة أروى بنت أحمد الصليحي
        SELECT id INTO v_lesson_id FROM lessons WHERE unit_id = v_unit_id AND sort_order = 1;
        IF v_lesson_id IS NULL THEN
            INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
            VALUES (v_unit_id, 'الدولة الصليحية ودور الملكة أروى بنت أحمد الصليحي', 'أن يتعرف الطالب على تأسيس الدولة الصليحية ونقل العاصمة إلى جبلة وإنجازات الحرة الملكة أروى.', '# الدولة الصليحية والملكة أروى بنت أحمد

## 1. نشأة الدولة الصليحية:
أسسها علي بن محمد الصليحي في القرن الخامس الهجري (439هـ)، ووحد اليمن تحت راية واحدة من صنعاء إلى عدن وحضرموت.

## 2. عهد الملكة أروى بنت أحمد الصليحي (السيدة الحرة):
- حكمت قرابة نصف قرن، وكانت حاكمة حكيمة قديرة.
- نقلت عاصمة الدولة من صنعاء إلى مدينة **جِبلة** لخصوبة أراضيها وموقعها الحصين.
- شقت الطرق المعبدة وبنت الجسور وأصلحت المدرجات الزراعية.
- وسعت الجامع الكبير بصنعاء وجامع جبلة ووقفت الأوقاف الكثيرة على العلم وطلاب العلم.', 1, true)
            RETURNING id INTO v_lesson_id;
        ELSE
            UPDATE lessons SET title = 'الدولة الصليحية ودور الملكة أروى بنت أحمد الصليحي', learning_objectives = 'أن يتعرف الطالب على تأسيس الدولة الصليحية ونقل العاصمة إلى جبلة وإنجازات الحرة الملكة أروى.', content = '# الدولة الصليحية والملكة أروى بنت أحمد

## 1. نشأة الدولة الصليحية:
أسسها علي بن محمد الصليحي في القرن الخامس الهجري (439هـ)، ووحد اليمن تحت راية واحدة من صنعاء إلى عدن وحضرموت.

## 2. عهد الملكة أروى بنت أحمد الصليحي (السيدة الحرة):
- حكمت قرابة نصف قرن، وكانت حاكمة حكيمة قديرة.
- نقلت عاصمة الدولة من صنعاء إلى مدينة **جِبلة** لخصوبة أراضيها وموقعها الحصين.
- شقت الطرق المعبدة وبنت الجسور وأصلحت المدرجات الزراعية.
- وسعت الجامع الكبير بصنعاء وجامع جبلة ووقفت الأوقاف الكثيرة على العلم وطلاب العلم.', is_published = true WHERE id = v_lesson_id;
        END IF;

        -- Clean child records for lesson
        DELETE FROM lesson_sections WHERE lesson_id = v_lesson_id;
        DELETE FROM lesson_examples WHERE lesson_id = v_lesson_id;
        DELETE FROM lesson_exercises WHERE lesson_id = v_lesson_id;
        DELETE FROM curriculum_chunks WHERE lesson_id = v_lesson_id;

        INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published) VALUES (v_lesson_id, 'civilization', 'النهضة العمرانية في جبلة', 'أصبحت جبلة عاصمة علمية وثقافية وزراعية كبرى في عهد السيدة أروى الصليحي.', 1, true);
        INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published) VALUES (v_lesson_id, 'إنجازات الملكة أروى', 'إلى أي مدينة نقلت الملكة أروى بنت أحمد عاصمة الدولة الصليحية؟ ولماذا؟', 'نقلت العاصمة إلى مدينة جِبلة (في محافظة إب حالياً) لموقعها الجغرافي الاستراتيجي الحصين وخصوبة أراضيها الزراعية.', 'قرار استراتيجي ساهم في ازدهار الاقتصاد والاستقرار.', 'easy', 1, true);
        INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active) VALUES (v_lesson_id, 'multiple_choice', 'ما هي المدينة التي اتخذتها الملكة أروى بنت أحمد الصليحي عاصمة لدولتها؟', '["جِبلة", "زبيد", "صعدة", "تعز"]'::jsonb, '"جِبلة"'::jsonb, 'اتخذت الملكة أروى مدينة جبلة عاصمة لدولتها وشيدت فيها قصر دار العز وجامع جبلة الشهير.', 'easy', 1, true);
        INSERT INTO curriculum_chunks (lesson_id, chunk_index, content, keywords) VALUES (v_lesson_id, 1, 'الدرس: الدولة الصليحية ودور الملكة أروى بنت أحمد الصليحي\nالأهداف: أن يتعرف الطالب على تأسيس الدولة الصليحية ونقل العاصمة إلى جبلة وإنجازات الحرة الملكة أروى.\nالمحتوى: # الدولة الصليحية والملكة أروى بنت أحمد

## 1. نشأة الدولة الصليحية:
أسسها علي بن محمد الصليحي في القرن الخامس الهجري (439هـ)، ووحد اليمن تحت راية واحدة من صنعاء إلى عدن وحضرموت.

## 2. عهد الملكة أروى بنت أحمد الصليحي (السيدة الحرة):
- حكمت قرابة نصف قرن، وكانت حاكمة حكيمة قديرة.
- نقلت عاصمة الدولة من صنعاء إلى مدينة **جِبلة** لخصوبة أراضيها وموقعها الحصين.
- شقت الطرق المعبدة وبنت الجسور وأصلحت المدرجات الزراعية.
- وسعت الجامع الكبير بصنعاء وجامع جبلة ووقفت الأوقاف الكثيرة على العلم وطلاب العلم.', 'تاريخ اليمن, الدولة الصليحية, الملكة أروى بنت أحمد, جبلة, علي بن محمد الصليحي');

        -- Lesson 2: الدولة الرسولية والنهضة العلمية والمعمارية في اليمن
        SELECT id INTO v_lesson_id FROM lessons WHERE unit_id = v_unit_id AND sort_order = 2;
        IF v_lesson_id IS NULL THEN
            INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
            VALUES (v_unit_id, 'الدولة الرسولية والنهضة العلمية والمعمارية في اليمن', 'أن يستعرض الطالب ازدهار الزراعة والعمارة والمدارس الإسلامية في عهد بني رسول في تعز وزبيد.', '# الدولة الرسولية في اليمن (626 - 858 هـ)

## 1. مكانة الدولة الرسولية:
تعتبر أطول الدول الإسلامية حكماً في اليمن وأعظمها ازدهاراً في مجالات العلم والعمارة والزراعة، واتخذت من مدينة **تعز** عاصمة لها.

## 2. الإنجازات العلمية والثقافية:
- كان ملوك بني رسول علماء وألفوا كتباً في الطب والفلك والزراعة واللغة (مثل الملك الأشرف إسماعيل والملك المظفر).
- بنوا المدارس الشهيرة كالمدرسة الأشرفية والمظفرية والمعتبية في تعز، والتي لا تزال شواهدها المعمارية قائمة حتى اليوم بمآذنها وقبابها البيضاء الفريدة.
- ازدهرت حركة التجارة البحرية والأسطول اليمني عبر ميناء عدن ومخا.', 2, true)
            RETURNING id INTO v_lesson_id;
        ELSE
            UPDATE lessons SET title = 'الدولة الرسولية والنهضة العلمية والمعمارية في اليمن', learning_objectives = 'أن يستعرض الطالب ازدهار الزراعة والعمارة والمدارس الإسلامية في عهد بني رسول في تعز وزبيد.', content = '# الدولة الرسولية في اليمن (626 - 858 هـ)

## 1. مكانة الدولة الرسولية:
تعتبر أطول الدول الإسلامية حكماً في اليمن وأعظمها ازدهاراً في مجالات العلم والعمارة والزراعة، واتخذت من مدينة **تعز** عاصمة لها.

## 2. الإنجازات العلمية والثقافية:
- كان ملوك بني رسول علماء وألفوا كتباً في الطب والفلك والزراعة واللغة (مثل الملك الأشرف إسماعيل والملك المظفر).
- بنوا المدارس الشهيرة كالمدرسة الأشرفية والمظفرية والمعتبية في تعز، والتي لا تزال شواهدها المعمارية قائمة حتى اليوم بمآذنها وقبابها البيضاء الفريدة.
- ازدهرت حركة التجارة البحرية والأسطول اليمني عبر ميناء عدن ومخا.', is_published = true WHERE id = v_lesson_id;
        END IF;

        -- Clean child records for lesson
        DELETE FROM lesson_sections WHERE lesson_id = v_lesson_id;
        DELETE FROM lesson_examples WHERE lesson_id = v_lesson_id;
        DELETE FROM lesson_exercises WHERE lesson_id = v_lesson_id;
        DELETE FROM curriculum_chunks WHERE lesson_id = v_lesson_id;

        INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published) VALUES (v_lesson_id, 'heritage', 'المدرسة الأشرفية في تعز', 'تعد المدرسة الأشرفية درة العمارة الإسلامية في اليمن بنقوشها البديعة وقبتها المزخرفة ومئذنتيها الرشيقتين.', 1, true);
        INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published) VALUES (v_lesson_id, 'شواهد العمارة الرسولية', 'اذكر اثنين من أشهر المعالم المعمارية الرسولية الباقية في مدينة تعز اليوم.', 'المدرسة الأشرفية، والمدرسة المظفرية.', 'من أهم المعالم التاريخية في اليمن التي جمعت بين التعليم والعبادة.', 'easy', 1, true);
        INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active) VALUES (v_lesson_id, 'multiple_choice', 'ما المدينة التي اتخذها ملوك الدولة الرسولية عاصمة لدولتهم؟', '["تعز", "المكلا", "مأرب", "ذمار"]'::jsonb, '"تعز"'::jsonb, 'كانت مدينة تعز هي الحاضرة والعاصمة السياسية والثقافية للدولة الرسولية.', 'easy', 1, true);
        INSERT INTO curriculum_chunks (lesson_id, chunk_index, content, keywords) VALUES (v_lesson_id, 1, 'الدرس: الدولة الرسولية والنهضة العلمية والمعمارية في اليمن\nالأهداف: أن يستعرض الطالب ازدهار الزراعة والعمارة والمدارس الإسلامية في عهد بني رسول في تعز وزبيد.\nالمحتوى: # الدولة الرسولية في اليمن (626 - 858 هـ)

## 1. مكانة الدولة الرسولية:
تعتبر أطول الدول الإسلامية حكماً في اليمن وأعظمها ازدهاراً في مجالات العلم والعمارة والزراعة، واتخذت من مدينة **تعز** عاصمة لها.

## 2. الإنجازات العلمية والثقافية:
- كان ملوك بني رسول علماء وألفوا كتباً في الطب والفلك والزراعة واللغة (مثل الملك الأشرف إسماعيل والملك المظفر).
- بنوا المدارس الشهيرة كالمدرسة الأشرفية والمظفرية والمعتبية في تعز، والتي لا تزال شواهدها المعمارية قائمة حتى اليوم بمآذنها وقبابها البيضاء الفريدة.
- ازدهرت حركة التجارة البحرية والأسطول اليمني عبر ميناء عدن ومخا.', 'الدولة الرسولية, تعز, المدرسة الأشرفية, المظفرية, النهضة العلمية في اليمن');

        -- Unit 2: الوحدة الثانية: الثورة اليمنية والتحرر الوطني
        SELECT id INTO v_unit_id FROM units WHERE part_id = v_part_id AND sort_order = 2;
        IF v_unit_id IS NULL THEN
            INSERT INTO units (part_id, title, description, sort_order, is_published)
            VALUES (v_part_id, 'الوحدة الثانية: الثورة اليمنية والتحرر الوطني', 'ثورتا 26 سبتمبر و 14 أكتوبر ودرب الكفاح حتى إعلان الوحدة المباركة.', 2, true)
            RETURNING id INTO v_unit_id;
        ELSE
            UPDATE units SET title = 'الوحدة الثانية: الثورة اليمنية والتحرر الوطني', description = 'ثورتا 26 سبتمبر و 14 أكتوبر ودرب الكفاح حتى إعلان الوحدة المباركة.', is_published = true WHERE id = v_unit_id;
        END IF;


        -- Lesson 1: ثورة 26 سبتمبر و 14 أكتوبر ومسار الوحدة اليمنية
        SELECT id INTO v_lesson_id FROM lessons WHERE unit_id = v_unit_id AND sort_order = 1;
        IF v_lesson_id IS NULL THEN
            INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
            VALUES (v_unit_id, 'ثورة 26 سبتمبر و 14 أكتوبر ومسار الوحدة اليمنية', 'أن يتعرف الطالب على أهداف ثورتي 26 سبتمبر ضد الحكم الإمامي و 14 أكتوبر ضد الاستعمار البريطاني ومسار إعادة تحقيق الوحدة اليمنية.', '# الثورة اليمنية والوحدة المباركة

## 1. ثورة 26 سبتمبر 1962م:
قامت للقضاء على التخلف والظلم والاستبداد الإمامي، ووضعت ستة أهداف سامية في مقدمتها إقامة حكم جمهوري عادل وبناء جيش وطني قوي وتحقيق الوحدة الوطنية.

## 2. ثورة 14 أكتوبر 1963م:
انطلقت من جبال ردفان الشماء بقيادة الشهيد راجح بن غالب لبوزة لمقاومة الاحتلال البريطاني في جنوب الوطن، وتوجت بنيل الاستقلال في 30 نوفمبر 1967م.

## 3. إعادة تحقيق الوحدة اليمنية (22 مايو 1990م):
تتويج لنضال الشعب اليمني الواحد وطموحات أجياله، حيث رُفع علم الجمهورية اليمنية الموحدة في عدن الباسلة.', 1, true)
            RETURNING id INTO v_lesson_id;
        ELSE
            UPDATE lessons SET title = 'ثورة 26 سبتمبر و 14 أكتوبر ومسار الوحدة اليمنية', learning_objectives = 'أن يتعرف الطالب على أهداف ثورتي 26 سبتمبر ضد الحكم الإمامي و 14 أكتوبر ضد الاستعمار البريطاني ومسار إعادة تحقيق الوحدة اليمنية.', content = '# الثورة اليمنية والوحدة المباركة

## 1. ثورة 26 سبتمبر 1962م:
قامت للقضاء على التخلف والظلم والاستبداد الإمامي، ووضعت ستة أهداف سامية في مقدمتها إقامة حكم جمهوري عادل وبناء جيش وطني قوي وتحقيق الوحدة الوطنية.

## 2. ثورة 14 أكتوبر 1963م:
انطلقت من جبال ردفان الشماء بقيادة الشهيد راجح بن غالب لبوزة لمقاومة الاحتلال البريطاني في جنوب الوطن، وتوجت بنيل الاستقلال في 30 نوفمبر 1967م.

## 3. إعادة تحقيق الوحدة اليمنية (22 مايو 1990م):
تتويج لنضال الشعب اليمني الواحد وطموحات أجياله، حيث رُفع علم الجمهورية اليمنية الموحدة في عدن الباسلة.', is_published = true WHERE id = v_lesson_id;
        END IF;

        -- Clean child records for lesson
        DELETE FROM lesson_sections WHERE lesson_id = v_lesson_id;
        DELETE FROM lesson_examples WHERE lesson_id = v_lesson_id;
        DELETE FROM lesson_exercises WHERE lesson_id = v_lesson_id;
        DELETE FROM curriculum_chunks WHERE lesson_id = v_lesson_id;

        INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published) VALUES (v_lesson_id, 'national', 'واحدية الثورة اليمنية', 'امتزجت دماء أبناء اليمن في الشمال والجنوب في ميادين الدفاع عن الثورة والجمهورية والاستقلال.', 1, true);
        INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published) VALUES (v_lesson_id, 'أهداف الثورة', 'ما هو الهدف الأول من أهداف ثورة 26 سبتمبر الخالدة؟', 'التحرر من الاستبداد والاستعمار ومخلفاتهما وإقامة حكم جمهوري عادل وإزالة الفوارق والامتيازات بين الطبقات.', 'هو الركيزة الأساسية للدولة اليمنية الحديثة.', 'easy', 1, true);
        INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active) VALUES (v_lesson_id, 'multiple_choice', 'في أي يوم وتاريخ أعيد تحقيق الوحدة اليمنية المباركة؟', '["22 مايو 1990م", "26 سبتمبر 1962م", "14 أكتوبر 1963م", "30 نوفمبر 1967م"]'::jsonb, '"22 مايو 1990م"'::jsonb, 'أعيد تحقيق الوحدة اليمنية وإعلان الجمهورية اليمنية في 22 مايو 1990م.', 'easy', 1, true);
        INSERT INTO curriculum_chunks (lesson_id, chunk_index, content, keywords) VALUES (v_lesson_id, 1, 'الدرس: ثورة 26 سبتمبر و 14 أكتوبر ومسار الوحدة اليمنية\nالأهداف: أن يتعرف الطالب على أهداف ثورتي 26 سبتمبر ضد الحكم الإمامي و 14 أكتوبر ضد الاستعمار البريطاني ومسار إعادة تحقيق الوحدة اليمنية.\nالمحتوى: # الثورة اليمنية والوحدة المباركة

## 1. ثورة 26 سبتمبر 1962م:
قامت للقضاء على التخلف والظلم والاستبداد الإمامي، ووضعت ستة أهداف سامية في مقدمتها إقامة حكم جمهوري عادل وبناء جيش وطني قوي وتحقيق الوحدة الوطنية.

## 2. ثورة 14 أكتوبر 1963م:
انطلقت من جبال ردفان الشماء بقيادة الشهيد راجح بن غالب لبوزة لمقاومة الاحتلال البريطاني في جنوب الوطن، وتوجت بنيل الاستقلال في 30 نوفمبر 1967م.

## 3. إعادة تحقيق الوحدة اليمنية (22 مايو 1990م):
تتويج لنضال الشعب اليمني الواحد وطموحات أجياله، حيث رُفع علم الجمهورية اليمنية الموحدة في عدن الباسلة.', 'ثورة 26 سبتمبر, ثورة 14 أكتوبر, أهداف الثورة, الوحدة اليمنية, 22 مايو');

    END IF;
END $$;


-- ----------------------------------------------------------
-- Grade 9 | Subject geography | Part 1 (الجغرافيا)
-- ----------------------------------------------------------
DO $$
DECLARE
    v_grade_id integer;
    v_subject_id integer;
    v_grade_subject_id integer;
    v_part_id integer;
    v_unit_id integer;
    v_lesson_id integer;
    v_doc_id integer;
BEGIN
    SELECT id INTO v_grade_id FROM grades WHERE sort_order = 9;
    SELECT id INTO v_subject_id FROM subjects WHERE code = 'geography';
    
    IF v_grade_id IS NOT NULL AND v_subject_id IS NOT NULL THEN
        -- Link grade_subject
        SELECT id INTO v_grade_subject_id FROM grade_subjects WHERE grade_id = v_grade_id AND subject_id = v_subject_id;
        IF v_grade_subject_id IS NULL THEN
            INSERT INTO grade_subjects (grade_id, subject_id)
            VALUES (v_grade_id, v_subject_id)
            RETURNING id INTO v_grade_subject_id;
        END IF;

        -- Link part
        SELECT id INTO v_part_id FROM parts WHERE grade_subject_id = v_grade_subject_id AND part_number = 1;
        IF v_part_id IS NULL THEN
            INSERT INTO parts (grade_subject_id, part_number, title)
            VALUES (v_grade_subject_id, 1, 'الجغرافيا')
            RETURNING id INTO v_part_id;
        ELSE
            UPDATE parts SET title = 'الجغرافيا' WHERE id = v_part_id;
        END IF;

        -- Register in curriculum_documents if file provided
        IF 'geographic_9th.pdf' <> '' THEN
            SELECT id INTO v_doc_id FROM curriculum_documents WHERE file_url = 'بقية_المنهج/geographic_9th.pdf';
            IF v_doc_id IS NULL THEN
                INSERT INTO curriculum_documents (grade_id, subject_id, part_id, title, file_url, processed)
                VALUES (v_grade_id, v_subject_id, v_part_id, 'الجغرافيا', 'بقية_المنهج/geographic_9th.pdf', true)
                RETURNING id INTO v_doc_id;
            ELSE
                UPDATE curriculum_documents SET grade_id = v_grade_id, subject_id = v_subject_id, part_id = v_part_id, processed = true WHERE id = v_doc_id;
            END IF;
        END IF;


        -- Unit 1: الوحدة الأولى: موقع اليمن وتضاريسه
        SELECT id INTO v_unit_id FROM units WHERE part_id = v_part_id AND sort_order = 1;
        IF v_unit_id IS NULL THEN
            INSERT INTO units (part_id, title, description, sort_order, is_published)
            VALUES (v_part_id, 'الوحدة الأولى: موقع اليمن وتضاريسه', 'الموقع الجغرافي والاستراتيجي لليمن وأهميته، والأقاليم التضاريسية والجزر اليمنية.', 1, true)
            RETURNING id INTO v_unit_id;
        ELSE
            UPDATE units SET title = 'الوحدة الأولى: موقع اليمن وتضاريسه', description = 'الموقع الجغرافي والاستراتيجي لليمن وأهميته، والأقاليم التضاريسية والجزر اليمنية.', is_published = true WHERE id = v_unit_id;
        END IF;


        -- Lesson 1: الموقع الجغرافي وأهميته الاستراتيجية ومضيق باب المندب
        SELECT id INTO v_lesson_id FROM lessons WHERE unit_id = v_unit_id AND sort_order = 1;
        IF v_lesson_id IS NULL THEN
            INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
            VALUES (v_unit_id, 'الموقع الجغرافي وأهميته الاستراتيجية ومضيق باب المندب', 'أن يحدد الطالب موقع اليمن الفلكي والجغرافي وأهمية إشرافه على مضيق باب المندب وطرق الملاحة الدولية.', '# الموقع الجغرافي لليمن وأهميته الاستراتيجية

## 1. الموقع الجغرافي:
تقع الجمهورية اليمنية في الركن الجنوبي الغربي من شبه الجزيرة العربية، ويحدها من الشمال المملكة العربية السعودية، ومن الشرق سلطنة عمان، ومن الجنوب البحر العربي وخليج عدن، ومن الغرب البحر الأحمر.

## 2. الأهمية الاستراتيجية:
- تتحكم اليمن في **مضيق باب المندب**، وهو أحد أهم المضايق المائية الاستراتيجية في العالم التي تربط بين المحيط الهندي والبحر الأبيض المتوسط عبر قناة السويس.
- تمتلك سواحل طويلة تمتد لأكثر من 2500 كيلومتر غنية بالموارد الطبيعية والموانئ الحيوية كعدن والحديدة والمكلا ونشطون.
- تحظى اليمن بموقع يربط بين قارات العالم القديم الثلاث (آسيا وإفريقيا وأوروبا).', 1, true)
            RETURNING id INTO v_lesson_id;
        ELSE
            UPDATE lessons SET title = 'الموقع الجغرافي وأهميته الاستراتيجية ومضيق باب المندب', learning_objectives = 'أن يحدد الطالب موقع اليمن الفلكي والجغرافي وأهمية إشرافه على مضيق باب المندب وطرق الملاحة الدولية.', content = '# الموقع الجغرافي لليمن وأهميته الاستراتيجية

## 1. الموقع الجغرافي:
تقع الجمهورية اليمنية في الركن الجنوبي الغربي من شبه الجزيرة العربية، ويحدها من الشمال المملكة العربية السعودية، ومن الشرق سلطنة عمان، ومن الجنوب البحر العربي وخليج عدن، ومن الغرب البحر الأحمر.

## 2. الأهمية الاستراتيجية:
- تتحكم اليمن في **مضيق باب المندب**، وهو أحد أهم المضايق المائية الاستراتيجية في العالم التي تربط بين المحيط الهندي والبحر الأبيض المتوسط عبر قناة السويس.
- تمتلك سواحل طويلة تمتد لأكثر من 2500 كيلومتر غنية بالموارد الطبيعية والموانئ الحيوية كعدن والحديدة والمكلا ونشطون.
- تحظى اليمن بموقع يربط بين قارات العالم القديم الثلاث (آسيا وإفريقيا وأوروبا).', is_published = true WHERE id = v_lesson_id;
        END IF;

        -- Clean child records for lesson
        DELETE FROM lesson_sections WHERE lesson_id = v_lesson_id;
        DELETE FROM lesson_examples WHERE lesson_id = v_lesson_id;
        DELETE FROM lesson_exercises WHERE lesson_id = v_lesson_id;
        DELETE FROM curriculum_chunks WHERE lesson_id = v_lesson_id;

        INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published) VALUES (v_lesson_id, 'geography', 'مضيق باب المندب', 'يعبر من خلاله نسبة كبرى من تجارة النفط العالمية وحاويات البضائع الدولية بين الشرق والغرب.', 1, true);
        INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published) VALUES (v_lesson_id, 'تحديد الأهمية', 'ما الممر المائي الدولي الذي تشرف عليه الجمهورية اليمنية وتتحكم في بوابته الجنوبية؟', 'مضيق باب المندب.', 'يربط البحر الأحمر بخليج عدن والبحر العربي.', 'easy', 1, true);
        INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active) VALUES (v_lesson_id, 'multiple_choice', 'أي من المسطحات المائية التالية يحد الجمهورية اليمنية من جهة الغرب؟', '["البحر الأحمر", "الخليج العربي", "المحيط الأطلسي", "البحر الأبيض المتوسط"]'::jsonb, '"البحر الأحمر"'::jsonb, 'يحد اليمن من الغرب البحر الأحمر ومن الجنوب البحر العربي وخليج عدن.', 'easy', 1, true);
        INSERT INTO curriculum_chunks (lesson_id, chunk_index, content, keywords) VALUES (v_lesson_id, 1, 'الدرس: الموقع الجغرافي وأهميته الاستراتيجية ومضيق باب المندب\nالأهداف: أن يحدد الطالب موقع اليمن الفلكي والجغرافي وأهمية إشرافه على مضيق باب المندب وطرق الملاحة الدولية.\nالمحتوى: # الموقع الجغرافي لليمن وأهميته الاستراتيجية

## 1. الموقع الجغرافي:
تقع الجمهورية اليمنية في الركن الجنوبي الغربي من شبه الجزيرة العربية، ويحدها من الشمال المملكة العربية السعودية، ومن الشرق سلطنة عمان، ومن الجنوب البحر العربي وخليج عدن، ومن الغرب البحر الأحمر.

## 2. الأهمية الاستراتيجية:
- تتحكم اليمن في **مضيق باب المندب**، وهو أحد أهم المضايق المائية الاستراتيجية في العالم التي تربط بين المحيط الهندي والبحر الأبيض المتوسط عبر قناة السويس.
- تمتلك سواحل طويلة تمتد لأكثر من 2500 كيلومتر غنية بالموارد الطبيعية والموانئ الحيوية كعدن والحديدة والمكلا ونشطون.
- تحظى اليمن بموقع يربط بين قارات العالم القديم الثلاث (آسيا وإفريقيا وأوروبا).', 'جغرافيا اليمن, مضيق باب المندب, البحر الأحمر, خليج عدن, الموقع الاستراتيجي');

        -- Lesson 2: الأقاليم التضاريسية الكبرى والجزر اليمنية (سقطرى)
        SELECT id INTO v_lesson_id FROM lessons WHERE unit_id = v_unit_id AND sort_order = 2;
        IF v_lesson_id IS NULL THEN
            INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
            VALUES (v_unit_id, 'الأقاليم التضاريسية الكبرى والجزر اليمنية (سقطرى)', 'أن يصنف الطالب الأقاليم التضاريسية اليمنية ويتعرف على خصائص أرخبيل سقطرى البيئية الفريدة.', '# تضاريس اليمن وأرخبيل سقطرى

## 1. الأقاليم التضاريسية في اليمن:
1. **إقليم السهول الساحلية:** سهول تهامة على البحر الأحمر وسهول بحر العرب وأبين وتبن.
2. **إقليم المرتفعات الجبلية:** أعلى قمم شبه الجزيرة العربية (قمة جبل النبي شعيب 3666 متراً فوق سطح البحر).
3. **إقليم الهضاب الشرقية:** هضبة حضرموت والمهرة وشبوة.
4. **إقليم الصحراء (الربع الخالي):** رمال رملة السبعتين وصحراء الربع الخالي.

## 2. أرخبيل سقطرى جوهرة التنوع الحيوي:
- يقع في المحيط الهندي وقبالة خليج عدن.
- يصنف ضمن مواقع التراث العالمي الطبيعي لليونسكو بسبب تنوعه الحيوي الفريد.
- موطن لأندر الأشجار والنباتات والطيور في العالم، مثل **شجرة دم الأخوين** (شجرة دم التنين) التي لا توجد في أي مكان آخر على وجه الأرض.', 2, true)
            RETURNING id INTO v_lesson_id;
        ELSE
            UPDATE lessons SET title = 'الأقاليم التضاريسية الكبرى والجزر اليمنية (سقطرى)', learning_objectives = 'أن يصنف الطالب الأقاليم التضاريسية اليمنية ويتعرف على خصائص أرخبيل سقطرى البيئية الفريدة.', content = '# تضاريس اليمن وأرخبيل سقطرى

## 1. الأقاليم التضاريسية في اليمن:
1. **إقليم السهول الساحلية:** سهول تهامة على البحر الأحمر وسهول بحر العرب وأبين وتبن.
2. **إقليم المرتفعات الجبلية:** أعلى قمم شبه الجزيرة العربية (قمة جبل النبي شعيب 3666 متراً فوق سطح البحر).
3. **إقليم الهضاب الشرقية:** هضبة حضرموت والمهرة وشبوة.
4. **إقليم الصحراء (الربع الخالي):** رمال رملة السبعتين وصحراء الربع الخالي.

## 2. أرخبيل سقطرى جوهرة التنوع الحيوي:
- يقع في المحيط الهندي وقبالة خليج عدن.
- يصنف ضمن مواقع التراث العالمي الطبيعي لليونسكو بسبب تنوعه الحيوي الفريد.
- موطن لأندر الأشجار والنباتات والطيور في العالم، مثل **شجرة دم الأخوين** (شجرة دم التنين) التي لا توجد في أي مكان آخر على وجه الأرض.', is_published = true WHERE id = v_lesson_id;
        END IF;

        -- Clean child records for lesson
        DELETE FROM lesson_sections WHERE lesson_id = v_lesson_id;
        DELETE FROM lesson_examples WHERE lesson_id = v_lesson_id;
        DELETE FROM lesson_exercises WHERE lesson_id = v_lesson_id;
        DELETE FROM curriculum_chunks WHERE lesson_id = v_lesson_id;

        INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published) VALUES (v_lesson_id, 'ecology', 'شجرة دم الأخوين', 'شجرة فريدة تأخذ شكل المظلة وتفرز مادة صمغية حمراء دوائية استخدمت منذ آلاف السنين في الطب والطلاء.', 1, true);
        INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published) VALUES (v_lesson_id, 'أعلى قمة جبلية', 'ما هي أعلى قمة جبلية في اليمن وشبه الجزيرة العربية؟ وكم يبلغ ارتفاعها تقريباً؟', 'قمة جبل النبي شعيب في محافظة صنعاء بارتفاع يقارب 3666 متراً.', 'أعلى نقطة تضاريسية في شبه الجزيرة العربية وبلاد الشام.', 'easy', 1, true);
        INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active) VALUES (v_lesson_id, 'multiple_choice', 'ما الجزيرة اليمنية الشهيرة المصنفة عالمياً باحتوائها على شجرة دم الأخوين النادرة؟', '["جزيرة سقطرى", "جزيرة كمران", "جزيرة ميون", "جزيرة حنيش"]'::jsonb, '"جزيرة سقطرى"'::jsonb, 'سقطرى تعد من أهم المحميات الطبيعية العالمية وشجرة دم الأخوين رمزها الفريد.', 'easy', 1, true);
        INSERT INTO curriculum_chunks (lesson_id, chunk_index, content, keywords) VALUES (v_lesson_id, 1, 'الدرس: الأقاليم التضاريسية الكبرى والجزر اليمنية (سقطرى)\nالأهداف: أن يصنف الطالب الأقاليم التضاريسية اليمنية ويتعرف على خصائص أرخبيل سقطرى البيئية الفريدة.\nالمحتوى: # تضاريس اليمن وأرخبيل سقطرى

## 1. الأقاليم التضاريسية في اليمن:
1. **إقليم السهول الساحلية:** سهول تهامة على البحر الأحمر وسهول بحر العرب وأبين وتبن.
2. **إقليم المرتفعات الجبلية:** أعلى قمم شبه الجزيرة العربية (قمة جبل النبي شعيب 3666 متراً فوق سطح البحر).
3. **إقليم الهضاب الشرقية:** هضبة حضرموت والمهرة وشبوة.
4. **إقليم الصحراء (الربع الخالي):** رمال رملة السبعتين وصحراء الربع الخالي.

## 2. أرخبيل سقطرى جوهرة التنوع الحيوي:
- يقع في المحيط الهندي وقبالة خليج عدن.
- يصنف ضمن مواقع التراث العالمي الطبيعي لليونسكو بسبب تنوعه الحيوي الفريد.
- موطن لأندر الأشجار والنباتات والطيور في العالم، مثل **شجرة دم الأخوين** (شجرة دم التنين) التي لا توجد في أي مكان آخر على وجه الأرض.', 'جبل النبي شعيب, سقطرى, شجرة دم الأخوين, تضاريس اليمن, سهول تهامة');

    END IF;
END $$;


-- ----------------------------------------------------------
-- Grade 9 | Subject national_edu | Part 1 (التربية الوطنية)
-- ----------------------------------------------------------
DO $$
DECLARE
    v_grade_id integer;
    v_subject_id integer;
    v_grade_subject_id integer;
    v_part_id integer;
    v_unit_id integer;
    v_lesson_id integer;
    v_doc_id integer;
BEGIN
    SELECT id INTO v_grade_id FROM grades WHERE sort_order = 9;
    SELECT id INTO v_subject_id FROM subjects WHERE code = 'national_edu';
    
    IF v_grade_id IS NOT NULL AND v_subject_id IS NOT NULL THEN
        -- Link grade_subject
        SELECT id INTO v_grade_subject_id FROM grade_subjects WHERE grade_id = v_grade_id AND subject_id = v_subject_id;
        IF v_grade_subject_id IS NULL THEN
            INSERT INTO grade_subjects (grade_id, subject_id)
            VALUES (v_grade_id, v_subject_id)
            RETURNING id INTO v_grade_subject_id;
        END IF;

        -- Link part
        SELECT id INTO v_part_id FROM parts WHERE grade_subject_id = v_grade_subject_id AND part_number = 1;
        IF v_part_id IS NULL THEN
            INSERT INTO parts (grade_subject_id, part_number, title)
            VALUES (v_grade_subject_id, 1, 'التربية الوطنية')
            RETURNING id INTO v_part_id;
        ELSE
            UPDATE parts SET title = 'التربية الوطنية' WHERE id = v_part_id;
        END IF;

        -- Register in curriculum_documents if file provided
        IF 'national_education_9th.pdf' <> '' THEN
            SELECT id INTO v_doc_id FROM curriculum_documents WHERE file_url = 'بقية_المنهج/national_education_9th.pdf';
            IF v_doc_id IS NULL THEN
                INSERT INTO curriculum_documents (grade_id, subject_id, part_id, title, file_url, processed)
                VALUES (v_grade_id, v_subject_id, v_part_id, 'التربية الوطنية', 'بقية_المنهج/national_education_9th.pdf', true)
                RETURNING id INTO v_doc_id;
            ELSE
                UPDATE curriculum_documents SET grade_id = v_grade_id, subject_id = v_subject_id, part_id = v_part_id, processed = true WHERE id = v_doc_id;
            END IF;
        END IF;


        -- Unit 1: الوحدة الأولى: الشباب وبناء المجتمع وصحة الإنسان
        SELECT id INTO v_unit_id FROM units WHERE part_id = v_part_id AND sort_order = 1;
        IF v_unit_id IS NULL THEN
            INSERT INTO units (part_id, title, description, sort_order, is_published)
            VALUES (v_part_id, 'الوحدة الأولى: الشباب وبناء المجتمع وصحة الإنسان', 'دور الشباب ومسؤولياتهم، عقل الإنسان وجسده، ومواجهة العادات غير الصحية كالشمة والتدخين.', 1, true)
            RETURNING id INTO v_unit_id;
        ELSE
            UPDATE units SET title = 'الوحدة الأولى: الشباب وبناء المجتمع وصحة الإنسان', description = 'دور الشباب ومسؤولياتهم، عقل الإنسان وجسده، ومواجهة العادات غير الصحية كالشمة والتدخين.', is_published = true WHERE id = v_unit_id;
        END IF;


        -- Lesson 1: مرحلة الشباب والمسؤولية المجتمعية
        SELECT id INTO v_lesson_id FROM lessons WHERE unit_id = v_unit_id AND sort_order = 1;
        IF v_lesson_id IS NULL THEN
            INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
            VALUES (v_unit_id, 'مرحلة الشباب والمسؤولية المجتمعية', 'أن يتعرف الطالب على خصائص مرحلة الشباب وأهمية استثمار الطاقات في بناء الوطن وخدمة المجتمع.', '# مرحلة الشباب والمسؤولية المجتمعية

## 1. مفهوم مرحلة الشباب:
مرحلة الشباب هي أخصب مراحل العمر عطاءً وحيوية وقوة بدنية وفكرية. الشباب هم عماد التنمية وسياج الوطن المنيع.

## 2. واجبات الشاب نحو مجتمعه:
- التسلح بالعلم النافع والمعرفة الحديثة.
- ممارسة العمل التطوعي وخدمة الفئات المحتاجة.
- المحافظة على الممتلكات العامة والمرافق الوطنية.
- التمسك بالقيم الأخلاقية والهوية الإيمانية والوطنية.', 1, true)
            RETURNING id INTO v_lesson_id;
        ELSE
            UPDATE lessons SET title = 'مرحلة الشباب والمسؤولية المجتمعية', learning_objectives = 'أن يتعرف الطالب على خصائص مرحلة الشباب وأهمية استثمار الطاقات في بناء الوطن وخدمة المجتمع.', content = '# مرحلة الشباب والمسؤولية المجتمعية

## 1. مفهوم مرحلة الشباب:
مرحلة الشباب هي أخصب مراحل العمر عطاءً وحيوية وقوة بدنية وفكرية. الشباب هم عماد التنمية وسياج الوطن المنيع.

## 2. واجبات الشاب نحو مجتمعه:
- التسلح بالعلم النافع والمعرفة الحديثة.
- ممارسة العمل التطوعي وخدمة الفئات المحتاجة.
- المحافظة على الممتلكات العامة والمرافق الوطنية.
- التمسك بالقيم الأخلاقية والهوية الإيمانية والوطنية.', is_published = true WHERE id = v_lesson_id;
        END IF;

        -- Clean child records for lesson
        DELETE FROM lesson_sections WHERE lesson_id = v_lesson_id;
        DELETE FROM lesson_examples WHERE lesson_id = v_lesson_id;
        DELETE FROM lesson_exercises WHERE lesson_id = v_lesson_id;
        DELETE FROM curriculum_chunks WHERE lesson_id = v_lesson_id;

        INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published) VALUES (v_lesson_id, 'civics', 'طاقات الشباب', 'الاستثمار في تدريب وتأهيل الشباب هو العامل الحاسم في نهضة الأوطان ومواجهة التحديات الاقتصادية.', 1, true);
        INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published) VALUES (v_lesson_id, 'المبادرة الشبابية', 'اذكر مثالاً لمبادرة تطوعية يستطيع طلاب الصف التاسع تنفيذها في مدرستهم.', 'حملة تشجير ونظافة للمدرسة والمقصف، أو تنظيم دوري رياضي وثقافي ينمي روح التعاون.', 'العمل الجماعي يغرس المسؤولية المجتمعية.', 'easy', 1, true);
        INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active) VALUES (v_lesson_id, 'multiple_choice', 'ما أهم ما يميز مرحلة الشباب في حياة الإنسان؟', '["طاقة العطاء والقدرة على التغيير والبناء", "التواكل والكسل", "الاعتماد الكلي على الآخرين", "العزلة عن المجتمع"]'::jsonb, '"طاقة العطاء والقدرة على التغيير والبناء"'::jsonb, 'الشباب هم طاقة المجتمع الحيوية ومحرك نهضته.', 'easy', 1, true);
        INSERT INTO curriculum_chunks (lesson_id, chunk_index, content, keywords) VALUES (v_lesson_id, 1, 'الدرس: مرحلة الشباب والمسؤولية المجتمعية\nالأهداف: أن يتعرف الطالب على خصائص مرحلة الشباب وأهمية استثمار الطاقات في بناء الوطن وخدمة المجتمع.\nالمحتوى: # مرحلة الشباب والمسؤولية المجتمعية

## 1. مفهوم مرحلة الشباب:
مرحلة الشباب هي أخصب مراحل العمر عطاءً وحيوية وقوة بدنية وفكرية. الشباب هم عماد التنمية وسياج الوطن المنيع.

## 2. واجبات الشاب نحو مجتمعه:
- التسلح بالعلم النافع والمعرفة الحديثة.
- ممارسة العمل التطوعي وخدمة الفئات المحتاجة.
- المحافظة على الممتلكات العامة والمرافق الوطنية.
- التمسك بالقيم الأخلاقية والهوية الإيمانية والوطنية.', 'التربية الوطنية, مرحلة الشباب, المسؤولية المجتمعية, العمل التطوعي');

        -- Lesson 2: مواجهة العادات غير الصحية ومكافحة الفساد
        SELECT id INTO v_lesson_id FROM lessons WHERE unit_id = v_unit_id AND sort_order = 2;
        IF v_lesson_id IS NULL THEN
            INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
            VALUES (v_unit_id, 'مواجهة العادات غير الصحية ومكافحة الفساد', 'أن يستشعر الطالب خطورة العادات المضرة بالصحة والاقتصاد (كالقات والتدخين والشمة)، ويدرك وسائل محاربة الرشوة والغش.', '# مواجهة العادات غير الصحية ومكافحة الفساد

## 1. أضرار العادات غير الصحية:
- **تعاطي القات والتدخين والشمة:** تؤدي إلى أمراض القلب وسرطانات الفم واللثة واضطرابات الجهاز الهضمي، واستنزاف موارد الأسرة المالية وتبديد الوقت.
- هدر المياه في زراعة القات على حساب المحاصيل الغذائية الاستراتيجية كالحبوب والفواكه.

## 2. مكافحة الفساد والغش والرشوة:
- الغش في الامتحانات يدمر التعليم ويخرج أجيالاً غير كفؤة.
- الرشوة جريمة تضيع الحقوق وتهدم مبدأ تكافؤ الفرص، وقد لعن رسول الله صلى الله عليه وسلم الراشي والمرتشي.
- واجب المواطن الإبلاغ عن الفساد ورفض التعامل مع الفاسدين وترسيخ النزاهة.', 2, true)
            RETURNING id INTO v_lesson_id;
        ELSE
            UPDATE lessons SET title = 'مواجهة العادات غير الصحية ومكافحة الفساد', learning_objectives = 'أن يستشعر الطالب خطورة العادات المضرة بالصحة والاقتصاد (كالقات والتدخين والشمة)، ويدرك وسائل محاربة الرشوة والغش.', content = '# مواجهة العادات غير الصحية ومكافحة الفساد

## 1. أضرار العادات غير الصحية:
- **تعاطي القات والتدخين والشمة:** تؤدي إلى أمراض القلب وسرطانات الفم واللثة واضطرابات الجهاز الهضمي، واستنزاف موارد الأسرة المالية وتبديد الوقت.
- هدر المياه في زراعة القات على حساب المحاصيل الغذائية الاستراتيجية كالحبوب والفواكه.

## 2. مكافحة الفساد والغش والرشوة:
- الغش في الامتحانات يدمر التعليم ويخرج أجيالاً غير كفؤة.
- الرشوة جريمة تضيع الحقوق وتهدم مبدأ تكافؤ الفرص، وقد لعن رسول الله صلى الله عليه وسلم الراشي والمرتشي.
- واجب المواطن الإبلاغ عن الفساد ورفض التعامل مع الفاسدين وترسيخ النزاهة.', is_published = true WHERE id = v_lesson_id;
        END IF;

        -- Clean child records for lesson
        DELETE FROM lesson_sections WHERE lesson_id = v_lesson_id;
        DELETE FROM lesson_examples WHERE lesson_id = v_lesson_id;
        DELETE FROM lesson_exercises WHERE lesson_id = v_lesson_id;
        DELETE FROM curriculum_chunks WHERE lesson_id = v_lesson_id;

        INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published) VALUES (v_lesson_id, 'anti_corruption', 'مبادئ النزاهة', 'بناء الوطن يبدأ من رفض الغش في المدرسة والالتزام بالأمانة في كل خطوة.', 1, true);
        INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published) VALUES (v_lesson_id, 'أثر الغش في الامتحانات', 'لماذا يعتبر الغش في الامتحانات خطراً على مستقبل الوطن؟', 'لأنه يمنح شهادات لغير المستحقين، مما يؤدي إلى وجود أطباء ومهندسين ومعلمين غير مؤهلين يعرضون حياة الناس ومستقبل البلاد للخطر.', 'التعليم النزيه أساس التنمية السليمة.', 'easy', 1, true);
        INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active) VALUES (v_lesson_id, 'multiple_choice', 'ما هو المبدأ الإسلامي والوطني في التعامل مع الرشوة؟', '["محاربتها وتجريمها لأنها تضيع الحقوق والعدالة", "القبول بها لتيسير الأمور", "السكوت عنها", "تشجيعها في المعاملات"]'::jsonb, '"محاربتها وتجريمها لأنها تضيع الحقوق والعدالة"'::jsonb, 'الرشوة محرمة شرعاً ومجرمة قانوناً لما تسببه من ضياع العدالة والفساد.', 'easy', 1, true);
        INSERT INTO curriculum_chunks (lesson_id, chunk_index, content, keywords) VALUES (v_lesson_id, 1, 'الدرس: مواجهة العادات غير الصحية ومكافحة الفساد\nالأهداف: أن يستشعر الطالب خطورة العادات المضرة بالصحة والاقتصاد (كالقات والتدخين والشمة)، ويدرك وسائل محاربة الرشوة والغش.\nالمحتوى: # مواجهة العادات غير الصحية ومكافحة الفساد

## 1. أضرار العادات غير الصحية:
- **تعاطي القات والتدخين والشمة:** تؤدي إلى أمراض القلب وسرطانات الفم واللثة واضطرابات الجهاز الهضمي، واستنزاف موارد الأسرة المالية وتبديد الوقت.
- هدر المياه في زراعة القات على حساب المحاصيل الغذائية الاستراتيجية كالحبوب والفواكه.

## 2. مكافحة الفساد والغش والرشوة:
- الغش في الامتحانات يدمر التعليم ويخرج أجيالاً غير كفؤة.
- الرشوة جريمة تضيع الحقوق وتهدم مبدأ تكافؤ الفرص، وقد لعن رسول الله صلى الله عليه وسلم الراشي والمرتشي.
- واجب المواطن الإبلاغ عن الفساد ورفض التعامل مع الفاسدين وترسيخ النزاهة.', 'مكافحة الفساد, محاربة الرشوة, الغش في الامتحانات, أضرار القات والتدخين, التربية الوطنية');

    END IF;
END $$;


-- ----------------------------------------------------------
-- Grade 10 | Subject quran | Part 1 (القرآن الكريم وتفسيره)
-- ----------------------------------------------------------
DO $$
DECLARE
    v_grade_id integer;
    v_subject_id integer;
    v_grade_subject_id integer;
    v_part_id integer;
    v_unit_id integer;
    v_lesson_id integer;
    v_doc_id integer;
BEGIN
    SELECT id INTO v_grade_id FROM grades WHERE sort_order = 10;
    SELECT id INTO v_subject_id FROM subjects WHERE code = 'quran';
    
    IF v_grade_id IS NOT NULL AND v_subject_id IS NOT NULL THEN
        -- Link grade_subject
        SELECT id INTO v_grade_subject_id FROM grade_subjects WHERE grade_id = v_grade_id AND subject_id = v_subject_id;
        IF v_grade_subject_id IS NULL THEN
            INSERT INTO grade_subjects (grade_id, subject_id)
            VALUES (v_grade_id, v_subject_id)
            RETURNING id INTO v_grade_subject_id;
        END IF;

        -- Link part
        SELECT id INTO v_part_id FROM parts WHERE grade_subject_id = v_grade_subject_id AND part_number = 1;
        IF v_part_id IS NULL THEN
            INSERT INTO parts (grade_subject_id, part_number, title)
            VALUES (v_grade_subject_id, 1, 'القرآن الكريم وتفسيره')
            RETURNING id INTO v_part_id;
        ELSE
            UPDATE parts SET title = 'القرآن الكريم وتفسيره' WHERE id = v_part_id;
        END IF;

        -- Register in curriculum_documents if file provided
        IF 'holy_quran_10th.pdf' <> '' THEN
            SELECT id INTO v_doc_id FROM curriculum_documents WHERE file_url = 'بقية_المنهج/holy_quran_10th.pdf';
            IF v_doc_id IS NULL THEN
                INSERT INTO curriculum_documents (grade_id, subject_id, part_id, title, file_url, processed)
                VALUES (v_grade_id, v_subject_id, v_part_id, 'القرآن الكريم وتفسيره', 'بقية_المنهج/holy_quran_10th.pdf', true)
                RETURNING id INTO v_doc_id;
            ELSE
                UPDATE curriculum_documents SET grade_id = v_grade_id, subject_id = v_subject_id, part_id = v_part_id, processed = true WHERE id = v_doc_id;
            END IF;
        END IF;


        -- Unit 1: الوحدة الأولى: تفسير سورة الكهف
        SELECT id INTO v_unit_id FROM units WHERE part_id = v_part_id AND sort_order = 1;
        IF v_unit_id IS NULL THEN
            INSERT INTO units (part_id, title, description, sort_order, is_published)
            VALUES (v_part_id, 'الوحدة الأولى: تفسير سورة الكهف', 'دراسة مقاصد سورة الكهف، قصة الفتية أصحاب الكهف، والعبر المستفادة في الثبات على الإيمان.', 1, true)
            RETURNING id INTO v_unit_id;
        ELSE
            UPDATE units SET title = 'الوحدة الأولى: تفسير سورة الكهف', description = 'دراسة مقاصد سورة الكهف، قصة الفتية أصحاب الكهف، والعبر المستفادة في الثبات على الإيمان.', is_published = true WHERE id = v_unit_id;
        END IF;


        -- Lesson 1: قصة أصحاب الكهف والثبات على الحق
        SELECT id INTO v_lesson_id FROM lessons WHERE unit_id = v_unit_id AND sort_order = 1;
        IF v_lesson_id IS NULL THEN
            INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
            VALUES (v_unit_id, 'قصة أصحاب الكهف والثبات على الحق', 'أن يستنبط الطالب العبر الإيمانية والتربوية من لجوء الفتية المؤمنين إلى الكهف وحفظ الله لهم.', '# سورة الكهف: قصة أصحاب الكهف

## 1. التعريف بالسورة وفضلها:
سورة مكية عظيمة، ومن قرأها يوم الجمعة أضاء له من النور ما بين الجمعتين، وعصم من فتنة المسيح الدجال.

## 2. قصة الفتية المؤمنين:
- فتية آمنوا بربهم فزادهم الله هدى وربط على قلوبهم في مواجهة ملك ظالم يدعو إلى الشرك.
- أووا إلى الكهف فراراً بدينهم، فضرب الله على آذانهم سنين عدداً (ثلاثمائة سنين وازدادوا تسعاً).
- آية باهرة تدل على كمال قدرة الله على البعث والإحياء وحفظ أوليائه الصالحين.', 1, true)
            RETURNING id INTO v_lesson_id;
        ELSE
            UPDATE lessons SET title = 'قصة أصحاب الكهف والثبات على الحق', learning_objectives = 'أن يستنبط الطالب العبر الإيمانية والتربوية من لجوء الفتية المؤمنين إلى الكهف وحفظ الله لهم.', content = '# سورة الكهف: قصة أصحاب الكهف

## 1. التعريف بالسورة وفضلها:
سورة مكية عظيمة، ومن قرأها يوم الجمعة أضاء له من النور ما بين الجمعتين، وعصم من فتنة المسيح الدجال.

## 2. قصة الفتية المؤمنين:
- فتية آمنوا بربهم فزادهم الله هدى وربط على قلوبهم في مواجهة ملك ظالم يدعو إلى الشرك.
- أووا إلى الكهف فراراً بدينهم، فضرب الله على آذانهم سنين عدداً (ثلاثمائة سنين وازدادوا تسعاً).
- آية باهرة تدل على كمال قدرة الله على البعث والإحياء وحفظ أوليائه الصالحين.', is_published = true WHERE id = v_lesson_id;
        END IF;

        -- Clean child records for lesson
        DELETE FROM lesson_sections WHERE lesson_id = v_lesson_id;
        DELETE FROM lesson_examples WHERE lesson_id = v_lesson_id;
        DELETE FROM lesson_exercises WHERE lesson_id = v_lesson_id;
        DELETE FROM curriculum_chunks WHERE lesson_id = v_lesson_id;

        INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published) VALUES (v_lesson_id, 'tafsir', 'مقاصد الآيات', 'الاعتصام بالله عند الفتن واليقين بأن نصر الله قريب لأهل الحق.', 1, true);
        INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published) VALUES (v_lesson_id, 'العبرة المستفادة', 'ما الفتنة الأساسية التي تعالجها قصة أصحاب الكهف؟', 'فتنة الدين والاضطهاد العقائدي، وسبل النجاة منها بالاعتصام بالله والصحبة الصالحة.', 'القصة تبين كيف ينجي الله المتمسكين بتوحيده.', 'easy', 1, true);
        INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active) VALUES (v_lesson_id, 'multiple_choice', 'كم لبث أصحاب الكهف في كهفهم نياماً كما ذكر القرآن الكريم؟', '["ثلاثمائة سنين وازدادوا تسعاً", "مائة عام", "أربعين سنة", "سبعين عاماً"]'::jsonb, '"ثلاثمائة سنين وازدادوا تسعاً"'::jsonb, 'قال تعالى: ﴿وَلَبِثُوا فِي كَهْفِهِمْ ثَلَاثَ مِائَةٍ سِنِينَ وَازْدَادُوا تِسْعًا﴾.', 'easy', 1, true);
        INSERT INTO curriculum_chunks (lesson_id, chunk_index, content, keywords) VALUES (v_lesson_id, 1, 'الدرس: قصة أصحاب الكهف والثبات على الحق\nالأهداف: أن يستنبط الطالب العبر الإيمانية والتربوية من لجوء الفتية المؤمنين إلى الكهف وحفظ الله لهم.\nالمحتوى: # سورة الكهف: قصة أصحاب الكهف

## 1. التعريف بالسورة وفضلها:
سورة مكية عظيمة، ومن قرأها يوم الجمعة أضاء له من النور ما بين الجمعتين، وعصم من فتنة المسيح الدجال.

## 2. قصة الفتية المؤمنين:
- فتية آمنوا بربهم فزادهم الله هدى وربط على قلوبهم في مواجهة ملك ظالم يدعو إلى الشرك.
- أووا إلى الكهف فراراً بدينهم، فضرب الله على آذانهم سنين عدداً (ثلاثمائة سنين وازدادوا تسعاً).
- آية باهرة تدل على كمال قدرة الله على البعث والإحياء وحفظ أوليائه الصالحين.', 'القرآن الكريم, الصف الأول الثانوي, سورة الكهف, أصحاب الكهف, الثبات على الدين');

    END IF;
END $$;


-- ----------------------------------------------------------
-- Grade 10 | Subject eiman | Part 1 (كتاب الإيمان)
-- ----------------------------------------------------------
DO $$
DECLARE
    v_grade_id integer;
    v_subject_id integer;
    v_grade_subject_id integer;
    v_part_id integer;
    v_unit_id integer;
    v_lesson_id integer;
    v_doc_id integer;
BEGIN
    SELECT id INTO v_grade_id FROM grades WHERE sort_order = 10;
    SELECT id INTO v_subject_id FROM subjects WHERE code = 'eiman';
    
    IF v_grade_id IS NOT NULL AND v_subject_id IS NOT NULL THEN
        -- Link grade_subject
        SELECT id INTO v_grade_subject_id FROM grade_subjects WHERE grade_id = v_grade_id AND subject_id = v_subject_id;
        IF v_grade_subject_id IS NULL THEN
            INSERT INTO grade_subjects (grade_id, subject_id)
            VALUES (v_grade_id, v_subject_id)
            RETURNING id INTO v_grade_subject_id;
        END IF;

        -- Link part
        SELECT id INTO v_part_id FROM parts WHERE grade_subject_id = v_grade_subject_id AND part_number = 1;
        IF v_part_id IS NULL THEN
            INSERT INTO parts (grade_subject_id, part_number, title)
            VALUES (v_grade_subject_id, 1, 'كتاب الإيمان')
            RETURNING id INTO v_part_id;
        ELSE
            UPDATE parts SET title = 'كتاب الإيمان' WHERE id = v_part_id;
        END IF;

        -- Register in curriculum_documents if file provided
        IF 'al_eiman_10th.pdf' <> '' THEN
            SELECT id INTO v_doc_id FROM curriculum_documents WHERE file_url = 'بقية_المنهج/al_eiman_10th.pdf';
            IF v_doc_id IS NULL THEN
                INSERT INTO curriculum_documents (grade_id, subject_id, part_id, title, file_url, processed)
                VALUES (v_grade_id, v_subject_id, v_part_id, 'كتاب الإيمان', 'بقية_المنهج/al_eiman_10th.pdf', true)
                RETURNING id INTO v_doc_id;
            ELSE
                UPDATE curriculum_documents SET grade_id = v_grade_id, subject_id = v_subject_id, part_id = v_part_id, processed = true WHERE id = v_doc_id;
            END IF;
        END IF;


        -- Unit 1: الوحدة الأولى: حقيقة التوحيد وأقسامه
        SELECT id INTO v_unit_id FROM units WHERE part_id = v_part_id AND sort_order = 1;
        IF v_unit_id IS NULL THEN
            INSERT INTO units (part_id, title, description, sort_order, is_published)
            VALUES (v_part_id, 'الوحدة الأولى: حقيقة التوحيد وأقسامه', 'توحيد الربوبية والألوهية والأسماء والصفات وأثر التوحيد في تحرير العقل البشري.', 1, true)
            RETURNING id INTO v_unit_id;
        ELSE
            UPDATE units SET title = 'الوحدة الأولى: حقيقة التوحيد وأقسامه', description = 'توحيد الربوبية والألوهية والأسماء والصفات وأثر التوحيد في تحرير العقل البشري.', is_published = true WHERE id = v_unit_id;
        END IF;


        -- Lesson 1: توحيد الربوبية والألوهية وأثرهما في حياة المسلم
        SELECT id INTO v_lesson_id FROM lessons WHERE unit_id = v_unit_id AND sort_order = 1;
        IF v_lesson_id IS NULL THEN
            INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
            VALUES (v_unit_id, 'توحيد الربوبية والألوهية وأثرهما في حياة المسلم', 'أن يميز الطالب بين توحيد الربوبية وتوحيد الألوهية ويدرك أن إفراد الله بالعبادة هو غاية خلق الإنس والجن.', '# أقسام التوحيد وأثرها في السلوك

## 1. توحيد الربوبية:
هو إفراد الله تعالى بأفعاله كالخلق والرزق والإحياء والإماتة وتدبير الكون. قال تعالى: ﴿أَلَا لَهُ الْخَلْقُ وَالْأَمْرُ﴾.

## 2. توحيد الألوهية (العبادة):
هو إفراد الله تعالى بأفعال العباد، كالدعاء والصلاة والذبح والنذر والتوكل والرجاء. قال تعالى: ﴿إِيَّاكَ نَعْبُدُ وَإِيَّاكَ نَسْتَعِينُ﴾.

## 3. العلاقة بينهما:
توحيد الربوبية يستلزم توحيد الألوهية، فمن أقر بأن الله هو الخالق الرازق وحده لزمه أن لا يعبد أحداً سواه.', 1, true)
            RETURNING id INTO v_lesson_id;
        ELSE
            UPDATE lessons SET title = 'توحيد الربوبية والألوهية وأثرهما في حياة المسلم', learning_objectives = 'أن يميز الطالب بين توحيد الربوبية وتوحيد الألوهية ويدرك أن إفراد الله بالعبادة هو غاية خلق الإنس والجن.', content = '# أقسام التوحيد وأثرها في السلوك

## 1. توحيد الربوبية:
هو إفراد الله تعالى بأفعاله كالخلق والرزق والإحياء والإماتة وتدبير الكون. قال تعالى: ﴿أَلَا لَهُ الْخَلْقُ وَالْأَمْرُ﴾.

## 2. توحيد الألوهية (العبادة):
هو إفراد الله تعالى بأفعال العباد، كالدعاء والصلاة والذبح والنذر والتوكل والرجاء. قال تعالى: ﴿إِيَّاكَ نَعْبُدُ وَإِيَّاكَ نَسْتَعِينُ﴾.

## 3. العلاقة بينهما:
توحيد الربوبية يستلزم توحيد الألوهية، فمن أقر بأن الله هو الخالق الرازق وحده لزمه أن لا يعبد أحداً سواه.', is_published = true WHERE id = v_lesson_id;
        END IF;

        -- Clean child records for lesson
        DELETE FROM lesson_sections WHERE lesson_id = v_lesson_id;
        DELETE FROM lesson_examples WHERE lesson_id = v_lesson_id;
        DELETE FROM lesson_exercises WHERE lesson_id = v_lesson_id;
        DELETE FROM curriculum_chunks WHERE lesson_id = v_lesson_id;

        INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published) VALUES (v_lesson_id, 'aqeedah', 'أثر التوحيد', 'التوحيد يحرر عقل الإنسان من الخرافة وعبودية المخلوقين ويمنحه العزة والكرامة والطمأنينة.', 1, true);
        INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published) VALUES (v_lesson_id, 'التطبيق العقدي', 'هل يكفي إقرار المشركين قديماً بأن الله هو الخالق ليدخلوا في الإسلام؟ ولماذا؟', 'لا يكفي، لأنهم أقروا بتوحيد الربوبية لكنهم أشركوا في توحيد الألوهية بعبادة الأصنام والأنداد.', 'شرط الدخول في الإسلام هو النطق بالشهادتين وإفراد الله بالعبادة الخالصة.', 'medium', 1, true);
        INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active) VALUES (v_lesson_id, 'multiple_choice', 'ما هو التوحيد الذي أنكرته الأمم المشركة وبعث الرسل للدعوة إليه؟', '["توحيد الألوهية (العبادة)", "توحيد الربوبية", "توحيد الأسماء والصفات", "توحيد الخالقية"]'::jsonb, '"توحيد الألوهية (العبادة)"'::jsonb, 'توحيد الألوهية هو الذي وقع فيه الخلاف وأرسلت الرسل لإقراره: ﴿وَلَقَدْ بَعَثْنَا فِي كُلِّ أُمَّةٍ رَّسُولًا أَنِ اعْبُدُوا اللَّهَ وَاجْتَنِبُوا الطَّاغُوتَ﴾.', 'easy', 1, true);
        INSERT INTO curriculum_chunks (lesson_id, chunk_index, content, keywords) VALUES (v_lesson_id, 1, 'الدرس: توحيد الربوبية والألوهية وأثرهما في حياة المسلم\nالأهداف: أن يميز الطالب بين توحيد الربوبية وتوحيد الألوهية ويدرك أن إفراد الله بالعبادة هو غاية خلق الإنس والجن.\nالمحتوى: # أقسام التوحيد وأثرها في السلوك

## 1. توحيد الربوبية:
هو إفراد الله تعالى بأفعاله كالخلق والرزق والإحياء والإماتة وتدبير الكون. قال تعالى: ﴿أَلَا لَهُ الْخَلْقُ وَالْأَمْرُ﴾.

## 2. توحيد الألوهية (العبادة):
هو إفراد الله تعالى بأفعال العباد، كالدعاء والصلاة والذبح والنذر والتوكل والرجاء. قال تعالى: ﴿إِيَّاكَ نَعْبُدُ وَإِيَّاكَ نَسْتَعِينُ﴾.

## 3. العلاقة بينهما:
توحيد الربوبية يستلزم توحيد الألوهية، فمن أقر بأن الله هو الخالق الرازق وحده لزمه أن لا يعبد أحداً سواه.', 'كتاب الإيمان, الأول الثانوي, توحيد الربوبية, توحيد الألوهية, العقيدة الإسلامية');

    END IF;
END $$;


-- ----------------------------------------------------------
-- Grade 10 | Subject hadith | Part 1 (الحديث الشريف والتهذيب)
-- ----------------------------------------------------------
DO $$
DECLARE
    v_grade_id integer;
    v_subject_id integer;
    v_grade_subject_id integer;
    v_part_id integer;
    v_unit_id integer;
    v_lesson_id integer;
    v_doc_id integer;
BEGIN
    SELECT id INTO v_grade_id FROM grades WHERE sort_order = 10;
    SELECT id INTO v_subject_id FROM subjects WHERE code = 'hadith';
    
    IF v_grade_id IS NOT NULL AND v_subject_id IS NOT NULL THEN
        -- Link grade_subject
        SELECT id INTO v_grade_subject_id FROM grade_subjects WHERE grade_id = v_grade_id AND subject_id = v_subject_id;
        IF v_grade_subject_id IS NULL THEN
            INSERT INTO grade_subjects (grade_id, subject_id)
            VALUES (v_grade_id, v_subject_id)
            RETURNING id INTO v_grade_subject_id;
        END IF;

        -- Link part
        SELECT id INTO v_part_id FROM parts WHERE grade_subject_id = v_grade_subject_id AND part_number = 1;
        IF v_part_id IS NULL THEN
            INSERT INTO parts (grade_subject_id, part_number, title)
            VALUES (v_grade_subject_id, 1, 'الحديث الشريف والتهذيب')
            RETURNING id INTO v_part_id;
        ELSE
            UPDATE parts SET title = 'الحديث الشريف والتهذيب' WHERE id = v_part_id;
        END IF;

        -- Register in curriculum_documents if file provided
        IF 'al_hadith_fikh_10th.pdf' <> '' THEN
            SELECT id INTO v_doc_id FROM curriculum_documents WHERE file_url = 'بقية_المنهج/al_hadith_fikh_10th.pdf';
            IF v_doc_id IS NULL THEN
                INSERT INTO curriculum_documents (grade_id, subject_id, part_id, title, file_url, processed)
                VALUES (v_grade_id, v_subject_id, v_part_id, 'الحديث الشريف والتهذيب', 'بقية_المنهج/al_hadith_fikh_10th.pdf', true)
                RETURNING id INTO v_doc_id;
            ELSE
                UPDATE curriculum_documents SET grade_id = v_grade_id, subject_id = v_subject_id, part_id = v_part_id, processed = true WHERE id = v_doc_id;
            END IF;
        END IF;


        -- Unit 1: الوحدة الأولى: أحاديث الإخلاص والعلم والعمل
        SELECT id INTO v_unit_id FROM units WHERE part_id = v_part_id AND sort_order = 1;
        IF v_unit_id IS NULL THEN
            INSERT INTO units (part_id, title, description, sort_order, is_published)
            VALUES (v_part_id, 'الوحدة الأولى: أحاديث الإخلاص والعلم والعمل', 'شرح أحاديث النية في العمل وفضل طلب العلم النافع والتواضع.', 1, true)
            RETURNING id INTO v_unit_id;
        ELSE
            UPDATE units SET title = 'الوحدة الأولى: أحاديث الإخلاص والعلم والعمل', description = 'شرح أحاديث النية في العمل وفضل طلب العلم النافع والتواضع.', is_published = true WHERE id = v_unit_id;
        END IF;


        -- Lesson 1: حديث: «إنما الأعمال بالنيات» وأهميته في الشريعة
        SELECT id INTO v_lesson_id FROM lessons WHERE unit_id = v_unit_id AND sort_order = 1;
        IF v_lesson_id IS NULL THEN
            INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
            VALUES (v_unit_id, 'حديث: «إنما الأعمال بالنيات» وأهميته في الشريعة', 'أن يشرح الطالب الحديث الشريف ويدرك شروط قبول العمل الصالح وتصحيح المقاصد.', '# حديث إنما الأعمال بالنيات

عن أمير المؤمنين عمر بن الخطاب رضي الله عنه قال: سمعت رسول الله صلى الله عليه وسلم يقول:
«إِنَّمَا الأَعْمَالُ بِالنِّيَّاتِ، وَإِنَّمَا لِكُلِّ امْرِئٍ مَا نَوَى، فَمَنْ كَانَتْ هِجْرَتُهُ إِلَى اللَّهِ وَرَسُولِهِ فَهِجْرَتُهُ إِلَى اللَّهِ وَرَسُولِهِ، وَمَنْ كَانَتْ هِجْرَتُهُ لِدُنْيَا يُصِيبُهَا أَوِ امْرَأَةٍ يَنْكِحُهَا فَهِجْرَتُهُ إِلَى مَا هَاجَرَ إِلَيْهِ».

## 1. منزلة الحديث:
قال العلماء: هذا الحديث ثلث العلم ويدخل في سبعين باباً من الفقه، لأن مدار الدين على القلب والنية.

## 2. فوائد الحديث:
1. العمل الصالح لا يقبل إلا بشرطين: الإخلاص لله تعالى، والمتابعة لسنة النبي صلى الله عليه وسلم.
2. النية الصالحة تحول العادات المباحة (كالأكل والنوم والدراسة) إلى عبادات وطاعات يثاب عليها المسلم.', 1, true)
            RETURNING id INTO v_lesson_id;
        ELSE
            UPDATE lessons SET title = 'حديث: «إنما الأعمال بالنيات» وأهميته في الشريعة', learning_objectives = 'أن يشرح الطالب الحديث الشريف ويدرك شروط قبول العمل الصالح وتصحيح المقاصد.', content = '# حديث إنما الأعمال بالنيات

عن أمير المؤمنين عمر بن الخطاب رضي الله عنه قال: سمعت رسول الله صلى الله عليه وسلم يقول:
«إِنَّمَا الأَعْمَالُ بِالنِّيَّاتِ، وَإِنَّمَا لِكُلِّ امْرِئٍ مَا نَوَى، فَمَنْ كَانَتْ هِجْرَتُهُ إِلَى اللَّهِ وَرَسُولِهِ فَهِجْرَتُهُ إِلَى اللَّهِ وَرَسُولِهِ، وَمَنْ كَانَتْ هِجْرَتُهُ لِدُنْيَا يُصِيبُهَا أَوِ امْرَأَةٍ يَنْكِحُهَا فَهِجْرَتُهُ إِلَى مَا هَاجَرَ إِلَيْهِ».

## 1. منزلة الحديث:
قال العلماء: هذا الحديث ثلث العلم ويدخل في سبعين باباً من الفقه، لأن مدار الدين على القلب والنية.

## 2. فوائد الحديث:
1. العمل الصالح لا يقبل إلا بشرطين: الإخلاص لله تعالى، والمتابعة لسنة النبي صلى الله عليه وسلم.
2. النية الصالحة تحول العادات المباحة (كالأكل والنوم والدراسة) إلى عبادات وطاعات يثاب عليها المسلم.', is_published = true WHERE id = v_lesson_id;
        END IF;

        -- Clean child records for lesson
        DELETE FROM lesson_sections WHERE lesson_id = v_lesson_id;
        DELETE FROM lesson_examples WHERE lesson_id = v_lesson_id;
        DELETE FROM lesson_exercises WHERE lesson_id = v_lesson_id;
        DELETE FROM curriculum_chunks WHERE lesson_id = v_lesson_id;

        INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published) VALUES (v_lesson_id, 'hadith_study', 'شروط قبول العمل', 'الإخلاص في النية والمتابعة لهدي المصطفى صلى الله عليه وسلم.', 1, true);
        INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published) VALUES (v_lesson_id, 'تحويل العادة لعبادة', 'كيف يتحول نوم الطالب أو أكله إلى طاعة يثاب عليها؟', 'إذا نوى بنومه وأكله التقوي على طاعة الله وبر والديه وتحصيل العلم النافع لخدمة أسرته ووطنه.', 'النية تجارة العلماء بها تتضاعف الحسنات.', 'easy', 1, true);
        INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active) VALUES (v_lesson_id, 'multiple_choice', 'ما هما الشرطان الأساسيان لقبول أي عمل صالح عند الله تعالى؟', '["الإخلاص ومتابعة السنة النبوية", "كثرة العمل والشهرة", "الجهد البدني والمالي", "رضا الناس واستحسانهم"]'::jsonb, '"الإخلاص ومتابعة السنة النبوية"'::jsonb, 'لا يقبل الله من العمل إلا ما كان خالصاً له وصواباً على هدي النبي صلى الله عليه وسلم.', 'easy', 1, true);
        INSERT INTO curriculum_chunks (lesson_id, chunk_index, content, keywords) VALUES (v_lesson_id, 1, 'الدرس: حديث: «إنما الأعمال بالنيات» وأهميته في الشريعة\nالأهداف: أن يشرح الطالب الحديث الشريف ويدرك شروط قبول العمل الصالح وتصحيح المقاصد.\nالمحتوى: # حديث إنما الأعمال بالنيات

عن أمير المؤمنين عمر بن الخطاب رضي الله عنه قال: سمعت رسول الله صلى الله عليه وسلم يقول:
«إِنَّمَا الأَعْمَالُ بِالنِّيَّاتِ، وَإِنَّمَا لِكُلِّ امْرِئٍ مَا نَوَى، فَمَنْ كَانَتْ هِجْرَتُهُ إِلَى اللَّهِ وَرَسُولِهِ فَهِجْرَتُهُ إِلَى اللَّهِ وَرَسُولِهِ، وَمَنْ كَانَتْ هِجْرَتُهُ لِدُنْيَا يُصِيبُهَا أَوِ امْرَأَةٍ يَنْكِحُهَا فَهِجْرَتُهُ إِلَى مَا هَاجَرَ إِلَيْهِ».

## 1. منزلة الحديث:
قال العلماء: هذا الحديث ثلث العلم ويدخل في سبعين باباً من الفقه، لأن مدار الدين على القلب والنية.

## 2. فوائد الحديث:
1. العمل الصالح لا يقبل إلا بشرطين: الإخلاص لله تعالى، والمتابعة لسنة النبي صلى الله عليه وسلم.
2. النية الصالحة تحول العادات المباحة (كالأكل والنوم والدراسة) إلى عبادات وطاعات يثاب عليها المسلم.', 'الحديث الشريف, إنما الأعمال بالنيات, الأول الثانوي, الإخلاص, عمر بن الخطاب');

    END IF;
END $$;


-- ----------------------------------------------------------
-- Grade 10 | Subject sira | Part 1 (السيرة النبوية)
-- ----------------------------------------------------------
DO $$
DECLARE
    v_grade_id integer;
    v_subject_id integer;
    v_grade_subject_id integer;
    v_part_id integer;
    v_unit_id integer;
    v_lesson_id integer;
    v_doc_id integer;
BEGIN
    SELECT id INTO v_grade_id FROM grades WHERE sort_order = 10;
    SELECT id INTO v_subject_id FROM subjects WHERE code = 'sira';
    
    IF v_grade_id IS NOT NULL AND v_subject_id IS NOT NULL THEN
        -- Link grade_subject
        SELECT id INTO v_grade_subject_id FROM grade_subjects WHERE grade_id = v_grade_id AND subject_id = v_subject_id;
        IF v_grade_subject_id IS NULL THEN
            INSERT INTO grade_subjects (grade_id, subject_id)
            VALUES (v_grade_id, v_subject_id)
            RETURNING id INTO v_grade_subject_id;
        END IF;

        -- Link part
        SELECT id INTO v_part_id FROM parts WHERE grade_subject_id = v_grade_subject_id AND part_number = 1;
        IF v_part_id IS NULL THEN
            INSERT INTO parts (grade_subject_id, part_number, title)
            VALUES (v_grade_subject_id, 1, 'السيرة النبوية')
            RETURNING id INTO v_part_id;
        ELSE
            UPDATE parts SET title = 'السيرة النبوية' WHERE id = v_part_id;
        END IF;

        -- Register in curriculum_documents if file provided
        IF 'al_sira_10th.pdf' <> '' THEN
            SELECT id INTO v_doc_id FROM curriculum_documents WHERE file_url = 'بقية_المنهج/al_sira_10th.pdf';
            IF v_doc_id IS NULL THEN
                INSERT INTO curriculum_documents (grade_id, subject_id, part_id, title, file_url, processed)
                VALUES (v_grade_id, v_subject_id, v_part_id, 'السيرة النبوية', 'بقية_المنهج/al_sira_10th.pdf', true)
                RETURNING id INTO v_doc_id;
            ELSE
                UPDATE curriculum_documents SET grade_id = v_grade_id, subject_id = v_subject_id, part_id = v_part_id, processed = true WHERE id = v_doc_id;
            END IF;
        END IF;


        -- Unit 1: الوحدة الأولى: الهجرة النبوية وبناء المجتمع المدني
        SELECT id INTO v_unit_id FROM units WHERE part_id = v_part_id AND sort_order = 1;
        IF v_unit_id IS NULL THEN
            INSERT INTO units (part_id, title, description, sort_order, is_published)
            VALUES (v_part_id, 'الوحدة الأولى: الهجرة النبوية وبناء المجتمع المدني', 'أحداث الهجرة النبوية المباركة، وثيقة المدينة، وأسس الدولة الإسلامية الأولى.', 1, true)
            RETURNING id INTO v_unit_id;
        ELSE
            UPDATE units SET title = 'الوحدة الأولى: الهجرة النبوية وبناء المجتمع المدني', description = 'أحداث الهجرة النبوية المباركة، وثيقة المدينة، وأسس الدولة الإسلامية الأولى.', is_published = true WHERE id = v_unit_id;
        END IF;


        -- Lesson 1: أركان بناء الدولة الإسلامية في المدينة المنورة
        SELECT id INTO v_lesson_id FROM lessons WHERE unit_id = v_unit_id AND sort_order = 1;
        IF v_lesson_id IS NULL THEN
            INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
            VALUES (v_unit_id, 'أركان بناء الدولة الإسلامية في المدينة المنورة', 'أن يحلل الطالب الخطوات النبوية الاستراتيجية الثلاث: بناء المسجد، المؤاخاة، وإصدار وثيقة المدينة.', '# أركان بناء الدولة الإسلامية في المدينة

فور وصول النبي صلى الله عليه وسلم إلى المدينة المنورة، قام بثلاث خطوات تاريخية أسست لدولة قوية:

## 1. بناء المسجد النبوي الشريف:
لم يكن المسجد مجرد مكان للصلاة، بل كان مقراً للقيادة ومجلس شورى للأمة وجامعة للتعليم ومنطلقاً للعلاقات الدبلوماسية.

## 2. المؤاخاة بين المهاجرين والأنصار:
أعظم تجربة تلاحم اجتماعي في التاريخ، حيث آخى النبي بين المهاجرين الذين تركوا أموالهم وديارهم وبين الأنصار الذين قاسموا إخوانهم الأموال والمساكن في إيثار منقطع النظير.

## 3. وثيقة المدينة (الدستور الأول):
أول دستور مكتوب في العالم ينظم حقوق المواطنة، وحرية الاعتقاد والتعايش السلمي، والدفاع المشترك عن المدينة.', 1, true)
            RETURNING id INTO v_lesson_id;
        ELSE
            UPDATE lessons SET title = 'أركان بناء الدولة الإسلامية في المدينة المنورة', learning_objectives = 'أن يحلل الطالب الخطوات النبوية الاستراتيجية الثلاث: بناء المسجد، المؤاخاة، وإصدار وثيقة المدينة.', content = '# أركان بناء الدولة الإسلامية في المدينة

فور وصول النبي صلى الله عليه وسلم إلى المدينة المنورة، قام بثلاث خطوات تاريخية أسست لدولة قوية:

## 1. بناء المسجد النبوي الشريف:
لم يكن المسجد مجرد مكان للصلاة، بل كان مقراً للقيادة ومجلس شورى للأمة وجامعة للتعليم ومنطلقاً للعلاقات الدبلوماسية.

## 2. المؤاخاة بين المهاجرين والأنصار:
أعظم تجربة تلاحم اجتماعي في التاريخ، حيث آخى النبي بين المهاجرين الذين تركوا أموالهم وديارهم وبين الأنصار الذين قاسموا إخوانهم الأموال والمساكن في إيثار منقطع النظير.

## 3. وثيقة المدينة (الدستور الأول):
أول دستور مكتوب في العالم ينظم حقوق المواطنة، وحرية الاعتقاد والتعايش السلمي، والدفاع المشترك عن المدينة.', is_published = true WHERE id = v_lesson_id;
        END IF;

        -- Clean child records for lesson
        DELETE FROM lesson_sections WHERE lesson_id = v_lesson_id;
        DELETE FROM lesson_examples WHERE lesson_id = v_lesson_id;
        DELETE FROM lesson_exercises WHERE lesson_id = v_lesson_id;
        DELETE FROM curriculum_chunks WHERE lesson_id = v_lesson_id;

        INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published) VALUES (v_lesson_id, 'civil_state', 'وثيقة المدينة والمواطنة', 'أقرت الوثيقة مبدأ العدالة وسيادة القانون وحماية غير المسلمين والمسؤولية التضامنية.', 1, true);
        INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published) VALUES (v_lesson_id, 'التحليل الاستراتيجي', 'لماذا بدأ النبي صلى الله عليه وسلم ببناء المسجد قبل أي خطوة أخرى؟', 'لأن المسجد هو مركز توحيد القلوب وبناء الروح والهوية الإيمانية ومنطلق جميع الأنشطة الروحية والتعليمية والسياسية للدولة الجديدة.', 'المسجد كان الركيزة الروحية والمؤسسية للدولة.', 'easy', 1, true);
        INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active) VALUES (v_lesson_id, 'multiple_choice', 'ما هي الوثيقة التاريخية التي وضعها النبي صلى الله عليه وسلم في المدينة لتنظيم حقوق المواطنة والتعايش السلمي؟', '["وثيقة المدينة المنورة", "صلح الحديبية", "بيعة العقبة الثانية", "خطبة حجة الوداع"]'::jsonb, '"وثيقة المدينة المنورة"'::jsonb, 'وثيقة المدينة تعتبر أول دستور للمواطنة والتعايش وحماية الحقوق في الإسلام.', 'easy', 1, true);
        INSERT INTO curriculum_chunks (lesson_id, chunk_index, content, keywords) VALUES (v_lesson_id, 1, 'الدرس: أركان بناء الدولة الإسلامية في المدينة المنورة\nالأهداف: أن يحلل الطالب الخطوات النبوية الاستراتيجية الثلاث: بناء المسجد، المؤاخاة، وإصدار وثيقة المدينة.\nالمحتوى: # أركان بناء الدولة الإسلامية في المدينة

فور وصول النبي صلى الله عليه وسلم إلى المدينة المنورة، قام بثلاث خطوات تاريخية أسست لدولة قوية:

## 1. بناء المسجد النبوي الشريف:
لم يكن المسجد مجرد مكان للصلاة، بل كان مقراً للقيادة ومجلس شورى للأمة وجامعة للتعليم ومنطلقاً للعلاقات الدبلوماسية.

## 2. المؤاخاة بين المهاجرين والأنصار:
أعظم تجربة تلاحم اجتماعي في التاريخ، حيث آخى النبي بين المهاجرين الذين تركوا أموالهم وديارهم وبين الأنصار الذين قاسموا إخوانهم الأموال والمساكن في إيثار منقطع النظير.

## 3. وثيقة المدينة (الدستور الأول):
أول دستور مكتوب في العالم ينظم حقوق المواطنة، وحرية الاعتقاد والتعايش السلمي، والدفاع المشترك عن المدينة.', 'السيرة النبوية, الأول الثانوي, الهجرة النبوية, وثيقة المدينة, المؤاخاة, بناء المسجد');

    END IF;
END $$;


-- ----------------------------------------------------------
-- Grade 11 | Subject quran | Part 1 (القرآن الكريم وتفسيره - الجزء الأول)
-- ----------------------------------------------------------
DO $$
DECLARE
    v_grade_id integer;
    v_subject_id integer;
    v_grade_subject_id integer;
    v_part_id integer;
    v_unit_id integer;
    v_lesson_id integer;
    v_doc_id integer;
BEGIN
    SELECT id INTO v_grade_id FROM grades WHERE sort_order = 11;
    SELECT id INTO v_subject_id FROM subjects WHERE code = 'quran';
    
    IF v_grade_id IS NOT NULL AND v_subject_id IS NOT NULL THEN
        -- Link grade_subject
        SELECT id INTO v_grade_subject_id FROM grade_subjects WHERE grade_id = v_grade_id AND subject_id = v_subject_id;
        IF v_grade_subject_id IS NULL THEN
            INSERT INTO grade_subjects (grade_id, subject_id)
            VALUES (v_grade_id, v_subject_id)
            RETURNING id INTO v_grade_subject_id;
        END IF;

        -- Link part
        SELECT id INTO v_part_id FROM parts WHERE grade_subject_id = v_grade_subject_id AND part_number = 1;
        IF v_part_id IS NULL THEN
            INSERT INTO parts (grade_subject_id, part_number, title)
            VALUES (v_grade_subject_id, 1, 'القرآن الكريم وتفسيره - الجزء الأول')
            RETURNING id INTO v_part_id;
        ELSE
            UPDATE parts SET title = 'القرآن الكريم وتفسيره - الجزء الأول' WHERE id = v_part_id;
        END IF;

        -- Register in curriculum_documents if file provided
        IF 'holy_quran_part1_11th.pdf' <> '' THEN
            SELECT id INTO v_doc_id FROM curriculum_documents WHERE file_url = 'بقية_المنهج/holy_quran_part1_11th.pdf';
            IF v_doc_id IS NULL THEN
                INSERT INTO curriculum_documents (grade_id, subject_id, part_id, title, file_url, processed)
                VALUES (v_grade_id, v_subject_id, v_part_id, 'القرآن الكريم وتفسيره - الجزء الأول', 'بقية_المنهج/holy_quran_part1_11th.pdf', true)
                RETURNING id INTO v_doc_id;
            ELSE
                UPDATE curriculum_documents SET grade_id = v_grade_id, subject_id = v_subject_id, part_id = v_part_id, processed = true WHERE id = v_doc_id;
            END IF;
        END IF;


        -- Unit 1: الوحدة الأولى: تفسير سورة الأنعام
        SELECT id INTO v_unit_id FROM units WHERE part_id = v_part_id AND sort_order = 1;
        IF v_unit_id IS NULL THEN
            INSERT INTO units (part_id, title, description, sort_order, is_published)
            VALUES (v_part_id, 'الوحدة الأولى: تفسير سورة الأنعام', 'دلائل التوحيد الكونية في سورة الأنعام ومحاجة إبراهيم لقومه بالبرهان العقلي.', 1, true)
            RETURNING id INTO v_unit_id;
        ELSE
            UPDATE units SET title = 'الوحدة الأولى: تفسير سورة الأنعام', description = 'دلائل التوحيد الكونية في سورة الأنعام ومحاجة إبراهيم لقومه بالبرهان العقلي.', is_published = true WHERE id = v_unit_id;
        END IF;


        -- Lesson 1: البرهان العقلي في دعوة إبراهيم عليه السلام
        SELECT id INTO v_lesson_id FROM lessons WHERE unit_id = v_unit_id AND sort_order = 1;
        IF v_lesson_id IS NULL THEN
            INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
            VALUES (v_unit_id, 'البرهان العقلي في دعوة إبراهيم عليه السلام', 'أن يتعرف الطالب على منهج القرآن في الاستدلال العقلي على وحدانية الله من خلال مسار تأمل إبراهيم في الكواكب والشمس والقمر.', '# دلائل التوحيد في سورة الأنعام ومحاجة إبراهيم

تتميز سورة الأنعام بتقرير عقيدة التوحيد ودحض الشرك بالحجة العقلية والبرهان الفطري. قال تعالى واصفاً محاجة إبراهيم عليه السلام لقومه:
﴿فَلَمَّا جَنَّ عَلَيْهِ اللَّيْلُ رَأَىٰ كَوْكَبًا ۖ قَالَ هَٰذَا رَبِّي ۖ فَلَمَّا أَفَلَ قَالَ لَا أُحِبُّ الْآفِلِينَ﴾.

## منهج الاستدلال:
1. التدرج مع الخصم لإقامة الحجة.
2. إثبات أن المتغير والآفل لا يصلح أن يكون إلهاً خالقاً.
3. إعلان التوحيد الخالص: ﴿إِنِّي وَجَّهْتُ وَجْهِيَ لِلَّذِي فَطَرَ اللَّهَ مَاوَاتِ وَالْأَرْضَ حَنِيفًا ۖ وَمَا أَنَا مِنَ الْمُشْرِكِينَ﴾.', 1, true)
            RETURNING id INTO v_lesson_id;
        ELSE
            UPDATE lessons SET title = 'البرهان العقلي في دعوة إبراهيم عليه السلام', learning_objectives = 'أن يتعرف الطالب على منهج القرآن في الاستدلال العقلي على وحدانية الله من خلال مسار تأمل إبراهيم في الكواكب والشمس والقمر.', content = '# دلائل التوحيد في سورة الأنعام ومحاجة إبراهيم

تتميز سورة الأنعام بتقرير عقيدة التوحيد ودحض الشرك بالحجة العقلية والبرهان الفطري. قال تعالى واصفاً محاجة إبراهيم عليه السلام لقومه:
﴿فَلَمَّا جَنَّ عَلَيْهِ اللَّيْلُ رَأَىٰ كَوْكَبًا ۖ قَالَ هَٰذَا رَبِّي ۖ فَلَمَّا أَفَلَ قَالَ لَا أُحِبُّ الْآفِلِينَ﴾.

## منهج الاستدلال:
1. التدرج مع الخصم لإقامة الحجة.
2. إثبات أن المتغير والآفل لا يصلح أن يكون إلهاً خالقاً.
3. إعلان التوحيد الخالص: ﴿إِنِّي وَجَّهْتُ وَجْهِيَ لِلَّذِي فَطَرَ اللَّهَ مَاوَاتِ وَالْأَرْضَ حَنِيفًا ۖ وَمَا أَنَا مِنَ الْمُشْرِكِينَ﴾.', is_published = true WHERE id = v_lesson_id;
        END IF;

        -- Clean child records for lesson
        DELETE FROM lesson_sections WHERE lesson_id = v_lesson_id;
        DELETE FROM lesson_examples WHERE lesson_id = v_lesson_id;
        DELETE FROM lesson_exercises WHERE lesson_id = v_lesson_id;
        DELETE FROM curriculum_chunks WHERE lesson_id = v_lesson_id;

        INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published) VALUES (v_lesson_id, 'tafsir', 'العقل والإيمان', 'الإسلام يدعو للتأمل والتفكر في نواميس الكون واستخدام العقل لإدراك الخالق سبحانه.', 1, true);
        INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published) VALUES (v_lesson_id, 'دلالة الأفول', 'لماذا استدل إبراهيم بأفول الكواكب والقمر على بطلان ألوهيتها؟', 'لأن الأفول والغياب دليل على النقص والخضوع لنظام وقوانين حركة سابقة وضعها الخالق القادر، والإله الحقيقي لا يغيب ولا يطرأ عليه النقص والزوال.', 'الاستدلال الحسي والمنطقي على الوحدانية.', 'medium', 1, true);
        INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active) VALUES (v_lesson_id, 'multiple_choice', 'ما الحجة المنطقية التي أسقط بها إبراهيم عليه السلام ألوهية الأجرام السماوية؟', '["أنها آفلة وتغيب وتخضع للزوال والنقص", "أنها بعيدة عن الأرض", "أنها صامتة لا تتكلم", "أنها باردة في الشتاء"]'::jsonb, '"أنها آفلة وتغيب وتخضع للزوال والنقص"'::jsonb, 'قوله: ﴿قَالَ لَا أُحِبُّ الْآفِلِينَ﴾ دليل منطقي قاطع على أن المتغير الحادث لا يكون إلهاً.', 'easy', 1, true);
        INSERT INTO curriculum_chunks (lesson_id, chunk_index, content, keywords) VALUES (v_lesson_id, 1, 'الدرس: البرهان العقلي في دعوة إبراهيم عليه السلام\nالأهداف: أن يتعرف الطالب على منهج القرآن في الاستدلال العقلي على وحدانية الله من خلال مسار تأمل إبراهيم في الكواكب والشمس والقمر.\nالمحتوى: # دلائل التوحيد في سورة الأنعام ومحاجة إبراهيم

تتميز سورة الأنعام بتقرير عقيدة التوحيد ودحض الشرك بالحجة العقلية والبرهان الفطري. قال تعالى واصفاً محاجة إبراهيم عليه السلام لقومه:
﴿فَلَمَّا جَنَّ عَلَيْهِ اللَّيْلُ رَأَىٰ كَوْكَبًا ۖ قَالَ هَٰذَا رَبِّي ۖ فَلَمَّا أَفَلَ قَالَ لَا أُحِبُّ الْآفِلِينَ﴾.

## منهج الاستدلال:
1. التدرج مع الخصم لإقامة الحجة.
2. إثبات أن المتغير والآفل لا يصلح أن يكون إلهاً خالقاً.
3. إعلان التوحيد الخالص: ﴿إِنِّي وَجَّهْتُ وَجْهِيَ لِلَّذِي فَطَرَ اللَّهَ مَاوَاتِ وَالْأَرْضَ حَنِيفًا ۖ وَمَا أَنَا مِنَ الْمُشْرِكِينَ﴾.', 'القرآن الكريم, الثاني الثانوي علمي, سورة الأنعام, قصة إبراهيم, البرهان العقلي');

    END IF;
END $$;


-- ----------------------------------------------------------
-- Grade 11 | Subject nahw | Part 1 (النحو والصرف - الجزء الأول)
-- ----------------------------------------------------------
DO $$
DECLARE
    v_grade_id integer;
    v_subject_id integer;
    v_grade_subject_id integer;
    v_part_id integer;
    v_unit_id integer;
    v_lesson_id integer;
    v_doc_id integer;
BEGIN
    SELECT id INTO v_grade_id FROM grades WHERE sort_order = 11;
    SELECT id INTO v_subject_id FROM subjects WHERE code = 'nahw';
    
    IF v_grade_id IS NOT NULL AND v_subject_id IS NOT NULL THEN
        -- Link grade_subject
        SELECT id INTO v_grade_subject_id FROM grade_subjects WHERE grade_id = v_grade_id AND subject_id = v_subject_id;
        IF v_grade_subject_id IS NULL THEN
            INSERT INTO grade_subjects (grade_id, subject_id)
            VALUES (v_grade_id, v_subject_id)
            RETURNING id INTO v_grade_subject_id;
        END IF;

        -- Link part
        SELECT id INTO v_part_id FROM parts WHERE grade_subject_id = v_grade_subject_id AND part_number = 1;
        IF v_part_id IS NULL THEN
            INSERT INTO parts (grade_subject_id, part_number, title)
            VALUES (v_grade_subject_id, 1, 'النحو والصرف - الجزء الأول')
            RETURNING id INTO v_part_id;
        ELSE
            UPDATE parts SET title = 'النحو والصرف - الجزء الأول' WHERE id = v_part_id;
        END IF;

        -- Register in curriculum_documents if file provided
        IF 'nahw_part1_11th.pdf' <> '' THEN
            SELECT id INTO v_doc_id FROM curriculum_documents WHERE file_url = 'بقية_المنهج/nahw_part1_11th.pdf';
            IF v_doc_id IS NULL THEN
                INSERT INTO curriculum_documents (grade_id, subject_id, part_id, title, file_url, processed)
                VALUES (v_grade_id, v_subject_id, v_part_id, 'النحو والصرف - الجزء الأول', 'بقية_المنهج/nahw_part1_11th.pdf', true)
                RETURNING id INTO v_doc_id;
            ELSE
                UPDATE curriculum_documents SET grade_id = v_grade_id, subject_id = v_subject_id, part_id = v_part_id, processed = true WHERE id = v_doc_id;
            END IF;
        END IF;


        -- Unit 1: الوحدة الأولى: الجملة الاسمية ونواسخها
        SELECT id INTO v_unit_id FROM units WHERE part_id = v_part_id AND sort_order = 1;
        IF v_unit_id IS NULL THEN
            INSERT INTO units (part_id, title, description, sort_order, is_published)
            VALUES (v_part_id, 'الوحدة الأولى: الجملة الاسمية ونواسخها', 'أحكام المبتدأ والخبر وكان وأخواتها وكاد وأخواتها وإن وأخواتها.', 1, true)
            RETURNING id INTO v_unit_id;
        ELSE
            UPDATE units SET title = 'الوحدة الأولى: الجملة الاسمية ونواسخها', description = 'أحكام المبتدأ والخبر وكان وأخواتها وكاد وأخواتها وإن وأخواتها.', is_published = true WHERE id = v_unit_id;
        END IF;


        -- Lesson 1: المبتدأ والخبر وأحكام تقديمهما وتأخيرهما
        SELECT id INTO v_lesson_id FROM lessons WHERE unit_id = v_unit_id AND sort_order = 1;
        IF v_lesson_id IS NULL THEN
            INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
            VALUES (v_unit_id, 'المبتدأ والخبر وأحكام تقديمهما وتأخيرهما', 'أن يتعرف الطالب على صور المبتدأ والخبر، وحالات وجوب تقديم الخبر على المبتدأ وجوازه.', '# المبتدأ والخبر وأحكام التقديم والتأخير

## 1. الأصل:
الأصل أن يتقدم المبتدأ ويتأخر الخبر، مثل: «العلمُ نورٌ».

## 2. حالات وجوب تقديم الخبر على المبتدأ:
1. إذا كان المبتدأ نكرة غير مخصصة والخبر شبه جملة، مثل: «**في الدارِ** رجلٌ».
2. إذا كان الخبر من أسماء الصدارة كألفاظ الاستفهام، مثل: «**أينَ** كتابُك؟».
3. إذا اتصل بالمبتدأ ضمير يعود على جزء من الخبر، مثل: «**في الحديقةِ** حارسُها» (حتى لا يعود الضمير على متأخر لفظاً ورتبة).
4. إذا كان الخبر محصوراً في المبتدأ بـ (إنما) أو (إلا)، مثل: «إنما **في الفصلِ** معلمُك».

## 3. حالات وجوب تقديم المبتدأ:
1. إذا كان المبتدأ من أسماء الصدارة (مثل أسماء الشرط والاستفهام: «مَن يجتهد ينجح»).
2. إذا تساوى المبتدأ والخبر في التعريف والتنكير وخيف اللبس (مثل: «صديقي أخي»).', 1, true)
            RETURNING id INTO v_lesson_id;
        ELSE
            UPDATE lessons SET title = 'المبتدأ والخبر وأحكام تقديمهما وتأخيرهما', learning_objectives = 'أن يتعرف الطالب على صور المبتدأ والخبر، وحالات وجوب تقديم الخبر على المبتدأ وجوازه.', content = '# المبتدأ والخبر وأحكام التقديم والتأخير

## 1. الأصل:
الأصل أن يتقدم المبتدأ ويتأخر الخبر، مثل: «العلمُ نورٌ».

## 2. حالات وجوب تقديم الخبر على المبتدأ:
1. إذا كان المبتدأ نكرة غير مخصصة والخبر شبه جملة، مثل: «**في الدارِ** رجلٌ».
2. إذا كان الخبر من أسماء الصدارة كألفاظ الاستفهام، مثل: «**أينَ** كتابُك؟».
3. إذا اتصل بالمبتدأ ضمير يعود على جزء من الخبر، مثل: «**في الحديقةِ** حارسُها» (حتى لا يعود الضمير على متأخر لفظاً ورتبة).
4. إذا كان الخبر محصوراً في المبتدأ بـ (إنما) أو (إلا)، مثل: «إنما **في الفصلِ** معلمُك».

## 3. حالات وجوب تقديم المبتدأ:
1. إذا كان المبتدأ من أسماء الصدارة (مثل أسماء الشرط والاستفهام: «مَن يجتهد ينجح»).
2. إذا تساوى المبتدأ والخبر في التعريف والتنكير وخيف اللبس (مثل: «صديقي أخي»).', is_published = true WHERE id = v_lesson_id;
        END IF;

        -- Clean child records for lesson
        DELETE FROM lesson_sections WHERE lesson_id = v_lesson_id;
        DELETE FROM lesson_examples WHERE lesson_id = v_lesson_id;
        DELETE FROM lesson_exercises WHERE lesson_id = v_lesson_id;
        DELETE FROM curriculum_chunks WHERE lesson_id = v_lesson_id;

        INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published) VALUES (v_lesson_id, 'grammar_rule', 'وجوب تقديم الخبر', 'يتقدم الخبر وجوباً لدواعٍ بلاغية ونحوية تمنع اللبس وتحفظ اتساق الكلام العربي.', 1, true);
        INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published) VALUES (v_lesson_id, 'تعليل التقديم', 'علل وجوب تقديم الخبر في جملة: «للمحسنِ إحسانُهُ».', 'لأن المبتدأ (إحسانُه) اتصل به ضمير (الهاء) يعود على شيء في الخبر (للمحسنِ)، ولا يجوز في العربية أن يعود الضمير على متأخر لفظاً ورتبة.', 'قاعدة نحوية مطردة لمنع عود الضمير على متأخر.', 'medium', 1, true);
        INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active) VALUES (v_lesson_id, 'multiple_choice', 'ما حكم تقديم الخبر في جملة: «متى السفرُ؟» ولماذا؟', '["واجب لأن الخبر من أسماء الصدارة (اسم استفهام)", "جائز", "ممتنع", "مكروه"]'::jsonb, '"واجب لأن الخبر من أسماء الصدارة (اسم استفهام)"'::jsonb, 'أسماء الاستفهام لها الصدارة في الكلام فيجب تقديمها إذا وقعت خبراً.', 'easy', 1, true);
        INSERT INTO curriculum_chunks (lesson_id, chunk_index, content, keywords) VALUES (v_lesson_id, 1, 'الدرس: المبتدأ والخبر وأحكام تقديمهما وتأخيرهما\nالأهداف: أن يتعرف الطالب على صور المبتدأ والخبر، وحالات وجوب تقديم الخبر على المبتدأ وجوازه.\nالمحتوى: # المبتدأ والخبر وأحكام التقديم والتأخير

## 1. الأصل:
الأصل أن يتقدم المبتدأ ويتأخر الخبر، مثل: «العلمُ نورٌ».

## 2. حالات وجوب تقديم الخبر على المبتدأ:
1. إذا كان المبتدأ نكرة غير مخصصة والخبر شبه جملة، مثل: «**في الدارِ** رجلٌ».
2. إذا كان الخبر من أسماء الصدارة كألفاظ الاستفهام، مثل: «**أينَ** كتابُك؟».
3. إذا اتصل بالمبتدأ ضمير يعود على جزء من الخبر، مثل: «**في الحديقةِ** حارسُها» (حتى لا يعود الضمير على متأخر لفظاً ورتبة).
4. إذا كان الخبر محصوراً في المبتدأ بـ (إنما) أو (إلا)، مثل: «إنما **في الفصلِ** معلمُك».

## 3. حالات وجوب تقديم المبتدأ:
1. إذا كان المبتدأ من أسماء الصدارة (مثل أسماء الشرط والاستفهام: «مَن يجتهد ينجح»).
2. إذا تساوى المبتدأ والخبر في التعريف والتنكير وخيف اللبس (مثل: «صديقي أخي»).', 'النحو والصرف, الثاني الثانوي علمي, المبتدأ والخبر, وجوب تقديم الخبر, أسماء الصدارة');

    END IF;
END $$;


-- ----------------------------------------------------------
-- Grade 11 | Subject nosos | Part 1 (الأدب والنصوص - الجزء الأول)
-- ----------------------------------------------------------
DO $$
DECLARE
    v_grade_id integer;
    v_subject_id integer;
    v_grade_subject_id integer;
    v_part_id integer;
    v_unit_id integer;
    v_lesson_id integer;
    v_doc_id integer;
BEGIN
    SELECT id INTO v_grade_id FROM grades WHERE sort_order = 11;
    SELECT id INTO v_subject_id FROM subjects WHERE code = 'nosos';
    
    IF v_grade_id IS NOT NULL AND v_subject_id IS NOT NULL THEN
        -- Link grade_subject
        SELECT id INTO v_grade_subject_id FROM grade_subjects WHERE grade_id = v_grade_id AND subject_id = v_subject_id;
        IF v_grade_subject_id IS NULL THEN
            INSERT INTO grade_subjects (grade_id, subject_id)
            VALUES (v_grade_id, v_subject_id)
            RETURNING id INTO v_grade_subject_id;
        END IF;

        -- Link part
        SELECT id INTO v_part_id FROM parts WHERE grade_subject_id = v_grade_subject_id AND part_number = 1;
        IF v_part_id IS NULL THEN
            INSERT INTO parts (grade_subject_id, part_number, title)
            VALUES (v_grade_subject_id, 1, 'الأدب والنصوص - الجزء الأول')
            RETURNING id INTO v_part_id;
        ELSE
            UPDATE parts SET title = 'الأدب والنصوص - الجزء الأول' WHERE id = v_part_id;
        END IF;

        -- Register in curriculum_documents if file provided
        IF 'nosos_part1_11th.pdf' <> '' THEN
            SELECT id INTO v_doc_id FROM curriculum_documents WHERE file_url = 'بقية_المنهج/nosos_part1_11th.pdf';
            IF v_doc_id IS NULL THEN
                INSERT INTO curriculum_documents (grade_id, subject_id, part_id, title, file_url, processed)
                VALUES (v_grade_id, v_subject_id, v_part_id, 'الأدب والنصوص - الجزء الأول', 'بقية_المنهج/nosos_part1_11th.pdf', true)
                RETURNING id INTO v_doc_id;
            ELSE
                UPDATE curriculum_documents SET grade_id = v_grade_id, subject_id = v_subject_id, part_id = v_part_id, processed = true WHERE id = v_doc_id;
            END IF;
        END IF;


        -- Unit 1: الوحدة الأولى: الأدب الجاهلي والمعلقات
        SELECT id INTO v_unit_id FROM units WHERE part_id = v_part_id AND sort_order = 1;
        IF v_unit_id IS NULL THEN
            INSERT INTO units (part_id, title, description, sort_order, is_published)
            VALUES (v_part_id, 'الوحدة الأولى: الأدب الجاهلي والمعلقات', 'خصائص الشعر الجاهلي وقيم الفروسية والشرف وقراءة في معلقة امرئ القيس وزهير بن أبي سلمى.', 1, true)
            RETURNING id INTO v_unit_id;
        ELSE
            UPDATE units SET title = 'الوحدة الأولى: الأدب الجاهلي والمعلقات', description = 'خصائص الشعر الجاهلي وقيم الفروسية والشرف وقراءة في معلقة امرئ القيس وزهير بن أبي سلمى.', is_published = true WHERE id = v_unit_id;
        END IF;


        -- Lesson 1: معلقة زهير بن أبي سلمى في نبذ الحرب والدعوة للسلام
        SELECT id INTO v_lesson_id FROM lessons WHERE unit_id = v_unit_id AND sort_order = 1;
        IF v_lesson_id IS NULL THEN
            INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
            VALUES (v_unit_id, 'معلقة زهير بن أبي سلمى في نبذ الحرب والدعوة للسلام', 'أن يحلل الطالب المعاني الإنسانية السامية والحكمة الشعرية في معلقة زهير بن أبي سلمى في مدح صانعي السلام.', '# معلقة زهير بن أبي سلمى (شعر الحكمة والسلام)

## 1. التعريف بالشاعر:
زهير بن أبي سلمى شاعر الحكمة في الجاهلية، وأحد أصحاب المعلقات السبع، اشتهر بقصائده المحكمة التي كان ينقحها في عام كامل وتسمى (الحوليات).

## 2. مناسبة المعلقة وموضوعها:
أشاد الشاعر بالسيدين الكريمين (هرم بن سنان والحارث بن عوف) اللذين تحملا ديات القتلى لإنهاء حرب داحس والغبراء الطاحنة التي دامت أربعين عاماً، ودعا إلى نبذ ويلات الحروب وبشاعتها:
*وما الحرب إلا ما علمتم وذقتمُ ... وما هو عنها بالحديث المُرَجَّمِ*
*متى تبعثوها تبعثوها ذميمةً ... وتضرَ إذا ضريتموها فتضرمِ*

## 3. سمات شعر زهير:
صدق العاطفة، بعد النظر، التحذير من سفك الدماء، وغزارة الحكم الأخلاقية الخالدة.', 1, true)
            RETURNING id INTO v_lesson_id;
        ELSE
            UPDATE lessons SET title = 'معلقة زهير بن أبي سلمى في نبذ الحرب والدعوة للسلام', learning_objectives = 'أن يحلل الطالب المعاني الإنسانية السامية والحكمة الشعرية في معلقة زهير بن أبي سلمى في مدح صانعي السلام.', content = '# معلقة زهير بن أبي سلمى (شعر الحكمة والسلام)

## 1. التعريف بالشاعر:
زهير بن أبي سلمى شاعر الحكمة في الجاهلية، وأحد أصحاب المعلقات السبع، اشتهر بقصائده المحكمة التي كان ينقحها في عام كامل وتسمى (الحوليات).

## 2. مناسبة المعلقة وموضوعها:
أشاد الشاعر بالسيدين الكريمين (هرم بن سنان والحارث بن عوف) اللذين تحملا ديات القتلى لإنهاء حرب داحس والغبراء الطاحنة التي دامت أربعين عاماً، ودعا إلى نبذ ويلات الحروب وبشاعتها:
*وما الحرب إلا ما علمتم وذقتمُ ... وما هو عنها بالحديث المُرَجَّمِ*
*متى تبعثوها تبعثوها ذميمةً ... وتضرَ إذا ضريتموها فتضرمِ*

## 3. سمات شعر زهير:
صدق العاطفة، بعد النظر، التحذير من سفك الدماء، وغزارة الحكم الأخلاقية الخالدة.', is_published = true WHERE id = v_lesson_id;
        END IF;

        -- Clean child records for lesson
        DELETE FROM lesson_sections WHERE lesson_id = v_lesson_id;
        DELETE FROM lesson_examples WHERE lesson_id = v_lesson_id;
        DELETE FROM lesson_exercises WHERE lesson_id = v_lesson_id;
        DELETE FROM curriculum_chunks WHERE lesson_id = v_lesson_id;

        INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published) VALUES (v_lesson_id, 'poetic_analysis', 'تشبيه الحرب', 'شبه الحرب بالوحش الضاري والرحى التي تطحن الناس بلا رحمة للتنفير من شرورها.', 1, true);
        INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published) VALUES (v_lesson_id, 'شرح البيت الشعري', 'اشرح قول زهير: «ومَن يجعلِ المعروفَ من دونِ عرضِهِ يَفِرْهُ ... ومَن لا يتَّقِ الشتمَ يُشتَمِ»', 'من يبذل ماله وإحسانه صيانة لكرامته وشرفه يحفظ سمعته بين الناس، ومن لا يحترز من أسباب السباب بتجنب مساوئ الأخلاق يتعرض للشتم والإهانة.', 'حكمة اجتماعية بالغة في صيانة الكرامة بالإحسان والأخلاق.', 'medium', 1, true);
        INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active) VALUES (v_lesson_id, 'multiple_choice', 'ما اللقب الذي عرفت به قصائد زهير بن أبي سلمى بسبب تدقيقه وتنقيحه لها طوال عام كامل؟', '["الحوليات", "الموشحات", "المذهبات", "المقصورات"]'::jsonb, '"الحوليات"'::jsonb, 'كان زهير ينظم القصيدة في أربعة أشهر وينقحها في أربعة ويعرضها على خواصه في أربعة فسميت الحوليات.', 'easy', 1, true);
        INSERT INTO curriculum_chunks (lesson_id, chunk_index, content, keywords) VALUES (v_lesson_id, 1, 'الدرس: معلقة زهير بن أبي سلمى في نبذ الحرب والدعوة للسلام\nالأهداف: أن يحلل الطالب المعاني الإنسانية السامية والحكمة الشعرية في معلقة زهير بن أبي سلمى في مدح صانعي السلام.\nالمحتوى: # معلقة زهير بن أبي سلمى (شعر الحكمة والسلام)

## 1. التعريف بالشاعر:
زهير بن أبي سلمى شاعر الحكمة في الجاهلية، وأحد أصحاب المعلقات السبع، اشتهر بقصائده المحكمة التي كان ينقحها في عام كامل وتسمى (الحوليات).

## 2. مناسبة المعلقة وموضوعها:
أشاد الشاعر بالسيدين الكريمين (هرم بن سنان والحارث بن عوف) اللذين تحملا ديات القتلى لإنهاء حرب داحس والغبراء الطاحنة التي دامت أربعين عاماً، ودعا إلى نبذ ويلات الحروب وبشاعتها:
*وما الحرب إلا ما علمتم وذقتمُ ... وما هو عنها بالحديث المُرَجَّمِ*
*متى تبعثوها تبعثوها ذميمةً ... وتضرَ إذا ضريتموها فتضرمِ*

## 3. سمات شعر زهير:
صدق العاطفة، بعد النظر، التحذير من سفك الدماء، وغزارة الحكم الأخلاقية الخالدة.', 'الأدب والنصوص, الثاني الثانوي علمي, المعلقات, زهير بن أبي سلمى, شعر الحكمة, الحوليات');

    END IF;
END $$;


-- ----------------------------------------------------------
-- Grade 11 | Subject english | Part 1 (Pupil''s Book (كتاب التلميذ - Crescent 5))
-- ----------------------------------------------------------
DO $$
DECLARE
    v_grade_id integer;
    v_subject_id integer;
    v_grade_subject_id integer;
    v_part_id integer;
    v_unit_id integer;
    v_lesson_id integer;
    v_doc_id integer;
BEGIN
    SELECT id INTO v_grade_id FROM grades WHERE sort_order = 11;
    SELECT id INTO v_subject_id FROM subjects WHERE code = 'english';
    
    IF v_grade_id IS NOT NULL AND v_subject_id IS NOT NULL THEN
        -- Link grade_subject
        SELECT id INTO v_grade_subject_id FROM grade_subjects WHERE grade_id = v_grade_id AND subject_id = v_subject_id;
        IF v_grade_subject_id IS NULL THEN
            INSERT INTO grade_subjects (grade_id, subject_id)
            VALUES (v_grade_id, v_subject_id)
            RETURNING id INTO v_grade_subject_id;
        END IF;

        -- Link part
        SELECT id INTO v_part_id FROM parts WHERE grade_subject_id = v_grade_subject_id AND part_number = 1;
        IF v_part_id IS NULL THEN
            INSERT INTO parts (grade_subject_id, part_number, title)
            VALUES (v_grade_subject_id, 1, 'Pupil''s Book (كتاب التلميذ - Crescent 5)')
            RETURNING id INTO v_part_id;
        ELSE
            UPDATE parts SET title = 'Pupil''s Book (كتاب التلميذ - Crescent 5)' WHERE id = v_part_id;
        END IF;

        -- Register in curriculum_documents if file provided
        IF 'english_pubils_11th.pdf' <> '' THEN
            SELECT id INTO v_doc_id FROM curriculum_documents WHERE file_url = 'بقية_المنهج/english_pubils_11th.pdf';
            IF v_doc_id IS NULL THEN
                INSERT INTO curriculum_documents (grade_id, subject_id, part_id, title, file_url, processed)
                VALUES (v_grade_id, v_subject_id, v_part_id, 'Pupil''s Book (كتاب التلميذ - Crescent 5)', 'بقية_المنهج/english_pubils_11th.pdf', true)
                RETURNING id INTO v_doc_id;
            ELSE
                UPDATE curriculum_documents SET grade_id = v_grade_id, subject_id = v_subject_id, part_id = v_part_id, processed = true WHERE id = v_doc_id;
            END IF;
        END IF;


        -- Unit 1: Unit 1: Education & Science in the Modern World
        SELECT id INTO v_unit_id FROM units WHERE part_id = v_part_id AND sort_order = 1;
        IF v_unit_id IS NULL THEN
            INSERT INTO units (part_id, title, description, sort_order, is_published)
            VALUES (v_part_id, 'Unit 1: Education & Science in the Modern World', 'Scientific discoveries, renewable energy technologies, passive voice in scientific texts.', 1, true)
            RETURNING id INTO v_unit_id;
        ELSE
            UPDATE units SET title = 'Unit 1: Education & Science in the Modern World', description = 'Scientific discoveries, renewable energy technologies, passive voice in scientific texts.', is_published = true WHERE id = v_unit_id;
        END IF;


        -- Lesson 1: Renewable Energy & The Passive Voice in Science
        SELECT id INTO v_lesson_id FROM lessons WHERE unit_id = v_unit_id AND sort_order = 1;
        IF v_lesson_id IS NULL THEN
            INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
            VALUES (v_unit_id, 'Renewable Energy & The Passive Voice in Science', 'To understand scientific texts on solar energy and master the use of the passive voice in objective writing.', '# Renewable Energy & The Passive Voice

## 1. Clean Energy Solutions:
Yemen has massive solar and wind energy potential. Solar panels convert sunlight directly into clean electricity using photovoltaic cells.

## 2. Grammar: The Passive Voice (Present & Past):
We use the passive voice when the action itself is more important than who performed it, especially in scientific and technical descriptions.
- **Present Passive:** `Subject + is/are + Past Participle (V3)`
  - *Active:* Engineers install solar panels across Yemen.
  - *Passive:* Solar panels **are installed** across Yemen by engineers.
- **Past Passive:** `Subject + was/were + Past Participle (V3)`
  - *Example:* The first modern wind turbine **was built** in 1888.', 1, true)
            RETURNING id INTO v_lesson_id;
        ELSE
            UPDATE lessons SET title = 'Renewable Energy & The Passive Voice in Science', learning_objectives = 'To understand scientific texts on solar energy and master the use of the passive voice in objective writing.', content = '# Renewable Energy & The Passive Voice

## 1. Clean Energy Solutions:
Yemen has massive solar and wind energy potential. Solar panels convert sunlight directly into clean electricity using photovoltaic cells.

## 2. Grammar: The Passive Voice (Present & Past):
We use the passive voice when the action itself is more important than who performed it, especially in scientific and technical descriptions.
- **Present Passive:** `Subject + is/are + Past Participle (V3)`
  - *Active:* Engineers install solar panels across Yemen.
  - *Passive:* Solar panels **are installed** across Yemen by engineers.
- **Past Passive:** `Subject + was/were + Past Participle (V3)`
  - *Example:* The first modern wind turbine **was built** in 1888.', is_published = true WHERE id = v_lesson_id;
        END IF;

        -- Clean child records for lesson
        DELETE FROM lesson_sections WHERE lesson_id = v_lesson_id;
        DELETE FROM lesson_examples WHERE lesson_id = v_lesson_id;
        DELETE FROM lesson_exercises WHERE lesson_id = v_lesson_id;
        DELETE FROM curriculum_chunks WHERE lesson_id = v_lesson_id;

        INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published) VALUES (v_lesson_id, 'grammar_focus', 'Active to Passive Rules', 'Object becomes the new subject; auxiliary verb ''be'' matches the tense, followed by past participle.', 1, true);
        INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published) VALUES (v_lesson_id, 'Passive Transformation', 'Change to passive: «Scientists discovered new renewable energy sources.»', 'New renewable energy sources **were discovered** by scientists.', 'Past tense requires ''were'' + discovered because ''sources'' is plural.', 'medium', 1, true);
        INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active) VALUES (v_lesson_id, 'multiple_choice', 'Electricity _______ from solar power in many remote Yemeni villages.', '["is generated", "are generated", "was generate", "generating"]'::jsonb, '"is generated"'::jsonb, '''Electricity'' is an uncountable singular noun, so it takes ''is'' + past participle ''generated''.', 'easy', 1, true);
        INSERT INTO curriculum_chunks (lesson_id, chunk_index, content, keywords) VALUES (v_lesson_id, 1, 'الدرس: Renewable Energy & The Passive Voice in Science\nالأهداف: To understand scientific texts on solar energy and master the use of the passive voice in objective writing.\nالمحتوى: # Renewable Energy & The Passive Voice

## 1. Clean Energy Solutions:
Yemen has massive solar and wind energy potential. Solar panels convert sunlight directly into clean electricity using photovoltaic cells.

## 2. Grammar: The Passive Voice (Present & Past):
We use the passive voice when the action itself is more important than who performed it, especially in scientific and technical descriptions.
- **Present Passive:** `Subject + is/are + Past Participle (V3)`
  - *Active:* Engineers install solar panels across Yemen.
  - *Passive:* Solar panels **are installed** across Yemen by engineers.
- **Past Passive:** `Subject + was/were + Past Participle (V3)`
  - *Example:* The first modern wind turbine **was built** in 1888.', 'English 11th, Crescent 5, Passive Voice, Renewable Energy, Solar power in Yemen');

    END IF;
END $$;


-- ----------------------------------------------------------
-- Grade 12 | Subject quran | Part 1 (القرآن الكريم وتفسيره)
-- ----------------------------------------------------------
DO $$
DECLARE
    v_grade_id integer;
    v_subject_id integer;
    v_grade_subject_id integer;
    v_part_id integer;
    v_unit_id integer;
    v_lesson_id integer;
    v_doc_id integer;
BEGIN
    SELECT id INTO v_grade_id FROM grades WHERE sort_order = 12;
    SELECT id INTO v_subject_id FROM subjects WHERE code = 'quran';
    
    IF v_grade_id IS NOT NULL AND v_subject_id IS NOT NULL THEN
        -- Link grade_subject
        SELECT id INTO v_grade_subject_id FROM grade_subjects WHERE grade_id = v_grade_id AND subject_id = v_subject_id;
        IF v_grade_subject_id IS NULL THEN
            INSERT INTO grade_subjects (grade_id, subject_id)
            VALUES (v_grade_id, v_subject_id)
            RETURNING id INTO v_grade_subject_id;
        END IF;

        -- Link part
        SELECT id INTO v_part_id FROM parts WHERE grade_subject_id = v_grade_subject_id AND part_number = 1;
        IF v_part_id IS NULL THEN
            INSERT INTO parts (grade_subject_id, part_number, title)
            VALUES (v_grade_subject_id, 1, 'القرآن الكريم وتفسيره')
            RETURNING id INTO v_part_id;
        ELSE
            UPDATE parts SET title = 'القرآن الكريم وتفسيره' WHERE id = v_part_id;
        END IF;

        -- Register in curriculum_documents if file provided
        IF 'holy_quran_12th.pdf' <> '' THEN
            SELECT id INTO v_doc_id FROM curriculum_documents WHERE file_url = 'بقية_المنهج/holy_quran_12th.pdf';
            IF v_doc_id IS NULL THEN
                INSERT INTO curriculum_documents (grade_id, subject_id, part_id, title, file_url, processed)
                VALUES (v_grade_id, v_subject_id, v_part_id, 'القرآن الكريم وتفسيره', 'بقية_المنهج/holy_quran_12th.pdf', true)
                RETURNING id INTO v_doc_id;
            ELSE
                UPDATE curriculum_documents SET grade_id = v_grade_id, subject_id = v_subject_id, part_id = v_part_id, processed = true WHERE id = v_doc_id;
            END IF;
        END IF;


        -- Unit 1: الوحدة الأولى: تفسير سورة يوسف
        SELECT id INTO v_unit_id FROM units WHERE part_id = v_part_id AND sort_order = 1;
        IF v_unit_id IS NULL THEN
            INSERT INTO units (part_id, title, description, sort_order, is_published)
            VALUES (v_part_id, 'الوحدة الأولى: تفسير سورة يوسف', 'أحسن القصص ومقاصد سورة يوسف في الصبر والعفة والتمكين وحسن التدبير الاقتصادي.', 1, true)
            RETURNING id INTO v_unit_id;
        ELSE
            UPDATE units SET title = 'الوحدة الأولى: تفسير سورة يوسف', description = 'أحسن القصص ومقاصد سورة يوسف في الصبر والعفة والتمكين وحسن التدبير الاقتصادي.', is_published = true WHERE id = v_unit_id;
        END IF;


        -- Lesson 1: الرؤيا والابتلاء والتمكين في قصة يوسف عليه السلام
        SELECT id INTO v_lesson_id FROM lessons WHERE unit_id = v_unit_id AND sort_order = 1;
        IF v_lesson_id IS NULL THEN
            INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
            VALUES (v_unit_id, 'الرؤيا والابتلاء والتمكين في قصة يوسف عليه السلام', 'أن يستخلص الطالب الدروس العقدية والنفسية والإدارية من حياة يوسف عليه السلام وقدرة الله على تدبير العواقب.', '# سورة يوسف: من غياهب الجب إلى خزائن مصر

## 1. التعريف بالسورة:
سورة مكية نزلت في عام الحزن لتثبيت قلب النبي صلى الله عليه وسلم، وتفردت بسرد قصة نبي كاملة من بدايتها إلى نهايتها في سياق متصل.

## 2. المحطات الكبرى في القصة:
- **رؤيا يوسف الصادقة:** سجود الكواكب الأحد عشر والشمس والقمر له.
- **كيد الإخوة وإلقاؤه في الجب:** بداية الابتلاء والصبر.
- **العفة في بيت العزيز:** ﴿قَالَ مَعَاذَ اللَّهِ ۖ إِنَّهُ رَبِّي أَحْسَنَ مَثْوَايَ﴾ والثبات على الطهارة في أصعب المواقف.
- **تفسير رؤيا الملك وحسن التخطيط الاقتصادي:** إدارة الأزمة الزراعية وتخزين الحبوب لسبع سنين شداد.
- **التمكين والعفو الشامل:** جمع شمل الأسرة وقوله لإخوته: ﴿لَا تَثْرِيبَ عَلَيْكُمُ الْيَوْمَ ۖ يَغْفِرُ اللَّهُ لَكُمْ﴾.', 1, true)
            RETURNING id INTO v_lesson_id;
        ELSE
            UPDATE lessons SET title = 'الرؤيا والابتلاء والتمكين في قصة يوسف عليه السلام', learning_objectives = 'أن يستخلص الطالب الدروس العقدية والنفسية والإدارية من حياة يوسف عليه السلام وقدرة الله على تدبير العواقب.', content = '# سورة يوسف: من غياهب الجب إلى خزائن مصر

## 1. التعريف بالسورة:
سورة مكية نزلت في عام الحزن لتثبيت قلب النبي صلى الله عليه وسلم، وتفردت بسرد قصة نبي كاملة من بدايتها إلى نهايتها في سياق متصل.

## 2. المحطات الكبرى في القصة:
- **رؤيا يوسف الصادقة:** سجود الكواكب الأحد عشر والشمس والقمر له.
- **كيد الإخوة وإلقاؤه في الجب:** بداية الابتلاء والصبر.
- **العفة في بيت العزيز:** ﴿قَالَ مَعَاذَ اللَّهِ ۖ إِنَّهُ رَبِّي أَحْسَنَ مَثْوَايَ﴾ والثبات على الطهارة في أصعب المواقف.
- **تفسير رؤيا الملك وحسن التخطيط الاقتصادي:** إدارة الأزمة الزراعية وتخزين الحبوب لسبع سنين شداد.
- **التمكين والعفو الشامل:** جمع شمل الأسرة وقوله لإخوته: ﴿لَا تَثْرِيبَ عَلَيْكُمُ الْيَوْمَ ۖ يَغْفِرُ اللَّهُ لَكُمْ﴾.', is_published = true WHERE id = v_lesson_id;
        END IF;

        -- Clean child records for lesson
        DELETE FROM lesson_sections WHERE lesson_id = v_lesson_id;
        DELETE FROM lesson_examples WHERE lesson_id = v_lesson_id;
        DELETE FROM lesson_exercises WHERE lesson_id = v_lesson_id;
        DELETE FROM curriculum_chunks WHERE lesson_id = v_lesson_id;

        INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published) VALUES (v_lesson_id, 'management', 'الإدارة الاقتصادية للأزمات', 'وضع يوسف عليه السلام أول خطة استراتيجية للأمن الغذائي في التاريخ بالتخزين والترشيد المنضبط.', 1, true);
        INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published) VALUES (v_lesson_id, 'العفو والإحسان', 'ماذا قال يوسف عليه السلام لإخوته عندما اعتذروا عن ذنبهم؟', '﴿لَا تَثْرِيبَ عَلَيْكُمُ الْيَوْمَ ۖ يَغْفِرُ اللَّهُ لَكُمْ ۖ وَهُوَ أَرْحَمُ الرَّاحِمِينَ﴾.', 'أعلى مراتب الصفح والعفو عند المقدرة التامة.', 'easy', 1, true);
        INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active) VALUES (v_lesson_id, 'multiple_choice', 'ما الآية التي قالها يوسف عليه السلام حين راودته امرأة العزيز عن نفسه؟', '["معاذ الله إنه ربي أحسن مثواي", "رب السجن أحب إلي مما يدعونني إليه", "لا تثريب عليكم اليوم", "قال رب إني لما أنزلت إلي من خير فقير"]'::jsonb, '"معاذ الله إنه ربي أحسن مثواي"'::jsonb, 'اعتصم يوسف بربه وقال: ﴿مَعَاذَ اللَّهِ إِنَّهُ رَبِّي أَحْسَنَ مَثْوَايَ إِنَّهُ لَا يُفْلِحُ الظَّالِمُونَ﴾.', 'easy', 1, true);
        INSERT INTO curriculum_chunks (lesson_id, chunk_index, content, keywords) VALUES (v_lesson_id, 1, 'الدرس: الرؤيا والابتلاء والتمكين في قصة يوسف عليه السلام\nالأهداف: أن يستخلص الطالب الدروس العقدية والنفسية والإدارية من حياة يوسف عليه السلام وقدرة الله على تدبير العواقب.\nالمحتوى: # سورة يوسف: من غياهب الجب إلى خزائن مصر

## 1. التعريف بالسورة:
سورة مكية نزلت في عام الحزن لتثبيت قلب النبي صلى الله عليه وسلم، وتفردت بسرد قصة نبي كاملة من بدايتها إلى نهايتها في سياق متصل.

## 2. المحطات الكبرى في القصة:
- **رؤيا يوسف الصادقة:** سجود الكواكب الأحد عشر والشمس والقمر له.
- **كيد الإخوة وإلقاؤه في الجب:** بداية الابتلاء والصبر.
- **العفة في بيت العزيز:** ﴿قَالَ مَعَاذَ اللَّهِ ۖ إِنَّهُ رَبِّي أَحْسَنَ مَثْوَايَ﴾ والثبات على الطهارة في أصعب المواقف.
- **تفسير رؤيا الملك وحسن التخطيط الاقتصادي:** إدارة الأزمة الزراعية وتخزين الحبوب لسبع سنين شداد.
- **التمكين والعفو الشامل:** جمع شمل الأسرة وقوله لإخوته: ﴿لَا تَثْرِيبَ عَلَيْكُمُ الْيَوْمَ ۖ يَغْفِرُ اللَّهُ لَكُمْ﴾.', 'القرآن الكريم, الثالث الثانوي علمي, سورة يوسف, التمكين, حسن التدبير, العفة');

    END IF;
END $$;


-- ----------------------------------------------------------
-- Grade 12 | Subject fikh | Part 1 (كتاب الفقه الإسلامي)
-- ----------------------------------------------------------
DO $$
DECLARE
    v_grade_id integer;
    v_subject_id integer;
    v_grade_subject_id integer;
    v_part_id integer;
    v_unit_id integer;
    v_lesson_id integer;
    v_doc_id integer;
BEGIN
    SELECT id INTO v_grade_id FROM grades WHERE sort_order = 12;
    SELECT id INTO v_subject_id FROM subjects WHERE code = 'fikh';
    
    IF v_grade_id IS NOT NULL AND v_subject_id IS NOT NULL THEN
        -- Link grade_subject
        SELECT id INTO v_grade_subject_id FROM grade_subjects WHERE grade_id = v_grade_id AND subject_id = v_subject_id;
        IF v_grade_subject_id IS NULL THEN
            INSERT INTO grade_subjects (grade_id, subject_id)
            VALUES (v_grade_id, v_subject_id)
            RETURNING id INTO v_grade_subject_id;
        END IF;

        -- Link part
        SELECT id INTO v_part_id FROM parts WHERE grade_subject_id = v_grade_subject_id AND part_number = 1;
        IF v_part_id IS NULL THEN
            INSERT INTO parts (grade_subject_id, part_number, title)
            VALUES (v_grade_subject_id, 1, 'كتاب الفقه الإسلامي')
            RETURNING id INTO v_part_id;
        ELSE
            UPDATE parts SET title = 'كتاب الفقه الإسلامي' WHERE id = v_part_id;
        END IF;

        -- Register in curriculum_documents if file provided
        IF 'fikh_12th.pdf' <> '' THEN
            SELECT id INTO v_doc_id FROM curriculum_documents WHERE file_url = 'بقية_المنهج/fikh_12th.pdf';
            IF v_doc_id IS NULL THEN
                INSERT INTO curriculum_documents (grade_id, subject_id, part_id, title, file_url, processed)
                VALUES (v_grade_id, v_subject_id, v_part_id, 'كتاب الفقه الإسلامي', 'بقية_المنهج/fikh_12th.pdf', true)
                RETURNING id INTO v_doc_id;
            ELSE
                UPDATE curriculum_documents SET grade_id = v_grade_id, subject_id = v_subject_id, part_id = v_part_id, processed = true WHERE id = v_doc_id;
            END IF;
        END IF;


        -- Unit 1: الوحدة الأولى: فقه المواريث والفرائض
        SELECT id INTO v_unit_id FROM units WHERE part_id = v_part_id AND sort_order = 1;
        IF v_unit_id IS NULL THEN
            INSERT INTO units (part_id, title, description, sort_order, is_published)
            VALUES (v_part_id, 'الوحدة الأولى: فقه المواريث والفرائض', 'علم الفرائض، أسباب الإرث وموانعه، وأصحاب الفروض المقدرة في كتاب الله.', 1, true)
            RETURNING id INTO v_unit_id;
        ELSE
            UPDATE units SET title = 'الوحدة الأولى: فقه المواريث والفرائض', description = 'علم الفرائض، أسباب الإرث وموانعه، وأصحاب الفروض المقدرة في كتاب الله.', is_published = true WHERE id = v_unit_id;
        END IF;


        -- Lesson 1: مبادئ علم الفرائض وأصحاب الفروض المقدرة
        SELECT id INTO v_lesson_id FROM lessons WHERE unit_id = v_unit_id AND sort_order = 1;
        IF v_lesson_id IS NULL THEN
            INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
            VALUES (v_unit_id, 'مبادئ علم الفرائض وأصحاب الفروض المقدرة', 'أن يتعرف الطالب على أركان الإرث، وموانعه (القتل، اختلاف الدين، الرق)، والفروض الستة المقدرة في القرآن الكريم.', '# علم الفرائض (المواريث)

## 1. أهمية علم المواريث:
هو العلم الذي يعرف به من يرث ومن لا يرث ومقدار ما لكل وارث من التركة. تولى الله تعالى قسمة المواريث بنفسه في سورة النساء بياناً لعدالته.

## 2. أسباب الإرث:
القرابة (النسب)، والنكاح (الزوجية الصحيحة).

## 3. موانع الإرث (مجموع في: رِقٌّ وَقَتْلٌ وَاخْتِلَافُ دِينِ):
1. القتل العمد العدوان (القاتل لا يرث).
2. اختلاف الدين بين المسلم وغير المسلم.

## 4. الفروض المقدرة في كتاب الله (ستة فروض):
- النصف (1/2)، والربع (1/4)، والثمن (1/8).
- والثلثان (2/3)، والثلث (1/3)، والسدس (1/6).', 1, true)
            RETURNING id INTO v_lesson_id;
        ELSE
            UPDATE lessons SET title = 'مبادئ علم الفرائض وأصحاب الفروض المقدرة', learning_objectives = 'أن يتعرف الطالب على أركان الإرث، وموانعه (القتل، اختلاف الدين، الرق)، والفروض الستة المقدرة في القرآن الكريم.', content = '# علم الفرائض (المواريث)

## 1. أهمية علم المواريث:
هو العلم الذي يعرف به من يرث ومن لا يرث ومقدار ما لكل وارث من التركة. تولى الله تعالى قسمة المواريث بنفسه في سورة النساء بياناً لعدالته.

## 2. أسباب الإرث:
القرابة (النسب)، والنكاح (الزوجية الصحيحة).

## 3. موانع الإرث (مجموع في: رِقٌّ وَقَتْلٌ وَاخْتِلَافُ دِينِ):
1. القتل العمد العدوان (القاتل لا يرث).
2. اختلاف الدين بين المسلم وغير المسلم.

## 4. الفروض المقدرة في كتاب الله (ستة فروض):
- النصف (1/2)، والربع (1/4)، والثمن (1/8).
- والثلثان (2/3)، والثلث (1/3)، والسدس (1/6).', is_published = true WHERE id = v_lesson_id;
        END IF;

        -- Clean child records for lesson
        DELETE FROM lesson_sections WHERE lesson_id = v_lesson_id;
        DELETE FROM lesson_examples WHERE lesson_id = v_lesson_id;
        DELETE FROM lesson_exercises WHERE lesson_id = v_lesson_id;
        DELETE FROM curriculum_chunks WHERE lesson_id = v_lesson_id;

        INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published) VALUES (v_lesson_id, 'inheritance_law', 'الحكمة من تشريع الإرث', 'توزيع الثروة بين أفراد الأسرة بالعدل ومنع تكدس الأموال وحفظ كرامة الضعفاء والأيتام.', 1, true);
        INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published) VALUES (v_lesson_id, 'تحديد نصيب الزوجة', 'توفي رجل وترك زوجة وأبناء. ما نصيب الزوجة من التركة؟ ولماذا؟', 'ترث الزوجة الثمن (1/8) لوجود الفرع الوارث (الأبناء).', 'قال تعالى: ﴿فَإِن كَانَ لَكُمْ وَلَدٌ فَلَهُنَّ الثُّمُنُ مِمَّا تَرَكْتُم﴾.', 'medium', 1, true);
        INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active) VALUES (v_lesson_id, 'multiple_choice', 'كم عدد الفروض المقدرة نصاً في القرآن الكريم؟', '["ستة فروض (1/2, 1/4, 1/8, 2/3, 1/3, 1/6)", "أربعة فروض", "ثمانية فروض", "خمسة فروض"]'::jsonb, '"ستة فروض (1/2, 1/4, 1/8, 2/3, 1/3, 1/6)"'::jsonb, 'الفروض الستة هي: النصف ونصفه ونصف نصفه، والثلثان ونصفهما ونصف نصفهما.', 'easy', 1, true);
        INSERT INTO curriculum_chunks (lesson_id, chunk_index, content, keywords) VALUES (v_lesson_id, 1, 'الدرس: مبادئ علم الفرائض وأصحاب الفروض المقدرة\nالأهداف: أن يتعرف الطالب على أركان الإرث، وموانعه (القتل، اختلاف الدين، الرق)، والفروض الستة المقدرة في القرآن الكريم.\nالمحتوى: # علم الفرائض (المواريث)

## 1. أهمية علم المواريث:
هو العلم الذي يعرف به من يرث ومن لا يرث ومقدار ما لكل وارث من التركة. تولى الله تعالى قسمة المواريث بنفسه في سورة النساء بياناً لعدالته.

## 2. أسباب الإرث:
القرابة (النسب)، والنكاح (الزوجية الصحيحة).

## 3. موانع الإرث (مجموع في: رِقٌّ وَقَتْلٌ وَاخْتِلَافُ دِينِ):
1. القتل العمد العدوان (القاتل لا يرث).
2. اختلاف الدين بين المسلم وغير المسلم.

## 4. الفروض المقدرة في كتاب الله (ستة فروض):
- النصف (1/2)، والربع (1/4)، والثمن (1/8).
- والثلثان (2/3)، والثلث (1/3)، والسدس (1/6).', 'الفقه الإسلامي, الثالث الثانوي علمي, المواريث, علم الفرائض, الفروض المقدرة, موانع الإرث');

    END IF;
END $$;


-- ----------------------------------------------------------
-- Grade 12 | Subject nosos | Part 1 (الأدب والنصوص)
-- ----------------------------------------------------------
DO $$
DECLARE
    v_grade_id integer;
    v_subject_id integer;
    v_grade_subject_id integer;
    v_part_id integer;
    v_unit_id integer;
    v_lesson_id integer;
    v_doc_id integer;
BEGIN
    SELECT id INTO v_grade_id FROM grades WHERE sort_order = 12;
    SELECT id INTO v_subject_id FROM subjects WHERE code = 'nosos';
    
    IF v_grade_id IS NOT NULL AND v_subject_id IS NOT NULL THEN
        -- Link grade_subject
        SELECT id INTO v_grade_subject_id FROM grade_subjects WHERE grade_id = v_grade_id AND subject_id = v_subject_id;
        IF v_grade_subject_id IS NULL THEN
            INSERT INTO grade_subjects (grade_id, subject_id)
            VALUES (v_grade_id, v_subject_id)
            RETURNING id INTO v_grade_subject_id;
        END IF;

        -- Link part
        SELECT id INTO v_part_id FROM parts WHERE grade_subject_id = v_grade_subject_id AND part_number = 1;
        IF v_part_id IS NULL THEN
            INSERT INTO parts (grade_subject_id, part_number, title)
            VALUES (v_grade_subject_id, 1, 'الأدب والنصوص')
            RETURNING id INTO v_part_id;
        ELSE
            UPDATE parts SET title = 'الأدب والنصوص' WHERE id = v_part_id;
        END IF;

        -- Register in curriculum_documents if file provided
        IF 'nosos_12th.pdf' <> '' THEN
            SELECT id INTO v_doc_id FROM curriculum_documents WHERE file_url = 'بقية_المنهج/nosos_12th.pdf';
            IF v_doc_id IS NULL THEN
                INSERT INTO curriculum_documents (grade_id, subject_id, part_id, title, file_url, processed)
                VALUES (v_grade_id, v_subject_id, v_part_id, 'الأدب والنصوص', 'بقية_المنهج/nosos_12th.pdf', true)
                RETURNING id INTO v_doc_id;
            ELSE
                UPDATE curriculum_documents SET grade_id = v_grade_id, subject_id = v_subject_id, part_id = v_part_id, processed = true WHERE id = v_doc_id;
            END IF;
        END IF;


        -- Unit 1: الوحدة الأولى: روائع الشعر العربي واليمني المعاصر
        SELECT id INTO v_unit_id FROM units WHERE part_id = v_part_id AND sort_order = 1;
        IF v_unit_id IS NULL THEN
            INSERT INTO units (part_id, title, description, sort_order, is_published)
            VALUES (v_part_id, 'الوحدة الأولى: روائع الشعر العربي واليمني المعاصر', 'شعر الثورة والحرية والتجديد وقصائد للشهيد محمد محمود الزبيري وعبدالله البردوني.', 1, true)
            RETURNING id INTO v_unit_id;
        ELSE
            UPDATE units SET title = 'الوحدة الأولى: روائع الشعر العربي واليمني المعاصر', description = 'شعر الثورة والحرية والتجديد وقصائد للشهيد محمد محمود الزبيري وعبدالله البردوني.', is_published = true WHERE id = v_unit_id;
        END IF;


        -- Lesson 1: شعر الثورة والتحرر: أبو الأحرار محمد محمود الزبيري
        SELECT id INTO v_lesson_id FROM lessons WHERE unit_id = v_unit_id AND sort_order = 1;
        IF v_lesson_id IS NULL THEN
            INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
            VALUES (v_unit_id, 'شعر الثورة والتحرر: أبو الأحرار محمد محمود الزبيري', 'أن يحلل الطالب الأبعاد الوطنية والنضالية والصور الفنية في شعر الشهيد الزبيري.', '# شعر الثورة والتحرر عند محمد محمود الزبيري

## 1. التعريف بالشاعر:
الشهيد محمد محمود الزبيري (أبو الأحرار وصوت الثورة اليمنية)، كرس حياته وشعره لمقاومة الاستبداد والتخلف وبث روح الحرية والكرامة في نفوس أبناء الشعب اليمني.

## 2. من روائعه الخالدة:
*سجل مكانك في التاريخ يا قلمُ ... فها هنا تبعث الأجيال والأممُ*
*هنا البراكين هبت من مضاجعها ... تبرىء الشعب من ذل ومن سقمِ*

## 3. الخصائص الفنية لشعر الزبيري:
- قوة النبرة الخطابية والحرارة العاطفية الصادقة.
- جرس الألفاظ الفخم المستمد من أصالة الشعر العربي القديم.
- توظيف المفردات الموحية بالثورة والتجدد كالبراكين والينابيع والفجر والبعث.', 1, true)
            RETURNING id INTO v_lesson_id;
        ELSE
            UPDATE lessons SET title = 'شعر الثورة والتحرر: أبو الأحرار محمد محمود الزبيري', learning_objectives = 'أن يحلل الطالب الأبعاد الوطنية والنضالية والصور الفنية في شعر الشهيد الزبيري.', content = '# شعر الثورة والتحرر عند محمد محمود الزبيري

## 1. التعريف بالشاعر:
الشهيد محمد محمود الزبيري (أبو الأحرار وصوت الثورة اليمنية)، كرس حياته وشعره لمقاومة الاستبداد والتخلف وبث روح الحرية والكرامة في نفوس أبناء الشعب اليمني.

## 2. من روائعه الخالدة:
*سجل مكانك في التاريخ يا قلمُ ... فها هنا تبعث الأجيال والأممُ*
*هنا البراكين هبت من مضاجعها ... تبرىء الشعب من ذل ومن سقمِ*

## 3. الخصائص الفنية لشعر الزبيري:
- قوة النبرة الخطابية والحرارة العاطفية الصادقة.
- جرس الألفاظ الفخم المستمد من أصالة الشعر العربي القديم.
- توظيف المفردات الموحية بالثورة والتجدد كالبراكين والينابيع والفجر والبعث.', is_published = true WHERE id = v_lesson_id;
        END IF;

        -- Clean child records for lesson
        DELETE FROM lesson_sections WHERE lesson_id = v_lesson_id;
        DELETE FROM lesson_examples WHERE lesson_id = v_lesson_id;
        DELETE FROM lesson_exercises WHERE lesson_id = v_lesson_id;
        DELETE FROM curriculum_chunks WHERE lesson_id = v_lesson_id;

        INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published) VALUES (v_lesson_id, 'literary_criticism', 'مدرسة الالتزام الوطني', 'الكلمة عند الزبيري كانت بندقية ومشعل هداية يستنهض بها الأمة.', 1, true);
        INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published) VALUES (v_lesson_id, 'التحليل البلاغي', 'ما الصورة الجمالية في قول الزبيري: «هنا البراكين هبت من مضاجعها»؟', 'استعارة تصريحية؛ حيث شبه الشعب اليمني الثائر بالبراكين المتفجرة التي تستيقظ لتنهي عهود الظلم والاستبداد.', 'صورة بيانية تعكس القوة الجارفة للإرادة الشعبية.', 'medium', 1, true);
        INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active) VALUES (v_lesson_id, 'multiple_choice', 'ما اللقب الشهير الذي أطلق على الشاعر اليمني الكبير محمد محمود الزبيري؟', '["أبو الأحرار", "أمير الشعراء", "شاعر النيل", "لسان اليمن"]'::jsonb, '"أبو الأحرار"'::jsonb, 'لقب الزبيري بأبي الأحرار لدوره الرائد في إشعال شرارة الثورة التحررية في اليمن.', 'easy', 1, true);
        INSERT INTO curriculum_chunks (lesson_id, chunk_index, content, keywords) VALUES (v_lesson_id, 1, 'الدرس: شعر الثورة والتحرر: أبو الأحرار محمد محمود الزبيري\nالأهداف: أن يحلل الطالب الأبعاد الوطنية والنضالية والصور الفنية في شعر الشهيد الزبيري.\nالمحتوى: # شعر الثورة والتحرر عند محمد محمود الزبيري

## 1. التعريف بالشاعر:
الشهيد محمد محمود الزبيري (أبو الأحرار وصوت الثورة اليمنية)، كرس حياته وشعره لمقاومة الاستبداد والتخلف وبث روح الحرية والكرامة في نفوس أبناء الشعب اليمني.

## 2. من روائعه الخالدة:
*سجل مكانك في التاريخ يا قلمُ ... فها هنا تبعث الأجيال والأممُ*
*هنا البراكين هبت من مضاجعها ... تبرىء الشعب من ذل ومن سقمِ*

## 3. الخصائص الفنية لشعر الزبيري:
- قوة النبرة الخطابية والحرارة العاطفية الصادقة.
- جرس الألفاظ الفخم المستمد من أصالة الشعر العربي القديم.
- توظيف المفردات الموحية بالثورة والتجدد كالبراكين والينابيع والفجر والبعث.', 'الأدب والنصوص, الثالث الثانوي علمي, محمد محمود الزبيري, أبو الأحرار, شعر الثورة, سجل مكانك في التاريخ');

    END IF;
END $$;


-- ----------------------------------------------------------
-- Grade 12 | Subject english | Part 1 (Pupil''s Book (كتاب التلميذ - Crescent 6))
-- ----------------------------------------------------------
DO $$
DECLARE
    v_grade_id integer;
    v_subject_id integer;
    v_grade_subject_id integer;
    v_part_id integer;
    v_unit_id integer;
    v_lesson_id integer;
    v_doc_id integer;
BEGIN
    SELECT id INTO v_grade_id FROM grades WHERE sort_order = 12;
    SELECT id INTO v_subject_id FROM subjects WHERE code = 'english';
    
    IF v_grade_id IS NOT NULL AND v_subject_id IS NOT NULL THEN
        -- Link grade_subject
        SELECT id INTO v_grade_subject_id FROM grade_subjects WHERE grade_id = v_grade_id AND subject_id = v_subject_id;
        IF v_grade_subject_id IS NULL THEN
            INSERT INTO grade_subjects (grade_id, subject_id)
            VALUES (v_grade_id, v_subject_id)
            RETURNING id INTO v_grade_subject_id;
        END IF;

        -- Link part
        SELECT id INTO v_part_id FROM parts WHERE grade_subject_id = v_grade_subject_id AND part_number = 1;
        IF v_part_id IS NULL THEN
            INSERT INTO parts (grade_subject_id, part_number, title)
            VALUES (v_grade_subject_id, 1, 'Pupil''s Book (كتاب التلميذ - Crescent 6)')
            RETURNING id INTO v_part_id;
        ELSE
            UPDATE parts SET title = 'Pupil''s Book (كتاب التلميذ - Crescent 6)' WHERE id = v_part_id;
        END IF;

        -- Register in curriculum_documents if file provided
        IF 'english_pubils_12th.pdf' <> '' THEN
            SELECT id INTO v_doc_id FROM curriculum_documents WHERE file_url = 'بقية_المنهج/english_pubils_12th.pdf';
            IF v_doc_id IS NULL THEN
                INSERT INTO curriculum_documents (grade_id, subject_id, part_id, title, file_url, processed)
                VALUES (v_grade_id, v_subject_id, v_part_id, 'Pupil''s Book (كتاب التلميذ - Crescent 6)', 'بقية_المنهج/english_pubils_12th.pdf', true)
                RETURNING id INTO v_doc_id;
            ELSE
                UPDATE curriculum_documents SET grade_id = v_grade_id, subject_id = v_subject_id, part_id = v_part_id, processed = true WHERE id = v_doc_id;
            END IF;
        END IF;


        -- Unit 1: Unit 1: Mass Media, Technology & Scientific Inventions
        SELECT id INTO v_unit_id FROM units WHERE part_id = v_part_id AND sort_order = 1;
        IF v_unit_id IS NULL THEN
            INSERT INTO units (part_id, title, description, sort_order, is_published)
            VALUES (v_part_id, 'Unit 1: Mass Media, Technology & Scientific Inventions', 'Technological advancements, reported speech, conditionals (Type 2 and 3), secondary exam practice.', 1, true)
            RETURNING id INTO v_unit_id;
        ELSE
            UPDATE units SET title = 'Unit 1: Mass Media, Technology & Scientific Inventions', description = 'Technological advancements, reported speech, conditionals (Type 2 and 3), secondary exam practice.', is_published = true WHERE id = v_unit_id;
        END IF;


        -- Lesson 1: Conditional Sentences (Type 2 & 3) in Science & Technology
        SELECT id INTO v_lesson_id FROM lessons WHERE unit_id = v_unit_id AND sort_order = 1;
        IF v_lesson_id IS NULL THEN
            INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
            VALUES (v_unit_id, 'Conditional Sentences (Type 2 & 3) in Science & Technology', 'To master hypothetical conditionals in present/future (Type 2) and past regrets/hypotheses (Type 3).', '# Conditionals in Advanced English (Type 2 & Type 3)

## 1. Second Conditional (Hypothetical / Unreal Present):
We use Type 2 to imagine impossible or unlikely situations in the present or future.
- **Structure:** `If + Past Simple, would / could + Infinitive`
- *Example:* «If we had more renewable energy plants in Yemen, we **would reduce** power shortages.»

## 2. Third Conditional (Unreal Past / Past Regrets):
We use Type 3 to talk about things that didn''t happen in the past and their imaginary results.
- **Structure:** `If + Past Perfect (had + V3), would have + Past Participle (V3)`
- *Example:* «If engineers **had designed** the dam differently, it **would not have collapsed**.»', 1, true)
            RETURNING id INTO v_lesson_id;
        ELSE
            UPDATE lessons SET title = 'Conditional Sentences (Type 2 & 3) in Science & Technology', learning_objectives = 'To master hypothetical conditionals in present/future (Type 2) and past regrets/hypotheses (Type 3).', content = '# Conditionals in Advanced English (Type 2 & Type 3)

## 1. Second Conditional (Hypothetical / Unreal Present):
We use Type 2 to imagine impossible or unlikely situations in the present or future.
- **Structure:** `If + Past Simple, would / could + Infinitive`
- *Example:* «If we had more renewable energy plants in Yemen, we **would reduce** power shortages.»

## 2. Third Conditional (Unreal Past / Past Regrets):
We use Type 3 to talk about things that didn''t happen in the past and their imaginary results.
- **Structure:** `If + Past Perfect (had + V3), would have + Past Participle (V3)`
- *Example:* «If engineers **had designed** the dam differently, it **would not have collapsed**.»', is_published = true WHERE id = v_lesson_id;
        END IF;

        -- Clean child records for lesson
        DELETE FROM lesson_sections WHERE lesson_id = v_lesson_id;
        DELETE FROM lesson_examples WHERE lesson_id = v_lesson_id;
        DELETE FROM lesson_exercises WHERE lesson_id = v_lesson_id;
        DELETE FROM curriculum_chunks WHERE lesson_id = v_lesson_id;

        INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published) VALUES (v_lesson_id, 'exam_prep', 'Secondary Certificate Exam Focus', 'Key exam questions test the auxiliary combination: had + V3 in the if-clause with would have + V3 in the result clause.', 1, true);
        INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published) VALUES (v_lesson_id, 'Exam Sentence Completion', 'Complete: «If he (study) harder last year, he (pass) the secondary exams with distinction.»', 'If he **had studied** harder last year, he **would have passed** the secondary exams with distinction.', 'Past time marker ''last year'' requires Third Conditional.', 'medium', 1, true);
        INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active) VALUES (v_lesson_id, 'multiple_choice', 'If I had known about the conference, I _______ attended it.', '["would have", "will have", "would", "had"]'::jsonb, '"would have"'::jsonb, 'In Third Conditional, result clause takes: would have + past participle.', 'easy', 1, true);
        INSERT INTO curriculum_chunks (lesson_id, chunk_index, content, keywords) VALUES (v_lesson_id, 1, 'الدرس: Conditional Sentences (Type 2 & 3) in Science & Technology\nالأهداف: To master hypothetical conditionals in present/future (Type 2) and past regrets/hypotheses (Type 3).\nالمحتوى: # Conditionals in Advanced English (Type 2 & Type 3)

## 1. Second Conditional (Hypothetical / Unreal Present):
We use Type 2 to imagine impossible or unlikely situations in the present or future.
- **Structure:** `If + Past Simple, would / could + Infinitive`
- *Example:* «If we had more renewable energy plants in Yemen, we **would reduce** power shortages.»

## 2. Third Conditional (Unreal Past / Past Regrets):
We use Type 3 to talk about things that didn''''t happen in the past and their imaginary results.
- **Structure:** `If + Past Perfect (had + V3), would have + Past Participle (V3)`
- *Example:* «If engineers **had designed** the dam differently, it **would not have collapsed**.»', 'English 12th, Crescent 6, Third Conditional, Second Conditional, Secondary Exam Prep');

    END IF;
END $$;


-- ----------------------------------------------------------
-- Grade 11 | Subject eiman | Part 1 (كتاب الإيمان)
-- ----------------------------------------------------------
DO $$
DECLARE
    v_grade_id integer;
    v_subject_id integer;
    v_grade_subject_id integer;
    v_part_id integer;
    v_unit_id integer;
    v_lesson_id integer;
    v_doc_id integer;
BEGIN
    SELECT id INTO v_grade_id FROM grades WHERE sort_order = 11;
    SELECT id INTO v_subject_id FROM subjects WHERE code = 'eiman';
    
    IF v_grade_id IS NOT NULL AND v_subject_id IS NOT NULL THEN
        -- Link grade_subject
        SELECT id INTO v_grade_subject_id FROM grade_subjects WHERE grade_id = v_grade_id AND subject_id = v_subject_id;
        IF v_grade_subject_id IS NULL THEN
            INSERT INTO grade_subjects (grade_id, subject_id)
            VALUES (v_grade_id, v_subject_id)
            RETURNING id INTO v_grade_subject_id;
        END IF;

        -- Link part
        SELECT id INTO v_part_id FROM parts WHERE grade_subject_id = v_grade_subject_id AND part_number = 1;
        IF v_part_id IS NULL THEN
            INSERT INTO parts (grade_subject_id, part_number, title)
            VALUES (v_grade_subject_id, 1, 'كتاب الإيمان')
            RETURNING id INTO v_part_id;
        ELSE
            UPDATE parts SET title = 'كتاب الإيمان' WHERE id = v_part_id;
        END IF;

        -- Register in curriculum_documents if file provided
        IF 'al_eiman_11th.pdf' <> '' THEN
            SELECT id INTO v_doc_id FROM curriculum_documents WHERE file_url = 'بقية_المنهج/al_eiman_11th.pdf';
            IF v_doc_id IS NULL THEN
                INSERT INTO curriculum_documents (grade_id, subject_id, part_id, title, file_url, processed)
                VALUES (v_grade_id, v_subject_id, v_part_id, 'كتاب الإيمان', 'بقية_المنهج/al_eiman_11th.pdf', true)
                RETURNING id INTO v_doc_id;
            ELSE
                UPDATE curriculum_documents SET grade_id = v_grade_id, subject_id = v_subject_id, part_id = v_part_id, processed = true WHERE id = v_doc_id;
            END IF;
        END IF;


        -- Unit 1: الوحدة الأولى: شعب الإيمان ونواقضه
        SELECT id INTO v_unit_id FROM units WHERE part_id = v_part_id AND sort_order = 1;
        IF v_unit_id IS NULL THEN
            INSERT INTO units (part_id, title, description, sort_order, is_published)
            VALUES (v_part_id, 'الوحدة الأولى: شعب الإيمان ونواقضه', 'شعب الإيمان الستون أو السبعون ونواقض الإيمان والتحذير من النفاق والرياء.', 1, true)
            RETURNING id INTO v_unit_id;
        ELSE
            UPDATE units SET title = 'الوحدة الأولى: شعب الإيمان ونواقضه', description = 'شعب الإيمان الستون أو السبعون ونواقض الإيمان والتحذير من النفاق والرياء.', is_published = true WHERE id = v_unit_id;
        END IF;


        -- Lesson 1: شعب الإيمان وحقيقة زيادة الإيمان ونقصانه
        SELECT id INTO v_lesson_id FROM lessons WHERE unit_id = v_unit_id AND sort_order = 1;
        IF v_lesson_id IS NULL THEN
            INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
            VALUES (v_unit_id, 'شعب الإيمان وحقيقة زيادة الإيمان ونقصانه', 'أن يتعرف الطالب على شعب الإيمان المتعددة وأعلاها لا إله إلا الله وأدناها إماطة الأذى عن الطريق.', '# شعب الإيمان وزيادته ونقصانه

الإيمان قول وعمل، يزيد بالطاعة وينقص بالمعصية. قال رسول الله صلى الله عليه وسلم: «الإيمان بضع وسبعون أو بضع وستون شعبة، فأفضلها قول لا إله إلا الله، وأدناها إماطة الأذى عن الطريق، والحياء شعبة من الإيمان».

## دلالات الحديث:
1. شمولية الإيمان للعبادات القولية والقلبية والعملية.
2. إماطة الأذى عن طريق الناس صدقة وشعبة إيمانية تدل على رقي المجتمع الإسلامي.
3. الحياء خلق الإسلام ومانع من ارتكاب المعاصي والقبائح.', 1, true)
            RETURNING id INTO v_lesson_id;
        ELSE
            UPDATE lessons SET title = 'شعب الإيمان وحقيقة زيادة الإيمان ونقصانه', learning_objectives = 'أن يتعرف الطالب على شعب الإيمان المتعددة وأعلاها لا إله إلا الله وأدناها إماطة الأذى عن الطريق.', content = '# شعب الإيمان وزيادته ونقصانه

الإيمان قول وعمل، يزيد بالطاعة وينقص بالمعصية. قال رسول الله صلى الله عليه وسلم: «الإيمان بضع وسبعون أو بضع وستون شعبة، فأفضلها قول لا إله إلا الله، وأدناها إماطة الأذى عن الطريق، والحياء شعبة من الإيمان».

## دلالات الحديث:
1. شمولية الإيمان للعبادات القولية والقلبية والعملية.
2. إماطة الأذى عن طريق الناس صدقة وشعبة إيمانية تدل على رقي المجتمع الإسلامي.
3. الحياء خلق الإسلام ومانع من ارتكاب المعاصي والقبائح.', is_published = true WHERE id = v_lesson_id;
        END IF;

        -- Clean child records for lesson
        DELETE FROM lesson_sections WHERE lesson_id = v_lesson_id;
        DELETE FROM lesson_examples WHERE lesson_id = v_lesson_id;
        DELETE FROM lesson_exercises WHERE lesson_id = v_lesson_id;
        DELETE FROM curriculum_chunks WHERE lesson_id = v_lesson_id;

        INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published) VALUES (v_lesson_id, 'aqeedah', 'شمولية شعب الإيمان', 'الإيمان ليس مجرد أماني في القلب بل هو منهج حياة متكامل ينعكس في سلوك الفرد.', 1, true);
        INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published) VALUES (v_lesson_id, 'تطبيق سلوكي', 'اذكر عملاً يومياً بسيطاً يعتبره الإسلام شعبة من شعب الإيمان.', 'إماطة الأذى (كالحجارة والقمامة) عن طريق المارة والشارع العام.', 'أدنى شعب الإيمان ومظهره الحضاري.', 'easy', 1, true);
        INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active) VALUES (v_lesson_id, 'multiple_choice', 'ما هي أعلى شعب الإيمان كما جاء في الحديث الشريف؟', '["قول لا إله إلا الله", "إماطة الأذى عن الطريق", "الحياء", "الصدقة بالمال"]'::jsonb, '"قول لا إله إلا الله"'::jsonb, 'أعلى شعب الإيمان كلمة التوحيد: لا إله إلا الله.', 'easy', 1, true);
        INSERT INTO curriculum_chunks (lesson_id, chunk_index, content, keywords) VALUES (v_lesson_id, 1, 'الدرس: شعب الإيمان وحقيقة زيادة الإيمان ونقصانه\nالأهداف: أن يتعرف الطالب على شعب الإيمان المتعددة وأعلاها لا إله إلا الله وأدناها إماطة الأذى عن الطريق.\nالمحتوى: # شعب الإيمان وزيادته ونقصانه

الإيمان قول وعمل، يزيد بالطاعة وينقص بالمعصية. قال رسول الله صلى الله عليه وسلم: «الإيمان بضع وسبعون أو بضع وستون شعبة، فأفضلها قول لا إله إلا الله، وأدناها إماطة الأذى عن الطريق، والحياء شعبة من الإيمان».

## دلالات الحديث:
1. شمولية الإيمان للعبادات القولية والقلبية والعملية.
2. إماطة الأذى عن طريق الناس صدقة وشعبة إيمانية تدل على رقي المجتمع الإسلامي.
3. الحياء خلق الإسلام ومانع من ارتكاب المعاصي والقبائح.', 'كتاب الإيمان, الثاني الثانوي علمي, شعب الإيمان, الحياء, إماطة الأذى');

    END IF;
END $$;


-- ----------------------------------------------------------
-- Grade 11 | Subject hadith | Part 1 (الحديث الشريف والفقه - الجزء الأول)
-- ----------------------------------------------------------
DO $$
DECLARE
    v_grade_id integer;
    v_subject_id integer;
    v_grade_subject_id integer;
    v_part_id integer;
    v_unit_id integer;
    v_lesson_id integer;
    v_doc_id integer;
BEGIN
    SELECT id INTO v_grade_id FROM grades WHERE sort_order = 11;
    SELECT id INTO v_subject_id FROM subjects WHERE code = 'hadith';
    
    IF v_grade_id IS NOT NULL AND v_subject_id IS NOT NULL THEN
        -- Link grade_subject
        SELECT id INTO v_grade_subject_id FROM grade_subjects WHERE grade_id = v_grade_id AND subject_id = v_subject_id;
        IF v_grade_subject_id IS NULL THEN
            INSERT INTO grade_subjects (grade_id, subject_id)
            VALUES (v_grade_id, v_subject_id)
            RETURNING id INTO v_grade_subject_id;
        END IF;

        -- Link part
        SELECT id INTO v_part_id FROM parts WHERE grade_subject_id = v_grade_subject_id AND part_number = 1;
        IF v_part_id IS NULL THEN
            INSERT INTO parts (grade_subject_id, part_number, title)
            VALUES (v_grade_subject_id, 1, 'الحديث الشريف والفقه - الجزء الأول')
            RETURNING id INTO v_part_id;
        ELSE
            UPDATE parts SET title = 'الحديث الشريف والفقه - الجزء الأول' WHERE id = v_part_id;
        END IF;

        -- Register in curriculum_documents if file provided
        IF 'al_hadith_fikh_part1_11th.pdf' <> '' THEN
            SELECT id INTO v_doc_id FROM curriculum_documents WHERE file_url = 'بقية_المنهج/al_hadith_fikh_part1_11th.pdf';
            IF v_doc_id IS NULL THEN
                INSERT INTO curriculum_documents (grade_id, subject_id, part_id, title, file_url, processed)
                VALUES (v_grade_id, v_subject_id, v_part_id, 'الحديث الشريف والفقه - الجزء الأول', 'بقية_المنهج/al_hadith_fikh_part1_11th.pdf', true)
                RETURNING id INTO v_doc_id;
            ELSE
                UPDATE curriculum_documents SET grade_id = v_grade_id, subject_id = v_subject_id, part_id = v_part_id, processed = true WHERE id = v_doc_id;
            END IF;
        END IF;


        -- Unit 1: الوحدة الأولى: أحاديث المعاملات المالية وأخلاقيات الكسب
        SELECT id INTO v_unit_id FROM units WHERE part_id = v_part_id AND sort_order = 1;
        IF v_unit_id IS NULL THEN
            INSERT INTO units (part_id, title, description, sort_order, is_published)
            VALUES (v_part_id, 'الوحدة الأولى: أحاديث المعاملات المالية وأخلاقيات الكسب', 'أحاديث البيوع والشروط وحرمة الغش والربا وأكل أموال الناس بالباطل.', 1, true)
            RETURNING id INTO v_unit_id;
        ELSE
            UPDATE units SET title = 'الوحدة الأولى: أحاديث المعاملات المالية وأخلاقيات الكسب', description = 'أحاديث البيوع والشروط وحرمة الغش والربا وأكل أموال الناس بالباطل.', is_published = true WHERE id = v_unit_id;
        END IF;


        -- Lesson 1: أخلاقيات البيع والشراء وبركة الصدق والأمانة
        SELECT id INTO v_lesson_id FROM lessons WHERE unit_id = v_unit_id AND sort_order = 1;
        IF v_lesson_id IS NULL THEN
            INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
            VALUES (v_unit_id, 'أخلاقيات البيع والشراء وبركة الصدق والأمانة', 'أن يستوعب الطالب هدي الإسلام في التجارة وأثر الصدق والأمانة في حلول البركة.', '# أخلاقيات البيع والشراء والصدق في التجارة

عن حكيم بن حزام رضي الله عنه عن النبي صلى الله عليه وسلم قال:
«الْبَيِّعَانِ بِالْخِيَارِ مَا لَمْ يَتَفَرَّقَا، فَإِنْ صَدَقَا وَبَيَّنَا بُورِكَ لَهُمَا فِي بَيْعِهِمَا، وَإِنْ كَتَمَا وَكَذَبَا مُحِقَتْ بَرَكَةُ بَيْعِهِمَا».

## المبادئ الاقتصادية الإسلامية:
1. الشفافية والبيان: يحرم كتمان العيوب أو تزييف السلع.
2. التراضي التام بين البائع والمشتري.
3. البركة ثمرة الصدق والإخلاص في المعاملات المالية.', 1, true)
            RETURNING id INTO v_lesson_id;
        ELSE
            UPDATE lessons SET title = 'أخلاقيات البيع والشراء وبركة الصدق والأمانة', learning_objectives = 'أن يستوعب الطالب هدي الإسلام في التجارة وأثر الصدق والأمانة في حلول البركة.', content = '# أخلاقيات البيع والشراء والصدق في التجارة

عن حكيم بن حزام رضي الله عنه عن النبي صلى الله عليه وسلم قال:
«الْبَيِّعَانِ بِالْخِيَارِ مَا لَمْ يَتَفَرَّقَا، فَإِنْ صَدَقَا وَبَيَّنَا بُورِكَ لَهُمَا فِي بَيْعِهِمَا، وَإِنْ كَتَمَا وَكَذَبَا مُحِقَتْ بَرَكَةُ بَيْعِهِمَا».

## المبادئ الاقتصادية الإسلامية:
1. الشفافية والبيان: يحرم كتمان العيوب أو تزييف السلع.
2. التراضي التام بين البائع والمشتري.
3. البركة ثمرة الصدق والإخلاص في المعاملات المالية.', is_published = true WHERE id = v_lesson_id;
        END IF;

        -- Clean child records for lesson
        DELETE FROM lesson_sections WHERE lesson_id = v_lesson_id;
        DELETE FROM lesson_examples WHERE lesson_id = v_lesson_id;
        DELETE FROM lesson_exercises WHERE lesson_id = v_lesson_id;
        DELETE FROM curriculum_chunks WHERE lesson_id = v_lesson_id;

        INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published) VALUES (v_lesson_id, 'islamic_finance', 'حرمة الغش', 'قال رسول الله صلى الله عليه وسلم: «من غش فليس منا».', 1, true);
        INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published) VALUES (v_lesson_id, 'تطبيق في البيع', 'ما حكم البائع الذي يخفي عيباً في سيارة أو هاتف عند بيعه للمشتري؟', 'محرم شرعاً ويعد غشاً وخيانة للأمانة، ويمحق الله بركة كسبه وللمشتري خيار فسخ البيع أو التعويض.', 'كتمان العيب كذب ومحق للبركة.', 'easy', 1, true);
        INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active) VALUES (v_lesson_id, 'multiple_choice', 'ما عاقبة كتمان العيوب والكذب في البيع والشراء كما بين الحديث الشريف؟', '["محق بركة البيع", "زيادة الربح الحلال", "نيل رضا الناس", "توسيع التجارة"]'::jsonb, '"محق بركة البيع"'::jsonb, '«وإن كتما وكذبا محقت بركة بيعهما».', 'easy', 1, true);
        INSERT INTO curriculum_chunks (lesson_id, chunk_index, content, keywords) VALUES (v_lesson_id, 1, 'الدرس: أخلاقيات البيع والشراء وبركة الصدق والأمانة\nالأهداف: أن يستوعب الطالب هدي الإسلام في التجارة وأثر الصدق والأمانة في حلول البركة.\nالمحتوى: # أخلاقيات البيع والشراء والصدق في التجارة

عن حكيم بن حزام رضي الله عنه عن النبي صلى الله عليه وسلم قال:
«الْبَيِّعَانِ بِالْخِيَارِ مَا لَمْ يَتَفَرَّقَا، فَإِنْ صَدَقَا وَبَيَّنَا بُورِكَ لَهُمَا فِي بَيْعِهِمَا، وَإِنْ كَتَمَا وَكَذَبَا مُحِقَتْ بَرَكَةُ بَيْعِهِمَا».

## المبادئ الاقتصادية الإسلامية:
1. الشفافية والبيان: يحرم كتمان العيوب أو تزييف السلع.
2. التراضي التام بين البائع والمشتري.
3. البركة ثمرة الصدق والإخلاص في المعاملات المالية.', 'الحديث الشريف, الثاني الثانوي علمي, البيعان بالخيار, الصدق في البيع, البركة');

    END IF;
END $$;


-- ----------------------------------------------------------
-- Grade 11 | Subject sira | Part 1 (السيرة النبوية - الجزء الأول)
-- ----------------------------------------------------------
DO $$
DECLARE
    v_grade_id integer;
    v_subject_id integer;
    v_grade_subject_id integer;
    v_part_id integer;
    v_unit_id integer;
    v_lesson_id integer;
    v_doc_id integer;
BEGIN
    SELECT id INTO v_grade_id FROM grades WHERE sort_order = 11;
    SELECT id INTO v_subject_id FROM subjects WHERE code = 'sira';
    
    IF v_grade_id IS NOT NULL AND v_subject_id IS NOT NULL THEN
        -- Link grade_subject
        SELECT id INTO v_grade_subject_id FROM grade_subjects WHERE grade_id = v_grade_id AND subject_id = v_subject_id;
        IF v_grade_subject_id IS NULL THEN
            INSERT INTO grade_subjects (grade_id, subject_id)
            VALUES (v_grade_id, v_subject_id)
            RETURNING id INTO v_grade_subject_id;
        END IF;

        -- Link part
        SELECT id INTO v_part_id FROM parts WHERE grade_subject_id = v_grade_subject_id AND part_number = 1;
        IF v_part_id IS NULL THEN
            INSERT INTO parts (grade_subject_id, part_number, title)
            VALUES (v_grade_subject_id, 1, 'السيرة النبوية - الجزء الأول')
            RETURNING id INTO v_part_id;
        ELSE
            UPDATE parts SET title = 'السيرة النبوية - الجزء الأول' WHERE id = v_part_id;
        END IF;

        -- Register in curriculum_documents if file provided
        IF 'al_sira_part1_11th.pdf' <> '' THEN
            SELECT id INTO v_doc_id FROM curriculum_documents WHERE file_url = 'بقية_المنهج/al_sira_part1_11th.pdf';
            IF v_doc_id IS NULL THEN
                INSERT INTO curriculum_documents (grade_id, subject_id, part_id, title, file_url, processed)
                VALUES (v_grade_id, v_subject_id, v_part_id, 'السيرة النبوية - الجزء الأول', 'بقية_المنهج/al_sira_part1_11th.pdf', true)
                RETURNING id INTO v_doc_id;
            ELSE
                UPDATE curriculum_documents SET grade_id = v_grade_id, subject_id = v_subject_id, part_id = v_part_id, processed = true WHERE id = v_doc_id;
            END IF;
        END IF;


        -- Unit 1: الوحدة الأولى: صلح الحديبية والفتح المبين
        SELECT id INTO v_unit_id FROM units WHERE part_id = v_part_id AND sort_order = 1;
        IF v_unit_id IS NULL THEN
            INSERT INTO units (part_id, title, description, sort_order, is_published)
            VALUES (v_part_id, 'الوحدة الأولى: صلح الحديبية والفتح المبين', 'أحداث صلح الحديبية وحكمة النبي القيادية في بنود الصلح والنتائج الاستراتيجية العظيمة.', 1, true)
            RETURNING id INTO v_unit_id;
        ELSE
            UPDATE units SET title = 'الوحدة الأولى: صلح الحديبية والفتح المبين', description = 'أحداث صلح الحديبية وحكمة النبي القيادية في بنود الصلح والنتائج الاستراتيجية العظيمة.', is_published = true WHERE id = v_unit_id;
        END IF;


        -- Lesson 1: صلح الحديبية (6 هـ) والفتح الدبلوماسي المبين
        SELECT id INTO v_lesson_id FROM lessons WHERE unit_id = v_unit_id AND sort_order = 1;
        IF v_lesson_id IS NULL THEN
            INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
            VALUES (v_unit_id, 'صلح الحديبية (6 هـ) والفتح الدبلوماسي المبين', 'أن يحلل الطالب بنود صلح الحديبية وكيف سماه الله فتحاً مبيناً وتوسع نشر الدعوة سلماً.', '# صلح الحديبية: الفتح المبين (6 هـ)

## 1. الحدث:
خرج النبي صلى الله عليه وسلم في ألف وأربعمائة من أصحابه معتمرين غير محاربين، فصدتهم قريش عند الحديبية.

## 2. بنود الصلح:
- وضع الحرب بين الطرفين عشر سنين.
- تأجيل العمرة إلى العام القادم.
- حرية القبائل في الدخول في حلف قريش أو حلف المسلمين (فدخلت خزاعة في حلف النبي).

## 3. لماذا كان فتحاً مبيناً؟
سماه الله فتحاً مبيناً في سورة الفتح ﴿إِنَّا فَتَحْنَا لَكَ فَتْحًا مُّبِينًا﴾؛ لأن الهدنة أتاحت للمسلمين حرية التنقل والحوار السلمي، فدخل في الإسلام في السنتين التاليتين للصلح أضعاف من دخلوا فيه طوال العشرين سنة السابقة!', 1, true)
            RETURNING id INTO v_lesson_id;
        ELSE
            UPDATE lessons SET title = 'صلح الحديبية (6 هـ) والفتح الدبلوماسي المبين', learning_objectives = 'أن يحلل الطالب بنود صلح الحديبية وكيف سماه الله فتحاً مبيناً وتوسع نشر الدعوة سلماً.', content = '# صلح الحديبية: الفتح المبين (6 هـ)

## 1. الحدث:
خرج النبي صلى الله عليه وسلم في ألف وأربعمائة من أصحابه معتمرين غير محاربين، فصدتهم قريش عند الحديبية.

## 2. بنود الصلح:
- وضع الحرب بين الطرفين عشر سنين.
- تأجيل العمرة إلى العام القادم.
- حرية القبائل في الدخول في حلف قريش أو حلف المسلمين (فدخلت خزاعة في حلف النبي).

## 3. لماذا كان فتحاً مبيناً؟
سماه الله فتحاً مبيناً في سورة الفتح ﴿إِنَّا فَتَحْنَا لَكَ فَتْحًا مُّبِينًا﴾؛ لأن الهدنة أتاحت للمسلمين حرية التنقل والحوار السلمي، فدخل في الإسلام في السنتين التاليتين للصلح أضعاف من دخلوا فيه طوال العشرين سنة السابقة!', is_published = true WHERE id = v_lesson_id;
        END IF;

        -- Clean child records for lesson
        DELETE FROM lesson_sections WHERE lesson_id = v_lesson_id;
        DELETE FROM lesson_examples WHERE lesson_id = v_lesson_id;
        DELETE FROM lesson_exercises WHERE lesson_id = v_lesson_id;
        DELETE FROM curriculum_chunks WHERE lesson_id = v_lesson_id;

        INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published) VALUES (v_lesson_id, 'diplomacy', 'الرؤية الدبلوماسية', 'أثبت الصلح أن السلام يخدم انتشار الحقيقة والقيم أكثر من الحروب.', 1, true);
        INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published) VALUES (v_lesson_id, 'التحليل السياسي للصلح', 'لماذا اعتبر صلح الحديبية أعظم فتح سياسي ودعوي للمسلمين رغم صعوبة بنوده ظاهرياً؟', 'لأنه أقر لأول مرة بالدولة الإسلامية في المدينة كقوة مكافئة لقريش، وأوقف الحروب مما سمح بنشر الإسلام بالحكمة والموعظة الحسنة ودخول كبار القادة فيه كخالد بن الوليد وعمرو بن العاص.', 'البصيرة النبوية أدركت أبعاد المستقبل.', 'medium', 1, true);
        INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active) VALUES (v_lesson_id, 'multiple_choice', 'ما السورة الكريمة التي نزلت عند عودة المسلمين من صلح الحديبية واصفة إياه بالفتح المبين؟', '["سورة الفتح", "سورة النصر", "سورة الأنفال", "سورة التوبة"]'::jsonb, '"سورة الفتح"'::jsonb, 'قال تعالى في مطلعها: ﴿إِنَّا فَتَحْنَا لَكَ فَتْحًا مُّبِينًا﴾.', 'easy', 1, true);
        INSERT INTO curriculum_chunks (lesson_id, chunk_index, content, keywords) VALUES (v_lesson_id, 1, 'الدرس: صلح الحديبية (6 هـ) والفتح الدبلوماسي المبين\nالأهداف: أن يحلل الطالب بنود صلح الحديبية وكيف سماه الله فتحاً مبيناً وتوسع نشر الدعوة سلماً.\nالمحتوى: # صلح الحديبية: الفتح المبين (6 هـ)

## 1. الحدث:
خرج النبي صلى الله عليه وسلم في ألف وأربعمائة من أصحابه معتمرين غير محاربين، فصدتهم قريش عند الحديبية.

## 2. بنود الصلح:
- وضع الحرب بين الطرفين عشر سنين.
- تأجيل العمرة إلى العام القادم.
- حرية القبائل في الدخول في حلف قريش أو حلف المسلمين (فدخلت خزاعة في حلف النبي).

## 3. لماذا كان فتحاً مبيناً؟
سماه الله فتحاً مبيناً في سورة الفتح ﴿إِنَّا فَتَحْنَا لَكَ فَتْحًا مُّبِينًا﴾؛ لأن الهدنة أتاحت للمسلمين حرية التنقل والحوار السلمي، فدخل في الإسلام في السنتين التاليتين للصلح أضعاف من دخلوا فيه طوال العشرين سنة السابقة!', 'السيرة النبوية, الثاني الثانوي علمي, صلح الحديبية, سورة الفتح, الفتح المبين, 6 هـ');

    END IF;
END $$;


-- ----------------------------------------------------------
-- Grade 12 | Subject eiman | Part 1 (كتاب الإيمان)
-- ----------------------------------------------------------
DO $$
DECLARE
    v_grade_id integer;
    v_subject_id integer;
    v_grade_subject_id integer;
    v_part_id integer;
    v_unit_id integer;
    v_lesson_id integer;
    v_doc_id integer;
BEGIN
    SELECT id INTO v_grade_id FROM grades WHERE sort_order = 12;
    SELECT id INTO v_subject_id FROM subjects WHERE code = 'eiman';
    
    IF v_grade_id IS NOT NULL AND v_subject_id IS NOT NULL THEN
        -- Link grade_subject
        SELECT id INTO v_grade_subject_id FROM grade_subjects WHERE grade_id = v_grade_id AND subject_id = v_subject_id;
        IF v_grade_subject_id IS NULL THEN
            INSERT INTO grade_subjects (grade_id, subject_id)
            VALUES (v_grade_id, v_subject_id)
            RETURNING id INTO v_grade_subject_id;
        END IF;

        -- Link part
        SELECT id INTO v_part_id FROM parts WHERE grade_subject_id = v_grade_subject_id AND part_number = 1;
        IF v_part_id IS NULL THEN
            INSERT INTO parts (grade_subject_id, part_number, title)
            VALUES (v_grade_subject_id, 1, 'كتاب الإيمان')
            RETURNING id INTO v_part_id;
        ELSE
            UPDATE parts SET title = 'كتاب الإيمان' WHERE id = v_part_id;
        END IF;

        -- Register in curriculum_documents if file provided
        IF 'al_eiman_12th.pdf' <> '' THEN
            SELECT id INTO v_doc_id FROM curriculum_documents WHERE file_url = 'بقية_المنهج/al_eiman_12th.pdf';
            IF v_doc_id IS NULL THEN
                INSERT INTO curriculum_documents (grade_id, subject_id, part_id, title, file_url, processed)
                VALUES (v_grade_id, v_subject_id, v_part_id, 'كتاب الإيمان', 'بقية_المنهج/al_eiman_12th.pdf', true)
                RETURNING id INTO v_doc_id;
            ELSE
                UPDATE curriculum_documents SET grade_id = v_grade_id, subject_id = v_subject_id, part_id = v_part_id, processed = true WHERE id = v_doc_id;
            END IF;
        END IF;


        -- Unit 1: الوحدة الأولى: الإيمان بالقضاء والقدر ومواجهة الابتلاء
        SELECT id INTO v_unit_id FROM units WHERE part_id = v_part_id AND sort_order = 1;
        IF v_unit_id IS NULL THEN
            INSERT INTO units (part_id, title, description, sort_order, is_published)
            VALUES (v_part_id, 'الوحدة الأولى: الإيمان بالقضاء والقدر ومواجهة الابتلاء', 'مراتب القضاء والقدر الأربعة، الأخذ بالأسباب، والرضا والطمأنينة.', 1, true)
            RETURNING id INTO v_unit_id;
        ELSE
            UPDATE units SET title = 'الوحدة الأولى: الإيمان بالقضاء والقدر ومواجهة الابتلاء', description = 'مراتب القضاء والقدر الأربعة، الأخذ بالأسباب، والرضا والطمأنينة.', is_published = true WHERE id = v_unit_id;
        END IF;


        -- Lesson 1: مراتب الإيمان بالقضاء والقدر والأخذ بالأسباب
        SELECT id INTO v_lesson_id FROM lessons WHERE unit_id = v_unit_id AND sort_order = 1;
        IF v_lesson_id IS NULL THEN
            INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
            VALUES (v_unit_id, 'مراتب الإيمان بالقضاء والقدر والأخذ بالأسباب', 'أن يتعرف الطالب على المراتب الأربعة للقدر (العلم، الكتابة، المشيئة، الخلق) والجمع بين التوكل والعمل.', '# الإيمان بالقضاء والقدر

## 1. مراتب القدر الأربعة:
1. **العلم:** علم الله الأزلي الشامل بكل شيء قبل كونه.
2. **الكتابة:** كتابة مقادير كل شيء في اللوح المحفوظ.
3. **المشيئة:** مشيئة الله النافذة التي لا راد لأمره؛ فما شاء الله كان وما لم يشأ لم يكن.
4. **الخلق:** خلق الله لجميع الكائنات وأفعالها، ﴿اللَّهُ خَالِقُ كُلِّ شَيْءٍ﴾.

## 2. الأخذ بالأسباب والتوكل:
الإسلام لا يعرف التواكل أو الجبرية السلبية، بل يوجب الأخذ بالأسباب كاملة مع تفويض النتائج لله تعالى. قال النبي صلى الله عليه وسلم لمن سأله أعقل ناقتي أم أتوكل؟: «اعْقِلْهَا وَتَوَكَّلْ».', 1, true)
            RETURNING id INTO v_lesson_id;
        ELSE
            UPDATE lessons SET title = 'مراتب الإيمان بالقضاء والقدر والأخذ بالأسباب', learning_objectives = 'أن يتعرف الطالب على المراتب الأربعة للقدر (العلم، الكتابة، المشيئة، الخلق) والجمع بين التوكل والعمل.', content = '# الإيمان بالقضاء والقدر

## 1. مراتب القدر الأربعة:
1. **العلم:** علم الله الأزلي الشامل بكل شيء قبل كونه.
2. **الكتابة:** كتابة مقادير كل شيء في اللوح المحفوظ.
3. **المشيئة:** مشيئة الله النافذة التي لا راد لأمره؛ فما شاء الله كان وما لم يشأ لم يكن.
4. **الخلق:** خلق الله لجميع الكائنات وأفعالها، ﴿اللَّهُ خَالِقُ كُلِّ شَيْءٍ﴾.

## 2. الأخذ بالأسباب والتوكل:
الإسلام لا يعرف التواكل أو الجبرية السلبية، بل يوجب الأخذ بالأسباب كاملة مع تفويض النتائج لله تعالى. قال النبي صلى الله عليه وسلم لمن سأله أعقل ناقتي أم أتوكل؟: «اعْقِلْهَا وَتَوَكَّلْ».', is_published = true WHERE id = v_lesson_id;
        END IF;

        -- Clean child records for lesson
        DELETE FROM lesson_sections WHERE lesson_id = v_lesson_id;
        DELETE FROM lesson_examples WHERE lesson_id = v_lesson_id;
        DELETE FROM lesson_exercises WHERE lesson_id = v_lesson_id;
        DELETE FROM curriculum_chunks WHERE lesson_id = v_lesson_id;

        INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published) VALUES (v_lesson_id, 'philosophy', 'أثر الإيمان بالقدر', 'يمنح النفس البشرية شجاعة هائلة وسكينة تامة عند الشدائد، ويدفع الكبر عند النجاح لأن التوفيق من الله.', 1, true);
        INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published) VALUES (v_lesson_id, 'مفهوم التوكل', 'ما الفرق بين التوكل المشروع والتواكل المذموم؟', 'التوكل: بذل الجهد والاجتهاد والأخذ بجميع الأسباب المتاحة مع الاعتماد القلبي على الله. التواكل: ترك الأسباب والتقاعس بدعوى انتظار القدر.', 'الأخذ بالأسباب من صميم طاعة الله.', 'easy', 1, true);
        INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active) VALUES (v_lesson_id, 'multiple_choice', 'ما هي أولى مراتب الإيمان بالقضاء والقدر؟', '["العلم الإلهي الأزلي", "الكتابة في اللوح المحفوظ", "المشيئة النافذة", "الخلق والتكوين"]'::jsonb, '"العلم الإلهي الأزلي"'::jsonb, 'المراتب الأربعة مرتبة: العلم، الكتابة، المشيئة، ثم الخلق.', 'easy', 1, true);
        INSERT INTO curriculum_chunks (lesson_id, chunk_index, content, keywords) VALUES (v_lesson_id, 1, 'الدرس: مراتب الإيمان بالقضاء والقدر والأخذ بالأسباب\nالأهداف: أن يتعرف الطالب على المراتب الأربعة للقدر (العلم، الكتابة، المشيئة، الخلق) والجمع بين التوكل والعمل.\nالمحتوى: # الإيمان بالقضاء والقدر

## 1. مراتب القدر الأربعة:
1. **العلم:** علم الله الأزلي الشامل بكل شيء قبل كونه.
2. **الكتابة:** كتابة مقادير كل شيء في اللوح المحفوظ.
3. **المشيئة:** مشيئة الله النافذة التي لا راد لأمره؛ فما شاء الله كان وما لم يشأ لم يكن.
4. **الخلق:** خلق الله لجميع الكائنات وأفعالها، ﴿اللَّهُ خَالِقُ كُلِّ شَيْءٍ﴾.

## 2. الأخذ بالأسباب والتوكل:
الإسلام لا يعرف التواكل أو الجبرية السلبية، بل يوجب الأخذ بالأسباب كاملة مع تفويض النتائج لله تعالى. قال النبي صلى الله عليه وسلم لمن سأله أعقل ناقتي أم أتوكل؟: «اعْقِلْهَا وَتَوَكَّلْ».', 'كتاب الإيمان, الثالث الثانوي علمي, القضاء والقدر, مراتب القدر, اعقلها وتوكل');

    END IF;
END $$;


-- ----------------------------------------------------------
-- Grade 12 | Subject hadith | Part 1 (الحديث الشريف والتهذيب)
-- ----------------------------------------------------------
DO $$
DECLARE
    v_grade_id integer;
    v_subject_id integer;
    v_grade_subject_id integer;
    v_part_id integer;
    v_unit_id integer;
    v_lesson_id integer;
    v_doc_id integer;
BEGIN
    SELECT id INTO v_grade_id FROM grades WHERE sort_order = 12;
    SELECT id INTO v_subject_id FROM subjects WHERE code = 'hadith';
    
    IF v_grade_id IS NOT NULL AND v_subject_id IS NOT NULL THEN
        -- Link grade_subject
        SELECT id INTO v_grade_subject_id FROM grade_subjects WHERE grade_id = v_grade_id AND subject_id = v_subject_id;
        IF v_grade_subject_id IS NULL THEN
            INSERT INTO grade_subjects (grade_id, subject_id)
            VALUES (v_grade_id, v_subject_id)
            RETURNING id INTO v_grade_subject_id;
        END IF;

        -- Link part
        SELECT id INTO v_part_id FROM parts WHERE grade_subject_id = v_grade_subject_id AND part_number = 1;
        IF v_part_id IS NULL THEN
            INSERT INTO parts (grade_subject_id, part_number, title)
            VALUES (v_grade_subject_id, 1, 'الحديث الشريف والتهذيب')
            RETURNING id INTO v_part_id;
        ELSE
            UPDATE parts SET title = 'الحديث الشريف والتهذيب' WHERE id = v_part_id;
        END IF;

        -- Register in curriculum_documents if file provided
        IF 'al_hadith_fikh_12th.pdf' <> '' THEN
            SELECT id INTO v_doc_id FROM curriculum_documents WHERE file_url = 'بقية_المنهج/al_hadith_fikh_12th.pdf';
            IF v_doc_id IS NULL THEN
                INSERT INTO curriculum_documents (grade_id, subject_id, part_id, title, file_url, processed)
                VALUES (v_grade_id, v_subject_id, v_part_id, 'الحديث الشريف والتهذيب', 'بقية_المنهج/al_hadith_fikh_12th.pdf', true)
                RETURNING id INTO v_doc_id;
            ELSE
                UPDATE curriculum_documents SET grade_id = v_grade_id, subject_id = v_subject_id, part_id = v_part_id, processed = true WHERE id = v_doc_id;
            END IF;
        END IF;


        -- Unit 1: الوحدة الأولى: أحاديث المسؤولية العامة وحقوق الإنسان
        SELECT id INTO v_unit_id FROM units WHERE part_id = v_part_id AND sort_order = 1;
        IF v_unit_id IS NULL THEN
            INSERT INTO units (part_id, title, description, sort_order, is_published)
            VALUES (v_part_id, 'الوحدة الأولى: أحاديث المسؤولية العامة وحقوق الإنسان', 'حديث كلكم راع، حرمة الدماء والأموال، والتكافل والتراحم الاجتماعي.', 1, true)
            RETURNING id INTO v_unit_id;
        ELSE
            UPDATE units SET title = 'الوحدة الأولى: أحاديث المسؤولية العامة وحقوق الإنسان', description = 'حديث كلكم راع، حرمة الدماء والأموال، والتكافل والتراحم الاجتماعي.', is_published = true WHERE id = v_unit_id;
        END IF;


        -- Lesson 1: حديث المسؤولية الاجتماعية: «كلكم راع وكلكم مسؤول عن رعيته»
        SELECT id INTO v_lesson_id FROM lessons WHERE unit_id = v_unit_id AND sort_order = 1;
        IF v_lesson_id IS NULL THEN
            INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
            VALUES (v_unit_id, 'حديث المسؤولية الاجتماعية: «كلكم راع وكلكم مسؤول عن رعيته»', 'أن يشرح الطالب الحديث الشريف ويدرك أن كل فرد في المجتمع مؤتمن وله دور ومسؤولية يحاسب عليها.', '# حديث المسؤولية الاجتماعية العامة

عن عبد الله بن عمر رضي الله عنهما قال: سمعت رسول الله صلى الله عليه وسلم يقول:
«كُلُّكُمْ رَاعٍ، وَكُلُّكُمْ مَسْئُولٌ عَنْ رَعِيَّتِهِ، الإِمَامُ رَاعٍ وَمَسْئُولٌ عَنْ رَعِيَّتِهِ، وَالرَّجُلُ رَاعٍ فِي أَهْلِهِ وَهُوَ مَسْئُولٌ عَنْ رَعِيَّتِهِ، وَالمَرْأَةُ رَاعِيَةٌ فِي بَيْتِ زَوْجِهَا وَمَسْئُولَةٌ عَنْ رَعِيَّتِهَا، وَالخَادِمُ رَاعٍ فِي مَالِ سَيِّدِهِ وَمَسْئُولٌ عَنْ رَعِيَّتِهِ، أَلَا فَكُلُّكُمْ رَاعٍ، وَكُلُّكُمْ مَسْئُولٌ عَنْ رَعِيَّتِهِ».

## قيم الحديث الحضارية:
1. تعميم المسؤولية وإلغاء فكرة الاتكالية أو اللامبالاة.
2. الحاكم والمسؤول مؤتمن ومحاسب أمام الله والشعب.
3. رعاية الأسرة والنشء ركيزة استقرار المجتمع وقوته.', 1, true)
            RETURNING id INTO v_lesson_id;
        ELSE
            UPDATE lessons SET title = 'حديث المسؤولية الاجتماعية: «كلكم راع وكلكم مسؤول عن رعيته»', learning_objectives = 'أن يشرح الطالب الحديث الشريف ويدرك أن كل فرد في المجتمع مؤتمن وله دور ومسؤولية يحاسب عليها.', content = '# حديث المسؤولية الاجتماعية العامة

عن عبد الله بن عمر رضي الله عنهما قال: سمعت رسول الله صلى الله عليه وسلم يقول:
«كُلُّكُمْ رَاعٍ، وَكُلُّكُمْ مَسْئُولٌ عَنْ رَعِيَّتِهِ، الإِمَامُ رَاعٍ وَمَسْئُولٌ عَنْ رَعِيَّتِهِ، وَالرَّجُلُ رَاعٍ فِي أَهْلِهِ وَهُوَ مَسْئُولٌ عَنْ رَعِيَّتِهِ، وَالمَرْأَةُ رَاعِيَةٌ فِي بَيْتِ زَوْجِهَا وَمَسْئُولَةٌ عَنْ رَعِيَّتِهَا، وَالخَادِمُ رَاعٍ فِي مَالِ سَيِّدِهِ وَمَسْئُولٌ عَنْ رَعِيَّتِهِ، أَلَا فَكُلُّكُمْ رَاعٍ، وَكُلُّكُمْ مَسْئُولٌ عَنْ رَعِيَّتِهِ».

## قيم الحديث الحضارية:
1. تعميم المسؤولية وإلغاء فكرة الاتكالية أو اللامبالاة.
2. الحاكم والمسؤول مؤتمن ومحاسب أمام الله والشعب.
3. رعاية الأسرة والنشء ركيزة استقرار المجتمع وقوته.', is_published = true WHERE id = v_lesson_id;
        END IF;

        -- Clean child records for lesson
        DELETE FROM lesson_sections WHERE lesson_id = v_lesson_id;
        DELETE FROM lesson_examples WHERE lesson_id = v_lesson_id;
        DELETE FROM lesson_exercises WHERE lesson_id = v_lesson_id;
        DELETE FROM curriculum_chunks WHERE lesson_id = v_lesson_id;

        INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published) VALUES (v_lesson_id, 'ethics', 'مبدأ الأمانة', 'الرعاية تعني الحماية، والتربية، والعدل، وحفظ الحقوق، وليس التسلط والقهر.', 1, true);
        INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published) VALUES (v_lesson_id, 'تطبيق المسؤولية', 'كيف يطبق طالب الثانوية مبدأ «كلكم راع» في مدرسته ومجتمعه؟', 'برعاية وقته ودراسته، والتعاون مع زملائه، والحفاظ على أثاث مدرسته ونظافتها، ومساعدة المحتاجين.', 'المسؤولية تبدأ من أصغر تفاصيل السلوك اليومي.', 'easy', 1, true);
        INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active) VALUES (v_lesson_id, 'multiple_choice', 'ما المبدأ الاجتماعي الأساسي الذي يقرره حديث: «كلكم راع وكلكم مسؤول عن رعيته»؟', '["المسؤولية التضامنية الفردية والجماعية", "التواكل على الآخرين", "اختصاص الحاكم فقط بالمسؤولية", "الفردية والعزلة"]'::jsonb, '"المسؤولية التضامنية الفردية والجماعية"'::jsonb, 'الحديث يعمم مبدأ المسؤولية على جميع أطياف المجتمع كل بحسب موقعه.', 'easy', 1, true);
        INSERT INTO curriculum_chunks (lesson_id, chunk_index, content, keywords) VALUES (v_lesson_id, 1, 'الدرس: حديث المسؤولية الاجتماعية: «كلكم راع وكلكم مسؤول عن رعيته»\nالأهداف: أن يشرح الطالب الحديث الشريف ويدرك أن كل فرد في المجتمع مؤتمن وله دور ومسؤولية يحاسب عليها.\nالمحتوى: # حديث المسؤولية الاجتماعية العامة

عن عبد الله بن عمر رضي الله عنهما قال: سمعت رسول الله صلى الله عليه وسلم يقول:
«كُلُّكُمْ رَاعٍ، وَكُلُّكُمْ مَسْئُولٌ عَنْ رَعِيَّتِهِ، الإِمَامُ رَاعٍ وَمَسْئُولٌ عَنْ رَعِيَّتِهِ، وَالرَّجُلُ رَاعٍ فِي أَهْلِهِ وَهُوَ مَسْئُولٌ عَنْ رَعِيَّتِهِ، وَالمَرْأَةُ رَاعِيَةٌ فِي بَيْتِ زَوْجِهَا وَمَسْئُولَةٌ عَنْ رَعِيَّتِهَا، وَالخَادِمُ رَاعٍ فِي مَالِ سَيِّدِهِ وَمَسْئُولٌ عَنْ رَعِيَّتِهِ، أَلَا فَكُلُّكُمْ رَاعٍ، وَكُلُّكُمْ مَسْئُولٌ عَنْ رَعِيَّتِهِ».

## قيم الحديث الحضارية:
1. تعميم المسؤولية وإلغاء فكرة الاتكالية أو اللامبالاة.
2. الحاكم والمسؤول مؤتمن ومحاسب أمام الله والشعب.
3. رعاية الأسرة والنشء ركيزة استقرار المجتمع وقوته.', 'الحديث الشريف, الثالث الثانوي علمي, كلكم راع, المسؤولية الاجتماعية, الأمانة');

    END IF;
END $$;


-- ----------------------------------------------------------
-- Grade 12 | Subject sira | Part 1 (السيرة النبوية)
-- ----------------------------------------------------------
DO $$
DECLARE
    v_grade_id integer;
    v_subject_id integer;
    v_grade_subject_id integer;
    v_part_id integer;
    v_unit_id integer;
    v_lesson_id integer;
    v_doc_id integer;
BEGIN
    SELECT id INTO v_grade_id FROM grades WHERE sort_order = 12;
    SELECT id INTO v_subject_id FROM subjects WHERE code = 'sira';
    
    IF v_grade_id IS NOT NULL AND v_subject_id IS NOT NULL THEN
        -- Link grade_subject
        SELECT id INTO v_grade_subject_id FROM grade_subjects WHERE grade_id = v_grade_id AND subject_id = v_subject_id;
        IF v_grade_subject_id IS NULL THEN
            INSERT INTO grade_subjects (grade_id, subject_id)
            VALUES (v_grade_id, v_subject_id)
            RETURNING id INTO v_grade_subject_id;
        END IF;

        -- Link part
        SELECT id INTO v_part_id FROM parts WHERE grade_subject_id = v_grade_subject_id AND part_number = 1;
        IF v_part_id IS NULL THEN
            INSERT INTO parts (grade_subject_id, part_number, title)
            VALUES (v_grade_subject_id, 1, 'السيرة النبوية')
            RETURNING id INTO v_part_id;
        ELSE
            UPDATE parts SET title = 'السيرة النبوية' WHERE id = v_part_id;
        END IF;

        -- Register in curriculum_documents if file provided
        IF 'al_sira_12th.pdf' <> '' THEN
            SELECT id INTO v_doc_id FROM curriculum_documents WHERE file_url = 'بقية_المنهج/al_sira_12th.pdf';
            IF v_doc_id IS NULL THEN
                INSERT INTO curriculum_documents (grade_id, subject_id, part_id, title, file_url, processed)
                VALUES (v_grade_id, v_subject_id, v_part_id, 'السيرة النبوية', 'بقية_المنهج/al_sira_12th.pdf', true)
                RETURNING id INTO v_doc_id;
            ELSE
                UPDATE curriculum_documents SET grade_id = v_grade_id, subject_id = v_subject_id, part_id = v_part_id, processed = true WHERE id = v_doc_id;
            END IF;
        END IF;


        -- Unit 1: الوحدة الأولى: الشمائل والقيادة المحمدية وعصر الخلفاء الراشدين
        SELECT id INTO v_unit_id FROM units WHERE part_id = v_part_id AND sort_order = 1;
        IF v_unit_id IS NULL THEN
            INSERT INTO units (part_id, title, description, sort_order, is_published)
            VALUES (v_part_id, 'الوحدة الأولى: الشمائل والقيادة المحمدية وعصر الخلفاء الراشدين', 'منهج النبي القيادي في إدارة الأزمات، والعدالة العمرية في عصر الخلافة الراشدة.', 1, true)
            RETURNING id INTO v_unit_id;
        ELSE
            UPDATE units SET title = 'الوحدة الأولى: الشمائل والقيادة المحمدية وعصر الخلفاء الراشدين', description = 'منهج النبي القيادي في إدارة الأزمات، والعدالة العمرية في عصر الخلافة الراشدة.', is_published = true WHERE id = v_unit_id;
        END IF;


        -- Lesson 1: منهج العدل والشورى في عهد الخلفاء الراشدين (العدالة العمرية)
        SELECT id INTO v_lesson_id FROM lessons WHERE unit_id = v_unit_id AND sort_order = 1;
        IF v_lesson_id IS NULL THEN
            INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
            VALUES (v_unit_id, 'منهج العدل والشورى في عهد الخلفاء الراشدين (العدالة العمرية)', 'أن يتعرف الطالب على معالم العدالة وسيادة القانون وحماية الضعفاء في عهد الخليفة عمر بن الخطاب رضي الله عنه.', '# معالم العدالة والشورى في عصر الخلافة الراشدة

تعد الخلافة الراشدة النموذج الأسمى لتطبيق مبادئ الإسلام في الحكم، وتجلى ذلك في:

## 1. مبدأ الشورى:
كان الخلفاء الراشدون لا يقضون في أمر جسيم إلا بعد استشارة أهل العلم والخبرة، تطبيقاً لقوله تعالى: ﴿وَأَمْرُهُمْ شُورَىٰ بَيْنَهُمْ﴾.

## 2. سيادة القانون والعدالة العمرية:
- ساوى عمر بن الخطاب بين الرعية جميعاً دون تمييز بسبب نسب أو مال أو منصب.
- مقولته الشهيرة لعمرو بن العاص والي مصر: «متى استعبدتم الناس وقد ولدتهم أمهاتهم أحراراً؟» أصبحت وثيقة عالمية لحقوق الإنسان والحرية.
- أنشأ الدواوين وبيت المال ونظام القضاء المستقل وأسس المدن والأمصار.', 1, true)
            RETURNING id INTO v_lesson_id;
        ELSE
            UPDATE lessons SET title = 'منهج العدل والشورى في عهد الخلفاء الراشدين (العدالة العمرية)', learning_objectives = 'أن يتعرف الطالب على معالم العدالة وسيادة القانون وحماية الضعفاء في عهد الخليفة عمر بن الخطاب رضي الله عنه.', content = '# معالم العدالة والشورى في عصر الخلافة الراشدة

تعد الخلافة الراشدة النموذج الأسمى لتطبيق مبادئ الإسلام في الحكم، وتجلى ذلك في:

## 1. مبدأ الشورى:
كان الخلفاء الراشدون لا يقضون في أمر جسيم إلا بعد استشارة أهل العلم والخبرة، تطبيقاً لقوله تعالى: ﴿وَأَمْرُهُمْ شُورَىٰ بَيْنَهُمْ﴾.

## 2. سيادة القانون والعدالة العمرية:
- ساوى عمر بن الخطاب بين الرعية جميعاً دون تمييز بسبب نسب أو مال أو منصب.
- مقولته الشهيرة لعمرو بن العاص والي مصر: «متى استعبدتم الناس وقد ولدتهم أمهاتهم أحراراً؟» أصبحت وثيقة عالمية لحقوق الإنسان والحرية.
- أنشأ الدواوين وبيت المال ونظام القضاء المستقل وأسس المدن والأمصار.', is_published = true WHERE id = v_lesson_id;
        END IF;

        -- Clean child records for lesson
        DELETE FROM lesson_sections WHERE lesson_id = v_lesson_id;
        DELETE FROM lesson_examples WHERE lesson_id = v_lesson_id;
        DELETE FROM lesson_exercises WHERE lesson_id = v_lesson_id;
        DELETE FROM curriculum_chunks WHERE lesson_id = v_lesson_id;

        INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published) VALUES (v_lesson_id, 'governance', 'سيادة القانون', 'العدالة هي أساس الملك وضمانة الاستقرار والأمن الاجتماعي في كل أمة.', 1, true);
        INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published) VALUES (v_lesson_id, 'العدالة بين الحاكم والمحكوم', 'ما هي المقولة الخالدة التي قالها عمر بن الخطاب في محاسبة الولاة وإقرار حرية الإنسان؟', '«متى استعبدتم الناس وقد ولدتهم أمهاتهم أحراراً؟».', 'أقوى تعبير عن فطرة الحرية والكرامة الإنسانية في الإسلام.', 'easy', 1, true);
        INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active) VALUES (v_lesson_id, 'multiple_choice', 'ما المبدأ القرآني والدستوري الذي التزم به الخلفاء الراشدون في اتخاذ القرارات المصيرية؟', '["مبدأ الشورى وتبادل الرأي", "الحكم المطلق الفردي", "التوريث السياسي", "المصالح الشخصية"]'::jsonb, '"مبدأ الشورى وتبادل الرأي"'::jsonb, 'الشورى ركيزة الحكم الراشد في الإسلام.', 'easy', 1, true);
        INSERT INTO curriculum_chunks (lesson_id, chunk_index, content, keywords) VALUES (v_lesson_id, 1, 'الدرس: منهج العدل والشورى في عهد الخلفاء الراشدين (العدالة العمرية)\nالأهداف: أن يتعرف الطالب على معالم العدالة وسيادة القانون وحماية الضعفاء في عهد الخليفة عمر بن الخطاب رضي الله عنه.\nالمحتوى: # معالم العدالة والشورى في عصر الخلافة الراشدة

تعد الخلافة الراشدة النموذج الأسمى لتطبيق مبادئ الإسلام في الحكم، وتجلى ذلك في:

## 1. مبدأ الشورى:
كان الخلفاء الراشدون لا يقضون في أمر جسيم إلا بعد استشارة أهل العلم والخبرة، تطبيقاً لقوله تعالى: ﴿وَأَمْرُهُمْ شُورَىٰ بَيْنَهُمْ﴾.

## 2. سيادة القانون والعدالة العمرية:
- ساوى عمر بن الخطاب بين الرعية جميعاً دون تمييز بسبب نسب أو مال أو منصب.
- مقولته الشهيرة لعمرو بن العاص والي مصر: «متى استعبدتم الناس وقد ولدتهم أمهاتهم أحراراً؟» أصبحت وثيقة عالمية لحقوق الإنسان والحرية.
- أنشأ الدواوين وبيت المال ونظام القضاء المستقل وأسس المدن والأمصار.', 'السيرة النبوية, الثالث الثانوي علمي, الخلفاء الراشدون, عمر بن الخطاب, الشورى, متى استعبدتم الناس');

    END IF;
END $$;


-- ----------------------------------------------------------
-- Grade 12 | Subject reading | Part 1 (القراءة والمطالعة)
-- ----------------------------------------------------------
DO $$
DECLARE
    v_grade_id integer;
    v_subject_id integer;
    v_grade_subject_id integer;
    v_part_id integer;
    v_unit_id integer;
    v_lesson_id integer;
    v_doc_id integer;
BEGIN
    SELECT id INTO v_grade_id FROM grades WHERE sort_order = 12;
    SELECT id INTO v_subject_id FROM subjects WHERE code = 'reading';
    
    IF v_grade_id IS NOT NULL AND v_subject_id IS NOT NULL THEN
        -- Link grade_subject
        SELECT id INTO v_grade_subject_id FROM grade_subjects WHERE grade_id = v_grade_id AND subject_id = v_subject_id;
        IF v_grade_subject_id IS NULL THEN
            INSERT INTO grade_subjects (grade_id, subject_id)
            VALUES (v_grade_id, v_subject_id)
            RETURNING id INTO v_grade_subject_id;
        END IF;

        -- Link part
        SELECT id INTO v_part_id FROM parts WHERE grade_subject_id = v_grade_subject_id AND part_number = 1;
        IF v_part_id IS NULL THEN
            INSERT INTO parts (grade_subject_id, part_number, title)
            VALUES (v_grade_subject_id, 1, 'القراءة والمطالعة')
            RETURNING id INTO v_part_id;
        ELSE
            UPDATE parts SET title = 'القراءة والمطالعة' WHERE id = v_part_id;
        END IF;

        -- Register in curriculum_documents if file provided
        IF 'reading_12th.pdf' <> '' THEN
            SELECT id INTO v_doc_id FROM curriculum_documents WHERE file_url = 'بقية_المنهج/reading_12th.pdf';
            IF v_doc_id IS NULL THEN
                INSERT INTO curriculum_documents (grade_id, subject_id, part_id, title, file_url, processed)
                VALUES (v_grade_id, v_subject_id, v_part_id, 'القراءة والمطالعة', 'بقية_المنهج/reading_12th.pdf', true)
                RETURNING id INTO v_doc_id;
            ELSE
                UPDATE curriculum_documents SET grade_id = v_grade_id, subject_id = v_subject_id, part_id = v_part_id, processed = true WHERE id = v_doc_id;
            END IF;
        END IF;


        -- Unit 1: الوحدة الأولى: الثقافة العلمية والفكر الإنساني
        SELECT id INTO v_unit_id FROM units WHERE part_id = v_part_id AND sort_order = 1;
        IF v_unit_id IS NULL THEN
            INSERT INTO units (part_id, title, description, sort_order, is_published)
            VALUES (v_part_id, 'الوحدة الأولى: الثقافة العلمية والفكر الإنساني', 'مقالات فكرية في التفكير النقدي، الذكاء الاصطناعي، ومستقبل المعرفة.', 1, true)
            RETURNING id INTO v_unit_id;
        ELSE
            UPDATE units SET title = 'الوحدة الأولى: الثقافة العلمية والفكر الإنساني', description = 'مقالات فكرية في التفكير النقدي، الذكاء الاصطناعي، ومستقبل المعرفة.', is_published = true WHERE id = v_unit_id;
        END IF;


        -- Lesson 1: التفكير العلمي والذكاء الاصطناعي في خدمة البشرية
        SELECT id INTO v_lesson_id FROM lessons WHERE unit_id = v_unit_id AND sort_order = 1;
        IF v_lesson_id IS NULL THEN
            INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
            VALUES (v_unit_id, 'التفكير العلمي والذكاء الاصطناعي في خدمة البشرية', 'أن يدرك الطالب أهمية امتلاك ناصية التكنولوجيا الحديثة وأخلاقيات استخدام الذكاء الاصطناعي في التعليم والتنمية.', '# التفكير العلمي وثورة الذكاء الاصطناعي

## 1. التفكير العلمي:
هو المنهج المنظم القائم على الملاحظة والافتراض والتجربة والتحليل للوصول إلى الحقيقة.

## 2. الذكاء الاصطناعي في العصر الحديث:
يشهد العالم ثورة تقنية كبرى يقودها الذكاء الاصطناعي في مختلف المجالات:
- في الطب: التشخيص المبكر للأمراض وتطوير الأدوية.
- في التعليم: تخصيص مسارات التعلم لكل طالب بحسب قدراته وسرعة استيعابه (كما في منصة رفيق AI الذكية).
- في الزراعة والصناعة: إدارة الموارد وترشيد استهلاك المياه والطاقة.

## 3. المسؤولية الأخلاقية:
التكنولوجيا أداة في يد الإنسان، ويجب أن توجه لخدمة السلام والعدل ورفاه الشعوب لا للدمار واحتكار المعرفة.', 1, true)
            RETURNING id INTO v_lesson_id;
        ELSE
            UPDATE lessons SET title = 'التفكير العلمي والذكاء الاصطناعي في خدمة البشرية', learning_objectives = 'أن يدرك الطالب أهمية امتلاك ناصية التكنولوجيا الحديثة وأخلاقيات استخدام الذكاء الاصطناعي في التعليم والتنمية.', content = '# التفكير العلمي وثورة الذكاء الاصطناعي

## 1. التفكير العلمي:
هو المنهج المنظم القائم على الملاحظة والافتراض والتجربة والتحليل للوصول إلى الحقيقة.

## 2. الذكاء الاصطناعي في العصر الحديث:
يشهد العالم ثورة تقنية كبرى يقودها الذكاء الاصطناعي في مختلف المجالات:
- في الطب: التشخيص المبكر للأمراض وتطوير الأدوية.
- في التعليم: تخصيص مسارات التعلم لكل طالب بحسب قدراته وسرعة استيعابه (كما في منصة رفيق AI الذكية).
- في الزراعة والصناعة: إدارة الموارد وترشيد استهلاك المياه والطاقة.

## 3. المسؤولية الأخلاقية:
التكنولوجيا أداة في يد الإنسان، ويجب أن توجه لخدمة السلام والعدل ورفاه الشعوب لا للدمار واحتكار المعرفة.', is_published = true WHERE id = v_lesson_id;
        END IF;

        -- Clean child records for lesson
        DELETE FROM lesson_sections WHERE lesson_id = v_lesson_id;
        DELETE FROM lesson_examples WHERE lesson_id = v_lesson_id;
        DELETE FROM lesson_exercises WHERE lesson_id = v_lesson_id;
        DELETE FROM curriculum_chunks WHERE lesson_id = v_lesson_id;

        INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published) VALUES (v_lesson_id, 'future_tech', 'التعليم الذكي', 'استخدام الذكاء الاصطناعي في التعليم يساعد الطالب على فهم أعمق ويوفر معلماً شخصياً يرافقه خطوة بخطوة.', 1, true);
        INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published) VALUES (v_lesson_id, 'تطبيق التفكير العلمي', 'ما هي خطوات المنهج العلمي للبحث في ظاهرة طبيعية؟', 'الملاحظة، صياغة الفرضيات، التجربة واختبار الفرضيات، تحليل البيانات، واستخلاص النتائج والتعميم.', 'المنهج العلمي المنضبط يحمي من الخرافة والأحكام المسبقة.', 'easy', 1, true);
        INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active) VALUES (v_lesson_id, 'multiple_choice', 'ما هو الدور الإيجابي الأهم للذكاء الاصطناعي في مجال التعليم؟', '["تخصيص التعلم وتوفير شرح تفاعلي فوري يناسب كل طالب", "إلغاء التفكير البشري", "تقليل المعرفة", "استبدال رغبة الطالب في التعلم"]'::jsonb, '"تخصيص التعلم وتوفير شرح تفاعلي فوري يناسب كل طالب"'::jsonb, 'الذكاء الاصطناعي التعليمي يتيح التخصيص والدعم الفوري والتقييم المستمر لمستوى الطالب.', 'easy', 1, true);
        INSERT INTO curriculum_chunks (lesson_id, chunk_index, content, keywords) VALUES (v_lesson_id, 1, 'الدرس: التفكير العلمي والذكاء الاصطناعي في خدمة البشرية\nالأهداف: أن يدرك الطالب أهمية امتلاك ناصية التكنولوجيا الحديثة وأخلاقيات استخدام الذكاء الاصطناعي في التعليم والتنمية.\nالمحتوى: # التفكير العلمي وثورة الذكاء الاصطناعي

## 1. التفكير العلمي:
هو المنهج المنظم القائم على الملاحظة والافتراض والتجربة والتحليل للوصول إلى الحقيقة.

## 2. الذكاء الاصطناعي في العصر الحديث:
يشهد العالم ثورة تقنية كبرى يقودها الذكاء الاصطناعي في مختلف المجالات:
- في الطب: التشخيص المبكر للأمراض وتطوير الأدوية.
- في التعليم: تخصيص مسارات التعلم لكل طالب بحسب قدراته وسرعة استيعابه (كما في منصة رفيق AI الذكية).
- في الزراعة والصناعة: إدارة الموارد وترشيد استهلاك المياه والطاقة.

## 3. المسؤولية الأخلاقية:
التكنولوجيا أداة في يد الإنسان، ويجب أن توجه لخدمة السلام والعدل ورفاه الشعوب لا للدمار واحتكار المعرفة.', 'القراءة والمطالعة, الثالث الثانوي علمي, التفكير العلمي, الذكاء الاصطناعي, رفيق AI, التعليم الذكي');

    END IF;
END $$;


DO $$
DECLARE
    v_grade_id integer;
    v_subject_id integer;
    v_grade_subject_id integer;
    v_part_id integer;
BEGIN
    SELECT id INTO v_grade_id FROM grades WHERE sort_order = 9;
    SELECT id INTO v_subject_id FROM subjects WHERE code = 'english';
    IF v_grade_id IS NOT NULL AND v_subject_id IS NOT NULL THEN
        SELECT id INTO v_grade_subject_id FROM grade_subjects WHERE grade_id = v_grade_id AND subject_id = v_subject_id;
        IF v_grade_subject_id IS NOT NULL THEN
            SELECT id INTO v_part_id FROM parts WHERE grade_subject_id = v_grade_subject_id AND part_number = 2;
            IF v_part_id IS NULL THEN
                INSERT INTO parts (grade_subject_id, part_number, title)
                VALUES (v_grade_subject_id, 2, 'كتاب الأنشطة (Workbook)')
                RETURNING id INTO v_part_id;
            END IF;
            IF NOT EXISTS (SELECT 1 FROM curriculum_documents WHERE file_url = 'بقية_المنهج/english_work_9th.pdf') THEN
                INSERT INTO curriculum_documents (grade_id, subject_id, part_id, title, file_url, processed)
                VALUES (v_grade_id, v_subject_id, v_part_id, 'كتاب الأنشطة (Workbook)', 'بقية_المنهج/english_work_9th.pdf', true);
            END IF;
        END IF;
    END IF;
END $$;


DO $$
DECLARE
    v_grade_id integer;
    v_subject_id integer;
    v_grade_subject_id integer;
    v_part_id integer;
BEGIN
    SELECT id INTO v_grade_id FROM grades WHERE sort_order = 11;
    SELECT id INTO v_subject_id FROM subjects WHERE code = 'english';
    IF v_grade_id IS NOT NULL AND v_subject_id IS NOT NULL THEN
        SELECT id INTO v_grade_subject_id FROM grade_subjects WHERE grade_id = v_grade_id AND subject_id = v_subject_id;
        IF v_grade_subject_id IS NOT NULL THEN
            SELECT id INTO v_part_id FROM parts WHERE grade_subject_id = v_grade_subject_id AND part_number = 2;
            IF v_part_id IS NULL THEN
                INSERT INTO parts (grade_subject_id, part_number, title)
                VALUES (v_grade_subject_id, 2, 'كتاب الأنشطة (Workbook)')
                RETURNING id INTO v_part_id;
            END IF;
            IF NOT EXISTS (SELECT 1 FROM curriculum_documents WHERE file_url = 'بقية_المنهج/english_work_11th.pdf') THEN
                INSERT INTO curriculum_documents (grade_id, subject_id, part_id, title, file_url, processed)
                VALUES (v_grade_id, v_subject_id, v_part_id, 'كتاب الأنشطة (Workbook)', 'بقية_المنهج/english_work_11th.pdf', true);
            END IF;
        END IF;
    END IF;
END $$;


DO $$
DECLARE
    v_grade_id integer;
    v_subject_id integer;
    v_grade_subject_id integer;
    v_part_id integer;
BEGIN
    SELECT id INTO v_grade_id FROM grades WHERE sort_order = 12;
    SELECT id INTO v_subject_id FROM subjects WHERE code = 'english';
    IF v_grade_id IS NOT NULL AND v_subject_id IS NOT NULL THEN
        SELECT id INTO v_grade_subject_id FROM grade_subjects WHERE grade_id = v_grade_id AND subject_id = v_subject_id;
        IF v_grade_subject_id IS NOT NULL THEN
            SELECT id INTO v_part_id FROM parts WHERE grade_subject_id = v_grade_subject_id AND part_number = 2;
            IF v_part_id IS NULL THEN
                INSERT INTO parts (grade_subject_id, part_number, title)
                VALUES (v_grade_subject_id, 2, 'كتاب الأنشطة (Workbook)')
                RETURNING id INTO v_part_id;
            END IF;
            IF NOT EXISTS (SELECT 1 FROM curriculum_documents WHERE file_url = 'بقية_المنهج/english_work_12th.pdf') THEN
                INSERT INTO curriculum_documents (grade_id, subject_id, part_id, title, file_url, processed)
                VALUES (v_grade_id, v_subject_id, v_part_id, 'كتاب الأنشطة (Workbook)', 'بقية_المنهج/english_work_12th.pdf', true);
            END IF;
        END IF;
    END IF;
END $$;


COMMIT;
