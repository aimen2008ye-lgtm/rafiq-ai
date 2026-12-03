-- ===========================================================================
-- Complete 57 Official Ministry Lessons for Islamic Education (Grade 9)
-- Part 1: 26 lessons (islam_9_1.pdf)
-- Part 2: 31 lessons (islam_9_2.pdf)
-- ===========================================================================
\encoding UTF8

DO $$
DECLARE
    v_grade_id integer;
    v_subj_id integer;
    v_gs_id integer;
    v_part1_id integer;
    v_part2_id integer;
    v_doc1_id integer;
    v_doc2_id integer;
    v_unit_id integer;
    v_lesson_id integer;
BEGIN
    SELECT id INTO v_grade_id FROM grades WHERE sort_order = 9;
    IF v_grade_id IS NULL THEN
        RAISE EXCEPTION 'Grade 9 not found in grades table.';
    END IF;

    SELECT id INTO v_subj_id FROM subjects WHERE code = 'islamic';
    IF v_subj_id IS NULL THEN
        RAISE EXCEPTION 'Subject islamic not found in subjects table.';
    END IF;

    INSERT INTO grade_subjects (grade_id, subject_id)
    VALUES (v_grade_id, v_subj_id)
    ON CONFLICT (grade_id, subject_id) DO UPDATE SET grade_id = EXCLUDED.grade_id
    RETURNING id INTO v_gs_id;

    -- Part 1
    INSERT INTO parts (grade_subject_id, part_number, title)
    VALUES (v_gs_id, 1, 'التربية الإسلامية - الجزء الأول')
    ON CONFLICT (grade_subject_id, part_number) DO UPDATE SET title = EXCLUDED.title
    RETURNING id INTO v_part1_id;

    -- Document Part 1
    SELECT id INTO v_doc1_id FROM curriculum_documents WHERE file_url = 'كتب_الصف_التاسع/islam_9_1.pdf' AND part_id = v_part1_id;
    IF v_doc1_id IS NULL THEN
        INSERT INTO curriculum_documents (grade_id, subject_id, part_id, title, file_url, processed)
        VALUES (v_grade_id, v_subj_id, v_part1_id, 'كتاب التربية الإسلامية - الجزء الأول', 'كتب_الصف_التاسع/islam_9_1.pdf', true)
        RETURNING id INTO v_doc1_id;
    ELSE
        UPDATE curriculum_documents SET title = 'كتاب التربية الإسلامية - الجزء الأول', processed = true WHERE id = v_doc1_id;
    END IF;

    -- Part 2
    INSERT INTO parts (grade_subject_id, part_number, title)
    VALUES (v_gs_id, 2, 'التربية الإسلامية - الجزء الثاني')
    ON CONFLICT (grade_subject_id, part_number) DO UPDATE SET title = EXCLUDED.title
    RETURNING id INTO v_part2_id;

    -- Document Part 2
    SELECT id INTO v_doc2_id FROM curriculum_documents WHERE file_url = 'كتب_الصف_التاسع/islam_9_2.pdf' AND part_id = v_part2_id;
    IF v_doc2_id IS NULL THEN
        INSERT INTO curriculum_documents (grade_id, subject_id, part_id, title, file_url, processed)
        VALUES (v_grade_id, v_subj_id, v_part2_id, 'كتاب التربية الإسلامية - الجزء الثاني', 'كتب_الصف_التاسع/islam_9_2.pdf', true)
        RETURNING id INTO v_doc2_id;
    ELSE
        UPDATE curriculum_documents SET title = 'كتاب التربية الإسلامية - الجزء الثاني', processed = true WHERE id = v_doc2_id;
    END IF;

    -- Clean old units and chunks for a clean reload
    DELETE FROM curriculum_chunks WHERE document_id IN (v_doc1_id, v_doc2_id);
    DELETE FROM units WHERE part_id IN (v_part1_id, v_part2_id);

    -- =====================================================
    -- PART 1: 4 Units, 26 Lessons
    -- =====================================================

    INSERT INTO units (part_id, title, description, sort_order, is_published)
    VALUES (v_part1_id, 'مجال الإيمان', 'معرفة الله تعالى وأسماؤه الحسنى والنظر والتفكر وتنزيه الله وتعظيم شعائره.', 1, true)
    RETURNING id INTO v_unit_id;


    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'معرفة الله تعالى', 'أن يتعرف الطالب على أدلة وجود الله تعالى ووحدانيته وأهمية معرفة الله في استقامة السلوك.', '# معرفة الله تعالى

## 1. وجوب معرفة الله:
معرفة الله تعالى هي أساس الدين وأول واجب على المكلف. قال تعالى: ﴿فَاعْلَمْ أَنَّهُ لَا إِلَٰهَ إِلَّا اللَّهُ﴾. وبها ينال الإنسان الطمأنينة والسعادة في الدارين.

## 2. أدلة وجود الله ووحدانيته:
- **دليل الفطرة:** مفطور كل إنسان في أصل خلقته على الإقرار بوجود خالق عظيم.
- **دليل العقل:** كل مصنوع لا بد له من صانع، وهذا الكون البديع بنظامه الدقيق يستحيل أن يوجد صدفة.
- **دليل الآيات والآفاق:** عظمة خلق السماوات والأرض وتعاقب الليل والنهار.', 1, true)
    RETURNING id INTO v_lesson_id;


    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'aqeedah', 'أدلة معرفة الله', 'الفطرة والعقل والقرآن والكون شواهد ناطقة بربوبية الله وألوهيته.', 1, true);


    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'دليل العقل', 'كيف نستدل عقلاً على وجود الخالق سبحانه؟', 'البعرة تدل على البعير، وأثر السير يدل على المسير، فسماء ذات أبراج، وأرض ذات فجاج ألا تدل على العليم الخبير؟', 'السببية العقلية تقتضي وجود موجد لكل موجود.', 'easy', 1, true);


    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'ما هو أول واجب على المكلف في شريعة الإسلام؟', '["معرفة الله والإيمان به", "التجارة", "السفر", "تعلم اللغات"]'::jsonb, '"معرفة الله والإيمان به"'::jsonb, 'معرفة الله تعالى وتوحيده هي أصل الدين ورأسه.', 'easy', 1, true);


    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc1_id, v_lesson_id, 1, '# معرفة الله تعالى

## 1. وجوب معرفة الله:
معرفة الله تعالى هي أساس الدين وأول واجب على المكلف. قال تعالى: ﴿فَاعْلَمْ أَنَّهُ لَا إِلَٰهَ إِلَّا اللَّهُ﴾. وبها ينال الإنسان الطمأنينة والسعادة في الدارين.

## 2. أدلة وجود الله ووحدانيته:
- **دليل الفطرة:** مفطور كل إنسان في أصل خلقته على الإقرار بوجود خالق عظيم.
- **دليل العقل:** كل مصنوع لا بد له من صانع، وهذا الكون البديع بنظامه الدقيق يستحيل أن يوجد صدفة.
- **دليل الآيات والآفاق:** عظمة خلق السماوات والأرض وتعاقب الليل والنهار.', 'معرفة الله تعالى, التوحيد, أدلة وجود الله, الفطرة, العقل', 1);


    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'أسماء الله الحسنى ومعانيها', 'أن يحفظ الطالب أسماء الله الحسنى ويفهم دلالاتها ويتعبد لله بمقتضاها.', '# أسماء الله الحسنى ومعانيها

قال تعالى: ﴿وَلِلَّهِ الْأَسْمَاءُ الْحُسْنَىٰ فَادْعُوهُ بِهَا﴾. وقال النبي ﷺ: «إِنَّ لِلَّهِ تِسْعَةً وَتِسْعِينَ اسْمًا، مِائَةً إِلَّا وَاحِدًا، مَنْ أَحْصَاهَا دَخَلَ الْجَنَّةَ».

## مقتضى إحصاء الأسماء الحسنى:
1. حفظ ألفاظها ومعرفة معانيها ومدلولاتها.
2. التعبد لله بمقتضاها ودعاؤه بها.
3. التخلق بما يليق بالإنسان من معانيها (كالرحمة والعفو والكرم).', 2, true)
    RETURNING id INTO v_lesson_id;


    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'names', 'معنى إحصائها', 'الإحصاء يشمل المعرفة والفهم والعمل والدعاء بها في الشدة والرخاء.', 1, true);


    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'الدعاء بالأسماء الحسنى', 'كيف يدعو المسلم ربه باسمه (الرزاق) وباسمه (الغفور)؟', 'يقول: يا رزاق ارزقني رزقاً حلالاً، ويا غفور اغفر لي ذنوبي.', 'سؤال الله بما يناسب الحاجة من أسمائه.', 'easy', 1, true);


    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'كم عدد أسماء الله الحسنى التي من أحصاها دخل الجنة كما ورد في الحديث؟', '["99 اسماً", "70 اسماً", "50 اسماً", "120 اسماً"]'::jsonb, '"99 اسماً"'::jsonb, 'إن لله تسعة وتسعين اسماً مائة إلا واحداً من أحصاها دخل الجنة.', 'easy', 1, true);


    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc1_id, v_lesson_id, 1, '# أسماء الله الحسنى ومعانيها

قال تعالى: ﴿وَلِلَّهِ الْأَسْمَاءُ الْحُسْنَىٰ فَادْعُوهُ بِهَا﴾. وقال النبي ﷺ: «إِنَّ لِلَّهِ تِسْعَةً وَتِسْعِينَ اسْمًا، مِائَةً إِلَّا وَاحِدًا، مَنْ أَحْصَاهَا دَخَلَ الْجَنَّةَ».

## مقتضى إحصاء الأسماء الحسنى:
1. حفظ ألفاظها ومعرفة معانيها ومدلولاتها.
2. التعبد لله بمقتضاها ودعاؤه بها.
3. التخلق بما يليق بالإنسان من معانيها (كالرحمة والعفو والكرم).', 'أسماء الله الحسنى, الدعاء بالأسماء, إحصاء الأسماء, 99 اسما', 1);


    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'النَّظَر والتفكر', 'أن يدرك الطالب أهمية التفكر في خلق السماوات والأرض واستخدام العقل في ترسيخ الإيمان.', '# النَّظَر والتفكر عبادة إيمانية

التفكر في ملكوت السماوات والأرض من أعظم العبادات التي تزيد الإيمان، قال تعالى: ﴿أَوَلَمْ يَنظُرُوا فِي مَلَكُوتِ السَّمَاوَاتِ وَالْأَرْضِ وَمَا خَلَقَ اللَّهُ مِن شَيْءٍ﴾.

## مجالات التفكر:
- في خلق الإنسان وبديع تكوينه العصبي والجسدي.
- في السماء وارتفاعها، والأرض وبساطها، والجبال وأوتادها.
- في تنوع الكائنات الحية ونظام دوران الكواكب والأفلاك.', 3, true)
    RETURNING id INTO v_lesson_id;


    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'thought', 'عبادة التفكر', 'كان النبي ﷺ يطيل التفكر، وكان الصحابة يقولون: تفكر ساعة خير من قيام ليلة بلا تدبر.', 1, true);


    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'آيات الآفاق', 'اذكر دليلاً قرآنياً على الحث على التفكر في خلق الكون.', 'قوله تعالى: ﴿الَّذِينَ يَذْكُرُونَ اللَّهَ قِيَامًا وَقُعُودًا وَعَلَىٰ جُنُوبِهِمْ وَيَتَفَكَّرُونَ فِي خَلْقِ السَّمَاوَاتِ وَالْأَرْضِ رَبَّنَا مَا خَلَقْتَ هَٰذَا بَاطِلًا﴾.', 'الجمع بين الذكر والتفكر صفة أولي الألباب.', 'easy', 1, true);


    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'ما النتيجة الإيمانية المباشرة لمداومة النظر والتفكر في خلق الله؟', '["زيادة الإيمان ورسوخ اليقين بعظمة الخالق", "الشك والحيرة", "الكسل والتواكل", "إضاعة الوقت"]'::jsonb, '"زيادة الإيمان ورسوخ اليقين بعظمة الخالق"'::jsonb, 'التفكر يورث القلب تعظيم الله ومعرفة حكمته الباهرة.', 'easy', 1, true);


    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc1_id, v_lesson_id, 1, '# النَّظَر والتفكر عبادة إيمانية

التفكر في ملكوت السماوات والأرض من أعظم العبادات التي تزيد الإيمان، قال تعالى: ﴿أَوَلَمْ يَنظُرُوا فِي مَلَكُوتِ السَّمَاوَاتِ وَالْأَرْضِ وَمَا خَلَقَ اللَّهُ مِن شَيْءٍ﴾.

## مجالات التفكر:
- في خلق الإنسان وبديع تكوينه العصبي والجسدي.
- في السماء وارتفاعها، والأرض وبساطها، والجبال وأوتادها.
- في تنوع الكائنات الحية ونظام دوران الكواكب والأفلاك.', 'النظر والتفكر, ملكوت السماوات والأرض, عبادة التفكر, أولو الألباب', 1);


    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'ليس كمثله شيء (تنزيه الله تعالى)', 'أن يتعرف الطالب على عقيدة تنزيه الله عن الشبيه والنظير والمثل، وإثبات صفات الكمال لله.', '# ليس كمثله شيء

## 1. عقيدة التنزيه:
قال تعالى: ﴿لَيْسَ كَمِثْلِهِ شَيْءٌ ۖ وَهُوَ السَّمِيعُ الْبَصِيرُ﴾. تنزيه الله تعالى يعني إثبات صفات الكمال له سبحانه مع نفي المماثلة أو المشابهة للحوادث والمخلوقات.

## 2. مقتضى التنزيه:
- نفي الشريك والولد والند والصاحبة.
- نفي النقص والعجز والتعب والسنة والنوم عن الله.
- لا تدركه الأبصار ولا تحيط به العقول في كيفياته.', 4, true)
    RETURNING id INTO v_lesson_id;


    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'tanzih', 'قاعدة التنزيه', 'نثبت لله ما أثبته لنفسه وننفي عنه ما نفاه عن نفسه بلا تمثيل ولا تكييف ولا تعطيل.', 1, true);


    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'دلالة الآية', 'ما الدلالة العقدية لقوله تعالى: ﴿لَيْسَ كَمِثْلِهِ شَيْءٌ﴾؟', 'نفي مشابهة الله تعالى لأي من خلقه في ذاته أو صفاته أو أفعاله.', 'كمال الأحدية والصمدية لله رب العالمين.', 'easy', 1, true);


    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'ما المعنى الصحيح لتنزيه الله تعالى في الإسلام؟', '["نفي مشابهة المخلوقين ونفي أي نقص عن ذاته وصفاته", "إنكار أسماء الله", "تشبيه الله بخلقه", "التوقف عن الإيمان"]'::jsonb, '"نفي مشابهة المخلوقين ونفي أي نقص عن ذاته وصفاته"'::jsonb, 'التنزيه هو إثبات صفات الكمال المطلق ونفي المشابهة والنقص.', 'easy', 1, true);


    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc1_id, v_lesson_id, 1, '# ليس كمثله شيء

## 1. عقيدة التنزيه:
قال تعالى: ﴿لَيْسَ كَمِثْلِهِ شَيْءٌ ۖ وَهُوَ السَّمِيعُ الْبَصِيرُ﴾. تنزيه الله تعالى يعني إثبات صفات الكمال له سبحانه مع نفي المماثلة أو المشابهة للحوادث والمخلوقات.

## 2. مقتضى التنزيه:
- نفي الشريك والولد والند والصاحبة.
- نفي النقص والعجز والتعب والسنة والنوم عن الله.
- لا تدركه الأبصار ولا تحيط به العقول في كيفياته.', 'تنزيه الله, ليس كمثله شيء, السميع البصير, نفي المشابهة, صفات الكمال', 1);


    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'تعظيم شعائر الله', 'أن يستشعر الطالب عظمة شعائر الله ومقدساته وكيف يكون تعظيمها صادراً عن تقوى القلوب.', '# تعظيم شعائر الله

قال تعالى: ﴿ذَٰلِكَ وَمَن يُعَظِّمْ شَعَائِرَ اللَّهِ فَإِنَّهَا مِن تَقْوَى الْقُلُوبِ﴾.

## ما هي شعائر الله؟
شعائر الله هي معالم دينه الظاهرة كالمساجد، والقرآن الكريم، ومناسك الحج، وشهر رمضان، والصلاة، وحرمات المسلمين.

## مظاهر التعظيم:
1. احترام المساجد والحرص على نظافتها وتطييبها.
2. إكرام كتاب الله والعمل به والإنصات لتلاوته.
3. أداء العبادات والفرائض بخشوع وإخلاص وتوقير أوقاتها.', 5, true)
    RETURNING id INTO v_lesson_id;


    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'taqwa', 'علامة تقوى القلوب', 'تعظيم الحرمات والشعائر مقياس لسلامة القلب وحياته بالإيمان.', 1, true);


    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'مظهر من مظاهر التعظيم', 'اذكر اثنين من مظاهر تعظيم شعائر الله في المسجد.', 'المحافظة على نظافته، والهدوء والسكينة وعدم رفع الصوت، وإيقاف رنين الهواتف.', 'لأن المساجد بيوت الله المخصصة لذكره وعبادته.', 'easy', 1, true);


    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'ما الذي تدل عليه رؤية المسلم يعظم شعائر الله وحرماته بحسب القرآن؟', '["دليل على تقوى القلب ونقاء الإيمان", "الرياء فقط", "الخوف من الناس", "العادة المجردة"]'::jsonb, '"دليل على تقوى القلب ونقاء الإيمان"'::jsonb, '﴿فإنها من تقوى القلوب﴾ أي علامة صدق التقوى ورسوخها.', 'easy', 1, true);


    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc1_id, v_lesson_id, 1, '# تعظيم شعائر الله

قال تعالى: ﴿ذَٰلِكَ وَمَن يُعَظِّمْ شَعَائِرَ اللَّهِ فَإِنَّهَا مِن تَقْوَى الْقُلُوبِ﴾.

## ما هي شعائر الله؟
شعائر الله هي معالم دينه الظاهرة كالمساجد، والقرآن الكريم، ومناسك الحج، وشهر رمضان، والصلاة، وحرمات المسلمين.

## مظاهر التعظيم:
1. احترام المساجد والحرص على نظافتها وتطييبها.
2. إكرام كتاب الله والعمل به والإنصات لتلاوته.
3. أداء العبادات والفرائض بخشوع وإخلاص وتوقير أوقاتها.', 'تعظيم شعائر الله, تقوى القلوب, بيوت الله, القرآن الكريم, الحرمات', 1);


    INSERT INTO units (part_id, title, description, sort_order, is_published)
    VALUES (v_part1_id, 'مجال الحديث النبوي الشريف', 'أحاديث الصحبة والأخوة، حرمة المسلم، التحذير من التجسس والكبر، والقدوة الحسنة.', 2, true)
    RETURNING id INTO v_unit_id;


    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'أثر الجليس في سلوك الإنسان', 'أن يفهم الطالب حديث مثل الجليس الصالح والجليس السوء وأثرهما في سلوك الشاب ومستقبله.', '# أثر الجليس في سلوك الإنسان

عن أبي موسى الأشعري رضي الله عنه قال: قال رسول الله ﷺ: «مَثَلُ الْجَلِيسِ الصَّالِحِ وَالْجَلِيسِ السَّوْءِ، كَمَثَلِ حَامِلِ الْمِسْكِ وَنَافِخِ الْكِيرِ، فَحَامِلُ الْمِسْكِ إِمَّا أَنْ يُحْذِيَكَ، وَإِمَّا أَنْ تَبْتَاعَ مِنْهُ، وَإِمَّا أَنْ تَجِدَ مِنْهُ رِيحًا طَيِّبَةً، وَنَافِخُ الْكِيرِ إِمَّا أَنْ يُحْرِقَ ثِيَابَكَ، وَإِمَّا أَنْ تَجِدَ مِنْهُ رِيحًا خَبِيثَةً».

## التوجيهات النبوية:
- الصاحب ساحب: الجليس الصالح يرشدك إلى الخير ويحثك على النجاح والأخلاق الفاضلة.
- جليس السوء يزين المعاصي ويدفع نحو العادات السيئة كالتدخين والشمة وإضاعة الوقت.', 1, true)
    RETURNING id INTO v_lesson_id;


    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'hadith', 'شرح التشبيه البليغ', 'حامل المسك ينفعك في كل الأحوال، ونافخ الكير يضرك في كل الأحوال.', 1, true);


    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'التطبيق العملي', 'بماذا شبه النبي ﷺ الجليس الصالح في الحديث؟', 'بحامل المسك العطري الفواح الذي إما أن يهديك أو تشم منه أطيب ريح.', 'تجسيد لأثر الصحبة الطيبة في حياة الإنسان.', 'easy', 1, true);


    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'ما التشبيه النبوي المعبر عن جليس السوء في الحديث الشريف؟', '["نافخ الكير (الحداد الذي يطير شرره ودخانه)", "حامل المسك", "المسافر في البحر", "التاجر الأمين"]'::jsonb, '"نافخ الكير (الحداد الذي يطير شرره ودخانه)"'::jsonb, 'لأن نافخ الكير إما أن يحرق ثيابك بشرره أو تجد منه رائحة خبيثة.', 'easy', 1, true);


    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc1_id, v_lesson_id, 1, '# أثر الجليس في سلوك الإنسان

عن أبي موسى الأشعري رضي الله عنه قال: قال رسول الله ﷺ: «مَثَلُ الْجَلِيسِ الصَّالِحِ وَالْجَلِيسِ السَّوْءِ، كَمَثَلِ حَامِلِ الْمِسْكِ وَنَافِخِ الْكِيرِ، فَحَامِلُ الْمِسْكِ إِمَّا أَنْ يُحْذِيَكَ، وَإِمَّا أَنْ تَبْتَاعَ مِنْهُ، وَإِمَّا أَنْ تَجِدَ مِنْهُ رِيحًا طَيِّبَةً، وَنَافِخُ الْكِيرِ إِمَّا أَنْ يُحْرِقَ ثِيَابَكَ، وَإِمَّا أَنْ تَجِدَ مِنْهُ رِيحًا خَبِيثَةً».

## التوجيهات النبوية:
- الصاحب ساحب: الجليس الصالح يرشدك إلى الخير ويحثك على النجاح والأخلاق الفاضلة.
- جليس السوء يزين المعاصي ويدفع نحو العادات السيئة كالتدخين والشمة وإضاعة الوقت.', 'أثر الجليس, حامل المسك, نافخ الكير, الصاحب ساحب, اختيار الأصدقاء', 1);


    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'الحب في الله والبغض في الله', 'أن يتعرف الطالب على أوثق عرى الإيمان وفضل المتحابين في جلال الله يوم القيامة.', '# الحب في الله والبغض في الله

