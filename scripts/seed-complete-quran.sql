-- ===========================================================================
-- Complete 24 Official Ministry Lessons for Quran Curriculum (Grade 9)
-- Part 1: 13 lessons (Surah Yaseen, Tajweed, Tilawah)
-- Part 2: 11 lessons (Surah Luqman, Tajweed, Tilawah)
-- ===========================================================================
\encoding UTF8

DO $$
DECLARE
    v_grade_id integer;
    v_subj_id integer;
    v_gs_id integer;
    v_part1_id integer;
    v_part2_id integer;
    v_doc_id integer;
    v_unit_id integer;
    v_lesson_id integer;
BEGIN
    SELECT id INTO v_grade_id FROM grades WHERE sort_order = 9;
    IF v_grade_id IS NULL THEN
        RAISE EXCEPTION 'Grade 9 not found in grades table.';
    END IF;

    SELECT id INTO v_subj_id FROM subjects WHERE code = 'quran';
    IF v_subj_id IS NULL THEN
        RAISE EXCEPTION 'Subject quran not found in subjects table.';
    END IF;

    INSERT INTO grade_subjects (grade_id, subject_id)
    VALUES (v_grade_id, v_subj_id)
    ON CONFLICT (grade_id, subject_id) DO UPDATE SET grade_id = EXCLUDED.grade_id
    RETURNING id INTO v_gs_id;

    -- Part 1
    INSERT INTO parts (grade_subject_id, part_number, title)
    VALUES (v_gs_id, 1, 'القرآن الكريم وعلومه - الجزء الأول')
    ON CONFLICT (grade_subject_id, part_number) DO UPDATE SET title = EXCLUDED.title
    RETURNING id INTO v_part1_id;

    -- Part 2
    INSERT INTO parts (grade_subject_id, part_number, title)
    VALUES (v_gs_id, 2, 'القرآن الكريم وعلومه - الجزء الثاني')
    ON CONFLICT (grade_subject_id, part_number) DO UPDATE SET title = EXCLUDED.title
    RETURNING id INTO v_part2_id;

    -- Document
    SELECT id INTO v_doc_id FROM curriculum_documents WHERE file_url = 'كتب_الصف_التاسع/quran_9.pdf' AND part_id = v_part1_id;
    IF v_doc_id IS NULL THEN
        INSERT INTO curriculum_documents (grade_id, subject_id, part_id, title, file_url, processed)
        VALUES (v_grade_id, v_subj_id, v_part1_id, 'كتاب القرآن الكريم وعلومه', 'كتب_الصف_التاسع/quran_9.pdf', true)
        RETURNING id INTO v_doc_id;
    ELSE
        UPDATE curriculum_documents SET title = 'كتاب القرآن الكريم وعلومه', processed = true WHERE id = v_doc_id;
    END IF;

    -- Clean old units and chunks for a clean reload
    DELETE FROM curriculum_chunks WHERE document_id = v_doc_id;
    DELETE FROM units WHERE part_id IN (v_part1_id, v_part2_id);

    -- =====================================================
    -- PART 1: 3 Units, 13 Lessons
    -- =====================================================

    INSERT INTO units (part_id, title, description, sort_order, is_published)
    VALUES (v_part1_id, 'مجال الحفظ والتفسير: سورة يس', 'تفسير ودراسة مقاصد سورة يس من الآية 1 إلى الآية 83، وترسيخ العقيدة واليقين بصدق الرسالة والبعث.', 1, true)
    RETURNING id INTO v_unit_id;


    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'سورة يس الآيات (1 - 12): من ينتفعون بالقرآن الكريم', 'أن يتعرف الطالب على فضل سورة يس، ومقاصد الآيات، وسمات الذين ينتفعون بهدى القرآن.', '# سورة يس: الآيات (1 - 12)

## محاور الآيات الكريمة:
1. القسم بالقرآن الحكيم على صدق رسالة النبي محمد ﷺ.
2. رسالة الإنذار لأقوام غفلوا عن هدي الرسل.
3. بيان حال المعرضين المستكبرين الذين جعل الله في أعناقهم أغلالاً.
4. صفات الذين ينتفعون بالذكر: من خشي الرحمن بالغيب واتبع الذكر، وجزاؤهم المغفرة والأجر الكريم.
5. إحياء الموتى وإحصاء أعمال العباد في إمام مبين.', 1, true)
    RETURNING id INTO v_lesson_id;


    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'tafseer', 'مقاصد الآيات', 'القرآن حجة ونور لمن أقبل عليه بقلب سليم، وحسرة على المعاندين.', 1, true);


    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'دلالة الإمام المبين', 'ما المقصود بـ (الإمام المبين) في ختام الآيات؟', 'اللوح المحفوظ الذي أحصى الله فيه كل شيء.', 'دلالة على شمول علم الله ودقة حسابه.', 'easy', 1, true);


    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'من هو المستحق للبشارة بالمغفرة والأجر الكريم بحسب الآيات؟', '["من اتبع الذكر وخشي الرحمن بالغيب", "المعرض المتكبر", "المتردد في إيمانه", "الغافل"]'::jsonb, '"من اتبع الذكر وخشي الرحمن بالغيب"'::jsonb, 'قال تعالى: إنما تنذر من اتبع الذكر وخشي الرحمن بالغيب فبشره بمغفرة وأجر كريم.', 'easy', 1, true);


    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc_id, v_lesson_id, 1, '# سورة يس: الآيات (1 - 12)

## محاور الآيات الكريمة:
1. القسم بالقرآن الحكيم على صدق رسالة النبي محمد ﷺ.
2. رسالة الإنذار لأقوام غفلوا عن هدي الرسل.
3. بيان حال المعرضين المستكبرين الذين جعل الله في أعناقهم أغلالاً.
4. صفات الذين ينتفعون بالذكر: من خشي الرحمن بالغيب واتبع الذكر، وجزاؤهم المغفرة والأجر الكريم.
5. إحياء الموتى وإحصاء أعمال العباد في إمام مبين.', 'سورة يس, الآيات 1-12, القرآن الحكيم, خشي الرحمن بالغيب, إمام مبين', 1);


    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'سورة يس الآيات (13 - 19): تكذيب المعرضين وتشاؤمهم بالهداة', 'أن يستخلص الطالب العبرة من قصة أصحاب القرية وعاقبة التطير والتشاؤم بالدعاة إلى الله.', '# قصة أصحاب القرية: الآيات (13 - 19)

## المحاور التربوية:
1. ضرب المثل بأصحاب القرية الذين جاءهم المرسلون فكذبوهم.
2. تعزيز الرسل بثالث لتأكيد الحجة والبيان.
3. حجة المعاندين الواهية: «ما أنتم إلا بشر مثلنا».
4. ظاهرة التطير والتشاؤم بالحق وأهله ورد الرسل: «طائركم معكم» أي شؤمكم ناتج عن كفركم وعنادكم.', 2, true)
    RETURNING id INTO v_lesson_id;


    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'story', 'عبرة القرية', 'التطير والتشاؤم من عادات الجاهلية التي نقضها القرآن الكريم.', 1, true);


    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'رد الشبهة', 'كيف رد الرسل على تشاؤم أصحاب القرية؟', 'بينوا أن الشؤم الحقيقي كامن في أعمالهم وكفرهم وإسرافهم: «قالوا طائركم معكم أئن ذكرتم بل أنتم قوم مسرفون».', 'تفنيد أوهام التطير بالحقائق الإيمانية.', 'easy', 1, true);


    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'كم كان عدد الرسل الذين أرسلوا إلى أصحاب القرية في سورة يس؟', '["ثلاثة رسل", "رسولان فقط", "أربعة رسل", "رسول واحد"]'::jsonb, '"ثلاثة رسل"'::jsonb, 'أرسل الله اثنين فعززهما بثالث.', 'easy', 1, true);


    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc_id, v_lesson_id, 1, '# قصة أصحاب القرية: الآيات (13 - 19)

## المحاور التربوية:
1. ضرب المثل بأصحاب القرية الذين جاءهم المرسلون فكذبوهم.
2. تعزيز الرسل بثالث لتأكيد الحجة والبيان.
3. حجة المعاندين الواهية: «ما أنتم إلا بشر مثلنا».
4. ظاهرة التطير والتشاؤم بالحق وأهله ورد الرسل: «طائركم معكم» أي شؤمكم ناتج عن كفركم وعنادكم.', 'أصحاب القرية, طائركم معكم, التطير, سورة يس 13-19', 1);


    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'سورة يس الآيات (20 - 32): موقف بطولي إيماني (حبيب النجار)', 'أن يقدر الطالب شجاعة مؤمن آل يس في نصرة الحق وحرصه على هداية قومه حياً وميتاً.', '# مؤمن آل يس: الآيات (20 - 32)