قال رسول الله ﷺ: «أَوْثَقُ عُرَى الْإِيمَانِ: الْحُبُّ فِي اللَّهِ، وَالْبُغْضُ فِي اللَّهِ».

## منزلة المتحابين في الله:
- يظلهم الله في ظله يوم لا ظل إلا ظله.
- يكونون على منابر من نور يغبطهم النبيون والشهداء.
- لا يبنى حبهم على مصلحة مادية زائلة، بل على طاعة الله وتقواه.', 2, true)
    RETURNING id INTO v_lesson_id;


    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'hadith_concept', 'أوثق عرى الإيمان', 'أن تحب الإنسان لإيمانه وصلاحه، وتبغض المنكر والمعاصي لله تعالى.', 1, true);


    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'منزلة يوم القيامة', 'ما جزاء المتحابين في الله يوم القيامة؟', 'يظلهم الله في ظله، ويكونون على منابر من نور تغبطهم عليها الخلائق.', 'لأن محبتهم كانت خالصة لوجه الله تعالى.', 'easy', 1, true);


    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'ما هي أوثق عرى الإيمان كما أخبر النبي ﷺ؟', '["الحب في الله والبغض في الله", "جمع الأموال", "كثرة السفر", "الشهرة بين الناس"]'::jsonb, '"الحب في الله والبغض في الله"'::jsonb, 'أوثق رابطة إيمانية هي المحبة والبغض الخالصان لله.', 'easy', 1, true);


    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc1_id, v_lesson_id, 1, '# الحب في الله والبغض في الله

قال رسول الله ﷺ: «أَوْثَقُ عُرَى الْإِيمَانِ: الْحُبُّ فِي اللَّهِ، وَالْبُغْضُ فِي اللَّهِ».

## منزلة المتحابين في الله:
- يظلهم الله في ظله يوم لا ظل إلا ظله.
- يكونون على منابر من نور يغبطهم النبيون والشهداء.
- لا يبنى حبهم على مصلحة مادية زائلة، بل على طاعة الله وتقواه.', 'الحب في الله, البغض في الله, أوثق عرى الإيمان, منابر من نور, السبعة الذين يظلهم الله', 1);


    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'الأُخُوَّةُ والتكافل', 'أن يستوعب الطالب حديث مثل المؤمنين في توادهم وتراحمهم ومظاهر التكافل الاجتماعي في اليمن.', '# الأخوة والتكافل الاجتماعي

عن النعمان بن بشير رضي الله عنه قال: قال رسول الله ﷺ: «مَثَلُ الْمُؤْمِنِينَ فِي تَوَادِّهِمْ وَتَرَاحُمِهِمْ وَتَعَاطُفِهِمْ، مَثَلُ الْجَسَدِ إِذَا اشْتَكَى مِنْهُ عُضْوٌ تَدَاعَى لَهُ سَائِرُ الْجَسَدِ بِالسَّهَرِ وَالْحُمَّى».

## قيم الحديث:
- المجتمع المسلم جسد واحد متماسك لا يقبل الانقسام أو الأنانية.
- واجب المسلم تفقد جيرانه وإعانة المحتاجين والفقراء.
- التعاون والتكافل أساس قوة الشعوب ونهضتها.', 3, true)
    RETURNING id INTO v_lesson_id;


    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'solidarity', 'المجتمع كالجسد الواحد', 'ألم أي مسلم يؤلم إخوانه جميعاً، وتفريج الكرب واجب ديني وإنساني.', 1, true);


    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'التطبيق في البيئة اليمنية', 'كيف يجسد المجتمع اليمني التكافل الاجتماعي في الأزمات؟', 'من خلال التكافل الجيراني، ودعم النازحين، وإخراج الصدقات، ومبادرات إطعام المحتاجين.', 'أصالة النخوة والمروءة اليمانية المستمدة من الإسلام.', 'easy', 1, true);


    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'بماذا شبه النبي ﷺ المؤمنين في توادهم وتراحمهم؟', '["بالجسد الواحد إذا اشتكى منه عضو تداعى له سائره", "بالشجرة العالية", "بالبحر الهادئ", "بالجبل الراسي"]'::jsonb, '"بالجسد الواحد إذا اشتكى منه عضو تداعى له سائره"'::jsonb, 'تجسيد لعمق الترابط والتكافل الوجداني والعملي بين المسلمين.', 'easy', 1, true);


    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc1_id, v_lesson_id, 1, '# الأخوة والتكافل الاجتماعي

عن النعمان بن بشير رضي الله عنه قال: قال رسول الله ﷺ: «مَثَلُ الْمُؤْمِنِينَ فِي تَوَادِّهِمْ وَتَرَاحُمِهِمْ وَتَعَاطُفِهِمْ، مَثَلُ الْجَسَدِ إِذَا اشْتَكَى مِنْهُ عُضْوٌ تَدَاعَى لَهُ سَائِرُ الْجَسَدِ بِالسَّهَرِ وَالْحُمَّى».

## قيم الحديث:
- المجتمع المسلم جسد واحد متماسك لا يقبل الانقسام أو الأنانية.
- واجب المسلم تفقد جيرانه وإعانة المحتاجين والفقراء.
- التعاون والتكافل أساس قوة الشعوب ونهضتها.', 'الأخوة, التكافل الاجتماعي, مثل المؤمنين كالجسد الواحد, التراحم, إعانة المحتاج', 1);


    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'حُرْمَةُ المُسْلِم (دمه وماله وعرضه)', 'أن يدرك الطالب حرمة الاعتداء على دم المسلم أو ماله أو عرضه وتحريم القتال والظلم.', '# حرمة المسلم

عن أبي هريرة رضي الله عنه قال: قال رسول الله ﷺ: «كُلُّ الْمُسْلِمِ عَلَى الْمُسْلِمِ حَرَامٌ: دَمُهُ، وَمَالُهُ، وَعِرْضُهُ».

## مقاصد التشريع في حفظ الحرمات:
1. **حرمة الدم:** تحريم القتل والعدوان بغير حق.
2. **حرمة المال:** تحريم السرقة والنهب والرشوة وأكل أموال الناس بالباطل.
3. **حرمة العرض:** تحريم الغيبة والنميمة والقذف والطعن في الأنساب.', 4, true)
    RETURNING id INTO v_lesson_id;


    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'protection', 'الكليات الشرعية', 'حرمة المسلم أعظم عند الله من حرمة الكعبة المشرفة.', 1, true);


    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'حرمة الأموال', 'ما حكم الاستيلاء على أرض الغير أو أخذ أموال الدولة العامة؟', 'محرم تحريماً قاطعاً ومن الكبائر؛ لأن مال المسلم والمال العام معصومان شرعاً.', 'الاعتداء على المال ظلم يوجب العقوبة في الدنيا والآخرة.', 'easy', 1, true);


    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'ما هي الحرمات الثلاث المذكورة في نص الحديث الشريف الصريح؟', '["الدم والمال والعرض", "السفر والتجارة والعمل", "الطعام والشراب واللباس", "الاسم والنسب والقبيلة"]'::jsonb, '"الدم والمال والعرض"'::jsonb, 'نص الحديث: كل المسلم على المسلم حرام دمه وماله وعرضه.', 'easy', 1, true);


    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc1_id, v_lesson_id, 1, '# حرمة المسلم

عن أبي هريرة رضي الله عنه قال: قال رسول الله ﷺ: «كُلُّ الْمُسْلِمِ عَلَى الْمُسْلِمِ حَرَامٌ: دَمُهُ، وَمَالُهُ، وَعِرْضُهُ».

## مقاصد التشريع في حفظ الحرمات:
1. **حرمة الدم:** تحريم القتل والعدوان بغير حق.
2. **حرمة المال:** تحريم السرقة والنهب والرشوة وأكل أموال الناس بالباطل.
3. **حرمة العرض:** تحريم الغيبة والنميمة والقذف والطعن في الأنساب.', 'حرمة المسلم, دمه وماله وعرضه, صيانة الدماء, حفظ الأموال, صيانة الأعراض', 1);


    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'التجسس وسوء الظن', 'أن يتعرف الطالب على نهي النبي ﷺ عن التجسس والتحسس وسوء الظن والتباغض.', '# التجسس وسوء الظن

عن أبي هريرة رضي الله عنه أن رسول الله ﷺ قال: «إِيَّاكُمْ وَالظَّنَّ، فَإِنَّ الظَّنَّ أَكْذَبُ الْحَدِيثِ، وَلَا تَحَسَّسُوا، وَلَا تَجَسَّسُوا، وَلَا تَنَافَسُوا، وَلَا تَحَاسَدُوا، وَلَا تَبَاغَضُوا، وَلَا تَدَابَرُوا، وَكُونُوا عِبَادَ اللَّهِ إِخْوَانًا».

## المعاني المستفادة:
- **الظن الأكذب:** اتهام الناس بالباطل دون بينة أو دليل.
- **التحسس:** استراق السمع وتتبع أخبار الناس.
- **التجسس:** البحث عن عورات الناس وعيوبهم المستورة.', 5, true)
    RETURNING id INTO v_lesson_id;


    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'ethics', 'سلامة المجتمع', 'التجسس وسوء الظن يزرعان الشك ويدمران الثقة والمحبة بين أبناء الشعب.', 1, true);


    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'النهي عن التجسس', 'ما الفرق بين التحسس والتجسس؟', 'التحسس: استماع لحديث القوم وهم له كارهون، والتجسس: البحث عن العيوب والعورات وتتبعها.', 'كلاهما محرم في الشريعة الإسلامية.', 'medium', 1, true);


    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'لماذا وصف النبي ﷺ الظن بأنه (أكذب الحديث)؟', '["لأنه مبني على الأوهام والشكوك بلا دليل حقيقي", "لأنه حديث طويل", "لأنه لا ينسى", "لأنه ينتهي بالصلح"]'::jsonb, '"لأنه مبني على الأوهام والشكوك بلا دليل حقيقي"'::jsonb, 'سوء الظن حديث نفس كاذب يوقع في ظلم الأبرياء.', 'easy', 1, true);


    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc1_id, v_lesson_id, 1, '# التجسس وسوء الظن

عن أبي هريرة رضي الله عنه أن رسول الله ﷺ قال: «إِيَّاكُمْ وَالظَّنَّ، فَإِنَّ الظَّنَّ أَكْذَبُ الْحَدِيثِ، وَلَا تَحَسَّسُوا، وَلَا تَجَسَّسُوا، وَلَا تَنَافَسُوا، وَلَا تَحَاسَدُوا، وَلَا تَبَاغَضُوا، وَلَا تَدَابَرُوا، وَكُونُوا عِبَادَ اللَّهِ إِخْوَانًا».

## المعاني المستفادة:
- **الظن الأكذب:** اتهام الناس بالباطل دون بينة أو دليل.
- **التحسس:** استراق السمع وتتبع أخبار الناس.
- **التجسس:** البحث عن عورات الناس وعيوبهم المستورة.', 'التجسس, سوء الظن, أكذب الحديث, لا تجسسوا, سلامة الصدور', 1);


    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'التحذير من الكبر', 'أن يميز الطالب بين الكبر المذموم والتجمل المباح، ويتعرف على عاقبة المتكبرين.', '# التحذير من الكبر

عن عبد الله بن مسعود رضي الله عنه عن النبي ﷺ قال: «لَا يَدْخُلُ الْجَنَّةَ مَنْ كَانَ فِي قَلْبِهِ مِثْقَالُ ذَرَّةٍ مِنْ كِبْرٍ». قَالَ رَجُلٌ: إِنَّ الرَّجُلَ يُحِبُّ أَنْ يَكُونَ ثَوْبُهُ حَسَنًا، وَنَعْلُهُ حَسَنَةً؟ قَالَ: «إِنَّ اللَّهَ جَمِيلٌ يُحِبُّ الْجَمَالَ، الْكِبْرُ: بَطَرُ الْحَقِّ، وَغَمْطُ النَّاسِ».

## ما هو الكبر؟
1. **بَطَرُ الحق:** رد الحق ورفضه استكباراً.
2. **غَمْطُ الناس:** احتقار الناس وازدراؤهم.
- أما لبس الثياب النظيفة والتجمل فهو أمر حسن يحبه الله.', 6, true)
    RETURNING id INTO v_lesson_id;


    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'humility', 'التواضع رفعة', 'من تواضع لله رفعه، والمتكبرون يحشرون يوم القيامة أمثال الذر يطؤهم الناس بأقدامهم.', 1, true);


    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'معنى بطر الحق', 'ما معنى قول النبي ﷺ: «الكبر بطر الحق وغمط الناس»؟', 'بطر الحق: رده ورفضه، وغمط الناس: احتقارهم وانتقاص قدرهم.', 'تحديد نبوي دقيق لمعنى الكبر المذموم.', 'easy', 1, true);


    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'هل يعتبر لبس الثوب الجميل والنظيف كبراً في الإسلام؟', '["لا، لأن الله جميل يحب الجمال والكبر هو رد الحق واحتقار الناس", "نعم، هو كبر مطلقاً", "مكروه دائماً", "حرام"]'::jsonb, '"لا، لأن الله جميل يحب الجمال والكبر هو رد الحق واحتقار الناس"'::jsonb, 'النظافة والتجمل مستحبان، والكبر محله القلب برد الحق وازدراء الآخرين.', 'easy', 1, true);


    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc1_id, v_lesson_id, 1, '# التحذير من الكبر

عن عبد الله بن مسعود رضي الله عنه عن النبي ﷺ قال: «لَا يَدْخُلُ الْجَنَّةَ مَنْ كَانَ فِي قَلْبِهِ مِثْقَالُ ذَرَّةٍ مِنْ كِبْرٍ». قَالَ رَجُلٌ: إِنَّ الرَّجُلَ يُحِبُّ أَنْ يَكُونَ ثَوْبُهُ حَسَنًا، وَنَعْلُهُ حَسَنَةً؟ قَالَ: «إِنَّ اللَّهَ جَمِيلٌ يُحِبُّ الْجَمَالَ، الْكِبْرُ: بَطَرُ الْحَقِّ، وَغَمْطُ النَّاسِ».

## ما هو الكبر؟
1. **بَطَرُ الحق:** رد الحق ورفضه استكباراً.
2. **غَمْطُ الناس:** احتقار الناس وازدراؤهم.
- أما لبس الثياب النظيفة والتجمل فهو أمر حسن يحبه الله.', 'التحذير من الكبر, بطر الحق, غمط الناس, التواضع, إن الله جميل يحب الجمال', 1);


    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'القُدْوَةُ الحسنة والقُدْوَةُ السيئة', 'أن يستشعر الطالب مسؤوليته في سن السنن الحسنة وأجر من عمل بها إلى يوم القيامة.', '# القدوة الحسنة والقدوة السيئة

عن جرير بن عبد الله رضي الله عنه قال: قال رسول الله ﷺ: «مَنْ سَنَّ فِي الْإِسْلَامِ سُنَّةً حَسَنَةً، فَلَهُ أَجْرُهَا وَأَجْرُ مَنْ عَمِلَ بِهَا بَعْدَهُ، مِنْ غَيْرِ أَنْ يَنْقُصَ مِنْ أُجُورِهِمْ شَيْءٌ، وَمَنْ سَنَّ فِي الْإِسْلَامِ سُنَّةً سَيِّئَةً، كَانَ عَلَيْهِ وِزْرُهَا وَوِزْرُ مَنْ عَمِلَ بِهَا مِنْ بَعْدِهِ، مِنْ غَيْرِ أَنْ يَنْقُصَ مِنْ أَوْزَارِهِمْ شَيْءٌ».

## الدلالات التربوية:
- المبادرة لابتكار أعمال الخير وإصلاح ذات البين ومساعدة المحتاجين.
- الحذر من نشر العادات السيئة أو ابتداع وسائل الفساد لأن وزرها يلاحق صاحبها.', 7, true)
    RETURNING id INTO v_lesson_id;


    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'role_model', 'أثر المبادرة الإيجابية', 'كن مفتاحاً للخير مغلاقاً للشر في مدرستك ومجتمعك.', 1, true);


    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'سنة حسنة', 'اذكر مثالاً لسنة حسنة يستطيع الطالب تطبيقها في مدرسته.', 'المبادرة بتأسيس صندوق للتكافل لدعم الطلاب الأيتام بالكتب والدفاتر.', 'كل من يقتدي بهذه الفكرة ينال صاحبها مثل أجرهم.', 'easy', 1, true);


    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'ما جزاء من سن في الإسلام سنة حسنة واقتدى به الناس فيها؟', '["له أجرها وأجر من عمل بها إلى يوم القيامة", "ينقص من أجورهم", "لا أجر له", "يأخذ مدح الناس فقط"]'::jsonb, '"له أجرها وأجر من عمل بها إلى يوم القيامة"'::jsonb, 'تشجيع نبوي على المبادرات الخيرة والقدوة الصالحة في المجتمع.', 'easy', 1, true);


    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc1_id, v_lesson_id, 1, '# القدوة الحسنة والقدوة السيئة

عن جرير بن عبد الله رضي الله عنه قال: قال رسول الله ﷺ: «مَنْ سَنَّ فِي الْإِسْلَامِ سُنَّةً حَسَنَةً، فَلَهُ أَجْرُهَا وَأَجْرُ مَنْ عَمِلَ بِهَا بَعْدَهُ، مِنْ غَيْرِ أَنْ يَنْقُصَ مِنْ أُجُورِهِمْ شَيْءٌ، وَمَنْ سَنَّ فِي الْإِسْلَامِ سُنَّةً سَيِّئَةً، كَانَ عَلَيْهِ وِزْرُهَا وَوِزْرُ مَنْ عَمِلَ بِهَا مِنْ بَعْدِهِ، مِنْ غَيْرِ أَنْ يَنْقُصَ مِنْ أَوْزَارِهِمْ شَيْءٌ».

## الدلالات التربوية:
- المبادرة لابتكار أعمال الخير وإصلاح ذات البين ومساعدة المحتاجين.
- الحذر من نشر العادات السيئة أو ابتداع وسائل الفساد لأن وزرها يلاحق صاحبها.', 'القدوة الحسنة, القدوة السيئة, من سن سنة حسنة, المبادرة للخير, الأجر المستمر', 1);


    INSERT INTO units (part_id, title, description, sort_order, is_published)
    VALUES (v_part1_id, 'مجال الفقه الإسلامي (أحكام الحج والعمرة وزيارة النبي)', 'مكانة الحج وشروطه ومناسكه والإحرام ومحظوراته والعمرة وزيارة المسجد النبوي الشريف.', 3, true)
    RETURNING id INTO v_unit_id;


    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'مكانةُ الحَجِّ في الإسلام', 'أن يتعرف الطالب على مكانة فريضة الحج كركن خامس من أركان الإسلام وحكمه وفضله العظيم.', '# مكانة الحج في الإسلام

الحج هو الركن الخامس من أركان الإسلام، فرضه الله في السنة التاسعة للهجرة. قال تعالى: ﴿وَلِلَّهِ عَلَى النَّاسِ حِجُّ الْبَيْتِ مَنِ اسْتَطَاعَ إِلَيْهِ سَبِيلًا﴾.

## فضل الحج ومكانته:
- الحج المبرور ليس له جزاء إلا الجنة.
- من حج فلم يرفث ولم يفسق رجع كيوم ولدته أمه نقياً من الذنوب.
- مؤتمر إسلامي عالمي سنوي تتجلى فيه وحدة المسلمين ومساواتهم التامة.', 1, true)
    RETURNING id INTO v_lesson_id;


    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'fiqh_intro', 'فرضية الحج', 'الحج فرض مرة واحدة في العمر على المستطيع مالياً وبدنياً.', 1, true);


    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'فضل الحج المبرور', 'ما جزاء الحج المبرور كما بينه الحديث الشريف؟', '«الحج المبرور ليس له جزاء إلا الجنة»، ويرجع الحاج مغفور الذنوب كيوم ولدته أمه.', 'من أعظم القربات المكفرة للسيئات.', 'easy', 1, true);


    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'في أي سنة هجرية فرض الحج على المسلمين؟', '["السنة التاسعة للهجرة", "السنة الأولى للهجرة", "السنة الثانية للهجرة", "السنة الخامسة للهجرة"]'::jsonb, '"السنة التاسعة للهجرة"'::jsonb, 'فرض الحج في أواخر عهد النبي ﷺ في السنة التاسعة للهجرة.', 'easy', 1, true);


    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc1_id, v_lesson_id, 1, '# مكانة الحج في الإسلام

الحج هو الركن الخامس من أركان الإسلام، فرضه الله في السنة التاسعة للهجرة. قال تعالى: ﴿وَلِلَّهِ عَلَى النَّاسِ حِجُّ الْبَيْتِ مَنِ اسْتَطَاعَ إِلَيْهِ سَبِيلًا﴾.

## فضل الحج ومكانته:
- الحج المبرور ليس له جزاء إلا الجنة.
- من حج فلم يرفث ولم يفسق رجع كيوم ولدته أمه نقياً من الذنوب.
- مؤتمر إسلامي عالمي سنوي تتجلى فيه وحدة المسلمين ومساواتهم التامة.', 'مكانة الحج, ركن الإسلام الخامس, الحج المبرور, فرضية الحج, 9 هـ', 1);


    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'شُرُوطُ الحَجِّ وَمَنَاسِكُهُ', 'أن يحدد الطالب شروط وجوب الحج وأركانه الأربعة الأساسية.', '# شروط الحج وأركانه

## 1. شروط وجوب الحج:
1. الإسلام.
2. العقل.
3. البلوغ.
4. الحرية.
5. الاستطاعة (بالمال والبدن وأمن الطريق).

## 2. أركان الحج الأربعة:
إذا ترك الحاج ركناً لم يصح حجه ولا يجبر بدم:
1. **الإحرام:** نية الدخول في النسك.
2. **الوقوف بعرفة:** في اليوم التاسع من ذي الحجة (الحج عرفة).
3. **طواف الإفاضة:** حول الكعبة المشرفة سبعة أشواط.
4. **السعي بين الصفا والمروة:** سبعة أشواط.', 2, true)
    RETURNING id INTO v_lesson_id;


    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'rules', 'أركان الحج الأربعة', 'الإحرام، الوقوف بعرفة، طواف الإفاضة، والسعي بين الصفا والمروة.', 1, true);


    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'أعظم أركان الحج', 'ما هو الركن الأكبر في الحج الذي من فاته فاته الحج؟', 'الوقوف بعرفة؛ لقول النبي ﷺ: «الحج عرفة».', 'يبدأ وقته من زوال شمس يوم 9 ذي الحجة إلى فجر يوم النحر.', 'easy', 1, true);


    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'كم عدد أركان الحج التي لا يصح الحج بترك واحد منها؟', '["أربعة أركان", "ثلاثة أركان", "خمسة أركان", "سبعة أركان"]'::jsonb, '"أربعة أركان"'::jsonb, 'أركان الحج أربعة: الإحرام، والوقوف بعرفة، وطواف الإفاضة، والسعي.', 'easy', 1, true);


    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc1_id, v_lesson_id, 1, '# شروط الحج وأركانه

## 1. شروط وجوب الحج:
1. الإسلام.
2. العقل.
3. البلوغ.
4. الحرية.
5. الاستطاعة (بالمال والبدن وأمن الطريق).

## 2. أركان الحج الأربعة:
إذا ترك الحاج ركناً لم يصح حجه ولا يجبر بدم:
1. **الإحرام:** نية الدخول في النسك.
2. **الوقوف بعرفة:** في اليوم التاسع من ذي الحجة (الحج عرفة).
3. **طواف الإفاضة:** حول الكعبة المشرفة سبعة أشواط.
4. **السعي بين الصفا والمروة:** سبعة أشواط.', 'شروط الحج, أركان الحج, الاستطاعة, الوقوف بعرفة, طواف الإفاضة, السعي', 1);


    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'الإِحْرَام (ميقاته وكيفيته)', 'أن يتعرف الطالب على المواقيت المكانية للحج (خاصة ميقات أهل اليمن: يلملم) وصفة الإحرام.', '# الإحرام والمواقيت

## 1. ما هو الإحرام؟
هو نية الدخول في نسك الحج أو العمرة مقترناً بالتلبية: «لَبَّيْكَ اللَّهُمَّ لَبَّيْكَ...».

## 2. المواقيت المكانية:
- **يَلَمْلَم (السعدية):** ميقات أهل اليمن ومن مر به من غيرهم.
- **ذو الحليفة (أبيار علي):** ميقات أهل المدينة المنورة.
- **الجحفة (رابغ):** ميقات أهل الشام ومصر والمغرب.
- **قرن المنازل (السيل الكبير):** ميقات أهل نجد والطائف.
- **ذات عرق:** ميقات أهل العراق والشرق.

## 3. سنن الإحرام:
الاغتسال، والتطيب في البدن، ولبس إزار ورداء أبيضين نظيفين للرجل، وصلاة ركعتين.', 3, true)
    RETURNING id INTO v_lesson_id;


    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'miqat', 'ميقات أهل اليمن (يلملم)', 'وقته رسول الله ﷺ لأهل اليمن، ولا يجوز لليمني تجاوزه متجهاً لمكة بغير إحرام.', 1, true);


    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'ميقات أهل اليمن', 'ما اسم الميقات المكاني المحدد لأهل اليمن؟', 'ميقات يَلَمْلَم (ويعرف حالياً بالسعدية).', 'حدده النبي ﷺ في الحديث الشريف.', 'easy', 1, true);


    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'ما هو الميقات المكاني المحدد شرعاً لحجاج ومعتمري أهل اليمن؟', '["يلملم (السعدية)", "ذو الحليفة", "الجحفة", "قرن المنازل"]'::jsonb, '"يلملم (السعدية)"'::jsonb, 'يلملم هو ميقات أهل اليمن ومن جاء عن طريقهم.', 'easy', 1, true);


    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc1_id, v_lesson_id, 1, '# الإحرام والمواقيت

## 1. ما هو الإحرام؟
هو نية الدخول في نسك الحج أو العمرة مقترناً بالتلبية: «لَبَّيْكَ اللَّهُمَّ لَبَّيْكَ...».

## 2. المواقيت المكانية:
- **يَلَمْلَم (السعدية):** ميقات أهل اليمن ومن مر به من غيرهم.
- **ذو الحليفة (أبيار علي):** ميقات أهل المدينة المنورة.
- **الجحفة (رابغ):** ميقات أهل الشام ومصر والمغرب.
- **قرن المنازل (السيل الكبير):** ميقات أهل نجد والطائف.
- **ذات عرق:** ميقات أهل العراق والشرق.

## 3. سنن الإحرام:
الاغتسال، والتطيب في البدن، ولبس إزار ورداء أبيضين نظيفين للرجل، وصلاة ركعتين.', 'الإحرام, المواقيت المكانية, يلملم, ميقات أهل اليمن, التلبية, لبيك اللهم لبيك', 1);


    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'مَحْظُورَاتُ الإِحْرَام', 'أن يتقن الطالب المحظورات الممنوعة على المحرم وما يترتب على فعلها من فدية.', '# محظورات الإحرام

محظورات الإحرام هي ما يحرم على المسلم فعله بعد الدخول في نية الإحرام:

1. **قص الشعر أو تقليم الأظافر.**
2. **التطيب في البدن أو الثياب بعد الإحرام.**
3. **تغطية الرأس بملاصق للرجل** (كالطاقية والعمامة).
4. **لبس المخيط والمحيط للرجل** (كالثوب والقميص والسروال).
5. **عقد النكاح والخطبة والجماع ومقدماته.**
6. **قتل صيد البر أو صيده.**
7. **النقاب والقفازان للمرأة** (وتسدل على وجهها عند مرور الرجال الأجانب).', 4, true)
    RETURNING id INTO v_lesson_id;


    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'prohibitions', 'أقسام المحظورات', 'محظورات خاصة بالرجال، وأخرى بالنساء، ومحظورات مشتركة بينهما كالصيد والطيب.', 1, true);


    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'لبس المخيط', 'هل يجوز للمحرم من الرجال لبس السروال أو الثوب المفصل؟', 'لا يجوز؛ لأن لبس المخيط من محظورات الإحرام للرجال ويلبس إزاراً ورداءً غير مخيطين.', 'رمز للتجرد والتواضع والمساواة بين العباد.', 'easy', 1, true);


    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'أي من الأفعال التالية يعد من محظورات الإحرام المشتركة للرجل والمرأة؟', '["استعمال الطيب وقص الأظافر وقتل الصيد", "الاغتسال للتنظف", "لبس النعلين", "شرب الماء البارد"]'::jsonb, '"استعمال الطيب وقص الأظافر وقتل الصيد"'::jsonb, 'الطيب والصيد وأخذ الشعر والأظافر من محظورات الإحرام.', 'easy', 1, true);


    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc1_id, v_lesson_id, 1, '# محظورات الإحرام

محظورات الإحرام هي ما يحرم على المسلم فعله بعد الدخول في نية الإحرام:

1. **قص الشعر أو تقليم الأظافر.**
2. **التطيب في البدن أو الثياب بعد الإحرام.**
3. **تغطية الرأس بملاصق للرجل** (كالطاقية والعمامة).
4. **لبس المخيط والمحيط للرجل** (كالثوب والقميص والسروال).
5. **عقد النكاح والخطبة والجماع ومقدماته.**
6. **قتل صيد البر أو صيده.**
7. **النقاب والقفازان للمرأة** (وتسدل على وجهها عند مرور الرجال الأجانب).', 'محظورات الإحرام, لبس المخيط, الطيب للمحرم, صيد البر, تقليم الأظافر', 1);


    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'بقيَّةُ مَنَاسِكِ الحَجِّ (المبيت بمنى والرمي والتحلل)', 'أن يستعرض الطالب جدول أعمال الحج من يوم التروية (8 ذي الحجة) إلى طواف الوداع.', '# مناسك الحج يوماً بيوم

1. **يوم التروية (8 ذي الحجة):** الخروج إلى مِنى والمبيت بها وصلاة الصلوات قصراً بلا جمع.
2. **يوم عرفة (9 ذي الحجة):** الوقوف بعرفة من الزوال حتى غروب الشمس والتضرع بالدعاء.
3. **ليلة مزدلفة (ليلة 10 ذي الحجة):** الإفاضة إلى مزدلفة بعد الغروب وصلاة المغرب والعشاء جمعاً والمبيت بها وجمع الحصى.
4. **يوم النحر (10 ذي الحجة - عيد الأضحى):**
   - رمي جمرة العقبة الكبرى بـ 7 حصيات.
   - ذبح الهدي.
   - الحلق أو التقصير (وبه يحصل التحلل الأول).
   - طواف الإفاضة والسعي (وبه يحصل التحلل الأكبر).
5. **أيام التشريق (11، 12، 13 ذي الحجة):** المبيت بمنى ورمي الجمرات الثلاث (الصغرى والوسطى والكبرى).
6. **طواف الوداع:** آخر عمل يقوم به الحاج قبل مغادرة مكة.', 5, true)
    RETURNING id INTO v_lesson_id;


    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'hajj_steps', 'التحلل الأول والأكبر', 'التحلل الأول يبيح كل شيء إلا النساء، والأكبر يبيح كل شيء بعد طواف الإفاضة.', 1, true);


    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'أعمال يوم النحر', 'اذكر اثنين من أعمال يوم النحر (العاشر من ذي الحجة).', 'رمي جمرة العقبة الكبرى، وذبح الهدي، والحلق أو التقصير، وطواف الإفاضة.', 'أكثر أيام الحج عملاً وأعظمها أجراً.', 'easy', 1, true);


    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'ما هو آخر نسك يقوم به الحاج بمكة قبل العودة إلى وطنه؟', '["طواف الوداع", "طواف القدوم", "رمي الجمار", "المبيت بمزدلفة"]'::jsonb, '"طواف الوداع"'::jsonb, 'قال النبي ﷺ: «لا ينفرن أحد حتى يكون آخر عهده بالبيت».', 'easy', 1, true);


    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc1_id, v_lesson_id, 1, '# مناسك الحج يوماً بيوم

1. **يوم التروية (8 ذي الحجة):** الخروج إلى مِنى والمبيت بها وصلاة الصلوات قصراً بلا جمع.
2. **يوم عرفة (9 ذي الحجة):** الوقوف بعرفة من الزوال حتى غروب الشمس والتضرع بالدعاء.
3. **ليلة مزدلفة (ليلة 10 ذي الحجة):** الإفاضة إلى مزدلفة بعد الغروب وصلاة المغرب والعشاء جمعاً والمبيت بها وجمع الحصى.
4. **يوم النحر (10 ذي الحجة - عيد الأضحى):**
   - رمي جمرة العقبة الكبرى بـ 7 حصيات.
   - ذبح الهدي.
   - الحلق أو التقصير (وبه يحصل التحلل الأول).
   - طواف الإفاضة والسعي (وبه يحصل التحلل الأكبر).
5. **أيام التشريق (11، 12، 13 ذي الحجة):** المبيت بمنى ورمي الجمرات الثلاث (الصغرى والوسطى والكبرى).
6. **طواف الوداع:** آخر عمل يقوم به الحاج قبل مغادرة مكة.', 'مناسك الحج, يوم عرفة, مزدلفة, منى, جمرة العقبة, طواف الوداع, أيام التشريق', 1);


    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'العُمْرَةُ (فضلها وأركانها)', 'أن يتعرف الطالب على فضل العمرة وأركانها الثلاثة والفرق بينها وبين الحج.', '# العمرة وأحكامها

## 1. فضل العمرة:
قال رسول الله ﷺ: «العُمْرَةُ إِلَى العُمْرَةِ كَفَّارَةٌ لِمَا بَيْنَهُمَا، وَالحَجُّ المَبْرُورُ لَيْسَ لَهُ جَزَاءٌ إِلَّا الجَنَّةُ».

## 2. أركان العمرة الثلاثة:
1. **الإحرام** من الميقات.
2. **الطواف** بالبيت العتيق سبعة أشواط.
3. **السعي** بين الصفا والمروة سبعة أشواط.
- ثم يتحلل المحرم بالحلق أو التقصير.

## 3. الفرق بين الحج والعمرة:
- الحج له وقت محدد في العام (أشهر الحج) وفيه وقوف بعرفة ومبيت بمنى ومزدلفة ورمي جمرات.
- العمرة تؤدى في أي وقت من العام وليس فيها وقوف بعرفة ولا رمي جمار.', 6, true)
    RETURNING id INTO v_lesson_id;


    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'umrah', 'العمرة تجوز طوال العام', 'العمرة عبادة ميسرة تكفر السيئات وترفع الدرجات في أي شهر من شهور السنة.', 1, true);


    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'الفرق بين الحج والعمرة', 'ما الركن الأساسي الموجود في الحج ولا يوجد في العمرة؟', 'الوقوف بعرفة، والمبيت بمزدلفة ومنى، ورمي الجمرات.', 'العمرة إحرام وطواف وسعي وحلق فقط.', 'easy', 1, true);


    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'كم عدد أركان العمرة في الشريعة الإسلامية؟', '["ثلاثة أركان (الإحرام، الطواف، السعي)", "أربعة أركان", "خمسة أركان", "ركن واحد"]'::jsonb, '"ثلاثة أركان (الإحرام، الطواف، السعي)"'::jsonb, 'أركان العمرة هي الإحرام والطواف والسعي، ثم الحلق للتحلل.', 'easy', 1, true);


    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc1_id, v_lesson_id, 1, '# العمرة وأحكامها

## 1. فضل العمرة:
قال رسول الله ﷺ: «العُمْرَةُ إِلَى العُمْرَةِ كَفَّارَةٌ لِمَا بَيْنَهُمَا، وَالحَجُّ المَبْرُورُ لَيْسَ لَهُ جَزَاءٌ إِلَّا الجَنَّةُ».

## 2. أركان العمرة الثلاثة:
1. **الإحرام** من الميقات.
2. **الطواف** بالبيت العتيق سبعة أشواط.
3. **السعي** بين الصفا والمروة سبعة أشواط.
- ثم يتحلل المحرم بالحلق أو التقصير.

## 3. الفرق بين الحج والعمرة:
- الحج له وقت محدد في العام (أشهر الحج) وفيه وقوف بعرفة ومبيت بمنى ومزدلفة ورمي جمرات.
- العمرة تؤدى في أي وقت من العام وليس فيها وقوف بعرفة ولا رمي جمار.', 'العمرة, أركان العمرة, الطواف, السعي, الفرق بين الحج والعمرة', 1);


    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'زيارةُ النَّبِيِّ (صَلَّى اللهُ عَلَيْهِ وَآلِهِ وَسَلَّمَ) وآدابها', 'أن يدرك الطالب فضل الصلاة في المسجد النبوي الشريف وآداب السلام على رسول الله ﷺ.', '# زيارة المسجد النبوي الشريف

## 1. فضل المسجد النبوي:
قال رسول الله ﷺ: «صَلَاةٌ فِي مَسْجِدِي هَذَا أَفْضَلُ مِنْ أَلْفِ صَلَاةٍ فِيمَا سِوَاهُ، إِلَّا الْمَسْجِدَ الْحَرَامَ».

## 2. آداب الزيارة:
- استحضار هيبة النبي ﷺ وتوقيره والأدب التام وخفض الصوت.
- الصلاة في الروضة الشريفة لقوله ﷺ: «مَا بَيْنَ بَيْتِي وَمِنْبَرِي رَوْضَةٌ مِنْ رِيَاضِ الْجَنَّةِ».
- السلام بأدب على النبي ﷺ قائلاً: «السلام عليك يا رسول الله ورحمة الله وبركاته، أشهد أنك بلغت الرسالة وأديت الأمانة ونصحت الأمة».
- السلام على صاحبيه أبي بكر الصديق وعمر بن الخطاب رضي الله عنهما.
- زيارة مسجد قباء والبقيع وشهداء أحد.', 7, true)
    RETURNING id INTO v_lesson_id;


    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'etiquette', 'أدب الزيارة', 'قال تعالى: ﴿لَا تَرْفَعُوا أَصْوَاتَكُمْ فَوْقَ صَوْتِ النَّبِيِّ﴾ توقيراً له في حياته وبعد وفاته.', 1, true);


    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'فضل الصلاة في المسجد النبوي', 'بكم صلاة تعدل الصلاة في المسجد النبوي الشريف مقارنة بغيره من المساجد؟', 'تعدل ألف صلاة فيما سواه، باستثناء المسجد الحرام بمكة الذي يعدل مائة ألف صلاة.', 'كما جاء في الحديث الصحيح المتفق عليه.', 'easy', 1, true);


    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'ما المكان الشريف الواقع في المسجد النبوي الذي وصفه النبي ﷺ بأنه (روضة من رياض الجنة)؟', '["ما بين بيته الشريف ومنبره", "ساحة المسجد الخارجية", "باب السلام", "المكتبة"]'::jsonb, '"ما بين بيته الشريف ومنبره"'::jsonb, 'قال ﷺ: ما بين بيتي ومنبري روضة من رياض الجنة.', 'easy', 1, true);


    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc1_id, v_lesson_id, 1, '# زيارة المسجد النبوي الشريف

## 1. فضل المسجد النبوي:
قال رسول الله ﷺ: «صَلَاةٌ فِي مَسْجِدِي هَذَا أَفْضَلُ مِنْ أَلْفِ صَلَاةٍ فِيمَا سِوَاهُ، إِلَّا الْمَسْجِدَ الْحَرَامَ».

## 2. آداب الزيارة:
- استحضار هيبة النبي ﷺ وتوقيره والأدب التام وخفض الصوت.
- الصلاة في الروضة الشريفة لقوله ﷺ: «مَا بَيْنَ بَيْتِي وَمِنْبَرِي رَوْضَةٌ مِنْ رِيَاضِ الْجَنَّةِ».
- السلام بأدب على النبي ﷺ قائلاً: «السلام عليك يا رسول الله ورحمة الله وبركاته، أشهد أنك بلغت الرسالة وأديت الأمانة ونصحت الأمة».
- السلام على صاحبيه أبي بكر الصديق وعمر بن الخطاب رضي الله عنهما.
- زيارة مسجد قباء والبقيع وشهداء أحد.', 'زيارة المسجد النبوي, الروضة الشريفة, ألف صلاة, السلام على النبي, المدينة المنورة', 1);


    INSERT INTO units (part_id, title, description, sort_order, is_published)
    VALUES (v_part1_id, 'مجال السيرة النبوية العطرة (من الأحزاب إلى خيبر)', 'الرسول القائد الحكيم، معركة الأحزاب، إجلاء بني قريظة، صلح الحديبية، مكاتبات الملوك، وغزوة خيبر.', 4, true)
    RETURNING id INTO v_unit_id;


    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'الرسول القائد الحكيم', 'أن يتعرف الطالب على السمات القيادية الحكيمة للنبي ﷺ في الشورى والعدل ومشاركة أصحابه.', '# صفات الرسول القائد الحكيم

كان رسول الله ﷺ أعظم قائد عرفه التاريخ، جمع بين كمال النبوة وعبقرية القيادة:

1. **مبدأ الشورى:** كان أكثر الناس مشاورة لأصحابه (أخذ برأي سلمان في حفر الخندق، ورأي الحباب بن المنذر في بدر).
2. **القدوة والمشاركة الميدانية:** كان يعمل بيديه في حفر الخندق وبناء المسجد ويحمل التراب والحجارة كأي جندي.
3. **الرحمة والعدل والرفق:** ما خير بين أمرين إلا اختار أيسرهما ما لم يكن إثماً.
4. **رباطة الجأش والشجاعة:** كان الصحابة إذا حمي الوطيس يحتمون برسول الله ﷺ.', 1, true)
    RETURNING id INTO v_lesson_id;


    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'leadership', 'عبقرية القيادة النبوية', 'الشورى ومشاركة الجنود في المصاعب غرست الولاء المطلق والتفاني لدى الصحابة.', 1, true);


    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'تطبيق الشورى', 'اذكر مثالاً لأخذ النبي ﷺ بمشورة أصحابه في المجال العسكري.', 'أخذه برأي الصحابي سلمان الفارسي رضي الله عنه في حفر الخندق حول المدينة.', 'مما أذهل قريشاً والأحزاب وحمى المدينة.', 'easy', 1, true);


    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'من الصحابي الجليل الذي أشار على النبي ﷺ بحفر الخندق في معركة الأحزاب؟', '["سلمان الفارسي", "علي بن أبي طالب", "عمار بن ياسر", "أبو بكر الصديق"]'::jsonb, '"سلمان الفارسي"'::jsonb, 'قال سلمان: يا رسول الله إنا كنا بفارس إذا حوصرنا خندقنا حولنا.', 'easy', 1, true);


    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc1_id, v_lesson_id, 1, '# صفات الرسول القائد الحكيم

كان رسول الله ﷺ أعظم قائد عرفه التاريخ، جمع بين كمال النبوة وعبقرية القيادة:

1. **مبدأ الشورى:** كان أكثر الناس مشاورة لأصحابه (أخذ برأي سلمان في حفر الخندق، ورأي الحباب بن المنذر في بدر).
2. **القدوة والمشاركة الميدانية:** كان يعمل بيديه في حفر الخندق وبناء المسجد ويحمل التراب والحجارة كأي جندي.
3. **الرحمة والعدل والرفق:** ما خير بين أمرين إلا اختار أيسرهما ما لم يكن إثماً.
4. **رباطة الجأش والشجاعة:** كان الصحابة إذا حمي الوطيس يحتمون برسول الله ﷺ.', 'الرسول القائد, الشورى النبوية, سلمان الفارسي, القدوة والقيادة, حفر الخندق', 1);


    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'معركة الأحزاب (غزوة الخندق - 5 هـ)', 'أن يستعرض الطالب أسباب تحالف قريش واليهود والقبائل ضد المدينة، وحفر الخندق وثبات المسلمين.', '# معركة الأحزاب (شوال 5 هـ)

## 1. سبب الغزوة:
تحريض يهود بني النضير (كحيي بن أخطب) لقبائل قريش وغطفان وسليم لتكوين جيش هائل قوامه 10,000 مقاتل لاستئصال شأفة الإسلام.

## 2. الخطة الدفاعية المعجزة:
أشار سلمان الفارسي بحفر خندق واسع شمال المدينة لحمايتها. شارك النبي ﷺ أصحابه الحفر وعانوا من الجوع والبرد الشديد، وظهرت معجزات نبوية كتباشير فتح الشام وفارس واليمن عند ضرب الصخرة.', 2, true)
    RETURNING id INTO v_lesson_id;


    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'battle', 'حصار المدينة', 'فوجئ جيش المشركين بالخندق الذي لم تعهده العرب في حروبها وضربوا حصاراً على المدينة.', 1, true);


    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'المعجزة في الخندق', 'ماذا بشر النبي ﷺ أصحابه وهو يضرب صخرة الخندق العاتية؟', 'بشرهم بفتح قصور الشام، ومدائن كسرى بفارس، وقصور صنعاء واليمن.', 'تثبيتاً للمؤمنين في أحلك ساعات الشدة.', 'easy', 1, true);


    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'كم كان يقدر عدد جيش المشركين والأحزاب المحاصرين للمدينة في غزوة الخندق؟', '["10,000 مقاتل", "3,000 مقاتل", "1,000 مقاتل", "30,000 مقاتل"]'::jsonb, '"10,000 مقاتل"'::jsonb, 'كان تحالفاً ضخماً لقبائل العرب واليهود بلغ عشرة آلاف مقاتل.', 'easy', 1, true);


    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc1_id, v_lesson_id, 1, '# معركة الأحزاب (شوال 5 هـ)