## المحاور:
1. مبادرة الرجل الصالح بالسعي من أقصى المدينة لنصرة الرسل.
2. منطقه العقلي الفطري: اتباع من لا يسأل أجراً وعبادة من فطر الإنسان.
3. التضحية والاستشهاد في سبيل إعلاء كلمة التوحيد.
4. كرم الجزاء الإلهي: «قيل ادخل الجنة» وحرصه النبيل على قومه: «يا ليت قومي يعلمون».
5. عاقبة المكذبين بالصيحة الواحدة.', 3, true)
    RETURNING id INTO v_lesson_id;


    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'courage', 'الإيجابية والمسؤولية', 'المؤمن لا يقف متفرجاً بل يبادر لإحقاق الحق ونصح مجتمعه.', 1, true);


    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'سمو الأخلاق', 'ماذا تمنى مؤمن آل يس لقومه بعد دخوله الجنة؟', 'تمنى لو يعلم قومه بما غفر له ربه وجعله من المكرمين لكي يؤمنوا.', 'سلامة الصدر والحرص على الهداية حتى مع من آذوه.', 'easy', 1, true);


    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'بماذا أهلك الله قوم مؤمن آل يس بعد استشهاده؟', '["بصيحة واحدة فإذا هم خامدون", "بالطوفان", "بالريح الصرصر", "بالخسف"]'::jsonb, '"بصيحة واحدة فإذا هم خامدون"'::jsonb, 'قال تعالى: إن كانت إلا صيحة واحدة فإذا هم خامدون.', 'easy', 1, true);


    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc_id, v_lesson_id, 1, '# مؤمن آل يس: الآيات (20 - 32)

## المحاور:
1. مبادرة الرجل الصالح بالسعي من أقصى المدينة لنصرة الرسل.
2. منطقه العقلي الفطري: اتباع من لا يسأل أجراً وعبادة من فطر الإنسان.
3. التضحية والاستشهاد في سبيل إعلاء كلمة التوحيد.
4. كرم الجزاء الإلهي: «قيل ادخل الجنة» وحرصه النبيل على قومه: «يا ليت قومي يعلمون».
5. عاقبة المكذبين بالصيحة الواحدة.', 'مؤمن آل يس, وجاء من أقصى المدينة رجل يسعى, يا ليت قومي يعلمون, صيحة واحدة', 1);


    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'سورة يس الآيات (33 - 44): التفكر في آيات الكون ترسيخ للثقة بالله', 'أن يستشعر الطالب عظمة الخالق من خلال شواهد الأرض الميتة والشمس والقمر والفلك المشحون.', '# الآيات الكونية: الآيات (33 - 44)

## براهين القدرة والرحمة:
1. **آية الأرض الميتة:** إحياؤها بالماء وإنبات الحبوب وجنات النخيل والأعناب.
2. **آية الليل والنهار:** انسلاخ النهار من الليل ودوران الفلك.
3. **جريان الشمس لمستقر لها:** تقدير العزيز العليم في المسارات الكونية الدقيقة.
4. **منازل القمر:** تقدير منازله حتى عودته كالعرجون القديم.
5. **حمل الذرية في الفلك المشحون:** نعمة تيسير ركوب السفن ووسائل النقل في البحار.', 4, true)
    RETURNING id INTO v_lesson_id;


    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'science_faith', 'إعجاز النظام الكوني', 'لا الشمس ينبغي لها أن تدرك القمر ولا الليل سابق النهار، وكل في فلك يسبحون.', 1, true);


    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'دقة الحساب الفلكي', 'ما الدلالة العلمية لقوله تعالى: ﴿وكل في فلك يسبحون﴾؟', 'حركة الأجرام السماوية في مدارات ومسارات محددة لا تضارب فيها.', 'كمال حكمة الخالق ونظام الكون البديع.', 'easy', 1, true);


    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'بماذا شبه القرآن الكريم القمر في آخر منازله من حيث الانحناء والدقة؟', '["كالعرجون القديم (عذق النخل العتيق)", "بالشمس", "بالسفينة", "بالجبل"]'::jsonb, '"كالعرجون القديم (عذق النخل العتيق)"'::jsonb, 'قال تعالى: حتى عاد كالعرجون القديم.', 'easy', 1, true);


    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc_id, v_lesson_id, 1, '# الآيات الكونية: الآيات (33 - 44)

## براهين القدرة والرحمة:
1. **آية الأرض الميتة:** إحياؤها بالماء وإنبات الحبوب وجنات النخيل والأعناب.
2. **آية الليل والنهار:** انسلاخ النهار من الليل ودوران الفلك.
3. **جريان الشمس لمستقر لها:** تقدير العزيز العليم في المسارات الكونية الدقيقة.
4. **منازل القمر:** تقدير منازله حتى عودته كالعرجون القديم.
5. **حمل الذرية في الفلك المشحون:** نعمة تيسير ركوب السفن ووسائل النقل في البحار.', 'سورة يس 33-44, العرجون القديم, كل في فلك يسبحون, الفلك المشحون, آيات الآفاق', 1);


    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'سورة يس الآيات (45 - 54): خطورة الإعراض عن هدى الله', 'أن يتعرف الطالب على عواقب استعجال العذاب واستهزاء المكذبين بيوم البعث ونفخة الصور.', '# عواقب الإعراض: الآيات (45 - 54)

## المحاور:
1. إعراض المشركين عن الموعظة ورفضهم الإنفاق على الفقراء بحجج باطلة.
2. استعجالهم الاستهزائي بيوم القيامة: «متى هذا الوعد إن كنتم صادقين».
3. مباغتة الصيحة العظيمة للغافلين وهم في خصوماتهم وتجاراتهم.
4. النفخ في الصور وخروج الموتى من الأجداث سراعاً إلى ربهم.
5. اعتراف المعاندين حينها: «يا ويلنا من بعثنا من مرقدنا» وتحقق وعد الرحمن.', 5, true)
    RETURNING id INTO v_lesson_id;


    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'warning', 'مباغتة القيامة', 'تأتي الساعة بغتة، ولا يملك الظالمون حينها وصية ولا عودة إلى أهليهم.', 1, true);


    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'شبهة البخل', 'كيف برر الكفار امتناعهم عن إطعام الفقراء والمساكين؟', 'قالوا بتهكم: أنطعم من لو يشاء الله أطعمه؟ متناسين أن الله أمر بالاختبار والتكافل بين العباد.', 'تجرؤ على حكمة التشريع والتكافل.', 'easy', 1, true);


    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'ماذا يقول المكذبون عند خروجهم من القبور بعد نفخة البعث؟', '["يا ويلنا من بعثنا من مرقدنا هذا ما وعد الرحمن", "الحمد لله", "أين أموالنا", "نريد العودة"]'::jsonb, '"يا ويلنا من بعثنا من مرقدنا هذا ما وعد الرحمن"'::jsonb, 'إقرار بالحقيقة الصادمة بعد فوات الأوان.', 'easy', 1, true);


    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc_id, v_lesson_id, 1, '# عواقب الإعراض: الآيات (45 - 54)

## المحاور:
1. إعراض المشركين عن الموعظة ورفضهم الإنفاق على الفقراء بحجج باطلة.
2. استعجالهم الاستهزائي بيوم القيامة: «متى هذا الوعد إن كنتم صادقين».
3. مباغتة الصيحة العظيمة للغافلين وهم في خصوماتهم وتجاراتهم.
4. النفخ في الصور وخروج الموتى من الأجداث سراعاً إلى ربهم.
5. اعتراف المعاندين حينها: «يا ويلنا من بعثنا من مرقدنا» وتحقق وعد الرحمن.', 'سورة يس 45-54, من بعثنا من مرقدنا, النفخ في الصور, الأجداث', 1);


    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'سورة يس الآيات (55 - 68): نعيم المؤمنين وجزاء المجرمين', 'أن يقارن الطالب بين النعيم المقيم لأهل الجنة والذل والهوان لأهل الجحيم وشهادة الجوارح.', '# الجزاء الأخروي: الآيات (55 - 68)

## 1. نعيم أهل الجنة:
- في شغل فاكهون هم وأزواجهم في ظلال على الأرائك متكئون.
- لهم ما يدعون، وسلام قولاً من رب رحيم.

## 2. حسرة المجرمين وتمييزهم:
- النداء الإلهي: «وامتازوا اليوم أيها المجرمون».
- تذكيرهم بنقض عهد عبادة الله واتباع الشيطان.

## 3. شهادة الجوارح:
- ختم الأفواه وتكليم الأيدي وشهادة الأرجل بما كانوا يكسبون.', 6, true)
    RETURNING id INTO v_lesson_id;


    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'hereafter', 'عدالة الجزاء', 'شهادة الجوارح تقطع كل معذرة وتبطل كل إنكار للظالمين.', 1, true);


    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'أعظم نعيم', 'ما هو أعظم نعيم يناله أهل الجنة في سورة يس؟', 'السلام والتحية من الرب الرحيم: ﴿سلام قولاً من رب رحيم﴾.', 'رضوان الله تعالى هو غاية النعيم وسنامه.', 'easy', 1, true);


    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'ما الذي ينطق ويشهد على الإنسان بأعماله يوم القيامة عندما يُختم على فمه؟', '["أيديهم وأرجلهم وجوارحهم", "أصدقاؤهم", "الملابس", "أموالهم"]'::jsonb, '"أيديهم وأرجلهم وجوارحهم"'::jsonb, 'قال تعالى: اليوم نختم على أفواههم وتكلمنا أيديهم وتشهد أرجلهم.', 'easy', 1, true);


    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc_id, v_lesson_id, 1, '# الجزاء الأخروي: الآيات (55 - 68)