## 1. سبب الغزوة:
تحريض يهود بني النضير (كحيي بن أخطب) لقبائل قريش وغطفان وسليم لتكوين جيش هائل قوامه 10,000 مقاتل لاستئصال شأفة الإسلام.

## 2. الخطة الدفاعية المعجزة:
أشار سلمان الفارسي بحفر خندق واسع شمال المدينة لحمايتها. شارك النبي ﷺ أصحابه الحفر وعانوا من الجوع والبرد الشديد، وظهرت معجزات نبوية كتباشير فتح الشام وفارس واليمن عند ضرب الصخرة.', 'معركة الأحزاب, غزوة الخندق, 5 هـ, حيي بن أخطب, تباشير الفتوحات', 1);


    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'تفكك الأحزاب وهزيمتهم (نعيم بن مسعود والريح)', 'أن يوضح الطالب دور ذكاء نعيم بن مسعود في التخذيل، ونصر الله بالريح والملائكة وهزيمة الأحزاب.', '# نصر الله وهزيمة الأحزاب

## 1. خيانة بني قريظة:
نقض يهود بني قريظة عهدهم مع المسلمين، فأصبح الخطر يهدد نساء وأطفال المدينة من الداخل.

## 2. ذكاء نعيم بن مسعود رضي الله عنه:
أسلم نعيم ولم يعلم قومه بإسلامه، فقال له النبي ﷺ: «الحَرْبُ خُدْعَةٌ، فَخَذِّلْ عَنَّا إِنِ اسْتَطَعْتَ»، فأوقع الشك والفرقة بين قريش وغطفان وبين يهود بني قريظة.

## 3. جند الله الخفي:
أرسل الله تعالى ريحاً عاصفة باردة اقتلعت خيام المشركين وكفأت قدورهم وألقت الرعب في قلوبهم: ﴿يَا أَيُّهَا الَّذِينَ آمَنُوا اذْكُرُوا نِعْمَةَ اللَّهِ عَلَيْكُمْ إِذْ جَاءَتْكُمْ جُنُودٌ فَأَرْسَلْنَا عَلَيْهِمْ رِيحًا وَجُنُودًا لَّمْ تَرَوْهَا﴾، فارتحلوا خائبين مهزومين.', 3, true)
    RETURNING id INTO v_lesson_id;


    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'victory', 'النصر الإلهي', 'رد الله الذين كفروا بغيظهم لم ينالوا خيراً وكفى الله المؤمنين القتال.', 1, true);


    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'الحرب خدعة', 'ما الحيلة الذكية التي قام بها نعيم بن مسعود لتخذيل الأحزاب؟', 'أقنع بني قريظة بعدم القتال إلا بأخذ رهائن من أشراف قريش، وأقنع قريشاً بأن بني قريظة يريدون تسليم رهائنهم لمحمد.', 'أدى ذلك لتمزق الثقة وانهيار التحالف.', 'medium', 1, true);


    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'ما الجند الطبيعي الذي أرسله الله فهزم الأحزاب واقتلع خيامهم في غزوة الخندق؟', '["ريحاً عاصفة باردة وجنوداً من الملائكة", "طوفاناً مائياً", "زلزالاً أرضياً", "حجارة من السماء"]'::jsonb, '"ريحاً عاصفة باردة وجنوداً من الملائكة"'::jsonb, 'قال تعالى: ﴿فأرسلنا عليهم ريحاً وجنوداً لم تروها﴾.', 'easy', 1, true);


    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc1_id, v_lesson_id, 1, '# نصر الله وهزيمة الأحزاب

## 1. خيانة بني قريظة:
نقض يهود بني قريظة عهدهم مع المسلمين، فأصبح الخطر يهدد نساء وأطفال المدينة من الداخل.

## 2. ذكاء نعيم بن مسعود رضي الله عنه:
أسلم نعيم ولم يعلم قومه بإسلامه، فقال له النبي ﷺ: «الحَرْبُ خُدْعَةٌ، فَخَذِّلْ عَنَّا إِنِ اسْتَطَعْتَ»، فأوقع الشك والفرقة بين قريش وغطفان وبين يهود بني قريظة.

## 3. جند الله الخفي:
أرسل الله تعالى ريحاً عاصفة باردة اقتلعت خيام المشركين وكفأت قدورهم وألقت الرعب في قلوبهم: ﴿يَا أَيُّهَا الَّذِينَ آمَنُوا اذْكُرُوا نِعْمَةَ اللَّهِ عَلَيْكُمْ إِذْ جَاءَتْكُمْ جُنُودٌ فَأَرْسَلْنَا عَلَيْهِمْ رِيحًا وَجُنُودًا لَّمْ تَرَوْهَا﴾، فارتحلوا خائبين مهزومين.', 'تفكك الأحزاب, نعيم بن مسعود, الحرب خدعة, الريح العاصفة, كفى الله المؤمنين القتال', 1);


    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'إجلاء بني قريظة (جزاء الخيانة)', 'أن يتعرف الطالب على حكم سعد بن معاذ في بني قريظة جزاء خيانتهم العظمى في ساعة العسرة.', '# غزوة بني قريظة (ذو القعدة 5 هـ)

## 1. الأمر الإلهي بتطهير المدينة:
فور رجوع النبي ﷺ إلى بيته وضع السلاح، فأتاه جبريل عليه السلام قائلاً: «أَوَقَدْ وَضَعْتَ السِّلَاحَ؟ إِنَّ المَلَائِكَةَ لَمْ تَضَعْ أَسْلِحَتَهَا، فَاخْرُجْ إِلَى بَنِي قَرَيْظَةَ». فنادى النبي في أصحابه: «لَا يُصَلِّيَنَّ أَحَدٌ العَصْرَ إِلَّا فِي بَنِي قُرَيْظَةَ».

## 2. الحصار والتحكيم:
حاصرهم المسلمون 25 ليلة حتى نزلوا على حكم سعد بن معاذ رضي الله عنه، وكان حليفهم في الجاهلية.

## 3. حكم سعد العادل:
حكم سعد بأن يُقتل مقاتلوهم الذين خانوا، وتُسبى نساؤهم وذراريهم، وتُقسم أموالهم. فقال النبي ﷺ: «لَقَدْ حَكَمْتَ فِيهِمْ بِحُكْمِ المَلِكِ مِنْ فَوْقِ سَبْعِ سَمَاوَاتٍ».', 4, true)
    RETURNING id INTO v_lesson_id;


    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'justice', 'جزاء الخيانة العظمى', 'كان حكم سعد بن معاذ موافقاً لما في شريعتهم التوراة، وعدلاً إلهياً لحماية المجتمع من الغدر.', 1, true);


    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'حكم سعد بن معاذ', 'ماذا قال النبي ﷺ لسعد بن معاذ حين أصدر حكمه في بني قريظة؟', '«لقد حكمت فيهم بحكم الملك (الله تعالى) من فوق سبع سماوات».', 'شهادة نبوية بعدالة الحكم ونزاهته.', 'easy', 1, true);


    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'من الصحابي الجليل الذي ارتضى يهود بني قريظة النزول على حكمه في شأنهم؟', '["سعد بن معاذ رضي الله عنه", "سعد بن عبادة", "أسيد بن حضير", "أبو لبابة"]'::jsonb, '"سعد بن معاذ رضي الله عنه"'::jsonb, 'حكم فيهم سعد بن معاذ بحكم الله العادل بعد خيانتهم في معركة الأحزاب.', 'easy', 1, true);


    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc1_id, v_lesson_id, 1, '# غزوة بني قريظة (ذو القعدة 5 هـ)

## 1. الأمر الإلهي بتطهير المدينة:
فور رجوع النبي ﷺ إلى بيته وضع السلاح، فأتاه جبريل عليه السلام قائلاً: «أَوَقَدْ وَضَعْتَ السِّلَاحَ؟ إِنَّ المَلَائِكَةَ لَمْ تَضَعْ أَسْلِحَتَهَا، فَاخْرُجْ إِلَى بَنِي قَرَيْظَةَ». فنادى النبي في أصحابه: «لَا يُصَلِّيَنَّ أَحَدٌ العَصْرَ إِلَّا فِي بَنِي قُرَيْظَةَ».

## 2. الحصار والتحكيم:
حاصرهم المسلمون 25 ليلة حتى نزلوا على حكم سعد بن معاذ رضي الله عنه، وكان حليفهم في الجاهلية.

## 3. حكم سعد العادل:
حكم سعد بأن يُقتل مقاتلوهم الذين خانوا، وتُسبى نساؤهم وذراريهم، وتُقسم أموالهم. فقال النبي ﷺ: «لَقَدْ حَكَمْتَ فِيهِمْ بِحُكْمِ المَلِكِ مِنْ فَوْقِ سَبْعِ سَمَاوَاتٍ».', 'بني قريظة, سعد بن معاذ, الخيانة العظمى, لا يصلين أحد العصر إلا في بني قريظة, حكم الملك', 1);


    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'صلح الحديبية (بيعة الرضوان والفتح المبين - 6 هـ)', 'أن يستخلص الطالب حكمة النبي ﷺ في بنود صلح الحديبية ودواعي بيعة الرضوان واعتباره فتحاً مبيناً.', '# صلح الحديبية (ذو القعدة 6 هـ)

## 1. الخروج للعمرة:
خرج النبي ﷺ في 1400 من أصحابه معتمرين غير محاربين وساقوا الهدي، فلما وصلوا الحديبية صدهم مشركو قريش.

## 2. بيعة الرضوان:
أرسل النبي عثمان بن عفان لمفاوضة قريش، فشاع خبر مقتله، فدعا النبي أصحابه للبيعة على الموت تحت الشجرة، فنزل قوله تعالى: ﴿لَّقَدْ رَضِيَ اللَّهُ عَنِ الْمُؤْمِنِينَ إِذْ يُبَايِعُونَكَ تَحْتَ الشَّجَرَةِ﴾.

## 3. بنود الصلح والفتح المبين:
- وضع الحرب بين الطرفين 10 سنين.
- تأجيل العمرة للعام القابل.
- أن من جاء من قريش مسلماً بغير إذن وليه رده النبي، ومن ارتد من المسلمين لا ترده قريش.
- حرية القبائل في الدخول في حلف محمد (دخلت خزاعة) أو حلف قريش (دخلت بنو بكر).
- سمى الله هذا الصلح فتحاً مبيناً: ﴿إِنَّا فَتَحْنَا لَكَ فَتْحًا مُّبِينًا﴾؛ لأنه أتاح الأمن وانتشار الدعوة.', 5, true)
    RETURNING id INTO v_lesson_id;


    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'treaty', 'الحكمة السياسية النبوية', 'أثبتت الأيام أن صلح الحديبية كان أعظم نصر سياسي واستراتيجي للإسلام.', 1, true);


    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'بيعة الرضوان', 'ما سبب دعوة النبي ﷺ للبيعة تحت الشجرة في الحديبية؟', 'انتشار إشاعة مقتل عثمان بن عفان رضي الله عنه حين أرسله مفاوضاً لقريش.', 'تلاحم الصف النبوي والاستعداد للدفاع عن كرامة المسلمين.', 'easy', 1, true);


    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'كم سنة كانت مدة الهدنة المتفق عليها لوقف الحرب في بنود صلح الحديبية؟', '["عشر سنوات", "سنتان", "خمس سنوات", "سنة واحدة"]'::jsonb, '"عشر سنوات"'::jsonb, 'اتفقت قريش والمسلمون على وضع الحرب بينهما عشر سنين.', 'easy', 1, true);


    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc1_id, v_lesson_id, 1, '# صلح الحديبية (ذو القعدة 6 هـ)

## 1. الخروج للعمرة:
خرج النبي ﷺ في 1400 من أصحابه معتمرين غير محاربين وساقوا الهدي، فلما وصلوا الحديبية صدهم مشركو قريش.

## 2. بيعة الرضوان:
أرسل النبي عثمان بن عفان لمفاوضة قريش، فشاع خبر مقتله، فدعا النبي أصحابه للبيعة على الموت تحت الشجرة، فنزل قوله تعالى: ﴿لَّقَدْ رَضِيَ اللَّهُ عَنِ الْمُؤْمِنِينَ إِذْ يُبَايِعُونَكَ تَحْتَ الشَّجَرَةِ﴾.

## 3. بنود الصلح والفتح المبين:
- وضع الحرب بين الطرفين 10 سنين.
- تأجيل العمرة للعام القابل.
- أن من جاء من قريش مسلماً بغير إذن وليه رده النبي، ومن ارتد من المسلمين لا ترده قريش.
- حرية القبائل في الدخول في حلف محمد (دخلت خزاعة) أو حلف قريش (دخلت بنو بكر).
- سمى الله هذا الصلح فتحاً مبيناً: ﴿إِنَّا فَتَحْنَا لَكَ فَتْحًا مُّبِينًا﴾؛ لأنه أتاح الأمن وانتشار الدعوة.', 'صلح الحديبية, بيعة الرضوان, الشجرة, عثمان بن عفان, إنا فتحنا لك فتحا مبينا, 6 هـ', 1);


    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'مُكَاتَبَاتُ الرسول للملوك والأمراء', 'أن يتعرف الطالب على عالمية الرسالة الإسلامية ورسائل النبي ﷺ إلى ملوك وأباطرة العالم آنذاك.', '# رسائل النبي ﷺ إلى ملوك العالم

بعد صلح الحديبية وتأمين الجبهة الداخلية، اتجه النبي ﷺ إلى مخاطبة ملوك وأمراء العالم تأكيداً لعالمية الإسلام، واتخذ خاتماً من فضة نقشه «محمد رسول الله»:

## 1. أشهر الرسائل:
- **إلى النجاشي ملك الحبشة:** أسلم واستقبل وفد المسلمين بترحيب وتواضع.
- **إلى المقوقس حاكم مصر:** تلطف في الرد وأهدى للنبي مارية القبطية وبغلة شهباء.
- **إلى هرقل قيصر الروم:** دعا أبا سفيان وسأله عن النبي وتأكد من نبوته لكنه خشي على ملكه.
- **إلى كسرى ملك الفرس:** مزق كتاب النبي ﷺ، فدعا عليه النبي: «مَزَّقَ اللَّهُ مُلْكَهُ» فزال ملكه.', 6, true)
    RETURNING id INTO v_lesson_id;


    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'diplomacy', 'عالمية الدعوة الإسلامية', 'الإسلام رسالة رحمة وهداية للناس كافة وليست مقتصرة على العرب أو بيئة معينة.', 1, true);


    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'دعوة النبي على كسرى', 'ماذا فعل كسرى إمبراطور الفرس عندما وصله كتاب النبي ﷺ؟ وماذا قال النبي فيه؟', 'مزق كتاب رسول الله بغطرسة، فقال النبي: «مزق الله ملكه كل ممزق»، وتحقق ذلك في عهد عمر.', 'جزاء التكبر ورد الحق.', 'easy', 1, true);


    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'ما النقش الذي كان محفوراً على خاتم رسول الله ﷺ الذي يختم به رسائله للملوك؟', '["محمد رسول الله", "الله أكبر", "الحمد لله", "الإسلام سلام"]'::jsonb, '"محمد رسول الله"'::jsonb, 'كان نقش الخاتم من أسفل لأعلى: محمد، رسول، الله.', 'easy', 1, true);


    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc1_id, v_lesson_id, 1, '# رسائل النبي ﷺ إلى ملوك العالم

بعد صلح الحديبية وتأمين الجبهة الداخلية، اتجه النبي ﷺ إلى مخاطبة ملوك وأمراء العالم تأكيداً لعالمية الإسلام، واتخذ خاتماً من فضة نقشه «محمد رسول الله»:

## 1. أشهر الرسائل:
- **إلى النجاشي ملك الحبشة:** أسلم واستقبل وفد المسلمين بترحيب وتواضع.
- **إلى المقوقس حاكم مصر:** تلطف في الرد وأهدى للنبي مارية القبطية وبغلة شهباء.
- **إلى هرقل قيصر الروم:** دعا أبا سفيان وسأله عن النبي وتأكد من نبوته لكنه خشي على ملكه.
- **إلى كسرى ملك الفرس:** مزق كتاب النبي ﷺ، فدعا عليه النبي: «مَزَّقَ اللَّهُ مُلْكَهُ» فزال ملكه.', 'رسائل النبي للملوك, المقوقس, هرقل, كسرى, النجاشي, عالمية الإسلام, خاتم النبوة', 1);


    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'غزوة خيبر (سقوط حصون الغدر - 7 هـ)', 'أن يستعرض الطالب أسباب غزوة خيبر وبطولة علي بن أبي طالب في فتح الحصن المنيع وسقوط مركز المؤامرات.', '# غزوة خيبر (المحرم 7 هـ)

## 1. سبب الغزوة:
كانت خيبر وكراً للمؤامرات اليهودية، ومأوى لزعماء الفتنة الذين حرضوا القبائل في الأحزاب، فقرر النبي ﷺ القضاء على هذا الخطر نهائياً.

## 2. المسير والحصار وبطولة علي بن أبي طالب:
سار النبي في 1400 مقاتل وحاصر حصون خيبر المنيعة (كحصن ناعم وحصن القموص). واستعصى الحصن، فقال النبي ﷺ:
«لَأُعْطِيَنَّ الرَّايَةَ غَدًا رَجُلًا يُحِبُّ اللَّهَ وَرَسُولَهُ، وَيُحِبُّهُ اللَّهُ وَرَسُولُهُ، يَفْتَحُ اللَّهُ عَلَى يَدَيْهِ».
فأعطاها لعلي بن أبي طالب رضي الله عنه بعد أن تفل في عينيه وكان أرمد فبرئ، ففتح الله الحصن على يديه وقتل مرحب بطل خيبر.

## 3. الصلح والنتيجة:
استسلم يهود خيبر، وتصالحوا مع النبي على أن يبقوا في أرضهم يعملون بالزراعة وللمسلمين نصف ما يخرج منها من ثمر وزرع.', 7, true)
    RETURNING id INTO v_lesson_id;


    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'victory_khaybar', 'فتح الحصون', 'سقوط خيبر أنهى التهديد العسكري اليهودي في شبه الجزيرة العربية وغنم المسلمون غنائم عظيمة.', 1, true);


    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'شهادة النبوة لعلي بن أبي طالب', 'ما البشارة التي أعلنها النبي ﷺ قبل إعطاء الراية لعلي بن أبي طالب في خيبر؟', '«لأعطين الراية غداً رجلاً يحب الله ورسوله ويحبه الله ورسوله، يفتح الله على يديه».', 'منقبة عظيمة وفضل جليل لأمير المؤمنين علي بن أبي طالب.', 'easy', 1, true);


    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'من البطل الشجاع الذي سلمه النبي ﷺ الراية ففتح الله على يديه حصون خيبر وقتل مرحب؟', '["علي بن أبي طالب رضي الله عنه", "خالد بن الوليد", "الزبير بن العوام", "أبو عبيدة بن الجراح"]'::jsonb, '"علي بن أبي طالب رضي الله عنه"'::jsonb, 'سلم النبي ﷺ الراية لعلي بن أبي طالب ففتح الله خيبر على يديه.', 'easy', 1, true);


    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc1_id, v_lesson_id, 1, '# غزوة خيبر (المحرم 7 هـ)

## 1. سبب الغزوة:
كانت خيبر وكراً للمؤامرات اليهودية، ومأوى لزعماء الفتنة الذين حرضوا القبائل في الأحزاب، فقرر النبي ﷺ القضاء على هذا الخطر نهائياً.

## 2. المسير والحصار وبطولة علي بن أبي طالب:
سار النبي في 1400 مقاتل وحاصر حصون خيبر المنيعة (كحصن ناعم وحصن القموص). واستعصى الحصن، فقال النبي ﷺ:
«لَأُعْطِيَنَّ الرَّايَةَ غَدًا رَجُلًا يُحِبُّ اللَّهَ وَرَسُولَهُ، وَيُحِبُّهُ اللَّهُ وَرَسُولُهُ، يَفْتَحُ اللَّهُ عَلَى يَدَيْهِ».
فأعطاها لعلي بن أبي طالب رضي الله عنه بعد أن تفل في عينيه وكان أرمد فبرئ، ففتح الله الحصن على يديه وقتل مرحب بطل خيبر.

## 3. الصلح والنتيجة:
استسلم يهود خيبر، وتصالحوا مع النبي على أن يبقوا في أرضهم يعملون بالزراعة وللمسلمين نصف ما يخرج منها من ثمر وزرع.', 'غزوة خيبر, 7 هـ, علي بن أبي طالب, لأعطين الراية رجلا, حصن القموص, مرحب اليهودي', 1);

    -- =====================================================
    -- PART 2: 4 Units, 31 Lessons
    -- =====================================================

    INSERT INTO units (part_id, title, description, sort_order, is_published)
    VALUES (v_part2_id, 'مجال الإيمان', 'الإيمان قول وعمل، الشهادتان، الولاء والبراء، النفاق، الكفر بالطاغوت، وتعظيم شعائر الله والدعاء.', 1, true)
    RETURNING id INTO v_unit_id;


    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'أثر الإيمان في حياة الفرد والمجتمع', 'أن يستشعر الطالب ثمار الإيمان في الطمأنينة وعزة النفس والأمانة وبناء المجتمع العادل.', '# أثر الإيمان في الفرد والمجتمع

الإيمان شجرة طيبة أصلها ثابت وفرعها في السماء تؤتي أكلها كل حين بإذن ربها:
- **في حياة الفرد:** يورث السكينة، الشجاعة ورفض الذل، وعزة النفس والرضا بقضاء الله.
- **في حياة المجتمع:** يشيع الأمانة، التكافل، صيانة الدماء والأعراض، والتراحم ونبذ الأنانية.', 1, true)
    RETURNING id INTO v_lesson_id;


    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'faith_impact', 'ثمار الإيمان', 'الإيمان صمام أمان يمنع الجريمة ويربي الضمير الحي.', 1, true);


    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'أثر الإيمان', 'كيف يحمي الإيمان المجتمع من الفساد؟', 'لأنه يغرس مراقبة الله في السر والعلن قبل مراقبة القوانين البشرية.', 'الوازع الديني أقوى رادع.', 'easy', 1, true);


    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'ما الثمرة النفسية الكبرى التي يجنيها المؤمن في قلبه بفضل الإيمان؟', '["السكينة والطمأنينة والرضا", "القلق والاضطراب", "الخوف من المستقبل", "حب الانتقام"]'::jsonb, '"السكينة والطمأنينة والرضا"'::jsonb, 'قال تعالى: ﴿ألا بذكر الله تطمئن القلوب﴾.', 'easy', 1, true);


    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc2_id, v_lesson_id, 1, '# أثر الإيمان في الفرد والمجتمع