## 1. نعيم أهل الجنة:
- في شغل فاكهون هم وأزواجهم في ظلال على الأرائك متكئون.
- لهم ما يدعون، وسلام قولاً من رب رحيم.

## 2. حسرة المجرمين وتمييزهم:
- النداء الإلهي: «وامتازوا اليوم أيها المجرمون».
- تذكيرهم بنقض عهد عبادة الله واتباع الشيطان.

## 3. شهادة الجوارح:
- ختم الأفواه وتكليم الأيدي وشهادة الأرجل بما كانوا يكسبون.', 'سورة يس 55-68, سلام قولا من رب رحيم, امتازوا اليوم أيها المجرمون, اليوم نختم على أفواههم', 1);


    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'سورة يس الآيات (69 - 76): نعمة القرآن ونعمة تسخير الأنعام', 'أن يتعرف الطالب على نفي الشعر عن النبي ﷺ وبيان حقيقة القرآن وتسخير الأنعام للإنسان.', '# براهين الوحي والتسخير: الآيات (69 - 76)

## المحاور:
1. تنزيه النبي ﷺ عن قول الشعر والكهانة: ﴿وما علمناه الشعر وما ينبغي له﴾، بل هو ذكر وقرآن مبين.
2. لينذر من كان حياً مستجيباً ويحق القول على الكافرين.
3. تسخير الأنعام (الإبل والبقر والغنم) طعاماً وركوباً ومنافع ومشارب.
4. نكران الجاحدين بعبادة آلهة باطلة لا تستطيع نصرهم وهم لها جند محضرون.', 7, true)
    RETURNING id INTO v_lesson_id;


    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'revelation', 'طبيعة الوحي', 'القرآن كلام الله المعجز الهادي، والشعر مبني على الخيال والظنون.', 1, true);


    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'نعمة الأنعام', 'اذكر اثنين من المنافع التي سخرها الله للإنسان في الأنعام.', 'الركوب وحمل الأثقال، ولحومها وألبانها (منافع ومشارب)، وأوبارها وأصوافها.', 'تذكير بوجوب شكر المنعم.', 'easy', 1, true);


    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'ما الهدف الأساسي لنزول القرآن الكريم كما ورد في الآية الكريمة؟', '["لينذر من كان حياً ويحق القول على الكافرين", "للترف الفكري", "لقوله كشعر", "للتفاخر"]'::jsonb, '"لينذر من كان حياً ويحق القول على الكافرين"'::jsonb, 'الحياة هنا حياة القلب والضمير المستعد لقبول الحق.', 'easy', 1, true);


    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc_id, v_lesson_id, 1, '# براهين الوحي والتسخير: الآيات (69 - 76)

## المحاور:
1. تنزيه النبي ﷺ عن قول الشعر والكهانة: ﴿وما علمناه الشعر وما ينبغي له﴾، بل هو ذكر وقرآن مبين.
2. لينذر من كان حياً مستجيباً ويحق القول على الكافرين.
3. تسخير الأنعام (الإبل والبقر والغنم) طعاماً وركوباً ومنافع ومشارب.
4. نكران الجاحدين بعبادة آلهة باطلة لا تستطيع نصرهم وهم لها جند محضرون.', 'سورة يس 69-76, وما علمناه الشعر, لينذر من كان حيا, الأنعام مسخرة', 1);


    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'سورة يس الآيات (77 - 83): قدرة الله المطلقة ودلائل البعث', 'أن يستوعب الطالب الحجة العقلية القرآنية البالغة على البعث وإحياء العظام وهي رميم.', '# خاتمة سورة يس وبراهين البعث: الآيات (77 - 83)

## الحجج القرآنية الدامغة:
1. نسيان الإنسان لأصل خلقته من نطفة ضعيفة ومخاصمته لخالقه.
2. ضرب الخصم المثل بالعظام الرميم: «من يحيي العظام وهي رميم».
3. الجواب الإلهي المفحم: «قل يحييها الذي أنشأها أول مرة وهو بكل خلق عليم».
4. استخراج النار الخضراء من الشجر الأخضر دليلاً على إخراج الحياة من الموت.
5. قدرة خالق السماوات والأرض على خلق مثلهم: «إنما أمره إذا أراد شيئاً أن يقول له كن فيكون».
6. التسبيح والملكوت المطلق لله والرجعى إليه.', 8, true)
    RETURNING id INTO v_lesson_id;


    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'rational_proof', 'برهان النشأة الأولى', 'الذي أوجد الإنسان من العدم أول مرة أقدر على إعادته بعد فنائه.', 1, true);


    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'كن فيكون', 'كيف وصف القرآن الكريم نفاذ إرادة الله تعالى وخلقه للأشياء؟', 'بقوله: ﴿إنما أمره إذا أراد شيئاً أن يقول له كن فيكون﴾، دون تعب أو تأخير.', 'الكمال المطلق للقدرة الإلهية.', 'easy', 1, true);


    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'ما الدليل العقلي الذي أورده القرآن رداً على منكر إحياء العظام الرميمة؟', '["أن الذي أنشأها أول مرة قادر على إعادتها بكل سهولة", "الاستسلام للشك", "كثرة الأدوية", "مرور الزمن"]'::jsonb, '"أن الذي أنشأها أول مرة قادر على إعادتها بكل سهولة"'::jsonb, 'الإعادة أهون عقلاً في عرف البشر من الابتداء.', 'easy', 1, true);


    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc_id, v_lesson_id, 1, '# خاتمة سورة يس وبراهين البعث: الآيات (77 - 83)

## الحجج القرآنية الدامغة:
1. نسيان الإنسان لأصل خلقته من نطفة ضعيفة ومخاصمته لخالقه.
2. ضرب الخصم المثل بالعظام الرميم: «من يحيي العظام وهي رميم».
3. الجواب الإلهي المفحم: «قل يحييها الذي أنشأها أول مرة وهو بكل خلق عليم».
4. استخراج النار الخضراء من الشجر الأخضر دليلاً على إخراج الحياة من الموت.
5. قدرة خالق السماوات والأرض على خلق مثلهم: «إنما أمره إذا أراد شيئاً أن يقول له كن فيكون».
6. التسبيح والملكوت المطلق لله والرجعى إليه.', 'سورة يس 77-83, من يحيي العظام وهي رميم, أنشأها أول مرة, كن فيكون, فسبحان الذي بيده ملكوت كل شيء', 1);


    INSERT INTO units (part_id, title, description, sort_order, is_published)
    VALUES (v_part1_id, 'مجال التجويد: أحكام الراء', 'دراسة حالات تفخيم وترقيق الراء وضوابط النطق السليم في التلاوة.', 2, true)
    RETURNING id INTO v_unit_id;


    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'تفخيم الراء وحالاته', 'أن يتقن الطالب حالات تفخيم حرف الراء عند تلاوة القرآن الكريم وتطبيقها عملياً.', '# تفخيم الراء

## حالات تفخيم الراء الأساسية:
1. إذا كانت الراء **مفتوحة** أو **مضمومة** (رَحمة، رُسُل).
2. إذا كانت الراء **ساكنة وقبلها فتح أو ضم** (مَرْيم، قُرْآن).
3. إذا كانت الراء ساكنة لأجل الوقف وقبلها ساكن غير الياء وقبله فتح أو ضم (والعَصْر، خُسْر).
4. إذا كانت الراء ساكنة بعد همزة وصل عارضة (ارْجِعُوا، لمنِ ارْتضى).
5. إذا كانت الراء ساكنة وجاء بعدها حرف استعلاء مفتوح في كلمة واحدة (قِرْطَاس، فِرْقَة، مِرْصَاد).', 1, true)
    RETURNING id INTO v_lesson_id;


    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'tajweed_rule', 'ضابط التفخيم', 'التفخيم تسمين الحرف وامتلائه في الفم بصداه.', 1, true);


    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'تطبيق قرطاس', 'لماذا فخمت الراء في كلمة (قِرْطَاس) رغم كسر ما قبلها؟', 'لأنه وقع بعدها حرف استعلاء قوي مفتوح وهو الطاء في كلمة واحدة.', 'حرف الاستعلاء يغلب الكسر العارض.', 'medium', 1, true);


    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'ما حكم الراء في كلمة (رَبَّنَا) من حيث التجويد؟', '["مفخمة لأنها مفتوحة", "مرققة", "يجوز الوجهان", "ساكنة"]'::jsonb, '"مفخمة لأنها مفتوحة"'::jsonb, 'الراء المفتوحة حكمها التفخيم وجوباً.', 'easy', 1, true);


    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc_id, v_lesson_id, 1, '# تفخيم الراء