الإيمان شجرة طيبة أصلها ثابت وفرعها في السماء تؤتي أكلها كل حين بإذن ربها:
- **في حياة الفرد:** يورث السكينة، الشجاعة ورفض الذل، وعزة النفس والرضا بقضاء الله.
- **في حياة المجتمع:** يشيع الأمانة، التكافل، صيانة الدماء والأعراض، والتراحم ونبذ الأنانية.', 'أثر الإيمان, سكينة النفس, سلامة المجتمع, الرقابة الذاتية, ثمار الإيمان', 1);


    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'الإيمان قول وعمل', 'أن يدرك الطالب أن الإيمان مركب من تصديق القلب وإقرار اللسان وعمل الجوارح.', '# الإيمان قول وعمل

الإيمان عند أهل الحق: تصديق بالجنان، وقول باللسان، وعمل بالأركان؛ يزيد بالطاعة وينقص بالمعصية. لا يصح إيمان بلا عمل صالح يصدقه.', 2, true)
    RETURNING id INTO v_lesson_id;


    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'concept', 'تلازم الإيمان والعمل', 'القرآن يقرن دائماً بين الإيمان والعمل الصالح: ﴿إن الذين آمنوا وعملوا الصالحات﴾.', 1, true);


    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'زيادة الإيمان', 'بماذا يزيد الإيمان وبماذا ينقص؟', 'يزيد بالطاعات وعمل الخيرات، وينقص بالمعاصي والذنوب.', 'الإيمان عمل متجدد.', 'easy', 1, true);


    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'ما هو ركن الإيمان بالجوارح؟', '["العمل بالأركان وأداء الفرائض", "التفكير فقط", "النية دون فعل", "التمني"]'::jsonb, '"العمل بالأركان وأداء الفرائض"'::jsonb, 'الإيمان عمل بالأركان والجوارح.', 'easy', 1, true);


    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc2_id, v_lesson_id, 1, '# الإيمان قول وعمل

الإيمان عند أهل الحق: تصديق بالجنان، وقول باللسان، وعمل بالأركان؛ يزيد بالطاعة وينقص بالمعصية. لا يصح إيمان بلا عمل صالح يصدقه.', 'الإيمان قول وعمل, زيادة الإيمان, عمل الجوارح, تصديق الجنان', 1);


    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'الشهادتان (شهادة أن لا إله إلا الله وأن محمداً رسول الله)', 'أن يتعرف الطالب على شروط لا إله إلا الله ومقتضى شهادة أن محمداً رسول الله.', '# كلمة التوحيد: الشهادتان

الشهادتان هما مفتاح الجنة والركن الأول من أركان الإسلام:
1. **لا إله إلا الله:** نفي الألوهية عن كل ما سوى الله، وإثباتها لله وحده لا شريك له.
2. **شروطها:** العلم المنافي للجهل، اليقين المنافي للشك، الإخلاص المنافي للشرك، والصدق والقبول والانقياد.
3. **أن محمداً رسول الله:** طاعته فيما أمر، وتصديقه فيما أخبر، واجتناب ما نهى عنه وزجر.', 3, true)
    RETURNING id INTO v_lesson_id;


    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'shahada', 'مقتضى الشهادتين', 'الانقياد والاستسلام لله ورسوله في كل شؤون الحياة.', 1, true);


    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'شروط لا إله إلا الله', 'ما الركنان الأساسيان لكلمة التوحيد (لا إله إلا الله)؟', 'النفي (لا إله) والإثبات (إلا الله).', 'نفي استحقاق العبادة عن الجميع وإثباتها لله وحده.', 'easy', 1, true);


    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'ما الركن الأول في كلمة التوحيد (لا إله إلا الله)؟', '["النفي (نفي الألوهية والعبادة عما سوى الله)", "الإثبات للجميع", "الشك", "التوقف"]'::jsonb, '"النفي (نفي الألوهية والعبادة عما سوى الله)"'::jsonb, '(لا إله) نفي، و(إلا الله) إثبات.', 'easy', 1, true);


    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc2_id, v_lesson_id, 1, '# كلمة التوحيد: الشهادتان

الشهادتان هما مفتاح الجنة والركن الأول من أركان الإسلام:
1. **لا إله إلا الله:** نفي الألوهية عن كل ما سوى الله، وإثباتها لله وحده لا شريك له.
2. **شروطها:** العلم المنافي للجهل، اليقين المنافي للشك، الإخلاص المنافي للشرك، والصدق والقبول والانقياد.
3. **أن محمداً رسول الله:** طاعته فيما أمر، وتصديقه فيما أخبر، واجتناب ما نهى عنه وزجر.', 'الشهادتان, لا إله إلا الله, محمد رسول الله, النفي والإثبات, شروط لا إله إلا الله', 1);


    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'الولاء والبراء', 'أن يتقن الطالب عقيدة موالاة الله ورسوله والمؤمنين والبراءة من أعداء الدين.', '# الولاء والبراء في ميزان الإسلام

- **الولاء:** نصرة الله ورسوله والمؤمنين ومحبتهم: ﴿إِنَّمَا وَلِيُّكُمُ اللَّهُ وَرَسُولُهُ وَالَّذِينَ آمَنُوا﴾.
- **البراء:** بغض الشرك والكفر وأعداء الله والتبرؤ من موالاتهم ضد المسلمين.
- لا يتعارض البراء مع البر والقسط بالمعاهدين وغير المحاربين من أهل الكتاب.', 4, true)
    RETURNING id INTO v_lesson_id;


    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'loyalty', 'أصل الولاء', 'الولاء للأمة والمؤمنين يعزز وحدة الصف واستقلال القرار.', 1, true);


    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'التعامل العادل', 'هل يعني البراء ظلم غير المسلمين غير المحاربين؟', 'لا، بل أمر الله بالعدل والإحسان إليهم: ﴿لا ينهاكم الله عن الذين لم يقاتلوكم في الدين ولم يخرجوكم من دياركم أن تبروهم وتقسطوا إليهم﴾.', 'الإسلام دين العدل والإنصاف.', 'medium', 1, true);


    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'لمن يكون الولاء الأول للمسلم بحسب الآية الكريمة؟', '["لله ولرسوله وللمؤمنين", "للمصالح المادية", "للقبيلة في الباطل", "للأقوياء في الأرض"]'::jsonb, '"لله ولرسوله وللمؤمنين"'::jsonb, '﴿إنما وليكم الله ورسوله والذين آمنوا﴾.', 'easy', 1, true);


    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc2_id, v_lesson_id, 1, '# الولاء والبراء في ميزان الإسلام

- **الولاء:** نصرة الله ورسوله والمؤمنين ومحبتهم: ﴿إِنَّمَا وَلِيُّكُمُ اللَّهُ وَرَسُولُهُ وَالَّذِينَ آمَنُوا﴾.
- **البراء:** بغض الشرك والكفر وأعداء الله والتبرؤ من موالاتهم ضد المسلمين.
- لا يتعارض البراء مع البر والقسط بالمعاهدين وغير المحاربين من أهل الكتاب.', 'الولاء والبراء, موالاة المؤمنين, البراءة من الكفر, العدل مع المعاهدين', 1);


    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'النفاق وخطر المنافقين', 'أن يتعرف الطالب على النفاق بنوعيه (الأكبر والأصغر) وعلامات المنافقين.', '# النفاق وخطر المنافقين

- **النفاق الأكبر (الاعتقادي):** إظهار الإسلام وإبطان الكفر والعداوة، وصاحبه مخلد في الدرك الأسفل من النار.
- **النفاق الأصغر (العملي):** اتصاف المسلم بصفات المنافقين كالكذب وإخلاف الوعد وخيانة الأمانة والفجور في الخصومة.
- المنافقون أشد خطراً من العدو الظاهر لأنهم يدسون السم في صفوف المسلمين من الداخل.', 5, true)
    RETURNING id INTO v_lesson_id;


    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'hypocrisy', 'أقسام النفاق', 'النفاق الأكبر يخرج من الملة، والأصغر ذنب كبير لا يخرج من الملة ويوجب التوبة.', 1, true);


    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'علامات النفاق العملي', 'اذكر حديثاً يبين خصال المنافقين.', '«أربع من كن فيه كان منافقاً خالصاً: إذا حدث كذب، وإذا وعد أخلف، وإذا خاصم فجر، وإذا عاهد غدر».', 'تحذير للمسلم من التخلق بأخلاقهم.', 'easy', 1, true);


    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'في أي طبقة من طبقات النار جعل الله المنافقين نفاقاً أكبر؟', '["في الدرك الأسفل من النار", "في الطبقة العليا", "لا يعذبون", "بين الجنة والنار"]'::jsonb, '"في الدرك الأسفل من النار"'::jsonb, 'قال تعالى: ﴿إن المنافقين في الدرك الأسفل من النار ولن تجد لهم نصيراً﴾.', 'easy', 1, true);


    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc2_id, v_lesson_id, 1, '# النفاق وخطر المنافقين

- **النفاق الأكبر (الاعتقادي):** إظهار الإسلام وإبطان الكفر والعداوة، وصاحبه مخلد في الدرك الأسفل من النار.
- **النفاق الأصغر (العملي):** اتصاف المسلم بصفات المنافقين كالكذب وإخلاف الوعد وخيانة الأمانة والفجور في الخصومة.
- المنافقون أشد خطراً من العدو الظاهر لأنهم يدسون السم في صفوف المسلمين من الداخل.', 'النفاق, المنافقون, النفاق الأكبر, النفاق الأصغر, الدرك الأسفل من النار', 1);


    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'الكفر بالطاغوت', 'أن يتعرف الطالب على معنى الطاغوت ووجوب الكفر به لتحقيق التوحيد والاستمساك بالعروة الوثقى.', '# الكفر بالطاغوت

قال تعالى: ﴿فَمَن يَكْفُرْ بِالطَّاغُوتِ وَيُؤْمِن بِاللَّهِ فَقَدِ اسْتَمْسَكَ بِالْعُرْوَةِ الْوُثْقَىٰ لَا انفِصَامَ لَهَا﴾.

## ما هو الطاغوت؟
الطاغوت هو كل ما تجاوز به العبد حده من معبود، أو متبوع، أو مطاع في معصية الله وتشريع ما لم يأذن به الله والاستكبار على شرعه.

## كيف يكون الكفر به؟
باعتقاد بطلان عبادته، وبغضه، واجتنابه، ورفض الخضوع لأحكامه الجائرة المخالفة لكتاب الله وسنة نبيه.', 6, true)
    RETURNING id INTO v_lesson_id;


    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'taghut', 'العروة الوثقى', 'لا يصح الإيمان بالله إلا بالبراءة من الطاغوت ورفض الطاعة لغير الله في معصيته.', 1, true);


    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'شرط الإيمان الصحيح', 'ما الذي قدمه الله في الآية: الكفر بالطاغوت أم الإيمان بالله؟ ولماذا؟', 'قدم الكفر بالطاغوت؛ لأن التخلية تسبق التحلية، فلا يصح إيمان مع عبادة الطاغوت أو التحاكم إليه.', 'نفي الباطل أولاً ثم إثبات الحق.', 'medium', 1, true);


    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'ما تعريف الطاغوت في العقيدة الإسلامية؟', '["كل ما عبد أو أطيع في معصية الله وتجاوز به الحد", "الحيوانات المفترسة", "الرياح القوية", "الأشجار الكبيرة"]'::jsonb, '"كل ما عبد أو أطيع في معصية الله وتجاوز به الحد"'::jsonb, 'الطاغوت مشتق من الطغيان وهو مجاوزة الحد بالاستكبار والعبادة لغير الله.', 'easy', 1, true);


    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc2_id, v_lesson_id, 1, '# الكفر بالطاغوت

قال تعالى: ﴿فَمَن يَكْفُرْ بِالطَّاغُوتِ وَيُؤْمِن بِاللَّهِ فَقَدِ اسْتَمْسَكَ بِالْعُرْوَةِ الْوُثْقَىٰ لَا انفِصَامَ لَهَا﴾.

## ما هو الطاغوت؟
الطاغوت هو كل ما تجاوز به العبد حده من معبود، أو متبوع، أو مطاع في معصية الله وتشريع ما لم يأذن به الله والاستكبار على شرعه.

## كيف يكون الكفر به؟
باعتقاد بطلان عبادته، وبغضه، واجتنابه، ورفض الخضوع لأحكامه الجائرة المخالفة لكتاب الله وسنة نبيه.', 'الكفر بالطاغوت, العروة الوثقى, الطغيان, لا طاعة لمخلوق في معصية الخالق', 1);


    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'تعظيم شعائر الله وحرماته', 'أن يستشعر الطالب أثر تعظيم حرمات الله في حفظ المجتمع من الانهيار الأخلاقي.', '# تعظيم شعائر الله وحرماته

قال تعالى: ﴿ذَٰلِكَ وَمَن يُعَظِّمْ حُرُمَاتِ اللَّهِ فَهُوَ خَيْرٌ لَّهُ عِندَ رَبِّهِ﴾. تعظيم الحرمات يعني اجتناب ما حرم الله، وعدم الاستهانة بصغائر الذنوب، وتوقير شرائع الإسلام وأحكامه.', 7, true)
    RETURNING id INTO v_lesson_id;


    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'reverence', 'حرمات الله', 'الحرمات هي ما أمر الله باحترامه وحرم التعدي عليه من العبادات والحدود وحقوق الناس.', 1, true);


    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'تعظيم الحرمات', 'ما الفرق بين تعظيم الشعائر وتعظيم الحرمات؟', 'تعظيم الشعائر يكون بالقيام بالأوامر والطاعات بمحبة وإخلاص، وتعظيم الحرمات يكون باجتناب المناهي والمحرمات بخشية وتعظيم لله.', 'التكامل بين فعل المأمور وترك المحظور.', 'medium', 1, true);


    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'ما جزاء من يعظم حرمات الله بحسب نص القرآن؟', '["فهو خير له عند ربه", "ينقص رزقه", "لا فائدة له", "يعاقب"]'::jsonb, '"فهو خير له عند ربه"'::jsonb, 'قال تعالى: ﴿ذلك ومن يعظم حرمات الله فهو خير له عند ربه﴾.', 'easy', 1, true);


    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc2_id, v_lesson_id, 1, '# تعظيم شعائر الله وحرماته

قال تعالى: ﴿ذَٰلِكَ وَمَن يُعَظِّمْ حُرُمَاتِ اللَّهِ فَهُوَ خَيْرٌ لَّهُ عِندَ رَبِّهِ﴾. تعظيم الحرمات يعني اجتناب ما حرم الله، وعدم الاستهانة بصغائر الذنوب، وتوقير شرائع الإسلام وأحكامه.', 'حرمات الله, تعظيم الحرمات, اجتناب المعاصي, التقوى', 1);


    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'الدعاء مخ العبادة وآدابه', 'أن يتعرف الطالب على مكانة الدعاء وشروط إجابته وموانعها وأوقات الاستجابة.', '# الدعاء عبادة وصلة بالله

قال تعالى: ﴿وَقَالَ رَبُّكُمُ ادْعُونِي أَسْتَجِبْ لَكُمْ﴾. وقال ﷺ: «الدُّعَاءُ هُوَ الْعِبَادَةُ».

## آداب الدعاء:
1. الإخلاص وحضور القلب واليقين بالإجابة.
2. ابتداء الدعاء بحمد الله والثناء عليه والصلاة على النبي ﷺ.
3. أكل الحلال؛ فإن أكل الحرام من أعظم موانع الإجابة.
4. الإلحاح في الدعاء وعدم الاستعجال.
- **أوقات الإجابة:** في السجود، الثلث الأخير من الليل، بين الأذان والإقامة، ويوم الجمعة.', 8, true)
    RETURNING id INTO v_lesson_id;


    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'dua', 'شروط إجابة الدعاء', 'أطب مطعمك تكن مستجاب الدعوة، وادع الله وأنتم موقنون بالإجابة.', 1, true);


    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'موانع إجابة الدعاء', 'ما هو المانع الأكبر من إجابة الدعاء كما ورد في حديث الرجل يطيل السفر؟', 'أكل الحرام وشرب الحرام ولبس الحرام والتغذي بالحرام، قال ﷺ: «فأنَّى يُستجابُ لذلك؟».', 'طهارة المكسب شرط قبول الدعاء.', 'easy', 1, true);


    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'ما هو الحديث النبوي الذي يصف مكانة الدعاء في الإسلام؟', '["الدعاء هو العبادة", "الدعاء نافلة فقط", "الدعاء لا ينفع", "الدعاء للمضطر فقط"]'::jsonb, '"الدعاء هو العبادة"'::jsonb, 'لأن الدعاء يتضمن التذلل والخضوع والافتقار التام لله تعالى.', 'easy', 1, true);


    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc2_id, v_lesson_id, 1, '# الدعاء عبادة وصلة بالله

قال تعالى: ﴿وَقَالَ رَبُّكُمُ ادْعُونِي أَسْتَجِبْ لَكُمْ﴾. وقال ﷺ: «الدُّعَاءُ هُوَ الْعِبَادَةُ».

## آداب الدعاء:
1. الإخلاص وحضور القلب واليقين بالإجابة.
2. ابتداء الدعاء بحمد الله والثناء عليه والصلاة على النبي ﷺ.
3. أكل الحلال؛ فإن أكل الحرام من أعظم موانع الإجابة.
4. الإلحاح في الدعاء وعدم الاستعجال.
- **أوقات الإجابة:** في السجود، الثلث الأخير من الليل، بين الأذان والإقامة، ويوم الجمعة.', 'الدعاء هو العبادة, آداب الدعاء, أوقات الإجابة, أكل الحلال, استجابة الدعاء', 1);


    INSERT INTO units (part_id, title, description, sort_order, is_published)
    VALUES (v_part2_id, 'مجال الحديث النبوي الشريف', 'الدعوة إلى الخير، فضل العمل والسعي، الكسب الحلال، اغتنام الوقت، الجهاد، والدعاء والتوبة.', 2, true)
    RETURNING id INTO v_unit_id;


    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'الدعوة إلى الخير والأمر بالمعروف والنهي عن المنكر', 'أن يدرك الطالب فضل الأمر بالمعروف والنهي عن المنكر كصمام أمان للمجتمع.', '# الدعوة إلى الخير والأمر بالمعروف

قال تعالى: ﴿وَلْتَكُن مِّنكُمْ أُمَّةٌ يَدْعُونَ إِلَى الْخَيْرِ وَيَأْمُرُونَ بِالْمَعْرُوفِ وَيَنْهَوْنَ عَنِ الْمُنكَرِ﴾. وقال ﷺ: «مَنْ رَأَى مِنْكُمْ مُنْكَرًا فَلْيُغَيِّرْهُ بِيَدِهِ، فَإِنْ لَمْ يَسْتَطِعْ فَبِلِسَانِهِ، فَإِنْ لَمْ يَسْتَطِعْ فَبِقَلْبِهِ، وَذَلِكَ أَضْعَفُ الْإِيمَانِ».

## درجات تغيير المنكر:
1. باليد لمن له ولاية وسلطة (كالحاكم والأب في بيته).
2. باللسان بالنصح والإرشاد بالحكمة والموعظة الحسنة.
3. بالقلب ببغض المنكر ومفارقة أهله، وهو واجب على كل مسلم.', 1, true)
    RETURNING id INTO v_lesson_id;


    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'enjoining_good', 'مراتب التغيير', 'الرفق والحكمة شرطان أساسيان للأمر بالمعروف لئلا يؤدي إلى منكر أعظم.', 1, true);


    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'تغيير المنكر بالقلب', 'ماذا يعني تغيير المنكر بالقلب؟', 'أن يكره المنكر بقلبه ويتمنى زواله ويفارق مكانه ولا يرضى به.', 'وهو الحد الأدنى الذي لا يسقط عن أي مسلم.', 'easy', 1, true);


    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'ما أضعف مراتب الإيمان في تغيير المنكر كما بين الحديث الشريف؟', '["التغيير بالقلب (ببغضه والابتعاد عنه)", "التغيير بالقوة", "السكوت مع الرضا", "التغيير باللسان"]'::jsonb, '"التغيير بالقلب (ببغضه والابتعاد عنه)"'::jsonb, 'قال ﷺ: فإن لم يستطع فبقلبه وذلك أضعف الإيمان.', 'easy', 1, true);


    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc2_id, v_lesson_id, 1, '# الدعوة إلى الخير والأمر بالمعروف

قال تعالى: ﴿وَلْتَكُن مِّنكُمْ أُمَّةٌ يَدْعُونَ إِلَى الْخَيْرِ وَيَأْمُرُونَ بِالْمَعْرُوفِ وَيَنْهَوْنَ عَنِ الْمُنكَرِ﴾. وقال ﷺ: «مَنْ رَأَى مِنْكُمْ مُنْكَرًا فَلْيُغَيِّرْهُ بِيَدِهِ، فَإِنْ لَمْ يَسْتَطِعْ فَبِلِسَانِهِ، فَإِنْ لَمْ يَسْتَطِعْ فَبِقَلْبِهِ، وَذَلِكَ أَضْعَفُ الْإِيمَانِ».

## درجات تغيير المنكر:
1. باليد لمن له ولاية وسلطة (كالحاكم والأب في بيته).
2. باللسان بالنصح والإرشاد بالحكمة والموعظة الحسنة.
3. بالقلب ببغض المنكر ومفارقة أهله، وهو واجب على كل مسلم.', 'الأمر بالمعروف, النهي عن المنكر, من رأى منكم منكرا, تغيير المنكر, أضعف الإيمان', 1);


    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'فضل العمل والسعي والكسب الحلال', 'أن يتعرف الطالب على قيمة الكسب من عمل اليد والاستغناء عن سؤال الناس.', '# فضل العمل والكسب الحلال

عن المقدام رضي الله عنه عن رسول الله ﷺ قال: «مَا أَكَلَ أَحَدٌ طَعَامًا قَطُّ خَيْرًا مِنْ أَنْ يَأْكُلَ مِنْ عَمَلِ يَدِهِ، وَإِنَّ نَبِيَّ اللَّهِ دَاوُدَ عَلَيْهِ السَّلَامُ كَانَ يَأْكُلُ مِنْ عَمَلِ يَدِهِ».
- الأنبياء عليهم السلام ضربوا أروع الأمثلة في العمل والإنتاج (الحدادة، النجارة، الزراعة، والرعي).
- العمل عبادة وشرف يعز صاحبه وينمي وطنه.', 2, true)
    RETURNING id INTO v_lesson_id;


    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'work_virtue', 'شرف المهنة', 'الإسلام يحارب البطالة والتسول ويدعو للإنتاج والاعتماد على الذات.', 1, true);


    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'قدوة الأنبياء', 'ما هي مهنة نبي الله داود عليه السلام؟', 'كان حداداً يصنع الدروع ويبيعها ليأكل من كسب يده.', 'رغم أنه كان ملكاً نبياً.', 'easy', 1, true);


    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'ما أفضل ما يأكله الإنسان بحسب الحديث النبوي الشريف؟', '["ما كان من عمل وكسب يده الحلال", "ما سأله من الناس", "ما جمعه بالحرام", "ما تركه بلا تعب"]'::jsonb, '"ما كان من عمل وكسب يده الحلال"'::jsonb, 'ما أكل أحد طعاماً قط خيراً من أن يأكل من عمل يده.', 'easy', 1, true);


    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc2_id, v_lesson_id, 1, '# فضل العمل والكسب الحلال

عن المقدام رضي الله عنه عن رسول الله ﷺ قال: «مَا أَكَلَ أَحَدٌ طَعَامًا قَطُّ خَيْرًا مِنْ أَنْ يَأْكُلَ مِنْ عَمَلِ يَدِهِ، وَإِنَّ نَبِيَّ اللَّهِ دَاوُدَ عَلَيْهِ السَّلَامُ كَانَ يَأْكُلُ مِنْ عَمَلِ يَدِهِ».
- الأنبياء عليهم السلام ضربوا أروع الأمثلة في العمل والإنتاج (الحدادة، النجارة، الزراعة، والرعي).
- العمل عبادة وشرف يعز صاحبه وينمي وطنه.', 'فضل العمل, عمل اليد, الكسب الحلال, نبي الله داود, إتقان العمل', 1);


    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'الكسب الحلال وأثره في استجابة الدعاء', 'أن يستشعر الطالب خطورة المال الحرام وأثر الكسب الطيب في صلاح الأبناء والبركة.', '# بركة الكسب الحلال

قال ﷺ: «إِنَّ اللَّهَ طَيِّبٌ لَا يَقْبَلُ إِلَّا طَيِّبًا». وذكر الرجل يطيل السفر أشعث أغبر يمد يديه إلى السماء يا رب يا رب ومطعمه حرام ومشربه حرام وملبسه حرام وغذي بالحرام فأنى يستجاب لذلك؟
- المال الحلال يثمر البركة والذرية الصالحة والطمأنينة.
- المال الحرام يمحق البركة ويكون وبالاً وناراً على صاحبه يوم القيامة.', 3, true)
    RETURNING id INTO v_lesson_id;


    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'halal_earn', 'إن الله طيب', 'الصدقة من كسب حرام لا يقبلها الله، والدعاء مع أكل الحرام محجوب.', 1, true);


    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'شروط القبول', 'هل يقبل الله الصدقة بمال مسروق أو من رشوة؟', 'لا، لأن الله طيب لا يقبل إلا طيباً، وتجب إعادة المال الحرام لأصحابه.', 'قبول العمل مشروط بحل المكسب.', 'easy', 1, true);


    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'ما مصير الجسد الذي نبت من الحرام كما جاء في الأثر؟', '["النار أولى به", "يدخل الجنة بلا حساب", "تغفر له ذنوبه", "لا حرج عليه"]'::jsonb, '"النار أولى به"'::jsonb, 'كل لحم نبت من سحت فالنار أولى به.', 'easy', 1, true);


    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc2_id, v_lesson_id, 1, '# بركة الكسب الحلال

قال ﷺ: «إِنَّ اللَّهَ طَيِّبٌ لَا يَقْبَلُ إِلَّا طَيِّبًا». وذكر الرجل يطيل السفر أشعث أغبر يمد يديه إلى السماء يا رب يا رب ومطعمه حرام ومشربه حرام وملبسه حرام وغذي بالحرام فأنى يستجاب لذلك؟
- المال الحلال يثمر البركة والذرية الصالحة والطمأنينة.
- المال الحرام يمحق البركة ويكون وبالاً وناراً على صاحبه يوم القيامة.', 'الكسب الحلال, إن الله طيب, المال الحرام, البركة, الرشوة والربا', 1);


    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'اغتنام الوقت والمبادرة بالعمل الصالح', 'أن يقدر الطالب قيمة الوقت في حياة الشاب المسلم وأهمية اغتنام خمس قبل خمس.', '# اغتنام الوقت والشباب

قال رسول الله ﷺ لرجل وهو يعظه: «اغْتَنِمْ خَمْسًا قَبْلَ خَمْسٍ: شَبَابَكَ قَبْلَ هَرَمِكَ، وَصِحَّتَكَ قَبْلَ سَقَمِكَ، وَغِنَاكَ قَبْلَ فَقْرِكَ، وَفَرَاغَكَ قَبْلَ شُغْلِكَ، وَحَيَاتَكَ قَبْلَ مَوْتِكَ».

## التوجيهات:
- الوقت هو رأس مال الإنسان الحقيقي وهو أثمن من الذهب.
- مرحلة الشباب هي ذروة العطاء والنشاط وتوجيه الطاقات نحو العلم والإنتاج ونصرة الوطن.
- لا تزول قدما عبد يوم القيامة حتى يسأل عن شبابه فيم أبلاه.', 4, true)
    RETURNING id INTO v_lesson_id;


    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'time_value', 'خمس قبل خمس', 'الاستثمار الأمثل لساعات اليوم الدراسي والعطلات في تنمية المهارات وحفظ القرآن.', 1, true);


    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'السؤال عن الشباب', 'ما السؤالان الخاصان بالزمن والشباب يوم القيامة؟', 'عن عمره فيم أفناه، وعن شبابه فيم أبلاه.', 'تأكيد على خصوصية مرحلة الشباب.', 'easy', 1, true);


    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'ما هي النعمة التي حث الحديث الشريف على اغتنامها قبل حلول الكبر والهرم؟', '["نعمة الشباب", "كثرة النوم", "السفر", "جمع المال"]'::jsonb, '"نعمة الشباب"'::jsonb, 'شبابك قبل هرمك، لاغتنام الحيوية والقوة قبل الضعف.', 'easy', 1, true);


    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc2_id, v_lesson_id, 1, '# اغتنام الوقت والشباب

قال رسول الله ﷺ لرجل وهو يعظه: «اغْتَنِمْ خَمْسًا قَبْلَ خَمْسٍ: شَبَابَكَ قَبْلَ هَرَمِكَ، وَصِحَّتَكَ قَبْلَ سَقَمِكَ، وَغِنَاكَ قَبْلَ فَقْرِكَ، وَفَرَاغَكَ قَبْلَ شُغْلِكَ، وَحَيَاتَكَ قَبْلَ مَوْتِكَ».

## التوجيهات:
- الوقت هو رأس مال الإنسان الحقيقي وهو أثمن من الذهب.
- مرحلة الشباب هي ذروة العطاء والنشاط وتوجيه الطاقات نحو العلم والإنتاج ونصرة الوطن.
- لا تزول قدما عبد يوم القيامة حتى يسأل عن شبابه فيم أبلاه.', 'اغتنام الوقت, خمس قبل خمس, شبابك قبل هرمك, قيمة الوقت, المسؤولية', 1);


    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'الجهاد في سبيل الله (ذروة سنام الإسلام)', 'أن يتعرف الطالب على مفهوم الجهاد وأنواعه (جهاد النفس، المال، والكلمة، وجهاد الدفاع عن الوطن والأمة).', '# الجهاد في سبيل الله ومكانته

الجهاد هو بذل الوسع والطاقة لنصرة الحق والدفاع عن المستضعفين والأوطان:

## أنواعه:
1. **جهاد النفس والهوى:** بإلزامها بطاعة الله ومجاهدة وساوس الشيطان.
2. **جهاد الكلمة والبيان:** بنشر العلم والدعوة بالحكمة ودحض الشبهات والمؤامرات.
3. **جهاد المال:** بدعم المشاريع الخيرية، وإعانة المجاهدين والفقراء.
4. **الجهاد بالسنان (القتال):** للدفاع عن الدين والأرض والكرامة ضد المعتدين والصهاينة.', 5, true)
    RETURNING id INTO v_lesson_id;


    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'jihad_concept', 'مقاصد الجهاد', 'الجهاد شرع لدفع العدوان وحماية الحريات والمقدسات وليس للبغي والظلم.', 1, true);


    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'جهاد النفس', 'لماذا يعتبر جهاد النفس أصلاً لكل أنواع الجهاد؟', 'لأن الإنسان إن لم ينتصر على هوى نفسه وشحه وجبنه، فلن يستطيع أن يبذل ماله أو روحه في سبيل الله.', 'صلاح الباطن يثمر شجاعة الظاهر.', 'medium', 1, true);


    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'ما هو اللقب النبوي الذي وصف به الجهاد في سبيل الله؟', '["ذروة سنام الإسلام", "ركن الصلاة", "نافلة عادية", "عمل فردي"]'::jsonb, '"ذروة سنام الإسلام"'::jsonb, 'قال ﷺ: رأس الأمر الإسلام، وعموده الصلاة، وذروة سنامه الجهاد في سبيل الله.', 'easy', 1, true);


    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc2_id, v_lesson_id, 1, '# الجهاد في سبيل الله ومكانته

الجهاد هو بذل الوسع والطاقة لنصرة الحق والدفاع عن المستضعفين والأوطان:

## أنواعه:
1. **جهاد النفس والهوى:** بإلزامها بطاعة الله ومجاهدة وساوس الشيطان.
2. **جهاد الكلمة والبيان:** بنشر العلم والدعوة بالحكمة ودحض الشبهات والمؤامرات.
3. **جهاد المال:** بدعم المشاريع الخيرية، وإعانة المجاهدين والفقراء.
4. **الجهاد بالسنان (القتال):** للدفاع عن الدين والأرض والكرامة ضد المعتدين والصهاينة.', 'الجهاد في سبيل الله, ذروة سنام الإسلام, جهاد النفس, جهاد المال, الدفاع عن الوطن', 1);


    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'الدعاء والاستعانة بالله في الشدائد', 'أن يفهم الطالب حديث احفظ الله يحفظك ودروس التوكل والاستعانة بالله وحده.', '# احفظ الله يحفظك

عن عبد الله بن عباس رضي الله عنهما قال: كنت خلف النبي ﷺ يوماً فقال:
«يَا غُلَامُ، إِنِّي أُعَلِّمُكَ كَلِمَاتٍ: احْفَظِ اللَّهَ يَحْفَظْكَ، احْفَظِ اللَّهَ تَجِدْهُ تُجَاهَكَ، إِذَا سَأَلْتَ فَاسْأَلِ اللَّهَ، وَإِذَا اسْتَعَنْتَ فَاسْتَعِنْ بِاللَّهِ، وَاعْلَمْ أَنَّ الأُمَّةَ لَوْ اجْتَمَعَتْ عَلَى أَنْ يَنْفَعُوكَ بِشَيْءٍ لَمْ يَنْفَعُوكَ إِلَّا بِشَيْءٍ قَدْ كَتَبَهُ اللَّهُ لَكَ، وَلَوْ اجْتَمَعُوا عَلَى أَنْ يَضُرُّوكَ بِشَيْءٍ لَمْ يَضُرُّوكَ إِلَّا بِشَيْءٍ قَدْ كَتَبَهُ اللَّهُ عَلَيْكَ، رُفِعَتِ الأَقْلَامُ وَجَفَّتِ الصُّحُفُ».', 6, true)
    RETURNING id INTO v_lesson_id;


    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'creed_principles', 'قواعد التوحيد', 'اليقين بأن النفع والضر بيد الله يملأ قلب الشاب شجاعة وثقة بالله.', 1, true);


    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'حفظ الله للعبد', 'ما معنى قول النبي ﷺ: «احفظ الله يحفظك»؟', 'احفظ أوامر الله بالامتثال، ونواهيه بالاجتناب، يحفظك الله في دينك ودنياك وآخرتك.', 'الجزاء من جنس العمل.', 'easy', 1, true);


    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'بمن يستعين المسلم وحده في الشدائد والملمات بحسب وصية النبي ﷺ لابن عباس؟', '["بالله وحده لا شريك له", "بالأموال فقط", "بالأوهام", "بالسحرة والمنجمين"]'::jsonb, '"بالله وحده لا شريك له"'::jsonb, '«إذا سألت فاسأل الله، وإذا استعنت فاستعن بالله».', 'easy', 1, true);


    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc2_id, v_lesson_id, 1, '# احفظ الله يحفظك

عن عبد الله بن عباس رضي الله عنهما قال: كنت خلف النبي ﷺ يوماً فقال:
«يَا غُلَامُ، إِنِّي أُعَلِّمُكَ كَلِمَاتٍ: احْفَظِ اللَّهَ يَحْفَظْكَ، احْفَظِ اللَّهَ تَجِدْهُ تُجَاهَكَ، إِذَا سَأَلْتَ فَاسْأَلِ اللَّهَ، وَإِذَا اسْتَعَنْتَ فَاسْتَعِنْ بِاللَّهِ، وَاعْلَمْ أَنَّ الأُمَّةَ لَوْ اجْتَمَعَتْ عَلَى أَنْ يَنْفَعُوكَ بِشَيْءٍ لَمْ يَنْفَعُوكَ إِلَّا بِشَيْءٍ قَدْ كَتَبَهُ اللَّهُ لَكَ، وَلَوْ اجْتَمَعُوا عَلَى أَنْ يَضُرُّوكَ بِشَيْءٍ لَمْ يَضُرُّوكَ إِلَّا بِشَيْءٍ قَدْ كَتَبَهُ اللَّهُ عَلَيْكَ، رُفِعَتِ الأَقْلَامُ وَجَفَّتِ الصُّحُفُ».', 'احفظ الله يحفظك, الاستعانة بالله, النفع والضر, رفعت الأقلام وجفت الصحف, ابن عباس', 1);


    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'التوبة الصادقة وشروطها', 'أن يتعرف الطالب على سعة رحمة الله ومغفرته وشروط التوبة النصوح ورد الحقوق لأهلها.', '# التوبة إلى الله وسعة رحمته

قال تعالى: ﴿قُلْ يَا عِبَادِيَ الَّذِينَ أَسْرَفُوا عَلَىٰ أَنفُسِهِمْ لَا تَقْنَطُوا مِن رَّحْمَةِ اللَّهِ ۚ إِنَّ اللَّهَ يَغْفِرُ الذُّنُوبَ جَمِيعًا﴾. وقال ﷺ: «التَّائِبُ مِنَ الذَّنْبِ كَمَنْ لَا ذَنْبَ لَهُ».

## شروط التوبة النصوح:
1. الإقلاع الفوري عن الذنب.
2. الندم الصادق على ما فرط منه.
3. العزم المؤكد على عدم العودة إليه أبداً.
4. **رد المظالم والحقوق إلى أهلها** أو طلب المسامحة إن كان الذنب متعلقاً بحقوق العباد (كالمال أو العرض).', 7, true)
    RETURNING id INTO v_lesson_id;


    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'repentance', 'باب التوبة مفتوح', 'لا ييأس عاصٍ من رحمة الله، والله يفرح بتوبة عبده حين يتوب إليه.', 1, true);


    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'حقوق العباد', 'هل تصح توبة سارق للمال دون رد المال المسروق لصاحبه؟', 'لا تصح توبته حتى يرد المال لصاحبه أو يسامحه، لأن حقوق العباد مبنية على المشاحة والعدل.', 'شرط التوبة من حقوق الناس إبراء الذمة.', 'medium', 1, true);


    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'ما هو الشرط الإضافي لقبول التوبة إذا كان الذنب يتعلق بحقوق الناس وأموالهم؟', '["رد الحقوق والمظالم لأهلها أو استحلالهم منها", "الصيام شهراً", "السكوت", "السفر لبلد آخر"]'::jsonb, '"رد الحقوق والمظالم لأهلها أو استحلالهم منها"'::jsonb, 'حقوق العباد لا تسقط إلا بالأداء أو الإبراء والمسامحة.', 'easy', 1, true);


    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc2_id, v_lesson_id, 1, '# التوبة إلى الله وسعة رحمته

قال تعالى: ﴿قُلْ يَا عِبَادِيَ الَّذِينَ أَسْرَفُوا عَلَىٰ أَنفُسِهِمْ لَا تَقْنَطُوا مِن رَّحْمَةِ اللَّهِ ۚ إِنَّ اللَّهَ يَغْفِرُ الذُّنُوبَ جَمِيعًا﴾. وقال ﷺ: «التَّائِبُ مِنَ الذَّنْبِ كَمَنْ لَا ذَنْبَ لَهُ».

## شروط التوبة النصوح:
1. الإقلاع الفوري عن الذنب.
2. الندم الصادق على ما فرط منه.
3. العزم المؤكد على عدم العودة إليه أبداً.
4. **رد المظالم والحقوق إلى أهلها** أو طلب المسامحة إن كان الذنب متعلقاً بحقوق العباد (كالمال أو العرض).', 'التوبة النصوح, شروط التوبة, رد المظالم, التائب من الذنب كمن لا ذنب له, رحمة الله', 1);


    INSERT INTO units (part_id, title, description, sort_order, is_published)
    VALUES (v_part2_id, 'مجال الفقه الإسلامي (المعاملات والأطعمة والأيمان)', 'الأطعمة والأشربة واللباس وخصال الفطرة، والأيمان والنذور واللقطة والإعارة والقرض.', 3, true)
    RETURNING id INTO v_unit_id;


    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'الأطعمة وآداب الأكل', 'أن يتعرف الطالب على الحلال والحرام في الأطعمة وشروط الذبح وآداب المائدة.', '# الأطعمة وآداب الأكل

الأصل في الأطعمة الطاهرة الإباحة، وحرم الله الخبائث (الميتة، الدم المسفوح، الخنزير، والحيوانات المفترسة ذات الأنياب والجوارح ذات المخالب).
- **آداب الأكل:** غسل اليدين، التسمية في أوله، الأكل باليمين ومما يليه، عدم عيب الطعام، وحمد الله بعد الفراغ منه.', 1, true)
    RETURNING id INTO v_lesson_id;


    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'food_rules', 'شروط الحلال', 'الذكاة الشرعية شرط لحل لحم بهيمة الأنعام والطيور.', 1, true);


    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'آداب الأكل', 'ماذا قال النبي ﷺ لعمر بن أبي سلمة وهو غلام تطيش يده في الصحفة؟', '«يا غلام، سمِّ الله، وكل بيمينك، وكل مما يليك».', 'قواعد الأدب النبوي الرفيع على المائدة.', 'easy', 1, true);


    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'ما حكم أكل لحم الحيوانات المفترسة ذات الأنياب كالسباع والذئاب؟', '["حرام", "مباح", "مستحب", "واجب"]'::jsonb, '"حرام"'::jsonb, 'نهى رسول الله ﷺ عن كل ذي ناب من السباع ومخلب من الطير.', 'easy', 1, true);


    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc2_id, v_lesson_id, 1, '# الأطعمة وآداب الأكل

الأصل في الأطعمة الطاهرة الإباحة، وحرم الله الخبائث (الميتة، الدم المسفوح، الخنزير، والحيوانات المفترسة ذات الأنياب والجوارح ذات المخالب).
- **آداب الأكل:** غسل اليدين، التسمية في أوله، الأكل باليمين ومما يليه، عدم عيب الطعام، وحمد الله بعد الفراغ منه.', 'الأطعمة, آداب الأكل, سم الله وكل بيمينك, الذكاة الشرعية, الخبائث', 1);


    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'الأشربة وآداب الشرب', 'أن يتعرف الطالب على حرمة المسكرات والمخدرات وآداب الشرب النبوية.', '# الأشربة وآداب الشرب

- **تحريم المسكرات:** الخمر والمخدرات أم الخبائث، حرمها الله لضررها البالغ بالعقل والنفس والمال: ﴿إِنَّمَا الْخَمْرُ وَالْمَيْسِرُ وَالْأَنصَابُ وَالْأَزْلَامُ رِجْسٌ مِّنْ عَمَلِ الشَّيْطَانِ فَاجْتَنِبُوهُ﴾.
- **آداب الشرب:** التسمية، الشرب مصاً لا عباً، الشرب على ثلاث دفعات، الشرب جالساً، وعدم التنفس أو النفخ في الإناء.', 2, true)
    RETURNING id INTO v_lesson_id;


    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'drinks', 'آداب الشرب النبوية', 'التنفس خارج الإناء ثلاثاً صحي للمعدة ويمنع نقل الجراثيم.', 1, true);


    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'حكم قطرة الخمر', 'ما حكم تناول مشروب يحتوي على نسبة ضئيلة من الكحول المسكر؟', 'محرم قطعا؛ لقوله ﷺ: «ما أسكر كثيره فقليله حرام».', 'سد ذريعة الإدمان والفساد.', 'easy', 1, true);


    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'ما القاعدة النبوية في حكم المادة التي تسكر بكميات كبيرة؟', '["ما أسكر كثيره فقليله حرام", "قليله مباح", "يجوز للتجربة", "مكروه فقط"]'::jsonb, '"ما أسكر كثيره فقليله حرام"'::jsonb, 'تحريم قاطع لأي نسبة مسكرة لحفظ العقل.', 'easy', 1, true);


    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc2_id, v_lesson_id, 1, '# الأشربة وآداب الشرب

- **تحريم المسكرات:** الخمر والمخدرات أم الخبائث، حرمها الله لضررها البالغ بالعقل والنفس والمال: ﴿إِنَّمَا الْخَمْرُ وَالْمَيْسِرُ وَالْأَنصَابُ وَالْأَزْلَامُ رِجْسٌ مِّنْ عَمَلِ الشَّيْطَانِ فَاجْتَنِبُوهُ﴾.
- **آداب الشرب:** التسمية، الشرب مصاً لا عباً، الشرب على ثلاث دفعات، الشرب جالساً، وعدم التنفس أو النفخ في الإناء.', 'الأشربة, آداب الشرب, تحريم الخمر والمخدرات, ما أسكر كثيره فقليله حرام, حفظ العقل', 1);


    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'اللباس وأحكامه في الإسلام', 'أن يتعرف الطالب على مقاصد اللباس (ستر العورة، الوقاية، والتجمل) ومحرماته.', '# اللباس والزينة