## حالات تفخيم الراء الأساسية:
1. إذا كانت الراء **مفتوحة** أو **مضمومة** (رَحمة، رُسُل).
2. إذا كانت الراء **ساكنة وقبلها فتح أو ضم** (مَرْيم، قُرْآن).
3. إذا كانت الراء ساكنة لأجل الوقف وقبلها ساكن غير الياء وقبله فتح أو ضم (والعَصْر، خُسْر).
4. إذا كانت الراء ساكنة بعد همزة وصل عارضة (ارْجِعُوا، لمنِ ارْتضى).
5. إذا كانت الراء ساكنة وجاء بعدها حرف استعلاء مفتوح في كلمة واحدة (قِرْطَاس، فِرْقَة، مِرْصَاد).', 'تفخيم الراء, أحكام الراء, حرف استعلاء, قرطاس, تجويد القرآن', 1);


    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'ترقيق الراء وحالاته', 'أن يتعرف الطالب على الحالات التي يجب فيها ترقيق الراء ومواضع جواز الوجهين.', '# ترقيق الراء

## حالات ترقيق الراء:
1. إذا كانت الراء **مكسورة** كسرًا أصليًا (رِزقاً، الرِّياح).
2. إذا كانت الراء **ساكنة وقبلها كسر أصلي** وليس بعدها حرف استعلاء في كلمتها (فِرْعَوْن، مِرْيَة).
3. إذا سكنت الراء لأجل الوقف وكان قبلها **ياء ساكنة مدية أو لينة** (خَبِيرْ، قَدِيرْ، خَيْرْ).
4. إذا سكنت لأجل الوقف وقبلها ساكن مستفل قبله كسر (السِّحْرْ، حِجْرْ).

## جواز الوجهين:
في مثل كلمة (فِرْق) لوقوع حرف الاستعلاء مكسوراً.', 2, true)
    RETURNING id INTO v_lesson_id;


    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'tajweed_rule', 'معنى الترقيق', 'الترقيق نحول يعتري الحرف فلا يمتلئ الفم بصداه.', 1, true);


    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'الراء عند الوقف على خبير', 'ما حكم الراء وقفاً على كلمة ﴿خَبِيرٌ﴾؟', 'مرققة وجوباً لأنها سكنت لأجل الوقف وقبلها ياء مدية ساكنة.', 'الياء المدية تجذب الراء نحو الترقيق.', 'easy', 1, true);


    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'ما حكم الراء في كلمة (فِرْعَوْن)؟', '["مرققة لأنها ساكنة بعد كسر أصلي وليس بعدها حرف استعلاء", "مفخمة", "مشددة", "موقوفة"]'::jsonb, '"مرققة لأنها ساكنة بعد كسر أصلي وليس بعدها حرف استعلاء"'::jsonb, 'سكون بعد كسر أصلي بدون حرف استعلاء يوجب الترقيق.', 'easy', 1, true);


    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc_id, v_lesson_id, 1, '# ترقيق الراء

## حالات ترقيق الراء:
1. إذا كانت الراء **مكسورة** كسرًا أصليًا (رِزقاً، الرِّياح).
2. إذا كانت الراء **ساكنة وقبلها كسر أصلي** وليس بعدها حرف استعلاء في كلمتها (فِرْعَوْن، مِرْيَة).
3. إذا سكنت الراء لأجل الوقف وكان قبلها **ياء ساكنة مدية أو لينة** (خَبِيرْ، قَدِيرْ، خَيْرْ).
4. إذا سكنت لأجل الوقف وقبلها ساكن مستفل قبله كسر (السِّحْرْ، حِجْرْ).

## جواز الوجهين:
في مثل كلمة (فِرْق) لوقوع حرف الاستعلاء مكسوراً.', 'ترقيق الراء, ياء ساكنة, فرعون, جواز الوجهين, تجويد تاسع', 1);


    INSERT INTO units (part_id, title, description, sort_order, is_published)
    VALUES (v_part1_id, 'مجال التلاوة: سور يوسف والرعد وإبراهيم', 'التلاوة المجودة وتطبيق أحكام التجويد على سور يوسف والرعد وإبراهيم.', 3, true)
    RETURNING id INTO v_unit_id;


    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'تلاوة سورة يوسف وتطبيقاتها التجويدية', 'أن يتلو الطالب سورة يوسف تلاوة صحيحة خاشعة مع مراعاة أحكام الراء والمدود.', '# تلاوة سورة يوسف المباركة

سورة يوسف مكية نزلت لتثبيت فؤاد النبي ﷺ وتبين عاقبة الصبر والتوكل على الله.
- التركيز على مخارج الحروف وصفاتها.
- تطبيق أحكام تفخيم وترقيق الراء في مواضعها.
- تمييز الإشمام والروم في قوله تعالى: ﴿تَأْمَنَّا﴾.', 1, true)
    RETURNING id INTO v_lesson_id;


    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'tilawah', 'إرشادات التلاوة', 'التأني وإعطاء الحروف حقها ومستحقها واستشعار قصة الصبر والعفاف.', 1, true);


    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'حكم خاص بسورة يوسف', 'ما الحكم التجويدي المتميز في كلمة (لا تأمنا) في سورة يوسف؟', 'يجوز فيها الإشمام (ضم الشفتين إشارة للضمة المدغمة) أو الروم والاختلاس.', 'من أسرار القراءات المتواترة.', 'medium', 1, true);


    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'ما الحكم التجويدي الجائز في نطق كلمة ﴿تَأْمَنَّا﴾ في سورة يوسف؟', '["الإشمام أو الاختلاس (الروم)", "التفخيم فقط", "القلقلة الكبرى", "الإقلاب"]'::jsonb, '"الإشمام أو الاختلاس (الروم)"'::jsonb, 'يجوز فيها الإشمام والروم لحفص عن عاصم.', 'easy', 1, true);


    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc_id, v_lesson_id, 1, '# تلاوة سورة يوسف المباركة

سورة يوسف مكية نزلت لتثبيت فؤاد النبي ﷺ وتبين عاقبة الصبر والتوكل على الله.
- التركيز على مخارج الحروف وصفاتها.
- تطبيق أحكام تفخيم وترقيق الراء في مواضعها.
- تمييز الإشمام والروم في قوله تعالى: ﴿تَأْمَنَّا﴾.', 'تلاوة سورة يوسف, الإشمام والروم, لا تأمنا, أحكام التلاوة', 1);


    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'تلاوة سورة الرعد وتطبيقاتها التجويدية', 'أن يتقن الطالب تلاوة سورة الرعد مع تطبيق أحكام سجدة التلاوة وأحكام الراء.', '# تلاوة سورة الرعد المباركة

تتناول سورة الرعد قوة الحق وضعف الباطل وتضرب الأمثال للحق بالسيل النافع والباطل بالزبد الجفاء.
- تطبيق أحكام الراء في لفظ ﴿الرَّعْدُ﴾.
- تطبيق سجدة التلاوة عند قوله تعالى: ﴿وَلِلَّهِ يَسْجُدُ مَن فِي السَّمَاوَاتِ وَالْأَرْضِ طَوْعًا وَكَرْهًا﴾.
- إتقان المد العارض للسكون عند رؤوس الآيات.', 2, true)
    RETURNING id INTO v_lesson_id;


    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'tilawah', 'سجدة التلاوة', 'يسن للتالي والسامع السجود عند قراءة آية السجدة متطهراً مستقبلاً القبلة.', 1, true);


    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'حكم الراء في الرعد', 'ما حكم الراء في كلمة (الرَّعد)؟', 'مفخمة لأنها راء مشددة مفتوحة.', 'الراء المشددة المفتوحة مفخمة وجوباً.', 'easy', 1, true);


    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'ما حكم سجود التلاوة عند المرور بآية السجدة في سورة الرعد؟', '["سنة مؤكدة للقارئ والمستمع", "واجب فرض عين", "مكروه", "مباح فقط"]'::jsonb, '"سنة مؤكدة للقارئ والمستمع"'::jsonb, 'سجدة التلاوة سنة مستحبة كان يحرص عليها النبي ﷺ.', 'easy', 1, true);


    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc_id, v_lesson_id, 1, '# تلاوة سورة الرعد المباركة

تتناول سورة الرعد قوة الحق وضعف الباطل وتضرب الأمثال للحق بالسيل النافع والباطل بالزبد الجفاء.
- تطبيق أحكام الراء في لفظ ﴿الرَّعْدُ﴾.
- تطبيق سجدة التلاوة عند قوله تعالى: ﴿وَلِلَّهِ يَسْجُدُ مَن فِي السَّمَاوَاتِ وَالْأَرْضِ طَوْعًا وَكَرْهًا﴾.
- إتقان المد العارض للسكون عند رؤوس الآيات.', 'تلاوة سورة الرعد, سجدة التلاوة, ضرب الأمثال, زبد جفاء', 1);


    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'تلاوة سورة إبراهيم وتطبيقاتها التجويدية', 'أن يتلو الطالب سورة إبراهيم تلاوة متقنة ويتدبر مثل الكلمة الطيبة والكلمة الخبيثة.', '# تلاوة سورة إبراهيم المباركة

توضح السورة رسالة الرسل لإخراج الناس من الظلمات إلى النور، وتضرب المثل للشجرة الطيبة والشجرة الخبيثة.
- تطبيق أحكام المد المنفصل والمتصل.
- مراعاة ترقيق الراء المكسورة في ﴿إِبْرَاهِيمَ﴾.
- الوقف والابتداء السليم على المعاني التامة.', 3, true)
    RETURNING id INTO v_lesson_id;


    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'tilawah', 'مثل الكلمة الطيبة', 'ألم تر كيف ضرب الله مثلاً كلمة طيبة كشجرة طيبة أصلها ثابت وفرعها في السماء.', 1, true);


    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'حكم الراء في إبراهيم', 'ما حكم الراء في اسم النبي (إبراهيم)؟', 'مرققة لأنها مكسورة كسرًا أصليًا.', 'كسر الراء موجب لترقيقها.', 'easy', 1, true);


    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'بماذا شبه الله الكلمة الطيبة (كلمة التوحيد) في سورة إبراهيم؟', '["بشجرة طيبة أصلها ثابت وفرعها في السماء", "بالسحابة الممطرة", "بالجبل الراسي", "بالنهر العذب"]'::jsonb, '"بشجرة طيبة أصلها ثابت وفرعها في السماء"'::jsonb, 'قال تعالى: ضرب الله مثلاً كلمة طيبة كشجرة طيبة أصلها ثابت وفرعها في السماء.', 'easy', 1, true);


    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc_id, v_lesson_id, 1, '# تلاوة سورة إبراهيم المباركة

توضح السورة رسالة الرسل لإخراج الناس من الظلمات إلى النور، وتضرب المثل للشجرة الطيبة والشجرة الخبيثة.
- تطبيق أحكام المد المنفصل والمتصل.
- مراعاة ترقيق الراء المكسورة في ﴿إِبْرَاهِيمَ﴾.
- الوقف والابتداء السليم على المعاني التامة.', 'تلاوة سورة إبراهيم, كلمة طيبة كشجرة طيبة, ترقيق الراء, تلاوة خاشعة', 1);

    -- =====================================================
    -- PART 2: 3 Units, 11 Lessons
    -- =====================================================

    INSERT INTO units (part_id, title, description, sort_order, is_published)
    VALUES (v_part2_id, 'مجال الحفظ والتفسير: سورة لقمان', 'تفسير ودراسة مقاصد سورة لقمان من الآية 1 إلى الآية 34، وحكم ومواعظ لقمان الحكيم لابنه وترسيخ التوحيد.', 1, true)
    RETURNING id INTO v_unit_id;


    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'سورة لقمان الآيات (1 - 7): القرآن بين قلب يهتدي.. وقلب يعرض', 'أن يقارن الطالب بين صفات المحسنين المنتفعين بالكتاب وصفات المشتري لهو الحديث للإضلال.', '# سورة لقمان: الآيات (1 - 7)

## المحاور:
1. وصف القرآن الكريم بأنه كتاب حكيم وهدى ورحمة للمحسنين.
2. سمات المحسنين: إقامة الصلاة، إيتاء الزكاة، واليقين بالآخرة.
3. التحذير من شراء لهو الحديث والباطل ليضل عن سبيل الله ويتخذ آيات الله هزواً.
4. استكبار المعرضين كأن في أذنيه وقراً، وجزاء المؤمنين جنات النعيم.', 1, true)
    RETURNING id INTO v_lesson_id;


    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'tafseer', 'لهو الحديث', 'كل ما يلهي عن طاعة الله ويزهد في كتابه من أصوات الغواية والمعازف المحرمة.', 1, true);


    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'صفات المحسنين', 'ما هي الأركان الثلاثة التي قرنها الله في وصف المحسنين في مطلع سورة لقمان؟', 'إقامة الصلاة، وإيتاء الزكاة، وإيقانهم باليوم الآخر.', 'الجمع بين عبادة البدن والمال ورسوخ العقيدة.', 'easy', 1, true);


    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'ما جزاء المعرض الذي يشتري لهو الحديث ليضل عن سبيل الله بغير علم؟', '["عذاب مهين أليم", "المغفرة بلا توبة", "الرفعة", "الهدى"]'::jsonb, '"عذاب مهين أليم"'::jsonb, 'قال تعالى: أولئك لهم عذاب مهين.', 'easy', 1, true);


    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc_id, v_lesson_id, 1, '# سورة لقمان: الآيات (1 - 7)

## المحاور:
1. وصف القرآن الكريم بأنه كتاب حكيم وهدى ورحمة للمحسنين.
2. سمات المحسنين: إقامة الصلاة، إيتاء الزكاة، واليقين بالآخرة.
3. التحذير من شراء لهو الحديث والباطل ليضل عن سبيل الله ويتخذ آيات الله هزواً.
4. استكبار المعرضين كأن في أذنيه وقراً، وجزاء المؤمنين جنات النعيم.', 'سورة لقمان 1-7, هدى ورحمة للمحسنين, لهو الحديث, في أذنيه وقرا', 1);


    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'سورة لقمان الآيات (8 - 11): وعد الله حقاً وبديع خلقه', 'أن يستشعر الطالب صدق وعد الله في جنات النعيم، وعظمة خلق السماوات بغير عمد والرواسي والأزواج الكريمة.', '# براهين الألوهية: الآيات (8 - 11)

## المحاور:
1. جنات النعيم خالدين فيها وعد الله حقاً وهو العزيز الحكيم.
2. خلق السماوات بغير عمد مرئية ترفعها قدرة الله وحدها.
3. إلقاء الرواسي (الجبال) في الأرض لكي لا تميد وتضطرب بسكانها.
4. بث الدواب والحيوانات وإنزال المطر لإنبات النبات والأزواج الكريمة.
5. التحدي الإلهي الخالد: ﴿هذا خلق الله فأروني ماذا خلق الذين من دونه﴾.', 2, true)
    RETURNING id INTO v_lesson_id;


    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'cosmology', 'رفع السماوات بغير عمد', 'إعجاز في حفظ توازن الكون وثبات الأرض بالجبال الرواسي.', 1, true);


    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'التحدي الإلهي', 'ما الحجة الدامغة التي وجهها القرآن للمشركين في الآية 11؟', 'تحديهم أن يثبتوا أي مخلوق خلقته آلهتهم المزعومة، وعجزهم المطلق يثبت بطلان شركهم.', '﴿فأروني ماذا خلق الذين من دونه بل الظالمون في ضلال مبين﴾.', 'easy', 1, true);


    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'ما الفائدة الجيولوجية المذكورة في القرآن لإلقاء الجبال الرواسي في الأرض؟', '["أن تميد الأرض وتضطرب بالناس", "لحبس الرياح", "للزينة فقط", "لتغيير الفصول"]'::jsonb, '"أن تميد الأرض وتضطرب بالناس"'::jsonb, '﴿وألقى في الأرض رواسي أن تميد بكم﴾ أي لكي تثبت وتستقر.', 'easy', 1, true);


    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc_id, v_lesson_id, 1, '# براهين الألوهية: الآيات (8 - 11)

## المحاور:
1. جنات النعيم خالدين فيها وعد الله حقاً وهو العزيز الحكيم.
2. خلق السماوات بغير عمد مرئية ترفعها قدرة الله وحدها.
3. إلقاء الرواسي (الجبال) في الأرض لكي لا تميد وتضطرب بسكانها.
4. بث الدواب والحيوانات وإنزال المطر لإنبات النبات والأزواج الكريمة.
5. التحدي الإلهي الخالد: ﴿هذا خلق الله فأروني ماذا خلق الذين من دونه﴾.', 'سورة لقمان 8-11, بغير عمد ترونها, رواسي أن تميد بكم, هذا خلق الله', 1);


    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'سورة لقمان الآيات (12 - 19): وصايا لقمان (منهج الحكمة في بناء الإنسان)', 'أن يتقن الطالب وصايا لقمان الحكيم لابنه في التوحيد وبر الوالدين والمراقبة والصلاة والأخلاق.', '# وصايا لقمان الحكيم: الآيات (12 - 19)