## مقاصد اللباس:
ستر العورة، الوقاية من الحر والبرد، والتجمل بلا إسراف ولا مخيلة.

## محرمات اللباس:
- لبس الحرير والذهب الطبيعي للرجال (وهما حلال لإناث الأمة).
- تشبه الرجال بالنساء وتشبه النساء بالرجال.
- لباس الشهرة والتفاخر والخيلاء.
- اللباس الكاشف أو الشفاف أو الواصف للعورة.', 3, true)
    RETURNING id INTO v_lesson_id;


    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'dress_code', 'عورة الرجل والمرأة', 'عورة الرجل ما بين السرة والركبة، والمرأة تستر جميع بدنها أمام الأجانب بالحجاب الساتر.', 1, true);


    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'الذهب والحرير', 'ما حكم لبس خاتم الذهب للرجل؟', 'حرام على الرجال، حلال للنساء؛ لقوله ﷺ عن الذهب والحرير: «إن هذين حرام على ذكور أمتي، حل لإناثهم».', 'لحفظ خشونة ورجولة المسلم.', 'easy', 1, true);


    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'ما حكم لبس الحرير الطبيعي والذهب لذكور أمة الإسلام؟', '["حرام على الرجال حل للإناث", "مباح للجميع", "واجب", "مستحب"]'::jsonb, '"حرام على الرجال حل للإناث"'::jsonb, 'حرم النبي ﷺ الحرير والذهب على رجال الأمة وأحلهما لنسائها.', 'easy', 1, true);


    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc2_id, v_lesson_id, 1, '# اللباس والزينة

## مقاصد اللباس:
ستر العورة، الوقاية من الحر والبرد، والتجمل بلا إسراف ولا مخيلة.

## محرمات اللباس:
- لبس الحرير والذهب الطبيعي للرجال (وهما حلال لإناث الأمة).
- تشبه الرجال بالنساء وتشبه النساء بالرجال.
- لباس الشهرة والتفاخر والخيلاء.
- اللباس الكاشف أو الشفاف أو الواصف للعورة.', 'أحكام اللباس, ستر العورة, تحريم الذهب والحرير للرجال, الحجاب, لباس الشهرة', 1);


    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'خِصَالُ الفِطْرَة', 'أن يحفظ الطالب خصال الفطرة الخمس ويتقن آداب النظافة الشخصية والطهارة.', '# سنن الفطرة والنظافة

عن أبي هريرة رضي الله عنه قال: قال رسول الله ﷺ: «الْفِطْرَةُ خَمْسٌ: الْخِتَانُ، وَالِاسْتِحْدَادُ، وَقَصُّ الشَّارِبِ، وَتَقْلِيمُ الْأَظْفَارِ، وَنَتْفُ الْإِبِطِ».
- **الختان:** طهارة للبدن ووقاية من الأمراض.
- **الاستحداد وحلق الإبط:** نظافة تمنع الروائح الكريهة وتكاثر البكتيريا.
- **تقليم الأظفار وقص الشارب:** مظهر لجمال المسلم ومنع تجمع الأوساخ تحت الأظافر.', 4, true)
    RETURNING id INTO v_lesson_id;


    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'fitrah', 'الإسلام دين النظافة', 'وقت النبي ﷺ ألا تترك هذه الخصال أكثر من أربعين ليلة حفاظاً على النظافة.', 1, true);


    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'تقليم الأظافر', 'ما الحكمة الصحية من تقليم الأظافر في سنن الفطرة؟', 'منع تراكم الأوساخ والجراثيم تحتها ونقلها للطعام والفم.', 'النظافة الشخصية مظهر إيماني وصحي.', 'easy', 1, true);


    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'كم عدد خصال الفطرة الأساسية المذكورة في الحديث الشريف الشهير؟', '["خمس خصال", "ثلاث خصال", "عشر خصال", "سبع خصال"]'::jsonb, '"خمس خصال"'::jsonb, '«الفطرة خمس: الختان، والاستحداد، وقص الشارب، وتقليم الأظفار، ونتف الإبط».', 'easy', 1, true);


    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc2_id, v_lesson_id, 1, '# سنن الفطرة والنظافة

عن أبي هريرة رضي الله عنه قال: قال رسول الله ﷺ: «الْفِطْرَةُ خَمْسٌ: الْخِتَانُ، وَالِاسْتِحْدَادُ، وَقَصُّ الشَّارِبِ، وَتَقْلِيمُ الْأَظْفَارِ، وَنَتْفُ الْإِبِطِ».
- **الختان:** طهارة للبدن ووقاية من الأمراض.
- **الاستحداد وحلق الإبط:** نظافة تمنع الروائح الكريهة وتكاثر البكتيريا.
- **تقليم الأظفار وقص الشارب:** مظهر لجمال المسلم ومنع تجمع الأوساخ تحت الأظافر.', 'خصال الفطرة, الختان, تقليم الأظفار, قص الشارب, النظافة الشخصية', 1);


    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'الأَيْمَان (أنواع اليمين وكفارتها)', 'أن يميز الطالب بين اليمين اللغو والمنعقدة والغموس، ويتعرف على كفارة اليمين.', '# أحكام الأيمان

## أنواع اليمين:
1. **يمين اللغو:** ما يجري على اللسان بلا قصد («لا والله، بلى والله»)، لا إثم فيها ولا كفارة.
2. **اليمين الغموس:** الحلف كذباً لأكل حق امرئ مسلم، وهي من كبائر الذنوب وتغمس صاحبها في النار، ولا كفارة لها إلا التوبة ورد الحقوق.
3. **اليمين المنعقدة:** الحلف بقصد ونية على فعل شيء أو تركه في المستقبل، وتلزم فيها الكفارة عند الحنث.

## كفارة اليمين المنعقدة:
مخيرة بين ثلاثة أمور: إطعام 10 مساكين، أو كسوتهم، أو تحرير رقبة. فإن عجز صام ثلاثة أيام.', 5, true)
    RETURNING id INTO v_lesson_id;


    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'oaths', 'ترتيب الكفارة', 'لا يجزئ الصيام إلا عند العجز التام عن الإطعام أو الكسوة.', 1, true);


    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'حكم يمين الغموس', 'لماذا سميت اليمين الكاذبة باليمين الغموس؟', 'لأنها تغمس صاحبها في الإثم في الدنيا وتغمسه في نار جهنم في الآخرة لعظم جرمها.', 'اقتطاع حق المسلم باليمين الكاذبة من أكبر الكبائر.', 'easy', 1, true);


    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'متى يجوز للمسلم صيام ثلاثة أيام كفارة ليمينه؟', '["عند العجز عن إطعام أو كسوة عشرة مساكين", "مباشرة حسب اختياره", "في كل الأحوال", "لا يجوز الصيام مطلقاً"]'::jsonb, '"عند العجز عن إطعام أو كسوة عشرة مساكين"'::jsonb, 'الصيام بدل عند العجز عن الإطعام أو الكسوة.', 'easy', 1, true);


    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc2_id, v_lesson_id, 1, '# أحكام الأيمان

## أنواع اليمين:
1. **يمين اللغو:** ما يجري على اللسان بلا قصد («لا والله، بلى والله»)، لا إثم فيها ولا كفارة.
2. **اليمين الغموس:** الحلف كذباً لأكل حق امرئ مسلم، وهي من كبائر الذنوب وتغمس صاحبها في النار، ولا كفارة لها إلا التوبة ورد الحقوق.
3. **اليمين المنعقدة:** الحلف بقصد ونية على فعل شيء أو تركه في المستقبل، وتلزم فيها الكفارة عند الحنث.

## كفارة اليمين المنعقدة:
مخيرة بين ثلاثة أمور: إطعام 10 مساكين، أو كسوتهم، أو تحرير رقبة. فإن عجز صام ثلاثة أيام.', 'الأيمان, يمين اللغو, اليمين المنعقدة, اليمين الغموس, كفارة اليمين, إطعام عشرة مساكين', 1);


    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'النَّذْر (أحكامه وشروطه)', 'أن يتعرف الطالب على حكم ابتداء النذر ووجوب الوفاء بنذر الطاعة وحرمة نذر المعصية.', '# أحكام النذر

## 1. ما هو النذر؟
إيجاب المكلف على نفسه شيئاً لم يفرضه الله عليه تعظيماً لله (مثل: «لله عليّ أن أصوم يوماً إن شفى الله مريضي»).

## 2. حكم ابتداء النذر:
مكروه؛ لقوله ﷺ: «إِنَّهُ لَا يَأْتِي بِخَيْرٍ، وَإِنَّمَا يُسْتَخْرَجُ بِهِ مِنَ البَخِيلِ».

## 3. الوفاء بالنذر:
- **نذر الطاعة:** واجب الوفاء به (كالصلاة والصدقة والصيام).
- **نذر المعصية:** محرم الوفاء به وتلزمه كفارة يمين (مثل من نذر قطيعة رحمه).', 6, true)
    RETURNING id INTO v_lesson_id;


    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'vows', 'الوفاء بنذر الطاعة', 'قال تعالى في مدح الأبرار: ﴿يوفون بالنذر ويخافون يوماً كان شره مستطيراً﴾.', 1, true);


    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'نذر المعصية', 'ما الحكم لو نذر شخص ألا يكلم أخاه أبداً؟', 'يحرم الوفاء بهذا النذر لأنه معصية وقطيعة رحم، وعليه كفارة يمين ويكلم أخاه.', '«لا وفاء لنذر في معصية الله».', 'easy', 1, true);


    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'ما حكم الوفاء بنذر المعصية كقطيعة الرحم أو الإضرار بالغير؟', '["محرم الوفاء به وتجب فيه كفارة يمين", "واجب الوفاء به", "مستحب", "مباح"]'::jsonb, '"محرم الوفاء به وتجب فيه كفارة يمين"'::jsonb, 'قال ﷺ: لا نذر في معصية وكفارته كفارة يمين.', 'easy', 1, true);


    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc2_id, v_lesson_id, 1, '# أحكام النذر

## 1. ما هو النذر؟
إيجاب المكلف على نفسه شيئاً لم يفرضه الله عليه تعظيماً لله (مثل: «لله عليّ أن أصوم يوماً إن شفى الله مريضي»).

## 2. حكم ابتداء النذر:
مكروه؛ لقوله ﷺ: «إِنَّهُ لَا يَأْتِي بِخَيْرٍ، وَإِنَّمَا يُسْتَخْرَجُ بِهِ مِنَ البَخِيلِ».

## 3. الوفاء بالنذر:
- **نذر الطاعة:** واجب الوفاء به (كالصلاة والصدقة والصيام).
- **نذر المعصية:** محرم الوفاء به وتلزمه كفارة يمين (مثل من نذر قطيعة رحمه).', 'النذر, نذر الطاعة, نذر المعصية, كفارة النذر, يستخرج به من البخيل', 1);


    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'اللُّقَطَةُ وَالضَّالَّة', 'أن يتقن الطالب أحكام التقاط المال الضائع ومدة تعريفه والفرق بين اللقطة وضالة الإبل.', '# أحكام اللقطة والضالة

- **اللقطة:** مال ضائع من صاحبه يجده غيره.
- **حكم أخذها:** مستحب لمن يثق بأمانته وقدرته على حفظها وإرجاعها.
- **تعريف اللقطة:** يجب تعريفها في مجامع الناس وأبواب المساجد ووسائل الإعلام مدة **سنة كاملة**.
- فإن جاء صاحبها ووصف علاماتها دفعها إليه، وإن لم يأتِ بعد سنة جاز لملتقطها الانتفاع بها مع ضمانها إذا حضر صاحبها.
- **ضالة الإبل:** تترك في الصحراء لأن معها حذاءها وسقاءها ترد الماء وتأكل الشجر حتى يلقاها ربها.', 7, true)
    RETURNING id INTO v_lesson_id;


    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'lost_property', 'أمانة المسلم', 'اللقطة التافهة (كالقلم والتمرة والريال) ينتفع بها ولا تحتاج تعريف سنة.', 1, true);


    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'ضالة الإبل', 'لماذا نهى النبي ﷺ عن أخذ ضالة الإبل في الصحراء؟', 'لأنها قادرة على حماية نفسها وترعى وتتحمل العطش حتى يجدها صاحبها، بخلاف الشاة الضعيفة.', '«معها حذاؤها وسقاؤها ترد الماء وتأكل الشجر».', 'easy', 1, true);


    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'كم المدة الشرعية الواجبة لتعريف اللقطة الثمينة في مجمع الناس؟', '["سنة كاملة", "أسبوع واحد", "ثلاثة أيام", "شهر واحد"]'::jsonb, '"سنة كاملة"'::jsonb, 'أمر النبي ﷺ بتعريف اللقطة سنة كاملة قبل التصرف فيها.', 'easy', 1, true);


    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc2_id, v_lesson_id, 1, '# أحكام اللقطة والضالة

- **اللقطة:** مال ضائع من صاحبه يجده غيره.
- **حكم أخذها:** مستحب لمن يثق بأمانته وقدرته على حفظها وإرجاعها.
- **تعريف اللقطة:** يجب تعريفها في مجامع الناس وأبواب المساجد ووسائل الإعلام مدة **سنة كاملة**.
- فإن جاء صاحبها ووصف علاماتها دفعها إليه، وإن لم يأتِ بعد سنة جاز لملتقطها الانتفاع بها مع ضمانها إذا حضر صاحبها.
- **ضالة الإبل:** تترك في الصحراء لأن معها حذاءها وسقاءها ترد الماء وتأكل الشجر حتى يلقاها ربها.', 'اللقطة, الضالة, تعريف اللقطة سنة, ضالة الإبل, الأمانة المالية', 1);


    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'الإِعَارَةُ وَالقَرْضُ الحَسَن', 'أن يتعرف الطالب على أحكام الإعارة والقرض الحسن وفضل إعانة المعسر وتيسير الديون.', '# الإعارة والقرض الحسن

## 1. الإعارة:
إباحة الانتفاع بشيء مباح مع بقاء عينه ورده لصاحبه (كإعارة كتاب أو أداة زراعية أو سيارة). وهي مستحبة؛ لقوله تعالى: ﴿وَتَعَاوَنُوا عَلَى الْبِرِّ وَالتَّقْوَىٰ﴾ وتذم الشريعة مانعي الماعون.

## 2. القرض الحسن:
دفع مال للمحتاج لينتفع به ثم يرد مثله دون أي زيادة مشروطة.
- **حكم الزيادة:** كل قرض جر نفعاً مشروطاً فهو **ربا صريح محرم**.
- **فضل إنظار المعسر:** من أنظر معسراً أو وضع عنه أظله الله في ظله يوم لا ظل إلا ظله.', 8, true)
    RETURNING id INTO v_lesson_id;


    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'loans', 'القرض الحسن عبادة', 'القرض الحسن عبادة عظيمة تفضل الصدقة لأن المستقرض لا يطلب إلا من حاجة.', 1, true);


    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'حكم الفائدة الربوية', 'ما حكم اشتراط المقرض استرداد 110 آلاف ريال مقابل إقراضه 100 ألف؟', 'ربا محرم ملعون آكله وموكله، لأن كل قرض جر نفعاً للمقرض فهو ربا.', 'القرض في الإسلام عقد إرفاق وإحسان لا عقد استغلال وتربح.', 'easy', 1, true);


    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'ما الحكم الشرعي لأي زيادة مشروطة في القرض مقابل الأجل؟', '["ربا صريح محرم", "أرباح تجارية جائزة", "هدية مستحبة", "مكروه فقط"]'::jsonb, '"ربا صريح محرم"'::jsonb, 'القاعدة الفقهية والإجماع: كل قرض جر نفعاً مشروطاً فهو ربا محرم.', 'easy', 1, true);


    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc2_id, v_lesson_id, 1, '# الإعارة والقرض الحسن

## 1. الإعارة:
إباحة الانتفاع بشيء مباح مع بقاء عينه ورده لصاحبه (كإعارة كتاب أو أداة زراعية أو سيارة). وهي مستحبة؛ لقوله تعالى: ﴿وَتَعَاوَنُوا عَلَى الْبِرِّ وَالتَّقْوَىٰ﴾ وتذم الشريعة مانعي الماعون.

## 2. القرض الحسن:
دفع مال للمحتاج لينتفع به ثم يرد مثله دون أي زيادة مشروطة.
- **حكم الزيادة:** كل قرض جر نفعاً مشروطاً فهو **ربا صريح محرم**.
- **فضل إنظار المعسر:** من أنظر معسراً أو وضع عنه أظله الله في ظله يوم لا ظل إلا ظله.', 'الإعارة, القرض الحسن, إنظار المعسر, الربا المحرم, التعاون على البر والتقوى, الماعون', 1);


    INSERT INTO units (part_id, title, description, sort_order, is_published)
    VALUES (v_part2_id, 'مجال السيرة النبوية العطرة (من الحديبية إلى الوفاة)', 'صلح الحديبية ومخاطبة العالم، غزوة مؤتة، فتح مكة، معركة حنين، تبوك، حجة الوداع ووفاة النبي ﷺ.', 4, true)
    RETURNING id INTO v_unit_id;


    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'صلح الحديبية ودروسه القيادية', 'أن يستخلص الطالب بعد النظر النبوي في صلح الحديبية وكيف مهد للفتوحات الكبرى.', '# صلح الحديبية وتداعياته

كان صلح الحديبية نقطة تحول كبرى في مسار الدولة الإسلامية، حيث انتزع اعتراف قريش بالدولة الإسلامية، وفتح الباب أمام القبائل لمخالطة المسلمين وسماع القرآن، فدخل في الإسلام عدد هائل من فرسان العرب وقادتهم كخالد بن الوليد وعمرو بن العاص.', 1, true)
    RETURNING id INTO v_lesson_id;


    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'peace_treaty', 'الفتح السياسي', 'الصلح هيأ للمسلمين التفرغ لبناء القوة الاقتصادية والعسكرية ونشر الدعوة في الآفاق.', 1, true);


    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'دخول القادة في الإسلام', 'اذكر اثنين من كبار قادة قريش أسلما بعد صلح الحديبية.', 'سيف الله المسلول خالد بن الوليد، والقائد عمرو بن العاص رضي الله عنهما.', 'أصبحا من أعظم قادة الفتوحات الإسلامية.', 'easy', 1, true);


    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'أي من القادة العسكريين العظماء أسلم بعد صلح الحديبية؟', '["خالد بن الوليد رضي الله عنه", "أبو جهل", "أمية بن خلف", "الوليد بن المغيرة"]'::jsonb, '"خالد بن الوليد رضي الله عنه"'::jsonb, 'أسلم خالد بن الوليد وعمرو بن العاص بعد صلح الحديبية.', 'easy', 1, true);


    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc2_id, v_lesson_id, 1, '# صلح الحديبية وتداعياته

كان صلح الحديبية نقطة تحول كبرى في مسار الدولة الإسلامية، حيث انتزع اعتراف قريش بالدولة الإسلامية، وفتح الباب أمام القبائل لمخالطة المسلمين وسماع القرآن، فدخل في الإسلام عدد هائل من فرسان العرب وقادتهم كخالد بن الوليد وعمرو بن العاص.', 'صلح الحديبية, خالد بن الوليد, عمرو بن العاص, الفتح المبين, انتشار الإسلام', 1);


    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'مخاطبة العالم بالدخول في الإسلام', 'أن يوضح الطالب حرص النبي ﷺ على تبليغ الرسالة لجميع شعوب وملوك الأرض بالسلام والمكاتبات.', '# سفراء النبي ﷺ إلى ملوك الأرض

أرسل النبي سفراءه يحملون رسائل الهداية إلى:
- دحية الكلبي إلى هرقل قيصر الروم.
- عبد الله بن حذافة السهمي إلى كسرى فارس.
- حاطب بن أبي بلتعة إلى المقوقس بمصر.
- عمرو بن أمية الضمري إلى النجاشي بالحبشة.
اتسم السفراء بالفصاحة والذكاء والتمثيل المشرف للدولة الإسلامية.', 2, true)
    RETURNING id INTO v_lesson_id;


    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'ambassadors', 'الدبلوماسية النبوية', 'كانت الرسائل تبدأ بـ: «بسم الله الرحمن الرحيم، من محمد عبد الله ورسوله إلى فلان... أسلم تسلم».', 1, true);


    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'رد المقوقس', 'ماذا كان رد حاكم مصر المقوقس على رسالة النبي ﷺ؟', 'أكرم السفير وأرسل هدايا للنبي بالقبول والاحترام ولم يسلم خوفاً على ملكه.', 'تقدير عظمة النبي ﷺ.', 'easy', 1, true);


    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'ما العبارة النبوية الجامعة التي ختم بها النبي ﷺ رسائله لملوك الروم والفرس؟', '["أسلم تسلم يؤتك الله أجرك مرتين", "الحرب بيننا", "أعطوني أموالكم", "لا أقبل صلحاً"]'::jsonb, '"أسلم تسلم يؤتك الله أجرك مرتين"'::jsonb, 'دعوة حكيمة تجمع بين مصلحة الدين والدنيا والسلام.', 'easy', 1, true);


    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc2_id, v_lesson_id, 1, '# سفراء النبي ﷺ إلى ملوك الأرض

أرسل النبي سفراءه يحملون رسائل الهداية إلى:
- دحية الكلبي إلى هرقل قيصر الروم.
- عبد الله بن حذافة السهمي إلى كسرى فارس.
- حاطب بن أبي بلتعة إلى المقوقس بمصر.
- عمرو بن أمية الضمري إلى النجاشي بالحبشة.
اتسم السفراء بالفصاحة والذكاء والتمثيل المشرف للدولة الإسلامية.', 'مخاطبة ملوك العالم, دحية الكلبي, أسلم تسلم, سفراء النبي, الدبلوماسية الإسلامية', 1);


    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'غزوة مؤتة (الجماد الأول 8 هـ)', 'أن يستعرض الطالب أسباب غزوة مؤتة وبطولات القادة الثلاثة وعبقرية خالد بن الوليد في الانسحاب التكتيكي.', '# غزوة مؤتة وملاحم البطولة

## 1. سبب الغزوة:
قتل مبعوث النبي الحارث بن عمير الأزدي على يد شرحبيل بن عمرو الغساني أمير بصرى التابع للروم، وقتل الرسل والرسل لا تقتل إعلان حرب.

## 2. معركة غير متكافئة وبطولات خارقة:
سار جيش المسلمين (3,000 مقاتل) لمواجهة تحالف الروم والغساسنة (200,000 مقاتل) في مؤتة جنوب الأردن.
- استشهد القادة الثلاثة تباعاً: زيد بن حارثة، ثم جعفر بن أبي طالب (ذو الجناحين)، ثم عبد الله بن رواحة.