## بنود المنهج التربوي الحكيم:
1. **النهي عن الشرك:** ﴿يا بني لا تشرك بالله إن الشرك لظلم عظيم﴾.
2. **بر الوالدين:** وصية خاصة بالأم لحملها وهناً على وهن، وعدم طاعتهما في الشرك مع مصاحبتهما بالمعروف.
3. **اليقين بمراقبة الله:** حبة الخردل في صخرة أو في السماوات أو في الأرض يأتي بها الله لطيف خبير.
4. **الواجبات العملية:** إقامة الصلاة، الأمر بالمعروف، والنهي عن المنكر، والصبر على المصائب.
5. **الآداب الاجتماعية:** لا تصعر خدك للناس، لا تمشِ في الأرض مرحاً، اقصد في مشيك، واغضض من صوتك (إن أنكر الأصوات لصوت الحمير).', 3, true)
    RETURNING id INTO v_lesson_id;


    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'wisdom', 'بناء الشخصية السوية', 'جمعت وصايا لقمان بين أصول العقيدة، والعبادات، والأخلاق الرفيعة، والذوق العام.', 1, true);


    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'اللطيف الخبير', 'بماذا مثل لقمان دقة إحاطة علم الله ومراقبته لأصغر الأشياء؟', 'بمثقال حبة من خردل لو كانت في جوف صخرة صماء أو في أي مكان في الكون لأتى بها الله وحاسب عليها.', 'غرس الرقابة الذاتية الحية في نفس الشاب.', 'easy', 1, true);


    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'ما هو التوجيه النبوي القرآني عند أمر الوالدين المشركين بالشرك بالله؟', '["فلا تطعهما وصاحبهما في الدنيا معروفا", "مقاطعتهما تماماً", "طاعتهما في الشرك", "الإساءة إليهما"]'::jsonb, '"فلا تطعهما وصاحبهما في الدنيا معروفا"'::jsonb, 'لا طاعة لمخلوق في معصية الخالق، مع الإحسان والبر الدنيوي.', 'easy', 1, true);


    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc_id, v_lesson_id, 1, '# وصايا لقمان الحكيم: الآيات (12 - 19)

## بنود المنهج التربوي الحكيم:
1. **النهي عن الشرك:** ﴿يا بني لا تشرك بالله إن الشرك لظلم عظيم﴾.
2. **بر الوالدين:** وصية خاصة بالأم لحملها وهناً على وهن، وعدم طاعتهما في الشرك مع مصاحبتهما بالمعروف.
3. **اليقين بمراقبة الله:** حبة الخردل في صخرة أو في السماوات أو في الأرض يأتي بها الله لطيف خبير.
4. **الواجبات العملية:** إقامة الصلاة، الأمر بالمعروف، والنهي عن المنكر، والصبر على المصائب.
5. **الآداب الاجتماعية:** لا تصعر خدك للناس، لا تمشِ في الأرض مرحاً، اقصد في مشيك، واغضض من صوتك (إن أنكر الأصوات لصوت الحمير).', 'وصايا لقمان, إن الشرك لظلم عظيم, حبة خردل, لا تصعر خدك, واغضض من صوتك', 1);


    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'سورة لقمان الآيات (20 - 24): نعم الله والعروة الوثقى', 'أن يتعرف الطالب على نعم الله الظاهرة والباطنة ومفهوم الاستمساك بالعروة الوثقى.', '# النعم السابغة والعروة الوثقى: الآيات (20 - 24)

## المحاور:
1. تسخير ما في السماوات وما في الأرض وإسباغ النعم ظاهرة وباطنة.
2. جدال الجاحدين بغير علم ولا هدى ولا كتاب منير، واتباعهم لتقاليد الآباء الباطلة.
3. فضل إسلام الوجه لله: ﴿ومن يسلم وجهه إلى الله وهو محسن فقد استمسك بالعروة الوثقى﴾.
4. تسلية النبي ﷺ عن كفر الكافرين؛ فمرجعهم إلى الله ليعلمهم بأعمالهم.', 4, true)
    RETURNING id INTO v_lesson_id;


    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'firm_handhold', 'العروة الوثقى', 'كلمة التوحيد والإخلاص والتمسك بكتاب الله وسنة رسوله التي لا انفصام لها.', 1, true);


    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'النعم الباطنة', 'ما الفرق بين النعم الظاهرة والنعم الباطنة في الآية الكريمة؟', 'الظاهرة: الجوارح والصحة والمال والماء، والباطنة: الإيمان والهداية وستر العيوب ودفع البلايا.', 'تذكير بآلاء الله الخفية والجلية.', 'easy', 1, true);


    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'ما الشرطان اللذان يتحقق بهما الاستمساك بـ (العروة الوثقى) في الآية الكريمة؟', '["إسلام الوجه لله مع الإحسان", "التمني والكسل", "المال الكثير", "الشهرة"]'::jsonb, '"إسلام الوجه لله مع الإحسان"'::jsonb, '﴿ومن يسلم وجهه إلى الله وهو محسن فقد استمسك بالعروة الوثقى﴾.', 'easy', 1, true);


    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc_id, v_lesson_id, 1, '# النعم السابغة والعروة الوثقى: الآيات (20 - 24)

## المحاور:
1. تسخير ما في السماوات وما في الأرض وإسباغ النعم ظاهرة وباطنة.
2. جدال الجاحدين بغير علم ولا هدى ولا كتاب منير، واتباعهم لتقاليد الآباء الباطلة.
3. فضل إسلام الوجه لله: ﴿ومن يسلم وجهه إلى الله وهو محسن فقد استمسك بالعروة الوثقى﴾.
4. تسلية النبي ﷺ عن كفر الكافرين؛ فمرجعهم إلى الله ليعلمهم بأعمالهم.', 'سورة لقمان 20-24, نعم الله ظاهرة وباطنة, العروة الوثقى, كتاب منير', 1);


    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'سورة لقمان الآيات (25 - 28): سعة هدى الله وكلماته', 'أن يستشعر الطالب عظمة كلمات الله وعلمه اللانهائي ووحدة الخلق والبعث.', '# كلمات الله التي لا تنفد: الآيات (25 - 28)

## المحاور:
1. إقرار المشركين بأن الله هو خالق السماوات والأرض: ﴿ولئن سألتهم من خلق السماوات والأرض ليقولن الله﴾.
2. الحمد لله المالك للغنى المطلق في السماوات والأرض.
3. سعة علم الله وكلماته: لو أن ما في الأرض من شجر أقلام والبحر يمده من بعده سبعة أبحر ما نفدت كلمات الله.
4. سهولة خلق البشرية وبعثهم: ﴿ما خلقكم ولا بعثكم إلا كنفس واحدة إن الله سميع بصير﴾.', 5, true)
    RETURNING id INTO v_lesson_id;


    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'infinite_knowledge', 'عظمة كلمات الله', 'علم المخلوقين جميعاً قطرة في بحر علم الله اللامتناهي.', 1, true);


    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'كنفس واحدة', 'كيف بين القرآن سهولة بعث مليارات البشر يوم القيامة على الله تعالى؟', 'بقوله: ﴿ما خلقكم ولا بعثكم إلا كنفس واحدة﴾، فقدرته لا يعجزها عدد.', 'سقوط شبهات المشركين في استبعاد البعث.', 'easy', 1, true);


    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'ماذا تدل عليه الآية: ﴿ولو أنما في الأرض من شجرة أقلام والبحر يمده من بعده سبعة أبحر ما نفدت كلمات الله﴾؟', '["سعة علم الله اللانهائي وكماله المطلق", "صعوبة الكتابة", "قلة الأشجار", "جفاف البحار"]'::jsonb, '"سعة علم الله اللانهائي وكماله المطلق"'::jsonb, 'تجسيد بياني مذهل لعظمة علم الله وتصريفه.', 'easy', 1, true);


    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc_id, v_lesson_id, 1, '# كلمات الله التي لا تنفد: الآيات (25 - 28)

## المحاور:
1. إقرار المشركين بأن الله هو خالق السماوات والأرض: ﴿ولئن سألتهم من خلق السماوات والأرض ليقولن الله﴾.
2. الحمد لله المالك للغنى المطلق في السماوات والأرض.
3. سعة علم الله وكلماته: لو أن ما في الأرض من شجر أقلام والبحر يمده من بعده سبعة أبحر ما نفدت كلمات الله.
4. سهولة خلق البشرية وبعثهم: ﴿ما خلقكم ولا بعثكم إلا كنفس واحدة إن الله سميع بصير﴾.', 'سورة لقمان 25-28, ما نفدت كلمات الله, سبعة أبحر, كنفس واحدة', 1);


    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'سورة لقمان الآيات (29 - 32): انكشاف الفطرة عند الشدائد', 'أن يستخلص الطالب حقيقة لجوء الإنسان إلى الله المخلص عند ركوب البحر ومواجهة الأهوال.', '# انكشاف الفطرة في الشدائد: الآيات (29 - 32)

## المحاور:
1. إيلاج الليل في النهار وتسخير الشمس والقمر يجريان لأجل مسمى.
2. ذلك بأن الله هو الحق وأن ما يدعون من دونه هو الباطل.
3. آية الفلك التي تجري في البحر بنعمة الله ليريكم من آياته لكل صبار شكور.
4. الموقف النفسي للإنسان عند غشيان الأمواج كالظلل: يدعون الله مخلصين له الدين، فلما نجاهم إلى البر فمنهم مقتصد وما يجحد بآياتنا إلا كل ختار كفور.', 6, true)
    RETURNING id INTO v_lesson_id;


    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'fitrah', 'صوت الفطرة الأصيل', 'تتساقط الأوهام والشركيات عند مواجهة الموت والشدائد ويعود الإنسان للتضرع لربه الحق.', 1, true);


    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'معنى الختار', 'ما معنى كلمة (خَتَّار) في قوله تعالى: ﴿وما يجحد بآياتنا إلا كل ختار كفور﴾؟', 'الختار: هو الغدار شديد الغدر ونقض العهود.', 'لأنه عاهد الله في البحر على الإخلاص ونقض عهده في البر.', 'medium', 1, true);


    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'كيف يتصرف ركاب السفينة عند تلاطم الأمواج كالسحب المظلمة بحسب الآيات؟', '["يدعون الله مخلصين له الدين وحده", "ينسون الدعاء", "يطلبون العون من الأصنام", "يضحكون"]'::jsonb, '"يدعون الله مخلصين له الدين وحده"'::jsonb, 'انبعاث الفطرة النقية عند الخطر.', 'easy', 1, true);


    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc_id, v_lesson_id, 1, '# انكشاف الفطرة في الشدائد: الآيات (29 - 32)

## المحاور:
1. إيلاج الليل في النهار وتسخير الشمس والقمر يجريان لأجل مسمى.
2. ذلك بأن الله هو الحق وأن ما يدعون من دونه هو الباطل.
3. آية الفلك التي تجري في البحر بنعمة الله ليريكم من آياته لكل صبار شكور.
4. الموقف النفسي للإنسان عند غشيان الأمواج كالظلل: يدعون الله مخلصين له الدين، فلما نجاهم إلى البر فمنهم مقتصد وما يجحد بآياتنا إلا كل ختار كفور.', 'سورة لقمان 29-32, موج كالظلل, مخلصين له الدين, صبار شكور, ختار كفور', 1);


    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'سورة لقمان الآيات (33 - 34): عظمة الله وسعة علمه ومفاتح الغيب الخمس', 'أن يحفظ الطالب مفاتح الغيب الخمس التي استأثر الله بعلمها ويستعد ليوم الحساب.', '# مفاتح الغيب الخمس وخاتمة سورة لقمان: الآيات (33 - 34)

## المحاور:
1. التقوى والتحذير من أهوال القيامة حيث لا يجزي والد عن ولده ولا مولود هو جازٍ عن والده شيئاً.
2. التحذير من الغرور بالحياة الدنيا وخداع الشيطان (الغرور).
3. **مفاتح الغيب الخمسة التي لا يعلمها إلا الله:**
   - علم وقت قيام الساعة.
   - إنزال الغيث ووقته ومقداره.
   - ما في الأرحام تفصيلاً وسعادة وشقاء ورزقاً وأجلاً.
   - ما تكسب النفس غداً.
   - بأي أرض تموت النفس.
إن الله عليم خبير.', 7, true)
    RETURNING id INTO v_lesson_id;


    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'unseen_keys', 'مفاتح الغيب', 'عن ابن عمر أن رسول الله ﷺ قال: «مفاتح الغيب خمس لا يعلمهن إلا الله» ثم قرأ هذه الآية.', 1, true);


    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'يوم لا يجزي والد عن ولده', 'ما الدلالة التربوية لقوله تعالى: ﴿واخشوا يوماً لا يجزي والد عن ولده﴾؟', 'تحمل المسؤولية الفردية في العمل الصالح وأنه لا ينفع العبد إلا إيمانه وتقواه.', 'انقطاع العلائق والشفاعات المزعومة بغير إذن الله.', 'easy', 1, true);


    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'كم عدد مفاتح الغيب المذكورة في ختام سورة لقمان التي استأثر الله بعلمها؟', '["خمس مفاتح غيبية", "ثلاث مفاتح", "سبع مفاتح", "عشر مفاتح"]'::jsonb, '"خمس مفاتح غيبية"'::jsonb, 'علم الساعة، إنزال الغيث، ما في الأرحام، كسب الغد، مكان الموت.', 'easy', 1, true);


    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc_id, v_lesson_id, 1, '# مفاتح الغيب الخمس وخاتمة سورة لقمان: الآيات (33 - 34)

## المحاور:
1. التقوى والتحذير من أهوال القيامة حيث لا يجزي والد عن ولده ولا مولود هو جازٍ عن والده شيئاً.
2. التحذير من الغرور بالحياة الدنيا وخداع الشيطان (الغرور).
3. **مفاتح الغيب الخمسة التي لا يعلمها إلا الله:**
   - علم وقت قيام الساعة.
   - إنزال الغيث ووقته ومقداره.
   - ما في الأرحام تفصيلاً وسعادة وشقاء ورزقاً وأجلاً.
   - ما تكسب النفس غداً.
   - بأي أرض تموت النفس.
إن الله عليم خبير.', 'سورة لقمان 33-34, مفاتح الغيب الخمس, لا يجزي والد عن ولده, علم الساعة, عليم خبير', 1);


    INSERT INTO units (part_id, title, description, sort_order, is_published)
    VALUES (v_part2_id, 'مجال التجويد: اصطلاحات الضبط والوقف والسكت', 'دراسة علامات الضبط المصحفي، وأحكام الوقف والابتداء، ومواضع السكت اللطيف.', 2, true)
    RETURNING id INTO v_unit_id;


    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'اصطلاحات الضبط في المصحف الشريف', 'أن يتعرف الطالب على علامات الضبط المصحف (الصفر المستدير، الصفر المستطيل، علامة المد، الإقلاب).', '# اصطلاحات الضبط المصحفي

## أبرز علامات الضبط:
1. **الصفر المستدير (◦):** يوضع فوق الحرف للدلالة على زيادته وعدم النطق به وصلاً ووقفاً (مثل: مائة، أولئك).
2. **الصفر المستطيل القائم (0):** يدل على إثبات الألف وقفاً وحذفها وصلاً (مثل: أنا، لكنا، الظنونا، الرسولا).
3. **الميم الصغيرة (مـ):** تدل على لزوم الوقف، وتدل الميم العمودية (م) على حكم الإقلاب عند الباء.
4. **علامة المد (~):** توضع فوق الحرف للدلالة على مد زائد عن المد الطبيعي (متصل، منفصل، لازم).', 1, true)
    RETURNING id INTO v_lesson_id;


    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'tajweed_rule', 'أهمية اصطلاحات الضبط', 'اصطلح عليها علماء الرسم والضبط لصيانة كتاب الله وتيسير قراءته للمسلمين.', 1, true);


    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'الصفر المستطيل في (أنا)', 'كيف تنطق كلمة (أنَا) عند الوقف وعند الوصل؟', 'عند الوقف: تثبت الألف مدية (أنَا)، وعند الوصل: تحذف الألف نطقاً (أنَ فَعَلت).', 'لوجود الصفر المستطيل القائم فوق الألف.', 'medium', 1, true);


    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'على ماذا يدل الصفر المستدير الموضوع فوق حرف العلة في المصحف الشريف؟', '["على أن الحرف زائد لا ينطق به وصلاً ولا وقفاً", "على المد الطويل", "على وجوب الوقف", "على الإدغام"]'::jsonb, '"على أن الحرف زائد لا ينطق به وصلاً ولا وقفاً"'::jsonb, 'الصفر المستدير علامة زيادة الحرف وإلغاء نطقه.', 'easy', 1, true);


    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc_id, v_lesson_id, 1, '# اصطلاحات الضبط المصحفي

## أبرز علامات الضبط:
1. **الصفر المستدير (◦):** يوضع فوق الحرف للدلالة على زيادته وعدم النطق به وصلاً ووقفاً (مثل: مائة، أولئك).
2. **الصفر المستطيل القائم (0):** يدل على إثبات الألف وقفاً وحذفها وصلاً (مثل: أنا، لكنا، الظنونا، الرسولا).
3. **الميم الصغيرة (مـ):** تدل على لزوم الوقف، وتدل الميم العمودية (م) على حكم الإقلاب عند الباء.
4. **علامة المد (~):** توضع فوق الحرف للدلالة على مد زائد عن المد الطبيعي (متصل، منفصل، لازم).', 'اصطلاحات الضبط, الصفر المستدير, الصفر المستطيل, علامات المصحف, تجويد تاسع', 1);


    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'الوقف والسكت في القرآن الكريم', 'أن يميز الطالب بين الوقف والقطع والسكت، ويتعرف على السكتات الواجبة عند حفص.', '# الوقف والسكت