## 3. عبقرية سيف الله المسلول خالد بن الوليد:
أجمع المسلمون على تسليم الراية لخالد بن الوليد، فأعاد تنظيم الجيش، وغير الميمنة ميسرة والمقدمة ساقة، وأثار الغبار ليوهم الروم بوصول إمدادات، ثم انسحب بجيشه سالماً بأقل الخسائر، فسماه النبي **سيف الله المسلول**.', 3, true)
    RETURNING id INTO v_lesson_id;


    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'battle_mutah', 'مؤتة أول لقاء مع الروم', 'أظهرت مؤتة صمود العقيدة الإسلامية أمام أعتى إمبراطوريات العصر القديم.', 1, true);


    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'جعفر الطيار', 'لماذا لقب الصحابي الجليل جعفر بن أبي طالب بـ (الطيار) أو (ذي الجناحين)؟', 'لأنه قطعت يمناه وهو يرفع الراية، فأخذها بشماله فقطعت شماله، فاحتضن الراية بعضديه حتى استشهد، فأبدله الله بجناحين يطير بهما في الجنة.', 'تضحية بطولية خالدة.', 'easy', 1, true);


    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'كم كان عدد جيش المسلمين مقابل 200 ألف من الروم في معركة مؤتة؟', '["3,000 مقاتل", "10,000 مقاتل", "30,000 مقاتل", "1,000 مقاتل"]'::jsonb, '"3,000 مقاتل"'::jsonb, 'كانت معركة بطولية صمد فيها 3 آلاف أمام مائتي ألف.', 'easy', 1, true);


    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc2_id, v_lesson_id, 1, '# غزوة مؤتة وملاحم البطولة

## 1. سبب الغزوة:
قتل مبعوث النبي الحارث بن عمير الأزدي على يد شرحبيل بن عمرو الغساني أمير بصرى التابع للروم، وقتل الرسل والرسل لا تقتل إعلان حرب.

## 2. معركة غير متكافئة وبطولات خارقة:
سار جيش المسلمين (3,000 مقاتل) لمواجهة تحالف الروم والغساسنة (200,000 مقاتل) في مؤتة جنوب الأردن.
- استشهد القادة الثلاثة تباعاً: زيد بن حارثة، ثم جعفر بن أبي طالب (ذو الجناحين)، ثم عبد الله بن رواحة.

## 3. عبقرية سيف الله المسلول خالد بن الوليد:
أجمع المسلمون على تسليم الراية لخالد بن الوليد، فأعاد تنظيم الجيش، وغير الميمنة ميسرة والمقدمة ساقة، وأثار الغبار ليوهم الروم بوصول إمدادات، ثم انسحب بجيشه سالماً بأقل الخسائر، فسماه النبي **سيف الله المسلول**.', 'غزوة مؤتة, 8 هـ, زيد بن حارثة, جعفر الطيار, عبد الله بن رواحة, خالد بن الوليد سيف الله', 1);


    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'فتح مكة الأعظم (رمضان 8 هـ)', 'أن يستخلص الطالب أسباب فتح مكة ومبدأ العفو النبوي الشامل وتطهير الكعبة من الأوثان.', '# فتح مكة الأعظم (رمضان 8 هـ)

- **السبب:** نكثت قريش صلح الحديبية بإعانة بني بكر على خزاعة حلفاء المسلمين.
- **الزحف المقدس:** دخل النبي مكة بـ 10,000 مقاتل فاتحاً متواضعاً مطأطئ الرأس على راحلته شاكراً لربه.
- **تطهير الكعبة:** كسر 360 صنماً حول الكعبة وهو يتلو: ﴿جَاءَ الْحَقُّ وَزَهَقَ الْبَاطِلُ ۚ إِنَّ الْبَاطِلَ كَانَ زَهُوقًا﴾.
- **العفو النبوي الخالد:** «اذهبوا فأنتم الطلقاء».', 4, true)
    RETURNING id INTO v_lesson_id;


    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'fath_makkah', 'يوم المرحمة', 'قال سعد بن عبادة: اليوم يوم الملحمة، فقال النبي ﷺ: «بل اليوم يوم المرحمة، اليوم يعظم الله الكعبة».', 1, true);


    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'العفو عند المقدرة', 'ماذا قال أهل مكة للنبي ﷺ حين قال لهم: «ما ترون أني فاعل بكم؟»؟', 'قالوا: خيراً، أخ كريم وابن أخ كريم. فقال: «لا تثريب عليكم اليوم، اذهبوا فأنتم الطلقاء».', 'أعظم عفو سياسي وإنساني في التاريخ.', 'easy', 1, true);


    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'في أي سنة هجرية تم فتح مكة المكرمة وتطهير البيت الحرام من الأصنام؟', '["السنة الثامنة للهجرة (8 هـ)", "السنة التاسعة للهجرة", "السنة العاشرة للهجرة", "السنة الثانية للهجرة"]'::jsonb, '"السنة الثامنة للهجرة (8 هـ)"'::jsonb, 'تم فتح مكة في شهر رمضان المبارك من السنة الثامنة للهجرة.', 'easy', 1, true);


    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc2_id, v_lesson_id, 1, '# فتح مكة الأعظم (رمضان 8 هـ)

- **السبب:** نكثت قريش صلح الحديبية بإعانة بني بكر على خزاعة حلفاء المسلمين.
- **الزحف المقدس:** دخل النبي مكة بـ 10,000 مقاتل فاتحاً متواضعاً مطأطئ الرأس على راحلته شاكراً لربه.
- **تطهير الكعبة:** كسر 360 صنماً حول الكعبة وهو يتلو: ﴿جَاءَ الْحَقُّ وَزَهَقَ الْبَاطِلُ ۚ إِنَّ الْبَاطِلَ كَانَ زَهُوقًا﴾.
- **العفو النبوي الخالد:** «اذهبوا فأنتم الطلقاء».', 'فتح مكة, رمضان 8 هـ, اذهبوا فأنتم الطلقاء, تطهير الكعبة, اليوم يوم المرحمة', 1);


    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'معركة حُـنَـيْـن (شوال 8 هـ) وأثر الغرور بالكثرة', 'أن يستخلص الطالب درس معركة حنين بأن النصر من عند الله وحده وليس بكثرة العدد والعتاد.', '# معركة حنين والدرس الإيماني الخالد

## 1. سبب المعركة:
اجتمعت قبائل هوازن وثقيف بقيادة مالك بن عوف لحرب المسلمين بعد فتح مكة.

## 2. درس الغرور بالكثرة:
خرج المسلمون في جيش عرمرم قوامه 12,000 مقاتل، فقال بعضهم: «لن نغلب اليوم من قلة»، فكمن لهم العدو في مضائق وادي حنين وأمطروهم بالسهام فانكشفت مقدمة الجيش وتراجعوا.

## 3. ثبات النبي وتغير الموقف:
ثبت رسول الله ﷺ على بغلته كالطود ونادى بشجاعة: «أَنَا النَّبِيُّ لَا كَذِبْ، أَنَا ابْنُ عَبْدِ الْمُطَّلِبْ»، وأمر العباس فنادى أصحاب الشجرة، فعادوا كالبطال وانقلبت الهزيمة نصراً مؤزراً: ﴿وَيَوْمَ حُنَيْنٍ ۙ إِذْ أَعْجَبَتْكُمْ كَثْرَتُكُمْ فَلَمْ تُغْنِ عَنكُمْ شَيْئًا﴾.', 5, true)
    RETURNING id INTO v_lesson_id;


    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'hunayn_lesson', 'النصر من عند الله', 'الكثرة العددية دون توكل ويقين قد تكون سبباً للغرور والانتكاسة.', 1, true);


    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'نداء الثبات', 'ماذا كان ينادي النبي ﷺ يوم حنين حين انكشف الجيش؟', '«أنا النبي لا كذب، أنا ابن عبد المطلب»، معلناً شجاعته وصدق رسالته.', 'ثبات القائد يقلب موازين المعركة.', 'easy', 1, true);


    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'ما الدرس القرآني الكبير الذي علمته معركة حنين للمسلمين؟', '["أن النصر من عند الله بالتوكل والطاعة وليس بمجرد الكثرة العددية", "أن الكثرة دائماً تغلب", "ترك الأسلحة", "الاعتماد على القوة فقط"]'::jsonb, '"أن النصر من عند الله بالتوكل والطاعة وليس بمجرد الكثرة العددية"'::jsonb, '﴿إذ أعجبتكم كثرتكم فلم تغن عنكم شيئاً﴾.', 'easy', 1, true);


    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc2_id, v_lesson_id, 1, '# معركة حنين والدرس الإيماني الخالد

## 1. سبب المعركة:
اجتمعت قبائل هوازن وثقيف بقيادة مالك بن عوف لحرب المسلمين بعد فتح مكة.

## 2. درس الغرور بالكثرة:
خرج المسلمون في جيش عرمرم قوامه 12,000 مقاتل، فقال بعضهم: «لن نغلب اليوم من قلة»، فكمن لهم العدو في مضائق وادي حنين وأمطروهم بالسهام فانكشفت مقدمة الجيش وتراجعوا.

## 3. ثبات النبي وتغير الموقف:
ثبت رسول الله ﷺ على بغلته كالطود ونادى بشجاعة: «أَنَا النَّبِيُّ لَا كَذِبْ، أَنَا ابْنُ عَبْدِ الْمُطَّلِبْ»، وأمر العباس فنادى أصحاب الشجرة، فعادوا كالبطال وانقلبت الهزيمة نصراً مؤزراً: ﴿وَيَوْمَ حُنَيْنٍ ۙ إِذْ أَعْجَبَتْكُمْ كَثْرَتُكُمْ فَلَمْ تُغْنِ عَنكُمْ شَيْئًا﴾.', 'معركة حنين, شوال 8 هـ, هوازن وثقيف, أنا النبي لا كذب, إعجاب الكثرة', 1);


    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'غزوة تبوك (جيش العسرة - رجب 9 هـ)', 'أن يتعرف الطالب على تضحيات الصحابة في تجهيز جيش العسرة وموقف المنافقين وثبات المؤمنين.', '# غزوة تبوك (جيش العسرة)

## 1. الظروف الصعبة:
وقعت في شدة الحر وبُعد الشقة وجدب الأرض في مواجهة الإمبراطورية البيزنطية الرومانية التي حشدت قواتها على حدود الشام.

## 2. الإنفاق والتضحية الإيمانية:
- جهز عثمان بن عفان ثلث الجيش بماله وإبله وخيله حتى قال النبي: «ما ضر عثمان ما عمل بعد اليوم».
- تصدق أبو بكر بكل ماله، وتصدق عمر بنصف ماله، وتصدق فقراء المسلمين بجهدهم فسموا «البكائين».

## 3. النتيجة:
سار النبي في 30,000 مقاتل إلى تبوك، فألقى الله الرعب في قلوب الروم وتفرقوا، وعاد الجيش منصورا مهاب الجانب دون قتال.', 6, true)
    RETURNING id INTO v_lesson_id;


    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'tabuk', 'ابتلاء الصدق', 'ميزت غزوة تبوك المؤمنين الصادقين عن المنافقين المرجفين الذين اعتذروا وتخلفوا.', 1, true);


    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'إنفاق عثمان رضي الله عنه', 'ماذا قال النبي ﷺ حين جهز عثمان بن عفان جيش العسرة؟', '«ما ضر عثمان ما عمل بعد اليوم»، ودعا له بالبركة.', 'بذل المال في ساعات الضيق من أعظم أعمال البر.', 'easy', 1, true);


    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'بماذا سمي جيش المسلمين الذي خرج إلى غزوة تبوك لشدة الحر وقلة الزاد؟', '["جيش العسرة", "جيش اليرموك", "جيش الفتح", "جيش القادسية"]'::jsonb, '"جيش العسرة"'::jsonb, 'سمي بجيش العسرة لشدة الظروف المادية والحر الشديد وبعد المسافة.', 'easy', 1, true);


    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc2_id, v_lesson_id, 1, '# غزوة تبوك (جيش العسرة)

## 1. الظروف الصعبة:
وقعت في شدة الحر وبُعد الشقة وجدب الأرض في مواجهة الإمبراطورية البيزنطية الرومانية التي حشدت قواتها على حدود الشام.

## 2. الإنفاق والتضحية الإيمانية:
- جهز عثمان بن عفان ثلث الجيش بماله وإبله وخيله حتى قال النبي: «ما ضر عثمان ما عمل بعد اليوم».
- تصدق أبو بكر بكل ماله، وتصدق عمر بنصف ماله، وتصدق فقراء المسلمين بجهدهم فسموا «البكائين».

## 3. النتيجة:
سار النبي في 30,000 مقاتل إلى تبوك، فألقى الله الرعب في قلوب الروم وتفرقوا، وعاد الجيش منصورا مهاب الجانب دون قتال.', 'غزوة تبوك, جيش العسرة, عثمان بن عفان, البكاؤون, 9 هـ, الروم', 1);


    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'حجة الوداع وإعلان حقوق الإنسان (10 هـ)', 'أن يستوعب الطالب وصايا النبي ﷺ الخالدة في خطبة حجة الوداع حول حقوق المرأة وحرمة الدماء والمساواة.', '# حجة الوداع وميثاق حقوق الإنسان

حج النبي ﷺ في السنة العاشرة للهجرة ومعه أكثر من مائة ألف من المسلمين، وخطب فيهم خطبة الوداع في صعيد عرفات الطاهر:

## بنود الميثاق النبوي الخالد:
1. **حرمة الدماء والأموال والأعراض:** «إِنَّ دِمَاءَكُمْ وَأَمْوَالَكُمْ وَأَعْرَاضَكُمْ عَلَيْكُمْ حَرَامٌ كَحُرْمَةِ يَوْمِكُمْ هَذَا فِي شَهْرِكُمْ هَذَا فِي بَلَدِكُمْ هَذَا».
2. **المساواة ونبذ العنصرية:** «لَا فَضْلَ لِعَرَبِيٍّ عَلَى أَعْجَمِيٍّ، وَلَا لِعَجَمِيٍّ عَلَى عَرَبِيٍّ، وَلَا لِأَحْمَرَ عَلَى أَسْوَدَ، إِلَّا بِالتَّقْوَى».
3. **حقوق المرأة ورعايتها:** «اسْتَوْصُوا بِالنِّسَاءِ خَيْرًا».
4. **إسقاط الربا وثارات الجاهلية.**
5. **الاعتصام بالثقلين:** كتاب الله وسنته وعترته أهل بيته.
ونزل قوله تعالى: ﴿الْيَوْمَ أَكْمَلْتُ لَكُمْ دِينَكُمْ وَأَتْمَمْتُ عَلَيْكُمْ نِعْمَتِي وَرَضِيتُ لَكُمُ الْإِسْلَامَ دِينًا﴾.', 7, true)
    RETURNING id INTO v_lesson_id;


    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'human_rights', 'ميثاق الإنسانية', 'سبقت خطبة الوداع جميع مواثيق حقوق الإنسان العالمية بأربعة عشر قرناً في تقرير المساواة والكرامة.', 1, true);


    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'مبدأ المساواة', 'ما هو الميزان الوحيد للتفاضل بين البشر في خطبة حجة الوداع؟', 'التقوى والعمل الصالح؛ فلا فضل لعربي على عجمي ولا لأبيض على أسود إلا بالتقوى.', 'إلغاء التفاخر بالأحساب والألوان.', 'easy', 1, true);


    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'ما الآية الكريمة العظيمة التي نزلت على النبي ﷺ يوم عرفة في حجة الوداع؟', '["اليوم أكملت لكم دينكم وأتممت عليكم نعمتي", "إنا فتحنا لك فتحاً مبيناً", "إذا جاء نصر الله والفتح", "قل هو الله أحد"]'::jsonb, '"اليوم أكملت لكم دينكم وأتممت عليكم نعمتي"'::jsonb, 'إيذان بتمام الدين واستقرار الشريعة.', 'easy', 1, true);


    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc2_id, v_lesson_id, 1, '# حجة الوداع وميثاق حقوق الإنسان

حج النبي ﷺ في السنة العاشرة للهجرة ومعه أكثر من مائة ألف من المسلمين، وخطب فيهم خطبة الوداع في صعيد عرفات الطاهر:

## بنود الميثاق النبوي الخالد:
1. **حرمة الدماء والأموال والأعراض:** «إِنَّ دِمَاءَكُمْ وَأَمْوَالَكُمْ وَأَعْرَاضَكُمْ عَلَيْكُمْ حَرَامٌ كَحُرْمَةِ يَوْمِكُمْ هَذَا فِي شَهْرِكُمْ هَذَا فِي بَلَدِكُمْ هَذَا».
2. **المساواة ونبذ العنصرية:** «لَا فَضْلَ لِعَرَبِيٍّ عَلَى أَعْجَمِيٍّ، وَلَا لِعَجَمِيٍّ عَلَى عَرَبِيٍّ، وَلَا لِأَحْمَرَ عَلَى أَسْوَدَ، إِلَّا بِالتَّقْوَى».
3. **حقوق المرأة ورعايتها:** «اسْتَوْصُوا بِالنِّسَاءِ خَيْرًا».
4. **إسقاط الربا وثارات الجاهلية.**
5. **الاعتصام بالثقلين:** كتاب الله وسنته وعترته أهل بيته.
ونزل قوله تعالى: ﴿الْيَوْمَ أَكْمَلْتُ لَكُمْ دِينَكُمْ وَأَتْمَمْتُ عَلَيْكُمْ نِعْمَتِي وَرَضِيتُ لَكُمُ الْإِسْلَامَ دِينًا﴾.', 'حجة الوداع, خطبة عرفات, اليوم أكملت لكم دينكم, استوصوا بالنساء خيرا, المساواة والتقوى, 10 هـ', 1);


    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'مرض الرسول (ﷺ) وانتقاله إلى الرفيق الأعلى (11 هـ)', 'أن يستخلص الطالب وصايا النبي الأخيرة، وثبات أبي بكر والصحابة واستمرار مسيرة الإسلام.', '# وفاة الرسول ﷺ وانتقاله إلى الرفيق الأعلى

## 1. وصايا اللحظات الأخيرة:
في أواخر صفر سنة 11 هـ مرض النبي ﷺ، وكانت آخر وصاياه لأمته: «الصَّلَاةَ الصَّلَاةَ وَمَا مَلَكَتْ أَيْمَانُكُمْ»، والتمسك بالقرآن.

## 2. الانتقال إلى الرفيق الأعلى (12 ربيع الأول 11 هـ):
فاضت روحه الطاهرة وهو يقول: «بَلِ الرَّفِيقَ الأَعْلَى، مَعَ الَّذِينَ أَنْعَمَ اللَّهُ عَلَيْهِمْ». وكان أعظم يوم حزن مر على المسلمين.

## 3. ثبات الصديق أبي بكر رضي الله عنه:
خطب في الناس قائلاً بحكمة ورسوخ:
«أَلَا مَنْ كَانَ يَعْبُدُ مُحَمَّدًا فَإِنَّ مُحَمَّدًا قَدْ مَاتَ، وَمَنْ كَانَ يَعْبُدُ اللَّهَ فَإِنَّ اللَّهَ حَيٌّ لَا يَمُوتُ»، وتلا: ﴿وَمَا مُحَمَّدٌ إِلَّا رَسُولٌ قَدْ خَلَتْ مِن قَبْلِهِ الرُّسُلُ ۚ أَفَإِن مَّاتَ أَوْ قُتِلَ انقَلَبْتُمْ عَلَىٰ أَعْقَابِكُمْ﴾، فثبت الله به الأمة لمواصلة حمل الراية.', 8, true)
    RETURNING id INTO v_lesson_id;


    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'wafat', 'خلود الرسالة', 'مات النبي ﷺ وبقيت رسالته وشريعته خالدة إلى قيام الساعة.', 1, true);


    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'موقف الصديق', 'ماذا قال أبو بكر الصديق رضي الله عنه لتثبيت الصحابة بعد وفاة النبي ﷺ؟', '«من كان يعبد محمداً فإن محمداً قد مات، ومن كان يعبد الله فإن الله حي لا يموت».', 'ربط القلوب بالحي الذي لا يموت.', 'easy', 1, true);


    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'ما هي الوصية العظيمة التي كررها النبي ﷺ في أنفاسه الأخيرة وحذر من تضييعها؟', '["الصلاة الصلاة وما ملكت أيمانكم", "جمع الأموال", "بناء القصور", "التجارة"]'::jsonb, '"الصلاة الصلاة وما ملكت أيمانكم"'::jsonb, 'تأكيد على عمود الدين وحقوق الضعفاء والمماليك.', 'easy', 1, true);


    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc2_id, v_lesson_id, 1, '# وفاة الرسول ﷺ وانتقاله إلى الرفيق الأعلى

## 1. وصايا اللحظات الأخيرة:
في أواخر صفر سنة 11 هـ مرض النبي ﷺ، وكانت آخر وصاياه لأمته: «الصَّلَاةَ الصَّلَاةَ وَمَا مَلَكَتْ أَيْمَانُكُمْ»، والتمسك بالقرآن.

## 2. الانتقال إلى الرفيق الأعلى (12 ربيع الأول 11 هـ):
فاضت روحه الطاهرة وهو يقول: «بَلِ الرَّفِيقَ الأَعْلَى، مَعَ الَّذِينَ أَنْعَمَ اللَّهُ عَلَيْهِمْ». وكان أعظم يوم حزن مر على المسلمين.

## 3. ثبات الصديق أبي بكر رضي الله عنه:
خطب في الناس قائلاً بحكمة ورسوخ:
«أَلَا مَنْ كَانَ يَعْبُدُ مُحَمَّدًا فَإِنَّ مُحَمَّدًا قَدْ مَاتَ، وَمَنْ كَانَ يَعْبُدُ اللَّهَ فَإِنَّ اللَّهَ حَيٌّ لَا يَمُوتُ»، وتلا: ﴿وَمَا مُحَمَّدٌ إِلَّا رَسُولٌ قَدْ خَلَتْ مِن قَبْلِهِ الرُّسُلُ ۚ أَفَإِن مَّاتَ أَوْ قُتِلَ انقَلَبْتُمْ عَلَىٰ أَعْقَابِكُمْ﴾، فثبت الله به الأمة لمواصلة حمل الراية.', 'وفاة النبي, 11 هـ, الصلاة وما ملكت أيمانكم, بل الرفيق الأعلى, ثبات أبي بكر', 1);


    RAISE NOTICE 'Islamic Education completed: Part 1 (26 lessons) + Part 2 (31 lessons) = 57 lessons successfully populated.';
END $$;