## 1. الفرق بين الوقف والسكت والقطع:
- **الوقف:** قطع الصوت زمناً يتنفس فيه القارئ عادة بنية استئناف القراءة.
- **السكت:** قطع الصوت زمناً يسيراً دون تنفس بنية مواصلة القراءة مباشرة.
- **القطع:** إنهاء القراءة والانتقال لأمر آخر مع التنفس والاستعاذة عند العودة.

## 2. السكتات الواجبة لحفص عن عاصم (4 مواضع):
1. في سورة الكهف: ﴿عِوَجًا (س) قَيِّمًا﴾.
2. في سورة يس: ﴿مِّن مَّرْقَدِنَا (س) هَٰذَا﴾.
3. في سورة القيامة: ﴿وَقِيلَ مَنْ (س) رَاقٍ﴾.
4. في سورة المطففين: ﴿كَلَّا بَلْ (س) رَانَ﴾.', 2, true)
    RETURNING id INTO v_lesson_id;


    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'tajweed_rule', 'الحكمة من السكت', 'فصل المعاني لمنع توهم معنى فاسد، كمنع توهم أن قيماً صفة لعوجا.', 1, true);


    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'سكتة سورة يس', 'ما حكم القراءة عند قوله تعالى: ﴿مِّن مَّرْقَدِنَا ۜ هَٰذَا﴾ في سورة يس؟', 'سكتة لطيفة واجبة بدون تنفس للفصل بين كلام الكفار وكلام المؤمنين أو الملائكة.', 'سكتة واجبة لحفص عن عاصم من طريق الشاطبية.', 'medium', 1, true);


    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'ما هو تعريف (السكت) في علم التجويد؟', '["قطع الصوت زمناً يسيراً بدون تنفس بنية مواصلة القراءة", "التنفس الطويل", "إنهاء القراءة تماماً", "تغيير الحركات"]'::jsonb, '"قطع الصوت زمناً يسيراً بدون تنفس بنية مواصلة القراءة"'::jsonb, 'السكت قطع صوتي لطيف دون تنفس.', 'easy', 1, true);


    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc_id, v_lesson_id, 1, '# الوقف والسكت

## 1. الفرق بين الوقف والسكت والقطع:
- **الوقف:** قطع الصوت زمناً يتنفس فيه القارئ عادة بنية استئناف القراءة.
- **السكت:** قطع الصوت زمناً يسيراً دون تنفس بنية مواصلة القراءة مباشرة.
- **القطع:** إنهاء القراءة والانتقال لأمر آخر مع التنفس والاستعاذة عند العودة.

## 2. السكتات الواجبة لحفص عن عاصم (4 مواضع):
1. في سورة الكهف: ﴿عِوَجًا (س) قَيِّمًا﴾.
2. في سورة يس: ﴿مِّن مَّرْقَدِنَا (س) هَٰذَا﴾.
3. في سورة القيامة: ﴿وَقِيلَ مَنْ (س) رَاقٍ﴾.
4. في سورة المطففين: ﴿كَلَّا بَلْ (س) رَانَ﴾.', 'الوقف والسكت, السكتات الأربع, عوجا قيما, مرقدنا هذا, من راق, بل ران', 1);


    INSERT INTO units (part_id, title, description, sort_order, is_published)
    VALUES (v_part2_id, 'مجال التلاوة: سورتا الحجر والنحل', 'التلاوة المتقنة لسورتي الحجر والنحل وتطبيق اصطلاحات الضبط والوقف والمدود.', 3, true)
    RETURNING id INTO v_unit_id;


    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'تلاوة سورة الحجر وتطبيقاتها التجويدية', 'أن يتلو الطالب سورة الحجر تلاوة سليمة ويتدبر حفظ الله للذكر الحكيم.', '# تلاوة سورة الحجر المباركة

تتناول سورة الحجر حفظ الله لكتابه المعجز: ﴿إِنَّا نَحْنُ نَزَّلْنَا الذِّكْرَ وَإِنَّا لَهُ لَحَافِظُونَ﴾.
- تطبيق أحكام تفخيم النون المشددة والميم المشددة (الغنة أكمل ما تكون).
- مراعاة المد المتصل والمنفصل.
- استشعار عظمة حفظ القرآن من أي تحريف أو تبديل على مر العصور.', 1, true)
    RETURNING id INTO v_lesson_id;


    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'tilawah', 'حفظ الذكر', 'التعهد الإلهي الخالد بحفظ القرآن الكريم ضمانة لهداية البشرية إلى يوم الدين.', 1, true);


    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'الغنة المشددة', 'ما مقدار الغنة في قوله تعالى: ﴿إنَّا نَحْنُ﴾؟', 'غنة بمقدار حركتين في النون المشددة وتكون أكمل ما تكون.', 'حكم النون والميم المشددتين.', 'easy', 1, true);


    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'ما هي الآية الشهيرة في سورة الحجر الدالة على ضمان حفظ القرآن الكريم من التحريف؟', '["إنا نحن نزلنا الذكر وإنا له لحافظون", "إنا أنزلناه في ليلة القدر", "اقرأ باسم ربك الذي خلق", "والضحى والليل إذا سجى"]'::jsonb, '"إنا نحن نزلنا الذكر وإنا له لحافظون"'::jsonb, 'تعهد صريح بحفظ القرآن الكريم.', 'easy', 1, true);


    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc_id, v_lesson_id, 1, '# تلاوة سورة الحجر المباركة

تتناول سورة الحجر حفظ الله لكتابه المعجز: ﴿إِنَّا نَحْنُ نَزَّلْنَا الذِّكْرَ وَإِنَّا لَهُ لَحَافِظُونَ﴾.
- تطبيق أحكام تفخيم النون المشددة والميم المشددة (الغنة أكمل ما تكون).
- مراعاة المد المتصل والمنفصل.
- استشعار عظمة حفظ القرآن من أي تحريف أو تبديل على مر العصور.', 'تلاوة سورة الحجر, إنا نحن نزلنا الذكر, حفظ القرآن, تلاوة مجودة', 1);


    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'تلاوة سورة النحل (سورة النعم) وتطبيقاتها التجويدية', 'أن يتلو الطالب سورة النحل بروعتها وتعداد نعم الله وتطبيق سجدة التلاوة.', '# تلاوة سورة النحل (سورة النعم)

تسمى سورة النحل بسورة النعم لتعداد نعم الله في الخلق والإنعام والوحي والبهائم وعسل النحل: ﴿وَإِن تَعُدُّوا نِعْمَةَ اللَّهِ لَا تُحْصُوهَا﴾.
- تطبيق سجدة التلاوة عند قوله تعالى: ﴿وَلِلَّهِ يَسْجُدُ مَا فِي السَّمَاوَاتِ وَمَا فِي الْأَرْضِ مِن دَابَّةٍ وَالْمَلَائِكَةُ وَهُمْ لَا يَسْتَكْبِرُونَ﴾.
- تمييز النبر وأحكام الوقف السليم عند تمام المعاني.', 2, true)
    RETURNING id INTO v_lesson_id;


    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'tilawah', 'سورة النعم', 'الدعوة إلى شكر المنعم سبحانه على نعمه المتدفقة في الأنفس والآفاق.', 1, true);


    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'سجدة النحل', 'ماذا يقول المسلم في سجود التلاوة عند سجدة سورة النحل؟', '«سجد وجهي للذي خلقه وشق سمعه وبصره بحوله وقوته، فتبارك الله أحسن الخالقين».', 'الدعاء المأثور عن النبي ﷺ في سجود القرآن.', 'easy', 1, true);


    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'بماذا تسمى سورة النحل لكثرة ما ورد فيها من نعم الله وآلائه؟', '["سورة النعم", "سورة القتال", "سورة الفتح", "سورة الصبر"]'::jsonb, '"سورة النعم"'::jsonb, 'سميت بسورة النعم لاشتمالها على أصناف نعم الله على عباده.', 'easy', 1, true);


    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc_id, v_lesson_id, 1, '# تلاوة سورة النحل (سورة النعم)

تسمى سورة النحل بسورة النعم لتعداد نعم الله في الخلق والإنعام والوحي والبهائم وعسل النحل: ﴿وَإِن تَعُدُّوا نِعْمَةَ اللَّهِ لَا تُحْصُوهَا﴾.
- تطبيق سجدة التلاوة عند قوله تعالى: ﴿وَلِلَّهِ يَسْجُدُ مَا فِي السَّمَاوَاتِ وَمَا فِي الْأَرْضِ مِن دَابَّةٍ وَالْمَلَائِكَةُ وَهُمْ لَا يَسْتَكْبِرُونَ﴾.
- تمييز النبر وأحكام الوقف السليم عند تمام المعاني.', 'تلاوة سورة النحل, سورة النعم, سجدة التلاوة, وإن تعدوا نعمة الله لا تحصوها', 1);


    RAISE NOTICE 'Quran Curriculum completed: Part 1 (13 lessons) + Part 2 (11 lessons) = 24 official Ministry lessons successfully populated.';
END $$;
