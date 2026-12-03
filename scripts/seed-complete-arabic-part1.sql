-- ===========================================================================
-- Complete 36 Official Ministry Lessons for Arabic Language - Part 1 (Grade 9)
-- 12 Units across Reading, Texts, Grammar, Morphology, and Dictation
-- Matching official textbook: كتب_الصف_التاسع/arabic_9_1.pdf
-- ===========================================================================
\encoding UTF8

DO $$
DECLARE
    v_grade_id integer;
    v_subj_id integer;
    v_gs_id integer;
    v_part1_id integer;
    v_doc1_id integer;
    v_unit_id integer;
    v_lesson_id integer;
BEGIN
    SELECT id INTO v_grade_id FROM grades WHERE sort_order = 9;
    IF v_grade_id IS NULL THEN
        RAISE EXCEPTION 'Grade 9 not found in grades table.';
    END IF;

    SELECT id INTO v_subj_id FROM subjects WHERE code = 'arabic';
    IF v_subj_id IS NULL THEN
        RAISE EXCEPTION 'Subject arabic not found in subjects table.';
    END IF;

    INSERT INTO grade_subjects (grade_id, subject_id)
    VALUES (v_grade_id, v_subj_id)
    ON CONFLICT (grade_id, subject_id) DO UPDATE SET grade_id = EXCLUDED.grade_id
    RETURNING id INTO v_gs_id;

    -- Part 1
    INSERT INTO parts (grade_subject_id, part_number, title)
    VALUES (v_gs_id, 1, 'اللغة العربية - الجزء الأول')
    ON CONFLICT (grade_subject_id, part_number) DO UPDATE SET title = EXCLUDED.title
    RETURNING id INTO v_part1_id;

    -- Document Part 1
    SELECT id INTO v_doc1_id FROM curriculum_documents WHERE file_url = 'كتب_الصف_التاسع/arabic_9_1.pdf' AND part_id = v_part1_id;
    IF v_doc1_id IS NULL THEN
        INSERT INTO curriculum_documents (grade_id, subject_id, part_id, title, file_url, processed)
        VALUES (v_grade_id, v_subj_id, v_part1_id, 'كتاب اللغة العربية - الجزء الأول', 'كتب_الصف_التاسع/arabic_9_1.pdf', true)
        RETURNING id INTO v_doc1_id;
    ELSE
        UPDATE curriculum_documents SET title = 'كتاب اللغة العربية - الجزء الأول', processed = true WHERE id = v_doc1_id;
    END IF;

    -- Clean old units and chunks for Part 1 cleanly
    DELETE FROM curriculum_chunks WHERE document_id = v_doc1_id;
    DELETE FROM units WHERE part_id = v_part1_id;


    INSERT INTO units (part_id, title, description, sort_order, is_published)
    VALUES (v_part1_id, 'الوحدة الأولى: القرآن كتاب هداية', 'نص عباد الرحمن، وتطبيقات نحوية شاملة على المعرب والمبني، وتطبيقات إملائية عامة.', 1, true)
    RETURNING id INTO v_unit_id;


    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'عباد الرحمن (نصوص وتذوق)', 'أن يحلل الطالب صفات عباد الرحمن الواردة في سورة الفرقان ويستنبط القيم والأخلاق الإيمانية ومظاهر الجمال الأدبي.', '# نص عباد الرحمن (نصوص وتذوق بلاغي)

## صفات عباد الرحمن في الآيات الكريمة:
1. **التواضع والسكينة:** ﴿يمشون على الأرض هوناً﴾، لا كبر ولا غطرسة.
2. **الحلم ومقابلة الإساءة بالإحسان:** ﴿وإذا خاطبهم الجاهلون قالوا سلاماً﴾.
3. **التهجد وإخلاص العبادة:** ﴿والذين يبيتون لربهم سجداً وقياماً﴾.
4. **الخوف من عذاب جهنم:** ﴿ربنا اصرف عنا عذاب جهنم إن عذابها كان غراماً﴾.
5. **الاعتدال في الإنفاق:** ﴿والذين إذا أنفقوا لم يسرفوا ولم يقتروا وكان بين ذلك قواماً﴾.
6. **اجتناب الكبائر والجرائم:** نفي الشرك بالله، وصيانة النفس المعصومة، والابتعاد عن الزنا، واجتناب شهادة الزور.', 1, true)
    RETURNING id INTO v_lesson_id;


    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'literary_analysis', 'الجماليات البلاغية', '(لم يسرفوا ولم يقتروا) بينهما تضاد (طباق) يبرز قيمة التوازن والاعتدال.', 1, true);


    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'معنى القوام', 'ما معنى قوله تعالى: ﴿وكان بين ذلك قواماً﴾؟', 'قواماً أي وسطاً وعدلاً بين الإسراف والتقتير.', 'المنهج الإسلامي قائم على التوازن في كل شؤون الحياة.', 'easy', 1, true);


    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'ما العلاقة البلاغية بين كلمتي (يسرفوا) و(يقتروا) في الآيات الكريمة؟', '["طباق إيجاب يوضح المعنى ويؤكده", "ترادف", "جناس تام", "سجع"]'::jsonb, '"طباق إيجاب يوضح المعنى ويؤكده"'::jsonb, 'الإسراف ضد التقتير (البخل)، والطباق يبرز فضل الوسطية.', 'easy', 1, true);


    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc1_id, v_lesson_id, 1, '# نص عباد الرحمن (نصوص وتذوق بلاغي)

## صفات عباد الرحمن في الآيات الكريمة:
1. **التواضع والسكينة:** ﴿يمشون على الأرض هوناً﴾، لا كبر ولا غطرسة.
2. **الحلم ومقابلة الإساءة بالإحسان:** ﴿وإذا خاطبهم الجاهلون قالوا سلاماً﴾.
3. **التهجد وإخلاص العبادة:** ﴿والذين يبيتون لربهم سجداً وقياماً﴾.
4. **الخوف من عذاب جهنم:** ﴿ربنا اصرف عنا عذاب جهنم إن عذابها كان غراماً﴾.
5. **الاعتدال في الإنفاق:** ﴿والذين إذا أنفقوا لم يسرفوا ولم يقتروا وكان بين ذلك قواماً﴾.
6. **اجتناب الكبائر والجرائم:** نفي الشرك بالله، وصيانة النفس المعصومة، والابتعاد عن الزنا، واجتناب شهادة الزور.', 'عباد الرحمن, سورة الفرقان, يمشون على الأرض هونا, لم يسرفوا ولم يقتروا, طباق', 1);


    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'النحو والصرف: تطبيقات عامة على الإعراب والبناء', 'أن يميز الطالب بين الكلمات المعربة والمبنية في اللغة العربية وعلامات الإعراب الأصلية والفرعية.', '# مراجعة عامة: الإعراب والبناء

## 1. المعرب والمبني:
- **المعرب:** ما يتغير آخره بتغير موقعه الإعرابي في الجملة (مثل: زيدٌ، زيداً، زيدٍ).
- **المبني:** ما يلزم آخره حالة واحدة مهما تغير موقعه الإعرابي (مثل: هؤلاءِ، الذي، حيثُ).

## 2. المبنيات من الأسماء:
الضمائر كلها، وأسماء الإشارة (ما عدا هذان وهاتان)، والأسماء الموصولة (ما عدا اللذان واللتان)، وأسماء الاستفهام والشرط، وبعض الظروف (حيث، أمس، الآن).', 2, true)
    RETURNING id INTO v_lesson_id;


    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'grammar_rule', 'قاعدة البناء', 'البناء أصل في الحروف والأفعال، والفرع في الأسماء.', 1, true);


    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'إعراب اسم الإشارة', 'أعرب كلمة (هذا) في جملة: «هذا طالبٌ مجتهدٌ».', 'اسم إشارة مبني على السكون في محل رفع مبتدأ.', 'أسماء الإشارة تلزم حركة البناء وتعرب بحسب موقعها في محل.', 'easy', 1, true);


    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'أي من الأسماء التالية يعتبر اسماً مبنياً؟', '["هؤلاء", "زيد", "الكتاب", "العلم"]'::jsonb, '"هؤلاء"'::jsonb, 'هؤلاء اسم إشارة مبني على الكسر دائماً.', 'easy', 1, true);


    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc1_id, v_lesson_id, 1, '# مراجعة عامة: الإعراب والبناء

## 1. المعرب والمبني:
- **المعرب:** ما يتغير آخره بتغير موقعه الإعرابي في الجملة (مثل: زيدٌ، زيداً، زيدٍ).
- **المبني:** ما يلزم آخره حالة واحدة مهما تغير موقعه الإعرابي (مثل: هؤلاءِ، الذي، حيثُ).

## 2. المبنيات من الأسماء:
الضمائر كلها، وأسماء الإشارة (ما عدا هذان وهاتان)، والأسماء الموصولة (ما عدا اللذان واللتان)، وأسماء الاستفهام والشرط، وبعض الظروف (حيث، أمس، الآن).', 'النحو والصرف, المعرب والمبني, أسماء الإشارة, الضمائر, علامات الإعراب', 1);


    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'الإملاء: تطبيقات عامة ومراجعة إملائية', 'أن يتقن الطالب مهارات كتابة الهمزات والألف الفارقة وعلامات الترقيم الأساسية.', '# مراجعة إملائية شاملة

## 1. همزتا الوصل والقطع:
- **همزة الوصل:** تثبت ابتداءً وتسقط وصلاً (اكتب، ابن، امرؤ، الـ التعريف).
- **همزة القطع:** تثبت نطقاً ورسماً دائماً (أخذ، إكرام، أحسن).

## 2. الألف الفارقة:
تزاد بعد واو الجماعة المتصلة بالأفعال للتفريق بينها وبين واو الجمع وواو العلة (درسوا، لم يهملوا).', 3, true)
    RETURNING id INTO v_lesson_id;


    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'dictation_rule', 'ضابط الهمزة', 'ضع حرف الواو أو الفاء قبل الكلمة؛ فإن نطقت الهمزة فهي قطع (وأقبل)، وإن سقطت فهي وصل (وانطلق).', 1, true);


    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'الألف الفارقة', 'بين الخطأ في كتابة: «مهندسوا المشروع مخلصون».', 'الخطأ إضافة الألف بعد الواو؛ لأن واو جمع المذكر السالم لا تلحقها الألف الفارقة، والصواب: «مهندسو المشروع».', 'الألف الفارقة تلحق واو الجماعة في الأفعال فقط.', 'medium', 1, true);


    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'في أي كلمة من الكلمات التالية تعتبر الهمزة همزة وصل؟', '["استغفر", "أكرم", "إيمان", "أحمد"]'::jsonb, '"استغفر"'::jsonb, 'ماضي الفعل السداسي همزته همزة وصل دائماً.', 'easy', 1, true);


    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc1_id, v_lesson_id, 1, '# مراجعة إملائية شاملة

## 1. همزتا الوصل والقطع:
- **همزة الوصل:** تثبت ابتداءً وتسقط وصلاً (اكتب، ابن، امرؤ، الـ التعريف).
- **همزة القطع:** تثبت نطقاً ورسماً دائماً (أخذ، إكرام، أحسن).

## 2. الألف الفارقة:
تزاد بعد واو الجماعة المتصلة بالأفعال للتفريق بينها وبين واو الجمع وواو العلة (درسوا، لم يهملوا).', 'الإملاء, همزة الوصل والقطع, الألف الفارقة, علامات الترقيم', 1);


    INSERT INTO units (part_id, title, description, sort_order, is_published)
    VALUES (v_part1_id, 'الوحدة الثانية: الغزو الفكري', 'موضوع الحرب الناعمة (قراءة)، وأسلوب الاستثناء بـ (إلا)، والحذف في أول الكلمة إملائياً.', 2, true)
    RETURNING id INTO v_unit_id;


    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'الحرب الناعمة (قراءة وتحليل)', 'أن يستوعب الطالب مفهوم الحرب الناعمة وأدواتها الإعلامية والثقافية وسبل تحصين الهوية الوطنية والإيمانية.', '# الحرب الناعمة وأخطار الغزو الفكري

## 1. مفهوم الحرب الناعمة:
هي حرب نفسية وثقافية وفكرية تشنها القوى الاستعمارية لتطويع الشعوب دون اللجوء إلى السلاح المباشر، عبر استهداف وعي الشباب وتشويه الهوية والرموز والقيم الأصيلة.

## 2. أدواتها:
- وسائل التواصل الاجتماعي وشبكات الإنترنت والقنوات الفضائية المضللة.
- نشر الشائعات وبث اليأس وتفكيك النسيج الاجتماعي.
- تزيين التبعية والانحلال الفكري تحت مسميات العولمة والحداثة الزائفة.

## 3. سبل المواجهة:
التمسك بالهوية الإيمانية، والوعي بالمسؤولية، والتحصن بالمعرفة والثقافة القرآنية الناقدة.', 1, true)
    RETURNING id INTO v_lesson_id;


    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'reading_comprehension', 'خطورة الحرب الناعمة', 'الحرب العسكرية تحتل الأرض، أما الحرب الناعمة فتحتل العقول وتقتل إرادة المقاومة.', 1, true);


    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'السلاح الناعم', 'لماذا تلجأ القوى الاستعمارية إلى الحرب الناعمة بديلاً عن الحرب العسكرية؟', 'لأنها أقل كلفة وأشد تأثيراً في تدمير إرادة الشعوب وجعلها تابعة طوعاً.', 'استهداف العقل والوعي الجمعي أخطر مراحل الغزو.', 'easy', 1, true);


    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'ما هو الهدف الاستراتيجي الأول للحرب الناعمة كما جاء في الدرس؟', '["استهداف وعي الشباب ومسخ الهوية والقيم", "بناء المدارس", "تطوير الزراعة", "تشجيع التجارة"]'::jsonb, '"استهداف وعي الشباب ومسخ الهوية والقيم"'::jsonb, 'الحرب الناعمة تستهدف احتلال الوعي والضمير قبل الجغرافيا.', 'easy', 1, true);


    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc1_id, v_lesson_id, 1, '# الحرب الناعمة وأخطار الغزو الفكري

## 1. مفهوم الحرب الناعمة:
هي حرب نفسية وثقافية وفكرية تشنها القوى الاستعمارية لتطويع الشعوب دون اللجوء إلى السلاح المباشر، عبر استهداف وعي الشباب وتشويه الهوية والرموز والقيم الأصيلة.

## 2. أدواتها:
- وسائل التواصل الاجتماعي وشبكات الإنترنت والقنوات الفضائية المضللة.
- نشر الشائعات وبث اليأس وتفكيك النسيج الاجتماعي.
- تزيين التبعية والانحلال الفكري تحت مسميات العولمة والحداثة الزائفة.

## 3. سبل المواجهة:
التمسك بالهوية الإيمانية، والوعي بالمسؤولية، والتحصن بالمعرفة والثقافة القرآنية الناقدة.', 'الحرب الناعمة, الغزو الفكري, الهوية الإيمانية, الوعي الثقافي, الإعلام المضلل', 1);


    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'النحو والصرف: المستثنى بـ (إلا) وأحكامه', 'أن يتعرف الطالب على أركان أسلوب الاستثناء وحالات إعراب المستثنى بـ (إلا).', '# أسلوب الاستثناء بـ (إلا)

## 1. أركان الاستثناء:
- المستثنى منه + أداة الاستثناء (إلا) + المستثنى.

## 2. حالات إعراب المستثنى بـ (إلا):
1. **تام مثبت:** واجب النصب (مثل: حضر الطلابُ إلا زيداً).
2. **تام منفي:** جواز النصب على الاستثناء أو الإتباع على البدلية (مثل: ما حضر الطلابُ إلا زيداً / زيدٌ).
3. **ناقص منفي (استثناء مفرغ):** يعرب المستثنى بحسب موقعه في الجملة بعد حذف النفي وإلا (مثل: ما فاز إلا المجتهدُ -> فاز المجتهدُ: فاعل).', 2, true)
    RETURNING id INTO v_lesson_id;


    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'grammar_rule', 'الاستثناء المفرغ', 'إذا كان الكلام منفياً والمستثنى منه محذوفاً، ألغيت (إلا) وأعرب ما بعدها بحسب موقعه.', 1, true);


    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'إعراب الاستثناء التام المثبت', 'أعرب كلمة (محمداً) في: «أثمرت الأشجارُ إلا شجرةً».', 'شجرةً: مستثنى منصوب وعلامة نصبه الفتحة الظاهرة على آخره.', 'لأن الكلام تام ومثبت فيجب نصب المستثنى.', 'easy', 1, true);


    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'ما إعراب كلمة (زيدٌ) في الجملة: «ما جاء إلا زيدٌ»؟', '["فاعل مرفوع وعلامة رفعه الضمة", "مستثنى واجب النصب", "مفعول به", "مبتدأ"]'::jsonb, '"فاعل مرفوع وعلامة رفعه الضمة"'::jsonb, 'استثناء ناقص منفي (مفرغ) يعرب بحسب موقعه: جاء زيدٌ.', 'easy', 1, true);


    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc1_id, v_lesson_id, 1, '# أسلوب الاستثناء بـ (إلا)

## 1. أركان الاستثناء:
- المستثنى منه + أداة الاستثناء (إلا) + المستثنى.

## 2. حالات إعراب المستثنى بـ (إلا):
1. **تام مثبت:** واجب النصب (مثل: حضر الطلابُ إلا زيداً).
2. **تام منفي:** جواز النصب على الاستثناء أو الإتباع على البدلية (مثل: ما حضر الطلابُ إلا زيداً / زيدٌ).
3. **ناقص منفي (استثناء مفرغ):** يعرب المستثنى بحسب موقعه في الجملة بعد حذف النفي وإلا (مثل: ما فاز إلا المجتهدُ -> فاز المجتهدُ: فاعل).', 'المستثنى بإلا, أسلوب الاستثناء, تام مثبت, تام منفي, استثناء مفرغ, قواعد تاسع', 1);


    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'الإملاء: الحذف في أول الكلمة (حذف ألف الوصل)', 'أن يتقن الطالب مواضع حذف همزة الوصل في أول الكلمة (في البسملة، وبعد لام الجر والابتداء).', '# الحذف في أول الكلمة

## مواضع حذف همزة الوصل خطاً:
1. **في كلمة (اسم):** في البسملة التامة فقط: «بسم الله الرحمن الرحيم»، فإن لم تكن تامة كتبت: «باسمك اللهم».
2. **في (الـ) التعريف:** إذا دخلت عليها لام الجر أو لام الابتداء (لِلمُعَلِّمِ، لَلعِلْمُ أنفعُ).
3. **في كلمة (ابن / ابنة):** إذا وقعت مفردة بين علمين الثاني أب للأول ولم تقع في أول السطر (عمر بن الخطاب).
4. **بعد همزة الاستفهام:** إذا دخلت همزة الاستفهام على همزة الوصل المكسورة (أَستغفرتَ ربك؟).', 3, true)
    RETURNING id INTO v_lesson_id;


    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'spelling_rule', 'شرط حذف ألف ابن', 'أن تكون صفة بين علمين غير مفصول بينهما، وأن يكون العلم الثاني أباً للأول.', 1, true);


    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'حذف ألف ابن', 'لماذا حذفت الألف من كلمة (ابن) في: «علي بن أبي طالب»؟', 'لأنها وقعت مفردة بين علمين، ثانيهما أب للأول.', 'تطبيق قاعدة حذف ألف ابن.', 'easy', 1, true);


    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'في أي جملة كتبت كلمة (ابن) كتابة إملائية صحيحة؟', '["خالد بن الوليد بطل شجاع", "خالد ابن الوليد", "ابن الخطاب عمر", "قال ابنُ الوليد يا خالد"]'::jsonb, '"خالد بن الوليد بطل شجاع"'::jsonb, 'تحذف ألف ابن بين علمين متصلين.', 'easy', 1, true);


    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc1_id, v_lesson_id, 1, '# الحذف في أول الكلمة

## مواضع حذف همزة الوصل خطاً:
1. **في كلمة (اسم):** في البسملة التامة فقط: «بسم الله الرحمن الرحيم»، فإن لم تكن تامة كتبت: «باسمك اللهم».
2. **في (الـ) التعريف:** إذا دخلت عليها لام الجر أو لام الابتداء (لِلمُعَلِّمِ، لَلعِلْمُ أنفعُ).
3. **في كلمة (ابن / ابنة):** إذا وقعت مفردة بين علمين الثاني أب للأول ولم تقع في أول السطر (عمر بن الخطاب).
4. **بعد همزة الاستفهام:** إذا دخلت همزة الاستفهام على همزة الوصل المكسورة (أَستغفرتَ ربك؟).', 'الحذف في أول الكلمة, حذف همزة الوصل, حذف ألف ابن, بسم الله الرحمن الرحيم, إملاء تاسع', 1);


    INSERT INTO units (part_id, title, description, sort_order, is_published)
    VALUES (v_part1_id, 'الوحدة الثالثة: قيم إنسانية', 'عهد الإمام علي لمالك الأشتر (نصوص)، والمستثنى بـ (غير وسوى وخلا وعدا)، وتطبيقات إملائية.', 3, true)
    RETURNING id INTO v_unit_id;


    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'من عهد الإمام علي لمالك الأشتر (نصوص وتذوق)', 'أن يحلل الطالب المبادئ الإدارية والإنسانية في العدل والرحمة بالرعية ومحاربة الفساد والاحتكار.', '# عهد الإمام علي لمالك الأشتر في الحكم والإدارة

## المبادئ الإنسانية الجامعة:
1. **الرحمة بالرعية:** «وأشعر قلبك الرحمة للرعية، والمحبة لهم، واللطف بهم، ولا تكونن عليهم سبعاً ضارياً تغتنم أكلهم، فإنهم صنفان: إما أخ لك في الدين، أو نظير لك في الخلق».
2. **العدالة ومراقبة الولاة والقضاة:** اختيار الأكفأ والأنزه وتوفير الرزق الكافي لهم منعاً للرشوة.
3. **تفقد الطبقة الضعيفة:** رعاية المساكين واليتامى وذوي الحاجات ممن لا حيلة لهم.
4. **منع الاحتكار:** تشجيع التجارة العادلة ومنع احتكار السلع والمغالاة في الأسعار.', 1, true)
    RETURNING id INTO v_lesson_id;


    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'literary_value', 'ميثاق الحكم الرشيد', 'يعد هذا العهد أعظم وثيقة دستورية وإنسانية في ضبط سلطة الحاكم وإرساء حقوق الإنسان.', 1, true);


    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'مبدأ الأخوة الإنسانية', 'ما هي العبارة الخالدة في النص الدالة على حقوق الإنسان لجميع البشر دون تفرقة؟', '«فإنهم صنفان: إما أخ لك في الدين، أو نظير لك في الخلق».', 'تأسيس للمساواة الإنسانية الكونية.', 'easy', 1, true);


    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'ما المقصود بـ «نظير لك في الخلق» في وصية الإمام علي لمالك الأشتر؟', '["شريك لك في الإنسانية والآدمية", "عدوك", "شريكك في التجارة", "قريبك في النسب"]'::jsonb, '"شريك لك في الإنسانية والآدمية"'::jsonb, 'الناس إما إخوة في الدين أو نظراء في خلقة الله الإنسانية.', 'easy', 1, true);


    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc1_id, v_lesson_id, 1, '# عهد الإمام علي لمالك الأشتر في الحكم والإدارة

## المبادئ الإنسانية الجامعة:
1. **الرحمة بالرعية:** «وأشعر قلبك الرحمة للرعية، والمحبة لهم، واللطف بهم، ولا تكونن عليهم سبعاً ضارياً تغتنم أكلهم، فإنهم صنفان: إما أخ لك في الدين، أو نظير لك في الخلق».
2. **العدالة ومراقبة الولاة والقضاة:** اختيار الأكفأ والأنزه وتوفير الرزق الكافي لهم منعاً للرشوة.
3. **تفقد الطبقة الضعيفة:** رعاية المساكين واليتامى وذوي الحاجات ممن لا حيلة لهم.
4. **منع الاحتكار:** تشجيع التجارة العادلة ومنع احتكار السلع والمغالاة في الأسعار.', 'عهد الإمام علي, مالك الأشتر, أخ لك في الدين, نظير لك في الخلق, حقوق الرعية', 1);


    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'النحو والصرف: المستثنى بـ (غير وسوى وخلا وعدا وحاشا)', 'أن يتعرف الطالب على إعراب (غير وسوى) وحكم ما بعدهما، وأحكام (خلا وعدا وحاشا).', '# الاستثناء بغير وسوى وخلا وعدا

## 1. غير وسوى:
- يأخذان إعراب المستثنى بـ (إلا) في جميع حالاته (تام مثبت: منصوبان، تام منفي: منصوبان أو بدلان، ناقص منفي: بحسب الموقع).
- الاسم الواقع بعدهما يعرب دائماً **مضافاً إليه مجروراً**.

## 2. خلا وعدا وحاشا:
- إذا سبقتها (ما) المصدرية: وجب أن تكون أفعالاً ماضية وما بعدها **مفعول به منصوب** (ألا كل شيء ما خلا اللهَ باطلُ).
- إذا لم تسبقها (ما): جاز اعتبارهما أفعالاً (ونصب ما بعدها) أو حروف جر (وجر ما بعدها).', 2, true)
    RETURNING id INTO v_lesson_id;


    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'grammar_rule', 'إعراب غير وسوى', 'غير وسوى اسمان يأخذان حكم ما بعد إلا، والاسم بعدهما مضاف إليه مجرور دوماً.', 1, true);


    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'إعراب المستثنى بغير', 'أعرب الجملة: «فاز المتسابقون غيرَ واحدٍ».', 'غيرَ: مستثنى منصوب بالفتحة وهو مضاف، واحدٍ: مضاف إليه مجرور بالكسرة.', 'الكلام تام مثبت فتنصب غير كما كان ينصب المستثنى بعد إلا.', 'medium', 1, true);


    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'ما إعراب الاسم الواقع مباشرة بعد (غير) أو (سوى) دائماً؟', '["مضاف إليه مجرور", "مستثنى منصوب", "فاعل مرفوع", "مفعول به"]'::jsonb, '"مضاف إليه مجرور"'::jsonb, 'المستثنى بعد غير وسوى مضاف إليه مجرور دائماً.', 'easy', 1, true);


    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc1_id, v_lesson_id, 1, '# الاستثناء بغير وسوى وخلا وعدا

## 1. غير وسوى:
- يأخذان إعراب المستثنى بـ (إلا) في جميع حالاته (تام مثبت: منصوبان، تام منفي: منصوبان أو بدلان، ناقص منفي: بحسب الموقع).
- الاسم الواقع بعدهما يعرب دائماً **مضافاً إليه مجروراً**.

## 2. خلا وعدا وحاشا:
- إذا سبقتها (ما) المصدرية: وجب أن تكون أفعالاً ماضية وما بعدها **مفعول به منصوب** (ألا كل شيء ما خلا اللهَ باطلُ).
- إذا لم تسبقها (ما): جاز اعتبارهما أفعالاً (ونصب ما بعدها) أو حروف جر (وجر ما بعدها).', 'غير وسوى, خلا وعدا, الاستثناء, مضاف إليه مجرور, ما خلا الله باطل', 1);


    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'الإملاء: تطبيقات وتدريبات على الحذف في أول الكلمة', 'أن يطبق الطالب قواعد حذف ألف الوصل في كتابة الرسائل والمقالات بدقة تامة.', '# تطبيقات إملائية على الحذف في أول الكلمة

- التدرب العملي على حذف همزة الوصل في مواضع الوجوب.
- التمييز بين: «للمدرسة دور عظيم» و«إلى المدرسة».
- كتابة البسملة التامة والبسملة غير التامة.
- استخراج الأخطاء الإملائية الشائعة وتصويبها.', 3, true)
    RETURNING id INTO v_lesson_id;


    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'application', 'الخطأ الشائع', 'كتابة «باسم الله» في البسملة التامة خطأ، والصواب حذف الألف: «بسم الله الرحمن الرحيم».', 1, true);


    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'دخول لام الجر على الـ', 'اكتب كلمة (المعلم) بعد دخول لام الجر عليها.', 'لِلمُعَلِّمِ (بحذف همزة الوصل من الـ التعريف).', 'تحذف همزة الوصل لفظاً ورسماً عند دخول اللام.', 'easy', 1, true);


    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'ما الصيغة الإملائية الصحيحة لكلمة (الوطن) بعد دخول لام الجر عليها؟', '["لِلوَطَنِ", "لِالوَطَنِ", "للوطنِ", "للأوطان"]'::jsonb, '"لِلوَطَنِ"'::jsonb, 'تحذف ألف الوصل من (الـ) عند دخول لام الجر.', 'easy', 1, true);


    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc1_id, v_lesson_id, 1, '# تطبيقات إملائية على الحذف في أول الكلمة

- التدرب العملي على حذف همزة الوصل في مواضع الوجوب.
- التمييز بين: «للمدرسة دور عظيم» و«إلى المدرسة».
- كتابة البسملة التامة والبسملة غير التامة.
- استخراج الأخطاء الإملائية الشائعة وتصويبها.', 'تطبيقات إملائية, حذف الألف, لام الجر, البسملة, مهارات كتابية', 1);


    INSERT INTO units (part_id, title, description, sort_order, is_published)
    VALUES (v_part1_id, 'الوحدة الرابعة: مفاهيم زراعية', 'المحاصيل الزراعية في اليمن (قراءة)، وأسلوب النداء، والحذف في وسط الكلمة إملائياً.', 4, true)
    RETURNING id INTO v_unit_id;


    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'المحاصيل الزراعية في اليمن (قراءة وتحليل)', 'أن يتعرف الطالب على التنوع الزراعي الفريد في اليمن من حبوب وفواكه والبن اليمني الأصيل وأهمية الأمن الغذائي.', '# التنوع الزراعي في اليمن والأمن الغذائي

## محاور الدرس:
1. **مدرجات اليمن الخضراء:** عبقرية الإنسان اليمني في ترويض الجبال وصناعة المدرجات الزراعية المروية بالأمطار والغيوم.
2. **تنوع المناخ وتعدد المحاصيل:** محاصيل المناطق الجبلية والسهول الساحلية (تهامة) والوديان، من البن وقصب السكر والحبوب (الذرة، الدخن، القمح، الشعير) والفواكه والتمور.
3. **البن اليمني (موكا):** رمز الجودة العالمية وأعرق أنواع القهوة في العالم.
4. **السيادة الغذائية:** ضرورة تقليص الاعتماد على الاستيراد واستصلاح الأراضي لتحقيق الاكتفاء الذاتي.', 1, true)
    RETURNING id INTO v_lesson_id;


    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'agriculture', 'مدرجات اليمن', 'معجزة معمارية وزراعية حافظت على التربة واستثمرت مياه الأمطار بكفاءة مذهلة.', 1, true);


    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'البن اليمني', 'بماذا اشتهر ميناء المخا اليمني تاريخياً في تجارة العالم؟', 'بتصدير البن اليمني الأصيل الذي عُرف عالمياً باسم (قهوة موكا - Mocha).', 'من أشهر العلامات التجارية التاريخية لليمن.', 'easy', 1, true);


    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'ما هي الميزة الجغرافية التي جعلت اليمن متنوع المحاصيل الزراعية؟', '["تنوع التضاريس والارتفاعات والمناخ", "المناخ الصحراوي فقط", "قلة الأمطار", "ضيق المساحة"]'::jsonb, '"تنوع التضاريس والارتفاعات والمناخ"'::jsonb, 'التنوع بين السواحل والمرتفعات والوديان يوفر بيئات لمختلف المحاصيل.', 'easy', 1, true);


    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc1_id, v_lesson_id, 1, '# التنوع الزراعي في اليمن والأمن الغذائي

## محاور الدرس:
1. **مدرجات اليمن الخضراء:** عبقرية الإنسان اليمني في ترويض الجبال وصناعة المدرجات الزراعية المروية بالأمطار والغيوم.
2. **تنوع المناخ وتعدد المحاصيل:** محاصيل المناطق الجبلية والسهول الساحلية (تهامة) والوديان، من البن وقصب السكر والحبوب (الذرة، الدخن، القمح، الشعير) والفواكه والتمور.
3. **البن اليمني (موكا):** رمز الجودة العالمية وأعرق أنواع القهوة في العالم.
4. **السيادة الغذائية:** ضرورة تقليص الاعتماد على الاستيراد واستصلاح الأراضي لتحقيق الاكتفاء الذاتي.', 'المحاصيل الزراعية في اليمن, البن اليمني, ميناء المخا, المدرجات الزراعية, الأمن الغذائي', 1);


    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'النحو والصرف: أسلوب النداء وأنواع المنادى', 'أن يميز الطالب بين أنواع المنادى (المعرب المنصوب والمبني على ما يرفع به) وحروف النداء.', '# أسلوب النداء

## 1. حروف النداء:
- للقريب: الهمزة، أي.
- للبعيد: أيا، هيا.
- للقريب والبعيد: يا (أم الباب).

## 2. أنواع المنادى وحكمه الإعرابي:
### أ) المنادى المعرب المنصوب (3 أنواع):
1. **المنادى المضاف:** يا طالبَ العلمِ أقبل.
2. **المنادى الشبيه بالمضاف:** يا راغباً في الخيرِ بوركت.
3. **النكرة غير المقصودة:** يا غافلاً تنبه.

### ب) المنادى المبني على ما يرفع به في محل نصب (نوعان):
1. **العلم المفرد:** يا عليُّ، يا محمدان، يا محمدون.
2. **النكرة المقصودة:** يا رجلُ، يا مسلمون.', 2, true)
    RETURNING id INTO v_lesson_id;


    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'grammar_rule', 'نداء ما فيه أل', 'ينادى بواسطة (أيها) للمذكر و(أيتها) للمؤنث، مثل: يا أيها الإنسانُ.', 1, true);


    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'إعراب المنادى العلم', 'أعرب: «يا يمنُ دمتَ حراً».', 'يمنُ: منادى علم مفرد مبني على الضم في محل نصب.', 'العلم المفرد يبنى على ما يرفع به في محل نصب مفعول به لفعل النداء.', 'easy', 1, true);


    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'ما نوع المنادى في قولنا: «يا حاميَ الوطنِ بوركتَ»؟', '["منادى مضاف منصوب بالفتحة", "شبيه بالمضاف", "نكرة مقصودة", "علم مفرد"]'::jsonb, '"منادى مضاف منصوب بالفتحة"'::jsonb, 'أضيف إلى كلمة (الوطن) فهو منادى مضاف منصوب.', 'easy', 1, true);


    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc1_id, v_lesson_id, 1, '# أسلوب النداء

## 1. حروف النداء:
- للقريب: الهمزة، أي.
- للبعيد: أيا، هيا.
- للقريب والبعيد: يا (أم الباب).

## 2. أنواع المنادى وحكمه الإعرابي:
### أ) المنادى المعرب المنصوب (3 أنواع):
1. **المنادى المضاف:** يا طالبَ العلمِ أقبل.
2. **المنادى الشبيه بالمضاف:** يا راغباً في الخيرِ بوركت.
3. **النكرة غير المقصودة:** يا غافلاً تنبه.

### ب) المنادى المبني على ما يرفع به في محل نصب (نوعان):
1. **العلم المفرد:** يا عليُّ، يا محمدان، يا محمدون.
2. **النكرة المقصودة:** يا رجلُ، يا مسلمون.', 'أسلوب النداء, أنواع المنادى, منادى مضاف, شبيه بالمضاف, نكرة مقصودة, علم مفرد', 1);


    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'الإملاء: الحذف في وسط الكلمة (حذف ألف لكن والرحمن)', 'أن يتعرف الطالب على الكلمات التي تحذف ألفها من الوسط رسماً وتبقى نطقاً.', '# الحذف في وسط الكلمة

## الكلمات التي تحذف ألفها كتابة وتبقى نطقاً:
1. **لكنْ ولكنَّ:** تكتب بلا ألف بعد اللام خطأ ش شائع: «لاكن» والصواب: «لكن».
2. **الرحمن:** بشرط أن تكون علماً محلى بـ (الـ)، فإن نكرت ثبتت الألف (رحمان).
3. **لفظ الجلالة (الله) و(إله):** تحذف الألف بعد اللام.
4. **طه:** تحذف الألف بعد الطاء والهاء.
5. **أولئك:** تحذف الألف بعد اللام.', 3, true)
    RETURNING id INTO v_lesson_id;


    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'spelling_rule', 'قاعدة الحذف', 'تحذف الألف في هذه الكلمات تخفيفاً لكثرة الاستعمال وشهرة الكلمة في الرسم العثماني.', 1, true);


    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'كتابة لكن', 'بين الخطأ في جملة: «حاولتُ لاكنْ لم أنجح».', 'الخطأ كتابة الألف بعد اللام في (لاكن)، والصواب: (لكنْ).', 'تحذف ألف (لكن) وسط الكلمة رسماً.', 'easy', 1, true);


    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'أي من الكلمات التالية كتبت كتابة إملائية صحيحة بحذف الألف من وسطها؟', '["الرحمن", "الرحمان", "لاكن", "إلااه"]'::jsonb, '"الرحمن"'::jsonb, 'تحذف الألف من وسط كلمة (الرحمن) علماً معرفاً بـ ال.', 'easy', 1, true);


    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc1_id, v_lesson_id, 1, '# الحذف في وسط الكلمة

## الكلمات التي تحذف ألفها كتابة وتبقى نطقاً:
1. **لكنْ ولكنَّ:** تكتب بلا ألف بعد اللام خطأ ش شائع: «لاكن» والصواب: «لكن».
2. **الرحمن:** بشرط أن تكون علماً محلى بـ (الـ)، فإن نكرت ثبتت الألف (رحمان).
3. **لفظ الجلالة (الله) و(إله):** تحذف الألف بعد اللام.
4. **طه:** تحذف الألف بعد الطاء والهاء.
5. **أولئك:** تحذف الألف بعد اللام.', 'الحذف في وسط الكلمة, حذف ألف لكن, لفظ الجلالة, الرحمن, إملاء تاسع', 1);


    INSERT INTO units (part_id, title, description, sort_order, is_published)
    VALUES (v_part1_id, 'الوحدة الخامسة: فخر واعتزاز', 'قصيدة رمنا الفخار (نصوص وتذوق)، وتطبيقات نحوية شاملة، وتطبيقات إملائية.', 5, true)
    RETURNING id INTO v_unit_id;


    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'رمنا الفخار (نصوص وتذوق شعري)', 'أن يحلل الطالب المعاني البطولية وقيم العزة والشموخ وأمجاد الحضارة اليمانية في القصيدة.', '# قصيدة رمنا الفخار (فخر واعتزاز بالهوية اليمانية)

## مضامين النص الشعري:
- الاعتزاز بأمجاد الأجداد وحضارة سبأ وحمير وصناع السدود والقصور.
- الثبات والصمود في وجه التحديات والعدوان والدفاع عن الأرض والكرامة.
- وحدة الصف والشجاعة والشهامة المتوارثة عبر الأجيال.
- الصورة الفنية المعبرة عن الشموخ اليماني كالجبال الرواسي.', 1, true)
    RETURNING id INTO v_lesson_id;


    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'poetic_analysis', 'الصور البلاغية', 'استخدام الألفاظ الجزلة الموحية بالعزة مثل: الفخار، الصمود، السيوف، الشموخ.', 1, true);


    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'معنى رمنا', 'ما معنى كلمة (رُمْنَا) في عنوان النص الشعري؟', 'رُمْنَا: أي طَلَبْنَا وقَصَدْنَا وابتغينا الفخار والعزة.', 'من الفعل رَامَ يَرُومُ إذا قصد الشيء ونشده بشرف.', 'easy', 1, true);


    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'ما العاطفة المسيطرة على الشاعر في قصيدة (رمنا الفخار)؟', '["عاطفة الفخر والحماسة والاعتزاز بالوطن", "الحزن واليأس", "الشك والحيرة", "الخوف"]'::jsonb, '"عاطفة الفخر والحماسة والاعتزاز بالوطن"'::jsonb, 'النص يعبر بصدق عن الشموخ والاعتزاز بالأمجاد اليمانية.', 'easy', 1, true);


    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc1_id, v_lesson_id, 1, '# قصيدة رمنا الفخار (فخر واعتزاز بالهوية اليمانية)

## مضامين النص الشعري:
- الاعتزاز بأمجاد الأجداد وحضارة سبأ وحمير وصناع السدود والقصور.
- الثبات والصمود في وجه التحديات والعدوان والدفاع عن الأرض والكرامة.
- وحدة الصف والشجاعة والشهامة المتوارثة عبر الأجيال.
- الصورة الفنية المعبرة عن الشموخ اليماني كالجبال الرواسي.', 'رمنا الفخار, نصوص وتذوق, الفخر والحماسة, سبأ وحمير, الشعر الوطني', 1);


    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'النحو والصرف: تطبيقات نحوية على الاستثناء والنداء', 'أن يدمج الطالب بين قواعد الاستثناء والنداء في جمل وسياقات لغوية متكاملة.', '# تطبيقات نحوية شاملة

- تدريبات مكثفة على إعراب المنادى في حالاته المختلفة.
- تمييز حالات الاستثناء التام المثبت والمنفي والمفرغ.
- إعراب نماذج قرآنية وشعرية تجمع بين الأدوات المختلفة.', 2, true)
    RETURNING id INTO v_lesson_id;


    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'grammar_practice', 'التطبيق الإعرابي', 'الإعراب فرع المعنى؛ فحدد معنى الجملة أولاً لتصل إلى الإعراب الصحيح.', 1, true);


    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'إعراب مركب', 'أعرب كلمة (أيها) في: «يا أيها الأحرارُ».', 'أيُّ: منادى نكرة مقصودة مبني على الضم في محل نصب، والهاء: حرف تنبيه لا محل له من الإعراب.', 'قاعدة نداء ما فيه الـ بواسطة أيها.', 'medium', 1, true);


    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'ما إعراب كلمة (أحدٌ) في: «ما تخلف أحدٌ غيرُ زيدٍ»؟', '["فاعل مرفوع وعلامة رفعه الضمة", "مستثنى منصوب", "مفعول به", "مبتدأ مؤخر"]'::jsonb, '"فاعل مرفوع وعلامة رفعه الضمة"'::jsonb, '(تخلف أحدٌ): أحد فاعل للفعل تخلف.', 'easy', 1, true);


    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc1_id, v_lesson_id, 1, '# تطبيقات نحوية شاملة

- تدريبات مكثفة على إعراب المنادى في حالاته المختلفة.
- تمييز حالات الاستثناء التام المثبت والمنفي والمفرغ.
- إعراب نماذج قرآنية وشعرية تجمع بين الأدوات المختلفة.', 'تطبيقات نحوية, إعراب المنادى, إعراب المستثنى, تدريبات شاملة', 1);


    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'الإملاء: تطبيقات إملائية شاملة', 'أن يراجع الطالب قواعد الحذف في أول الكلمة ووسطها ويكتب نصوصاً سليمة إملائياً.', '# مراجعة إملائية تطبيقية

- تصويب الأخطاء في نصوص قصيرة.
- ضبط كتابة كلمات: الرحمن، لكن، هذا، هذه، هؤلاء، أولئك.
- مراعاة مواضع الفصل والوصل وعلامات الترقيم.', 3, true)
    RETURNING id INTO v_lesson_id;


    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'spelling_practice', 'التدقيق الإملائي', 'مراعاة الفروق الدقيقة بين النطق الصوتي والرسم القياسي العثماني والقاعدي.', 1, true);


    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'تصويب خطأ', 'صوب الخطأ: «هاذا رجلٌ صالح ولاكنه فقير».', 'الصواب: «هذا رجلٌ صالح ولكنَّه فقير» (بحذف الألف من هذا ومن لكن).', 'تطبيق قواعد الحذف من وسط الكلمة.', 'easy', 1, true);


    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'أي الكلمات التالية تحذف ألفها رسماً بعد الهاء؟', '["هذا", "هادي", "هاتف", "هائل"]'::jsonb, '"هذا"'::jsonb, 'تحذف الألف بعد هاء التنبيه في اسم الإشارة (هذا).', 'easy', 1, true);


    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc1_id, v_lesson_id, 1, '# مراجعة إملائية تطبيقية

- تصويب الأخطاء في نصوص قصيرة.
- ضبط كتابة كلمات: الرحمن، لكن، هذا، هذه، هؤلاء، أولئك.
- مراعاة مواضع الفصل والوصل وعلامات الترقيم.', 'تطبيقات إملائية, حذف الألف بعد هاء التنبيه, هذا وهؤلاء, تدريبات إملاء', 1);


    INSERT INTO units (part_id, title, description, sort_order, is_published)
    VALUES (v_part1_id, 'الوحدة السادسة: قيم إيمانية', 'فضل الجهاد في سبيل الله (نصوص وتذوق)، وأسلوب الشرط، والحذف في آخر الكلمة إملائياً.', 6, true)
    RETURNING id INTO v_unit_id;


    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'فضل الجهاد في سبيل الله (نصوص وتذوق)', 'أن يتعرف الطالب على فضل التضحية في سبيل الله ونيل الشهادة والكرامة.', '# فضل الجهاد والشهادة في سبيل الله

## مضامين النص النبوي والقرآني:
- الجهاد ذروة سنام الإسلام ومصدر عزة الأمة وحمايتها من الغزاة والظالمين.
- منزلة الشهداء عند ربهم أحياء يرزقون فرحين بما آتاهم الله من فضله.
- تجارة الإيمان الرابحة: ﴿هل أدلكم على تجارة تنجيكم من عذاب أليم﴾.
- الإيثار والتكافل وروح الفداء في سبيل المستضعفين وإحقاق الحق.', 1, true)
    RETURNING id INTO v_lesson_id;


    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'faith_values', 'كرامة الشهادة', 'الشهيد يقدم روحه دفاعاً عن أمته ومقدساته فينال الخلود والرضوان الأبدي.', 1, true);


    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'التجارة الرابحة', 'ما هي أركان التجارة الرابحة المذكورة في سورة الصف؟', 'الإيمان بالله ورسوله، والجهاد في سبيل الله بالأموال والأنفس.', 'أربح تجارة تنقذ الإنسان من عذاب الآخرة وتورثه الجنة.', 'easy', 1, true);


    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'ما الجزاء الخالد الذي أعده الله للشهداء في سبيله؟', '["أحياء عند ربهم يرزقون في جنات النعيم", "الموت والنسيان", "الفقر", "العذاب"]'::jsonb, '"أحياء عند ربهم يرزقون في جنات النعيم"'::jsonb, 'قال تعالى: ولا تحسبن الذين قتلوا في سبيل الله أمواتاً بل أحياء عند ربهم يرزقون.', 'easy', 1, true);


    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc1_id, v_lesson_id, 1, '# فضل الجهاد والشهادة في سبيل الله

## مضامين النص النبوي والقرآني:
- الجهاد ذروة سنام الإسلام ومصدر عزة الأمة وحمايتها من الغزاة والظالمين.
- منزلة الشهداء عند ربهم أحياء يرزقون فرحين بما آتاهم الله من فضله.
- تجارة الإيمان الرابحة: ﴿هل أدلكم على تجارة تنجيكم من عذاب أليم﴾.
- الإيثار والتكافل وروح الفداء في سبيل المستضعفين وإحقاق الحق.', 'فضل الجهاد, الشهادة في سبيل الله, تجارة رابحة, نصوص وتذوق, قيم إيمانية', 1);


    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'النحو والصرف: أسلوب الشرط وأدواته الجازمة وغير الجازمة', 'أن يتعرف الطالب على أركان أسلوب الشرط وأدوات الشرط الجازمة وإعراب فعلي الشرط والجواب.', '# أسلوب الشرط

## 1. أركان أسلوب الشرط:
أداة الشرط + فعل الشرط + جواب الشرط (جزاء الشرط).

## 2. أدوات الشرط الجازمة (تجزم فعلين مضارعين):
- **حرف:** إنْ، إذما.
- **أسماء:** مَنْ (للعاقل)، ما ومَهْمَا (لغير العاقل)، متى وأيَّانَ (للزمان)، أين وأينما وأنَّى وحيثما (للمكان)، كيفما (للحال)، أيّ (بحسب ما تضاف إليه).

## 3. أدوات الشرط غير الجازمة:
لو (حرف امتناع لامتناع)، لولا (حرف امتناع لوجود)، كلما ولما وإذا (ظروف تدل على الشرط).', 2, true)
    RETURNING id INTO v_lesson_id;


    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'grammar_rule', 'علامات جزم المضارع', 'السكون (للصحيح)، حذف حرف العلة (للمعتل الآخر)، حذف النون (للأفعال الخمسة).', 1, true);


    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'إعراب جملة شرطية', 'حدد أركان الشرط وأعرب فعل الشرط في: «مَنْ يجتهدْ ينجحْ».', 'أداة الشرط: مَنْ، فعل الشرط: يجتهدْ، جواب الشرط: ينجحْ. يجتهدْ: فعل مضارع مجزوم بالسكون لأنه فعل الشرط.', 'من اسم شرط جازم يجزم فعلين.', 'easy', 1, true);


    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'ما علامة جزم الفعل (تسعَ) في جملة: «إنْ تسعَ في الخير تنلْ رضا الله»؟', '["حذف حرف العلة (الألف)", "السكون", "حذف النون", "الفتحة المقدرة"]'::jsonb, '"حذف حرف العلة (الألف)"'::jsonb, 'الفعل معتل الآخر (تسعى) يجزم بحذف حرف العلة.', 'easy', 1, true);


    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc1_id, v_lesson_id, 1, '# أسلوب الشرط

## 1. أركان أسلوب الشرط:
أداة الشرط + فعل الشرط + جواب الشرط (جزاء الشرط).

## 2. أدوات الشرط الجازمة (تجزم فعلين مضارعين):
- **حرف:** إنْ، إذما.
- **أسماء:** مَنْ (للعاقل)، ما ومَهْمَا (لغير العاقل)، متى وأيَّانَ (للزمان)، أين وأينما وأنَّى وحيثما (للمكان)، كيفما (للحال)، أيّ (بحسب ما تضاف إليه).

## 3. أدوات الشرط غير الجازمة:
لو (حرف امتناع لامتناع)، لولا (حرف امتناع لوجود)، كلما ولما وإذا (ظروف تدل على الشرط).', 'أسلوب الشرط, أدوات الشرط الجازمة, فعل الشرط, جواب الشرط, جزم المضارع', 1);


    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'الإملاء: الحذف في آخر الكلمة (حذف حروف العلة والتنوين)', 'أن يتقن الطالب مواضع حذف الألف والواو والياء من آخر الكلمة وعلل الحذف الإملائي والنحوي.', '# الحذف في آخر الكلمة

## مواضع الحذف في آخر الكلمة:
1. **حذف حرف العلة من فعل الأمر المعتل الآخر:** (اسعَ، ادعُ، اقضِ).
2. **حذف حرف العلة من الفعل المضارع المجزوم:** (لم يخشَ، لم يدعُ، لم يقضِ).
3. **حذف ألف (ما) الاستفهامية إذا سبقت بحرف جر:** (عَمَّ، بِمَ، لِمَ، فِيمَ، مِمَّ، عَلَامَ، حَتَّامَ).
4. **حذف الياء من الاسم المنقوص نكرة في حالتي الرفع والجر:** (جاء قاضٍ، مررت بقاضٍ).', 3, true)
    RETURNING id INTO v_lesson_id;


    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'spelling_rule', 'حذف ألف ما الاستفهامية', 'إذا سبقت ما الاستفهامية بحرف جر حذفت ألفها تمييزاً لها عن ما الموصولة (عم يتساءلون).', 1, true);


    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'كتابة عم يتساءلون', 'لماذا حذفت الألف من (عَمَّ) في مطلع سورة النبأ؟', 'لأنها (ما) الاستفهامية سبقت بحرف الجر (عن) فأدغمت النون في الميم وحذفت الألف.', 'عن + ما الاستفهامية = عَمَّ.', 'medium', 1, true);


    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'ما الرسم الإملائي الصحيح لجملة: «عن + ما تسأل؟»؟', '["عَمَّ تسأل؟", "عن ما تسأل؟", "عما تسأل؟", "عمّا تسأل؟"]'::jsonb, '"عَمَّ تسأل؟"'::jsonb, 'تحذف ألف ما الاستفهامية إذا دخل عليها حرف جر وتكتب: عَمَّ.', 'easy', 1, true);


    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc1_id, v_lesson_id, 1, '# الحذف في آخر الكلمة

## مواضع الحذف في آخر الكلمة:
1. **حذف حرف العلة من فعل الأمر المعتل الآخر:** (اسعَ، ادعُ، اقضِ).
2. **حذف حرف العلة من الفعل المضارع المجزوم:** (لم يخشَ، لم يدعُ، لم يقضِ).
3. **حذف ألف (ما) الاستفهامية إذا سبقت بحرف جر:** (عَمَّ، بِمَ، لِمَ، فِيمَ، مِمَّ، عَلَامَ، حَتَّامَ).
4. **حذف الياء من الاسم المنقوص نكرة في حالتي الرفع والجر:** (جاء قاضٍ، مررت بقاضٍ).', 'الحذف في آخر الكلمة, حذف ألف ما الاستفهامية, الاسم المنقوص, جزم المعتل الآخر, إملاء تاسع', 1);


    INSERT INTO units (part_id, title, description, sort_order, is_published)
    VALUES (v_part1_id, 'الوحدة السابعة: أعلام جهادية', 'الإمام الثائر (قراءة)، واقتران جواب الشرط بالفاء نحوياً، وإملاء اختباري.', 7, true)
    RETURNING id INTO v_unit_id;


    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'الإمام الثائر (قراءة وتحليل)', 'أن يتعرف الطالب على سيرة الإمام الثائر وبطولته في مواجهة الطغيان ورفض الظلم والاستبداد.', '# الإمام الثائر: سيرة جهادية خالدة

## محاور الدرس:
- شخصية الإمام الثائر الزاهد في الدنيا والمتمسك بالمبادئ القرآنية والقيم النبوية.
- الثورة على الظلم والفساد والانتصار لحقوق المستضعفين والمحرومين.
- الشجاعة والرسوخ في الميدان وعدم المساومة على كرامة الشعب والأمة.
- الأثر التاريخي المستمر للثورة في إلهام الأجيال لمقاومة الاستكبار والوصاية.', 1, true)
    RETURNING id INTO v_lesson_id;


    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'historical_figure', 'قدوة المقاومة', 'تجسيد عملي لقوله تعالى: ﴿فقاتل في سبيل الله لا تكلف إلا نفسك وحرض المؤمنين﴾.', 1, true);


    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'رفض الظلم', 'ما هو المنطلق العقدي والفكري لثورة الإمام الثائر في وجه الظلم؟', 'الأمر بالمعروف والنهي عن المنكر والانتصار لكتاب الله وحماية حقوق المستضعفين.', 'المسؤولية الدينية والأخلاقية تفرض رفض الخنوع للظالمين.', 'easy', 1, true);


    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'ما الهدف الأسمى الذي انطلقت من أجله حركة الإمام الثائر؟', '["إقامة العدل ورفع الظلم عن المظلومين", "طلب الملك والشهرة", "جمع الأموال", "الانتقام الشخصي"]'::jsonb, '"إقامة العدل ورفع الظلم عن المظلومين"'::jsonb, 'الثورات الرسالية تبتغي وجه الله وإقامة القسط بين الناس.', 'easy', 1, true);


    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc1_id, v_lesson_id, 1, '# الإمام الثائر: سيرة جهادية خالدة

## محاور الدرس:
- شخصية الإمام الثائر الزاهد في الدنيا والمتمسك بالمبادئ القرآنية والقيم النبوية.
- الثورة على الظلم والفساد والانتصار لحقوق المستضعفين والمحرومين.
- الشجاعة والرسوخ في الميدان وعدم المساومة على كرامة الشعب والأمة.
- الأثر التاريخي المستمر للثورة في إلهام الأجيال لمقاومة الاستكبار والوصاية.', 'الإمام الثائر, أعلام جهادية, رفض الظلم, مقاومة الاستبداد, قراءة وتحليل', 1);


    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'النحو والصرف: اقتران جواب الشرط بالفاء', 'أن يتقن الطالب مواضع وجوب اقتران جواب الشرط بالفاء (اسمية طلبية وبجامد... إلخ).', '# اقتران جواب الشرط بالفاء

## بيت الشعر الجامع لحالات الاقتران:
«اسْمِيَّةٌ طَلَبِيَّةٌ وَبِجَامِدٍ ... وَبِمَا وَقَدْ وَبِلَنْ وَبِالتَّنْفِيسِ»

## مواضع وجوب اقتران الجواب بالفاء:
1. **جملة اسمية:** إن تنصروا الله (فاللهُ ناصركم).
2. **جملة فعلية طلبية (أمر، نهي، استفهام):** إن أقبل صديقك (فأكرمْهُ).
3. **فعلها جامد (ليس، نعم، بئس، عسى):** من غشنا (فليسَ منا).
4. **مصدرة بـ (ما) أو (لن):** إن عصيت (فما تفلح)، (فلن تنجح).
5. **مصدرة بـ (قد):** إن تجتهد (فقد أصبتَ).
6. **مصدرة بالتنفيس (السين أو سوف):** من يزرع خيراً (فسيحصده).', 2, true)
    RETURNING id INTO v_lesson_id;


    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'grammar_rule', 'إعراب الجملة المقترنة بالفاء', 'إذا اقترن جواب الشرط بالفاء وكان أداة الشرط جازمة، تكون الجملة في محل جزم جواب الشرط.', 1, true);


    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'فعل جامد', 'لماذا اقترن جواب الشرط بالفاء في: «من غشنا فليس منا»؟', 'لأن جملة الجواب فعلية فعلها جامد وهو الفعل (ليس).', 'الفعل الجامد لا يتصرف فيجب اقترانه بالفاء.', 'easy', 1, true);


    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'لماذا يجب اقتران جواب الشرط بالفاء في قوله تعالى: ﴿وَإِن يَمسَسكَ بِخَيرٍ فَهُوَ عَلى كُلِّ شَيءٍ قَديرٌ﴾؟', '["لأن جملة جواب الشرط جملة اسمية", "لأنها جملة طلبية", "لأن فعلها جامد", "لأنها مصدرة بقد"]'::jsonb, '"لأن جملة جواب الشرط جملة اسمية"'::jsonb, '(فهو على كل شيء قدير) جملة اسمية مقترنة بالفاء وجوباً.', 'easy', 1, true);


    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc1_id, v_lesson_id, 1, '# اقتران جواب الشرط بالفاء

## بيت الشعر الجامع لحالات الاقتران:
«اسْمِيَّةٌ طَلَبِيَّةٌ وَبِجَامِدٍ ... وَبِمَا وَقَدْ وَبِلَنْ وَبِالتَّنْفِيسِ»

## مواضع وجوب اقتران الجواب بالفاء:
1. **جملة اسمية:** إن تنصروا الله (فاللهُ ناصركم).
2. **جملة فعلية طلبية (أمر، نهي، استفهام):** إن أقبل صديقك (فأكرمْهُ).
3. **فعلها جامد (ليس، نعم، بئس، عسى):** من غشنا (فليسَ منا).
4. **مصدرة بـ (ما) أو (لن):** إن عصيت (فما تفلح)، (فلن تنجح).
5. **مصدرة بـ (قد):** إن تجتهد (فقد أصبتَ).
6. **مصدرة بالتنفيس (السين أو سوف):** من يزرع خيراً (فسيحصده).', 'اقتران جواب الشرط بالفاء, اسمية طلبية وبجامد, فليس منا, جزم جواب الشرط', 1);


    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'الإملاء: تطبيقات إملائية اختبارية', 'أن يتدرب الطالب على تطبيق قواعد الإملاء السابقة في نصوص وفقرات إملائية معقدة.', '# قطعة إملائية وتطبيقات اختبارية

- كتابة قطعة إملائية تشتمل على همزات الوصل والقطع، وحذف ألف (ما) الاستفهامية، وألف ابن.
- تدريبات الإملاء المنظور والاختباري.
- التقييم الذاتي والتصويب الإملائي المباشر.', 3, true)
    RETURNING id INTO v_lesson_id;


    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'test_dictation', 'مهارة الاستماع والكتابة', 'الاستماع الواعي للنطق والتمييز بين التنوين والنون الساكنة والألف الفارقة.', 1, true);


    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'حذف ألف ما', 'اكتب جملة: «فيم تفكر؟» إملاءً صحيحاً.', 'فِيمَ تُفَكِّرُ؟ (بحذف الألف من ما وفتح الميم).', 'في + ما الاستفهامية تحذف ألفها.', 'easy', 1, true);


    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'ما الكتابة الإملائية الصحيحة لعبارة (بـ + ما) الاستفهامية؟', '["بِمَ؟", "بما؟", "بماء؟", "بمى؟"]'::jsonb, '"بِمَ؟"'::jsonb, 'تحذف ألف ما الاستفهامية بعد حرف الجر الباء.', 'easy', 1, true);


    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc1_id, v_lesson_id, 1, '# قطعة إملائية وتطبيقات اختبارية

- كتابة قطعة إملائية تشتمل على همزات الوصل والقطع، وحذف ألف (ما) الاستفهامية، وألف ابن.
- تدريبات الإملاء المنظور والاختباري.
- التقييم الذاتي والتصويب الإملائي المباشر.', 'إملاء اختباري, تطبيقات إملائية, مهارة الكتابة, تصحيح الأخطاء', 1);


    INSERT INTO units (part_id, title, description, sort_order, is_published)
    VALUES (v_part1_id, 'الوحدة الثامنة: شخصيات إسلامية', 'الإمام الشافعي (قراءة)، وتطبيقات نحوية، وزيادة الألف والواو إملائياً.', 8, true)
    RETURNING id INTO v_unit_id;


    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'الإمام الشافعي (قراءة وتحليل)', 'أن يتعرف الطالب على سيرة الإمام الشافعي، نشأته، فصاحته اللغوية، وتأسيسه لعلم أصول الفقه.', '# الإمام محمد بن إدريس الشافعي (عالم قريش)

## محاور سيرة الإمام الشافعي:
1. **النشأة والحرص على العلم:** نشأ يتيماً في مكة وحفظ القرآن وهو ابن سبع سنين، والموطأ وهو ابن عشر سنين.
2. **الفصاحة وعلوم اللغة:** لازم قبيلة هذيل في البادية عشرين عاماً يروي أشعارهم حتى صار حجة لغوية كبرى استشهد به الأصمعي وأحمد بن حنبل.
3. **تأسيس علم أصول الفقه:** ألف كتابه العظيم «الرسالة»، فوضع أول كتاب منظم يضبط قواعد الاستنباط الفقهي.
4. **حكمه وشعره الخالد:** تميز بالحكمة والزهد، ومن شعره:
«تَوَكَّلْتُ فِي رِزْقِي عَلَى اللَّهِ خَالِقِي ... وَأَيْقَنْتُ أَنَّ اللَّهَ لا شَكَّ رَازِقِي».', 1, true)
    RETURNING id INTO v_lesson_id;


    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'biography', 'عبقرية الشافعي', 'جمع بين علم الحديث وفقه الرأي والبيان اللغوي المعجز، فكان شمس الأيام وعافية الناس.', 1, true);


    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'كتاب الرسالة', 'ما هو أول كتاب مدون في علم أصول الفقه؟ ومن مؤلفه؟', 'كتاب «الرسالة» لمؤلفه الإمام الشافعي رحمه الله.', 'وضع فيه القواعد المنهجية لاستنباط الأحكام الشرعية من الكتاب والسنة.', 'easy', 1, true);


    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'ما القبيلة العربية الأصيلة التي لازمها الشافعي في البادية لتعلم فصاحة اللغة وشعرها؟', '["قبيلة هذيل", "قبيلة قريش", "قبيلة طيء", "قبيلة هوازن"]'::jsonb, '"قبيلة هذيل"'::jsonb, 'لازم الشافعي هذيلاً في البادية ليتعلم فصاحة اللسان العربي الأصيل.', 'easy', 1, true);


    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc1_id, v_lesson_id, 1, '# الإمام محمد بن إدريس الشافعي (عالم قريش)

## محاور سيرة الإمام الشافعي:
1. **النشأة والحرص على العلم:** نشأ يتيماً في مكة وحفظ القرآن وهو ابن سبع سنين، والموطأ وهو ابن عشر سنين.
2. **الفصاحة وعلوم اللغة:** لازم قبيلة هذيل في البادية عشرين عاماً يروي أشعارهم حتى صار حجة لغوية كبرى استشهد به الأصمعي وأحمد بن حنبل.
3. **تأسيس علم أصول الفقه:** ألف كتابه العظيم «الرسالة»، فوضع أول كتاب منظم يضبط قواعد الاستنباط الفقهي.
4. **حكمه وشعره الخالد:** تميز بالحكمة والزهد، ومن شعره:
«تَوَكَّلْتُ فِي رِزْقِي عَلَى اللَّهِ خَالِقِي ... وَأَيْقَنْتُ أَنَّ اللَّهَ لا شَكَّ رَازِقِي».', 'الإمام الشافعي, كتاب الرسالة, علم أصول الفقه, قبيلة هذيل, عالم قريش', 1);


    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'النحو والصرف: تطبيقات نحوية على أساليب الشرط', 'أن يحلل الطالب جملاً شرطية مقترنة بالفاء وغير مقترنة ويوضح علامات الإعراب.', '# مراجعة وتطبيقات على أسلوب الشرط

- التمييز بين جواب الشرط المجزوم وجواب الشرط المقترن بالفاء.
- إعراب جمل من عيون الشعر العربي والنصوص القرآنية.
- تحويل الجمل الشرطية من صيغة غير مقترنة إلى صيغة واجبة الاقتران بالفاء.', 2, true)
    RETURNING id INTO v_lesson_id;


    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'grammar_practice', 'تحويل الجمل', 'إن تسافر تجدْ خيراً -> إن تسافر (فستجدُ) خيراً (وجب اقتران الجواب بالفاء لدخول السين).', 1, true);


    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'إعراب الفعل بعد الفاء', 'أعرب الفعل (ينجح) في: «إن تجتهدْ فستنجحُ».', 'فعل مضارع مرفوع بالضمة لوجود السين، والجملة (فستنجح) في محل جزم جواب الشرط.', 'دخول السين والفاء يرفع الفعل المضارع وتصبح الجملة كلها في محل جزم.', 'medium', 1, true);


    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'ما إعراب الفعل المضارع (تسعد) في جملة: «إن تطع ربك فسوف تسعدُ»؟', '["مرفوع بالضمة الظاهرة", "مجزوم بالسكون", "منصوب بالفتحة", "مبني"]'::jsonb, '"مرفوع بالضمة الظاهرة"'::jsonb, 'يرفع الفعل بعد سوف، وتكون الجملة بأكملها في محل جزم.', 'easy', 1, true);


    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc1_id, v_lesson_id, 1, '# مراجعة وتطبيقات على أسلوب الشرط

- التمييز بين جواب الشرط المجزوم وجواب الشرط المقترن بالفاء.
- إعراب جمل من عيون الشعر العربي والنصوص القرآنية.
- تحويل الجمل الشرطية من صيغة غير مقترنة إلى صيغة واجبة الاقتران بالفاء.', 'تطبيقات نحوية, جزم المضارع, اقتران الجواب بالفاء, إعراب الجملة الشرطية', 1);


    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'الإملاء: زيادة الألف والواو في الكلمات', 'أن يتعرف الطالب على مواضع زيادة الألف والواو رسماً دون نطق (عمرو، أولئك، أولو).', '# زيادة الألف والواو إملائياً

## 1. زيادة الألف:
- بعد واو الجماعة في الأفعال (الألف الفارقة): كتبوا، لم يكتبوا، اكتبوا.
- في تنوين النصب: رأيتُ رجلاً، كتاباً (ما لم ينتهِ بتاء مربوطة أو همزة قبلها ألف).
- في كلمة (مائة ومائتان).

## 2. زيادة الواو:
- في كلمة (عَمْرٍو): للتفريق بينها وبين (عُمَرَ) في حالتي الرفع والجر: «جاء عَمْرٌو»، «مررت بعَمْرٍو»، وتسقط في النصب: «رأيتُ عَمْراً».
- في أسماء الإشارة: (أولئك، أولي، أولاء).
- في كلمة (أُولُو وأُولات): بمعنى أصحاب وصاحبات.', 3, true)
    RETURNING id INTO v_lesson_id;


    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'spelling_rule', 'واو عمرو', 'تزاد الواو في عمرو للتفريق بينه وبين عمر الممنوع من الصرف، وتحذف في النصب لأن التنوين يكفي للتفريق.', 1, true);


    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'عمرو في النصب', 'لماذا لم تزاد الواو في جملة: «رأيتُ عَمْراً»؟', 'لأن تنوين النصب (الألف) كافٍ للتفريق بينه وبين (عُمَرَ) الذي لا ينون لمنعه من الصرف.', 'قاعدة واو عمرو.', 'medium', 1, true);


    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'لماذا تزاد الواو في كلمة (عَمْرو) رفعاً وجراً؟', '["للتفريق بينها وبين كلمة (عُمَر)", "لأنها من الأسماء الخمسة", "للزينة فقط", "لأنها جمع"]'::jsonb, '"للتفريق بينها وبين كلمة (عُمَر)"'::jsonb, 'زيادة الواو في عمرو اصطلاح إملائي للتفريق بين العلمين.', 'easy', 1, true);


    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc1_id, v_lesson_id, 1, '# زيادة الألف والواو إملائياً

## 1. زيادة الألف:
- بعد واو الجماعة في الأفعال (الألف الفارقة): كتبوا، لم يكتبوا، اكتبوا.
- في تنوين النصب: رأيتُ رجلاً، كتاباً (ما لم ينتهِ بتاء مربوطة أو همزة قبلها ألف).
- في كلمة (مائة ومائتان).

## 2. زيادة الواو:
- في كلمة (عَمْرٍو): للتفريق بينها وبين (عُمَرَ) في حالتي الرفع والجر: «جاء عَمْرٌو»، «مررت بعَمْرٍو»، وتسقط في النصب: «رأيتُ عَمْراً».
- في أسماء الإشارة: (أولئك، أولي، أولاء).
- في كلمة (أُولُو وأُولات): بمعنى أصحاب وصاحبات.', 'زيادة الألف والواو, واو عمرو, أولئك, أولو العلم, تنوين النصب', 1);


    INSERT INTO units (part_id, title, description, sort_order, is_published)
    VALUES (v_part1_id, 'الوحدة التاسعة: علوم وتكنولوجيا', 'ثورة المعلومات (قراءة)، وأسلوب التعجب نحوياً، وإملاء اختباري وتطبيقات.', 9, true)
    RETURNING id INTO v_unit_id;


    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'ثورة المعلومات (قراءة وتحليل)', 'أن يستوعب الطالب التطور الرقمي الهائل في عصر المعلومات، ومخاطر الفجوة الرقمية والذكاء الاصطناعي والاستخدام الرشيد للتقنية.', '# ثورة المعلومات وتحديات العصر الرقمي

## محاور الدرس:
1. **الانفجار المعرفي:** تضاعف المعرفة البشرية في ساعات بفضل الحواسيب وشبكات الإنترنت وقواعد البيانات السحابية.
2. **تطبيقات الثورة التكنولوجية:** التعليم الإلكتروني، الطب الرقمي، التجارة الإلكترونية، والذكاء الاصطناعي.
3. **سلبيات وسوء الاستخدام:** إدمان الشاشات، انتهاك الخصوصية، تزييف الأخبار، وتراجع القراءة المتعمقة.
4. **الواجب الحضاري:** توظيف التكنولوجيا في التنمية وخدمة المجتمع وبناء المحتوى العربي الهادف.', 1, true)
    RETURNING id INTO v_lesson_id;


    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'technology', 'الاستخدام الرشيد', 'التكنولوجيا أداة وسلاح ذو حدين، والعبرة بوعي الإنسان في تسخيرها للخير والبناء.', 1, true);


    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'إيجابيات التقنية', 'اذكر اثنين من الآثار الإيجابية لثورة المعلومات على التعليم.', 'إتاحة مصادر المعرفة المفتوحة للجميع في أي وقت، وتيسير التعليم عن بُعد والتعلم الذاتي.', 'دمقرطة التعليم وتيسير الوصول للمعلومات.', 'easy', 1, true);


    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'ما هو التحدي الأخلاقي والفكري الأخطر لثورة المعلومات وشبكات التواصل؟', '["انتهاك الخصوصية ونشر الشائعات والأخبار المزيفة", "سرعة التصفح", "رخص الأجهزة", "كثرة الألوان"]'::jsonb, '"انتهاك الخصوصية ونشر الشائعات والأخبار المزيفة"'::jsonb, 'التزييف وتضليل الرأي العام من أخطر آفات العصر الرقمي.', 'easy', 1, true);


    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc1_id, v_lesson_id, 1, '# ثورة المعلومات وتحديات العصر الرقمي

## محاور الدرس:
1. **الانفجار المعرفي:** تضاعف المعرفة البشرية في ساعات بفضل الحواسيب وشبكات الإنترنت وقواعد البيانات السحابية.
2. **تطبيقات الثورة التكنولوجية:** التعليم الإلكتروني، الطب الرقمي، التجارة الإلكترونية، والذكاء الاصطناعي.
3. **سلبيات وسوء الاستخدام:** إدمان الشاشات، انتهاك الخصوصية، تزييف الأخبار، وتراجع القراءة المتعمقة.
4. **الواجب الحضاري:** توظيف التكنولوجيا في التنمية وخدمة المجتمع وبناء المحتوى العربي الهادف.', 'ثورة المعلومات, العلوم والتكنولوجيا, الذكاء الاصطناعي, المحتوى الرقمي, التعليم الإلكتروني', 1);


    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'النحو والصرف: أسلوب التعجب (صيغتا ما أفعله وأفعل به)', 'أن يتعرف الطالب على صيغتي التعجب القياسيتين وشروط الفعل الذي يصاغ منه التعجب.', '# أسلوب التعجب القياسي

## 1. الصيغتان القياسيتان:
### أ) صيغة (ما أَفْعَلَهُ!):
- مثال: «ما أَجْمَلَ السَّمَاءَ!»
- إعرابها: **ما:** تعجبية نكرة تامة مبنية على السكون في محل رفع مبتدأ. **أجملَ:** فعل ماضٍ جامد للتعجب مبني على الفتح، والفاعل ضمير مستتر وجوباً تقديره هو. **السماءَ:** متعجب منه مفعول به منصوب بالفتحة. والجملة الفعلية في محل رفع خبر المبتدأ.

### ب) صيغة (أَفْعِلْ بِهِ!):
- مثال: «أَجْمِلْ بِالسَّمَاءِ!»
- إعرابها: **أجملْ:** فعل ماضٍ جاء على صيغة الأمر للتعجب مبني على السكون. **الباء:** حرف جر زائد. **السماءِ:** فاعل مجرور لفظاً مرفوع محلاً.

## 2. شروط صياغة التعجب المباشرة:
ثلاثي، تام، مثبت، متصرف، مبني للمعلوم، قابل للتفاوت، ليس الوصف منه على أفعل فعلاء.', 2, true)
    RETURNING id INTO v_lesson_id;


    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'grammar_rule', 'التعجب غير المباشر', 'إذا فقد الفعل أحد الشروط نأتي بفعل تعجب مساعد (ما أشد، ما أحسن) ثم المصدر الصريح أو المؤول.', 1, true);


    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'إعراب ما أفعله', 'أعرب جملة: «ما أعظمَ الصدقَ!».', 'ما: تعجبية مبتدأ، أعظمَ: فعل ماضٍ للتعجب فاعله مستتر، الصدقَ: مفعول به منصوب، والجملة خبر.', 'إعراب صيغة ما أفعله القياسية.', 'easy', 1, true);


    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'ما إعراب المتعجب منه في صيغة (أَفْعِلْ بِهِ) نحو: «أَعْظِمْ بِالعِلْمِ!»؟', '["فاعل مجرور لفظاً بالباء الزائدة مرفوع محلاً", "مفعول به منصوب", "مبتدأ", "اسم مجرور بحرف أصلي"]'::jsonb, '"فاعل مجرور لفظاً بالباء الزائدة مرفوع محلاً"'::jsonb, 'الباء حرف جر زائد والمتعجب منه فاعل مجرور لفظاً مرفوع محلاً.', 'easy', 1, true);


    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc1_id, v_lesson_id, 1, '# أسلوب التعجب القياسي

## 1. الصيغتان القياسيتان:
### أ) صيغة (ما أَفْعَلَهُ!):
- مثال: «ما أَجْمَلَ السَّمَاءَ!»
- إعرابها: **ما:** تعجبية نكرة تامة مبنية على السكون في محل رفع مبتدأ. **أجملَ:** فعل ماضٍ جامد للتعجب مبني على الفتح، والفاعل ضمير مستتر وجوباً تقديره هو. **السماءَ:** متعجب منه مفعول به منصوب بالفتحة. والجملة الفعلية في محل رفع خبر المبتدأ.

### ب) صيغة (أَفْعِلْ بِهِ!):
- مثال: «أَجْمِلْ بِالسَّمَاءِ!»
- إعرابها: **أجملْ:** فعل ماضٍ جاء على صيغة الأمر للتعجب مبني على السكون. **الباء:** حرف جر زائد. **السماءِ:** فاعل مجرور لفظاً مرفوع محلاً.

## 2. شروط صياغة التعجب المباشرة:
ثلاثي، تام، مثبت، متصرف، مبني للمعلوم، قابل للتفاوت، ليس الوصف منه على أفعل فعلاء.', 'أسلوب التعجب, ما أفعله, أفعل به, شروط صياغة التعجب, قواعد تاسع', 1);


    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'الإملاء: تطبيقات وتدريبات إملائية اختبارية', 'أن يتقن الطالب مهارة استخراج وتطبيق قواعد الزيادة والحذف في نصوص لغوية سليمة.', '# تطبيقات إملائية متنوعة

- التدرب على كتابة الأفعال المتصلة بواو الجماعة والتفريق بينها وبين الأسماء.
- تدريبات على كتابة علامات التعجب (!) وعلامات الاستفهام (؟) والنقطتين الرأسيتين.
- قطعة إملاء منظورة تركز على ضبط الكلمات المصروفة والممنوعة من الصرف وواو عمرو.', 3, true)
    RETURNING id INTO v_lesson_id;


    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'spelling_exercise', 'علامات الترقيم', 'وضع علامة التعجب (!) في ختام جملة التعجب واجب إملائياً.', 1, true);


    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'علامة الترقيم', 'ما هي علامة الترقيم التي توضع في نهاية جملة: «ما أنبلَ التضحية»؟', 'علامة التعجب (!).', 'لأن الجملة أسلوب تعجب قياسي.', 'easy', 1, true);


    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'أي علامات الترقيم التالية تناسب جملة: «ما أحسنَ مساعدةَ المحتاجين»؟', '["علامة التعجب (!)", "النقطة (.)", "الفاصلة (،)", "علامة الاستفهام (؟)"]'::jsonb, '"علامة التعجب (!)"'::jsonb, 'أسلوب التعجب يختم بعلامة التعجب تأكيداً للتأثر النفسي.', 'easy', 1, true);


    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc1_id, v_lesson_id, 1, '# تطبيقات إملائية متنوعة

- التدرب على كتابة الأفعال المتصلة بواو الجماعة والتفريق بينها وبين الأسماء.
- تدريبات على كتابة علامات التعجب (!) وعلامات الاستفهام (؟) والنقطتين الرأسيتين.
- قطعة إملاء منظورة تركز على ضبط الكلمات المصروفة والممنوعة من الصرف وواو عمرو.', 'إملاء اختباري, علامات الترقيم, علامة التعجب, كتابة صحيحة', 1);


    INSERT INTO units (part_id, title, description, sort_order, is_published)
    VALUES (v_part1_id, 'الوحدة العاشرة: من ذاكرة التاريخ', 'دماء الحجيج (قراءة)، وأسلوب المدح والذم (نعم وبئس وحبذا ولا حبذا)، وتطبيقات وصل (ما).', 10, true)
    RETURNING id INTO v_unit_id;


    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'دماء الحجيج (قراءة وتحليل تاريخي)', 'أن يستعرض الطالب الأحداث التاريخية في انتهاك حرمة البيت الحرام وقتل الحجاج والدروس المستفادة في صيانة المقدسات.', '# دماء الحجيج: عبرة من ذاكرة التاريخ

## محاور الدرس:
- قدسية البيت الحرام والبلد الآمن والأشهر الحرم التي عظمها الله وحرم فيها سفك الدماء.
- الشواهد التاريخية لجرائم استهداف قوافل الحجاج الآمنين وقتلهم وظلم المعتدين.
- مجزرة تنومة (1923م) وما حل بالحجاج اليمنيين العزل من غدر وعدوان غاشم.
- المسؤولية التاريخية والأخلاقية للأمة في حماية المشاعر المقدسة وإدارتها بأمان ونزاهة لجميع المسلمين.', 1, true)
    RETURNING id INTO v_lesson_id;


    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'history_lesson', 'حرمة البيت الحرام', 'قال تعالى: ﴿ومن يرد فيه بإلحاد بظلم نذقه من عذاب أليم﴾.', 1, true);


    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'جريمة تنومة', 'ما الجريمة النكراء التي تعرض لها الحجاج اليمنيون عام 1923م في وادي تنومة؟', 'مجزرة وحشية غادرة تم فيها قتل أكثر من ثلاثة آلاف حاج يمني أعزل وهم محرمون قاصدون بيت الله الحرام.', 'وصمة عار في تاريخ الغدر والتعدي على الحجاج الآمنين.', 'easy', 1, true);


    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'ما هو الوعيد الإلهي الشديد لمن ينوي الظلم والإفساد في الحرم المكي الشريف؟', '["نذقه من عذاب أليم", "المغفرة", "السلام", "الرفعة"]'::jsonb, '"نذقه من عذاب أليم"'::jsonb, '﴿ومن يرد فيه بإلحاد بظلم نذقه من عذاب أليم﴾.', 'easy', 1, true);


    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc1_id, v_lesson_id, 1, '# دماء الحجيج: عبرة من ذاكرة التاريخ

## محاور الدرس:
- قدسية البيت الحرام والبلد الآمن والأشهر الحرم التي عظمها الله وحرم فيها سفك الدماء.
- الشواهد التاريخية لجرائم استهداف قوافل الحجاج الآمنين وقتلهم وظلم المعتدين.
- مجزرة تنومة (1923م) وما حل بالحجاج اليمنيين العزل من غدر وعدوان غاشم.
- المسؤولية التاريخية والأخلاقية للأمة في حماية المشاعر المقدسة وإدارتها بأمان ونزاهة لجميع المسلمين.', 'دماء الحجيج, مجزرة تنومة, حرمة الحرم, التاريخ اليمني, البلد الآمن', 1);


    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'النحو والصرف: أسلوب المدح والذم (نعم وبئس وحبذا ولا حبذا)', 'أن يتعرف الطالب على أركان أسلوبي المدح والذم وأحكام الفاعل والمخصوص بالمدح والذم.', '# أسلوب المدح والذم

## 1. أركان أسلوب المدح والذم:
فعل المدح أو الذم + الفاعل + المخصوص بالمدح أو الذم.

## 2. أفعال المدح والذم:
- للمدح: **نِعْمَ**، **حَبَّذَا**.
- للذم: **بِئْسَ**، **سَاءَ**، **لَا حَبَّذَا**.

## 3. صور فاعل (نعم وبئس):
1. معرف بـ (الـ): نعمَ الخُلُقُ الصدقُ.
2. مضاف إلى معرف بـ (الـ): نعمَ خُلُقُ المرءِ الأمانةُ.
3. ضمير مستتر مفسر بنكرة تعرب تمييزاً: نعمَ خُلُقاً الوفاءُ.
4. كلمة (ما) أو (من) الموصولة: نعمَ ما تفعلُ الإحسانُ.

## 4. إعراب المخصوص بالمدح أو الذم:
مبتدأ مؤخر مرفوع والجملة قبله خبر مقدم، أو خبر لمبتدأ محذوف وجوباً.', 2, true)
    RETURNING id INTO v_lesson_id;


    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'grammar_rule', 'فاعل حبذا', 'في (حبذا) و(لا حبذا): اسم الإشارة (ذا) هو الفاعل دائماً، والمخصوص بعده مبتدأ مؤخر وجوباً.', 1, true);


    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'إعراب المخصوص', 'أعرب كلمة (الصدقُ) في: «نِعْمَ الخُلُقُ الصدقُ».', 'الصدقُ: مبتدأ مؤخر مرفوع وعلامة رفعه الضمة (والجملة الفعلية نعم الخلق خبر مقدم).', 'المخصوص بالمدح يعرب مبتدأ مؤخراً أو خبراً لمبتدأ محذوف.', 'easy', 1, true);


    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'ما إعراب كلمة (رجلاً) في جملة: «نِعْمَ رجلاً المخلصُ»؟', '["تمييز منصوب يفسر الفاعل المستتر", "فاعل مرفوع", "مفعول به", "حال"]'::jsonb, '"تمييز منصوب يفسر الفاعل المستتر"'::jsonb, 'إذا جاءت نكرة منصوبة بعد نعم أو بئس أعربت تمييزاً والفاعل ضمير مستتر.', 'easy', 1, true);


    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc1_id, v_lesson_id, 1, '# أسلوب المدح والذم

## 1. أركان أسلوب المدح والذم:
فعل المدح أو الذم + الفاعل + المخصوص بالمدح أو الذم.

## 2. أفعال المدح والذم:
- للمدح: **نِعْمَ**، **حَبَّذَا**.
- للذم: **بِئْسَ**، **سَاءَ**، **لَا حَبَّذَا**.

## 3. صور فاعل (نعم وبئس):
1. معرف بـ (الـ): نعمَ الخُلُقُ الصدقُ.
2. مضاف إلى معرف بـ (الـ): نعمَ خُلُقُ المرءِ الأمانةُ.
3. ضمير مستتر مفسر بنكرة تعرب تمييزاً: نعمَ خُلُقاً الوفاءُ.
4. كلمة (ما) أو (من) الموصولة: نعمَ ما تفعلُ الإحسانُ.

## 4. إعراب المخصوص بالمدح أو الذم:
مبتدأ مؤخر مرفوع والجملة قبله خبر مقدم، أو خبر لمبتدأ محذوف وجوباً.', 'أسلوب المدح والذم, نعم وبئس, حبذا ولا حبذا, فاعل نعم وبئس, المخصوص بالمدح', 1);


    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'الإملاء: وصل (ما) بما قبلها (ما الموصولة والزائدة والكافة)', 'أن يميز الطالب بين الحالات التي توصل فيها (ما) بالكلمة قبلها والحالات التي تفصل فيها.', '# وصل (ما) بما قبلها وفصلها

## 1. مواضع وصل (ما):
- **الكافة:** تتصل بإنَّ وأخواتها فتكفها عن العمل (إنَّما المؤمنون إخوة)، وتتصل بالأفعال: قلَّما، طالما، كثرما.
- **الزائدة:** تتصل بحروف الجر: (عَمَّا، مِمَّا، بِمَا، كَمَا) وبأدوات الشرط: (أينما، كيفما، حيثما، إذا ما).
- **المبهمة:** تتصل بكلمة (مثل) أو (نعم): «نعِمَّا يعظكم به».

## 2. مواضع فصل (ما):
- إذا كانت (ما) موصولة أو استفهامية غير مدمجة: «إنَّ ما تفعلُه مسجلٌ عليك» (إن الذي تفعله).', 3, true)
    RETURNING id INTO v_lesson_id;


    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'spelling_rule', 'ما الكافة', 'تكف إن وأخواتها عن نصب الاسم، فيعرب ما بعدها مبتدأ مرفوعاً: ﴿إنما المؤمنون إخوة﴾.', 1, true);


    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'وصل إنما', 'لماذا وصلت (ما) بـ (إنّ) في قوله تعالى: ﴿إِنَّمَا الْمُؤْمِنُونَ إِخْوَةٌ﴾؟', 'لأنها (ما) الكافة التي كفت (إنّ) عن العمل وأبطلت اختصاصها بالجملة الاسمية.', 'تكتب متصلة كلمة واحدة.', 'easy', 1, true);


    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'في أي الآيات الكريمة جاءت (ما) كافة موصولة بـ (إنّ)؟', '["إنما المؤمنون إخوة", "إن ما عندكم ينفد", "إن ما توعدون لآت", "اعلم أن ما تقوله حق"]'::jsonb, '"إنما المؤمنون إخوة"'::jsonb, '(إنما) كتبت متصلة لأنها ما الكافة.', 'easy', 1, true);


    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc1_id, v_lesson_id, 1, '# وصل (ما) بما قبلها وفصلها

## 1. مواضع وصل (ما):
- **الكافة:** تتصل بإنَّ وأخواتها فتكفها عن العمل (إنَّما المؤمنون إخوة)، وتتصل بالأفعال: قلَّما، طالما، كثرما.
- **الزائدة:** تتصل بحروف الجر: (عَمَّا، مِمَّا، بِمَا، كَمَا) وبأدوات الشرط: (أينما، كيفما، حيثما، إذا ما).
- **المبهمة:** تتصل بكلمة (مثل) أو (نعم): «نعِمَّا يعظكم به».

## 2. مواضع فصل (ما):
- إذا كانت (ما) موصولة أو استفهامية غير مدمجة: «إنَّ ما تفعلُه مسجلٌ عليك» (إن الذي تفعله).', 'وصل ما بما قبلها, ما الكافة, ما الزائدة, إنما المؤمنون إخوة, إملاء تاسع', 1);


    INSERT INTO units (part_id, title, description, sort_order, is_published)
    VALUES (v_part1_id, 'الوحدة الحادية عشرة: مهن وأعمال', 'في سبيل التعليم (نصوص وتذوق)، وأسلوب الإغراء والتحذير، وإملاء اختباري وتطبيقات.', 11, true)
    RETURNING id INTO v_unit_id;


    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'في سبيل التعليم (نصوص وتذوق أدبي)', 'أن يقدر الطالب رسالة المعلم والتعليم ودور العلم في بناء الأجيال والنهضة الإنسانية.', '# في سبيل التعليم ورسالة المعلم

## مضامين النص الأدبي:
- قداسة مهنة التعليم ورسالة المعلم السامية التي تحاكي رسالة الأنبياء والمرسلين.
- الصبر على مشاق التوجيه والتربية وبذل الجهد لإخراج العقول من ظلمات الجهل إلى نور المعرفة.
- فضل طالب العلم وحرصه على التحصيل والاجتهاد لخدمة وطنه وأمته.
- التقدير المجتمعي للمعلم والاعتراف بفضله وصنائعه العظيمة.', 1, true)
    RETURNING id INTO v_lesson_id;


    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'appreciation', 'مكانة المعلم', '«قم للمعلم وفّهِ التبجيلا ... كاد المعلم أن يكون رسولا».', 1, true);


    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'أثر المعلم', 'بماذا شبه الأدباء رسالة المعلم في المجتمع؟', 'بالشمعة التي تحترق لتنير دروب الآخرين، وبالغيث الذي يحيي الأرض الموات.', 'تجسيد للبذل والعطاء المتجرد.', 'easy', 1, true);


    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'ما هو الواجب الأهم للطلاب تجاه معلميهم كما يقرره النص الأدبي؟', '["التوقير والاحترام والعمل بتوجيهاتهم العلمية", "النسيان", "الجدال بغير علم", "إهمال الواجبات"]'::jsonb, '"التوقير والاحترام والعمل بتوجيهاتهم العلمية"'::jsonb, 'توقير المعلم أصل من أصول طلب العلم والنجاح.', 'easy', 1, true);


    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc1_id, v_lesson_id, 1, '# في سبيل التعليم ورسالة المعلم

## مضامين النص الأدبي:
- قداسة مهنة التعليم ورسالة المعلم السامية التي تحاكي رسالة الأنبياء والمرسلين.
- الصبر على مشاق التوجيه والتربية وبذل الجهد لإخراج العقول من ظلمات الجهل إلى نور المعرفة.
- فضل طالب العلم وحرصه على التحصيل والاجتهاد لخدمة وطنه وأمته.
- التقدير المجتمعي للمعلم والاعتراف بفضله وصنائعه العظيمة.', 'في سبيل التعليم, رسالة المعلم, مهن وأعمال, نصوص وتذوق, كاد المعلم أن يكون رسولا', 1);


    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'النحو والصرف: أسلوب الإغراء وأسلوب التحذير', 'أن يتعرف الطالب على صور المغرى به والمحذر منه وإعرابهما وأحكام حذف الفعل.', '# أسلوب الإغراء وأسلوب التحذير

## 1. أسلوب الإغراء:
- حث المخاطب على أمر محمود ليفعله.
- صوره: **مفرد** (الصدقَ يا فتى)، **مكرر** (الصدقَ الصدقَ)، **معطوف** (الصدقَ والأمانةَ).
- **إعراب المغرى به:** مفعول به منصوب لفعل محذوف تقديره (الْزَمْ).

## 2. أسلوب التحذير:
- تنبيه المخاطب على أمر مكروه ليتجنبه.
- صوره: **مفرد** (الكذبَ يا فتى)، **مكرر** (الكذبَ الكذبَ)، **معطوف** (الكذبَ والخيانةَ)، أو بلفظ **إيّاكَ** (إياكَ والكذبَ).
- **إعراب المحذر منه:** مفعول به منصوب لفعل محذوف تقديره (احْذَرْ).

## 3. حكم حذف الفعل:
- **جائز:** في حالة الإفراد (الصدقَ = الزم الصدقَ).
- **واجب:** في حالات التكرار والعطف ومع لفظ (إياك).', 2, true)
    RETURNING id INTO v_lesson_id;


    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'grammar_rule', 'تحذير بإياك', 'إياك: ضمير منفصل مبني في محل نصب مفعول به لفعل محذوف تقديره أحذر.', 1, true);


    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'إعراب إياك والكسل', 'أعرب جملة: «إيَّاكَ والكسلَ!».', 'إيَّاكَ: ضمير مبني في محل نصب مفعول به لفعل محذوف (أحذر). الواو: عاطفة. الكسلَ: مفعول به لفعل محذوف (واحذر الكسلَ).', 'أسلوب تحذير بلفظ إياك حكم حذف الفعل فيه واجب.', 'medium', 1, true);


    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'ما إعراب كلمة (العلمَ) في جملة: «العلمَ والعملَ يا شبابَ اليمن!»؟', '["مفعول به منصوب على الإغراء بفعل محذوف تقديره الزم", "مبتدأ مرفوع", "خبر لمبتدأ محذوف", "فاعل"]'::jsonb, '"مفعول به منصوب على الإغراء بفعل محذوف تقديره الزم"'::jsonb, 'أسلوب إغراء معطوف، والمنصوب مفعول به لفعل محذوف وجوباً.', 'easy', 1, true);


    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc1_id, v_lesson_id, 1, '# أسلوب الإغراء وأسلوب التحذير

## 1. أسلوب الإغراء:
- حث المخاطب على أمر محمود ليفعله.
- صوره: **مفرد** (الصدقَ يا فتى)، **مكرر** (الصدقَ الصدقَ)، **معطوف** (الصدقَ والأمانةَ).
- **إعراب المغرى به:** مفعول به منصوب لفعل محذوف تقديره (الْزَمْ).

## 2. أسلوب التحذير:
- تنبيه المخاطب على أمر مكروه ليتجنبه.
- صوره: **مفرد** (الكذبَ يا فتى)، **مكرر** (الكذبَ الكذبَ)، **معطوف** (الكذبَ والخيانةَ)، أو بلفظ **إيّاكَ** (إياكَ والكذبَ).
- **إعراب المحذر منه:** مفعول به منصوب لفعل محذوف تقديره (احْذَرْ).

## 3. حكم حذف الفعل:
- **جائز:** في حالة الإفراد (الصدقَ = الزم الصدقَ).
- **واجب:** في حالات التكرار والعطف ومع لفظ (إياك).', 'أسلوب الإغراء, أسلوب التحذير, إياك والكذب, حذف الفعل وجوبا, مفعول به', 1);


    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'الإملاء: تطبيقات وتدريبات اختبارية', 'أن يطبق الطالب مهارات الإملاء في كتابة جمل الإغراء والتحذير وعلامات الترقيم.', '# تطبيقات إملائية متنوعة

- كتابة جمل الإغراء والتحذير مع علامات التأثر والتعجب.
- تدريبات على وصل وفصل (ما) مع مختلف الأدوات.
- معالجة الأخطاء الشائعة في كتابة الضمائر والهمزات.', 3, true)
    RETURNING id INTO v_lesson_id;


    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'dictation_drill', 'الدقة الإملائية', 'الانتباه إلى رسم الشدة وحركات الإعراب عند كتابة أساليب الطلب والتحذير.', 1, true);


    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'كتابة إياك', 'ما هي الهمزة في كلمة (إيَّاكَ)؟', 'همزة قطع مكسورة تكتب تحت الألف دائماً.', 'جميع الضمائر المبدوءة بهمزة همزتها همزة قطع.', 'easy', 1, true);


    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'ما نوع الهمزة في الضمير (إيَّاك) من حيث قواعد الإملاء؟', '["همزة قطع", "همزة وصل", "همزة متوسطة", "همزة متطرفة"]'::jsonb, '"همزة قطع"'::jsonb, 'الضمائر همزتها همزة قطع دائماً.', 'easy', 1, true);


    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc1_id, v_lesson_id, 1, '# تطبيقات إملائية متنوعة

- كتابة جمل الإغراء والتحذير مع علامات التأثر والتعجب.
- تدريبات على وصل وفصل (ما) مع مختلف الأدوات.
- معالجة الأخطاء الشائعة في كتابة الضمائر والهمزات.', 'إملاء اختباري, همزة إياك, تدريبات إملائية, كتابة صحيحة', 1);


    INSERT INTO units (part_id, title, description, sort_order, is_published)
    VALUES (v_part1_id, 'الوحدة الثانية عشرة: جمال اللغة العربية', 'اللغة الخالدة (قراءة)، وتطبيقات عامة على القواعد النحوية، ومراجعة إملائية شاملة.', 12, true)
    RETURNING id INTO v_unit_id;


    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'اللغة الخالدة (قراءة وتحليل)', 'أن يتعرف الطالب على خصائص اللغة العربية وخلودها بحفظ القرآن الكريم وسعة ألفاظها وتراكيبها.', '# اللغة العربية: لغة الضاد الخالدة

## خصائص ومزايا اللغة العربية:
1. **لغة القرآن الكريم:** شرفها الله بأن جعلها وعاءً لوحيه الخاتم: ﴿إنا أنزلناه قرآناً عربياً لعلكم تعقلون﴾، فكُتب لها الخلود بخلود الذكر.
2. **السعة والثراء اللفظي:** تمتلك أكبر معجم لغوي بين اللغات الحية، وبها ملايين الجذور والمفردات والمترادفات الدقيقة.
3. **الإعراب والاشتقاق:** نظام الاشتقاق يولد من الجذر الواحد عشرات الكلمات، والإعراب يحدد المعاني بدقة متناهية.
4. **البيان والجمال:** لغة الشعر والفصاحة والبلاغة التي تسحر الألباب.
5. **واجبنا نحوها:** الاعتزاز بها، والتحدث بها بفخر، وصيانتها من التغريب واللحن والتشويه.', 1, true)
    RETURNING id INTO v_lesson_id;


    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'linguistic_beauty', 'لغة الضاد', 'انفردت اللغة العربية بحرف الضاد الذي تعجز ألسنة كثيرة عن نطقه الدقيق.', 1, true);


    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'سر الخلود', 'ما السبب الجوهري الذي ضمن خلود اللغة العربية وحماها من الاندثار؟', 'ارتباطها الوثيق بالقرآن الكريم الذي تكفل الله بحفظه: ﴿إنا نحن نزلنا الذكر وإنا له لحافظون﴾.', 'حفظ القرآن تضمن حفظ الوعاء اللغوي الذي نزل به.', 'easy', 1, true);


    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'بماذا تلقب اللغة العربية لانفرادها بهذا الصوت العريق بين لغات الأرض؟', '["لغة الضاد", "لغة العين", "لغة القاف", "لغة الواو"]'::jsonb, '"لغة الضاد"'::jsonb, 'لقبت بلغة الضاد لتميزها وصعوبة مخرج هذا الحرف عند غير العرب.', 'easy', 1, true);


    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc1_id, v_lesson_id, 1, '# اللغة العربية: لغة الضاد الخالدة

## خصائص ومزايا اللغة العربية:
1. **لغة القرآن الكريم:** شرفها الله بأن جعلها وعاءً لوحيه الخاتم: ﴿إنا أنزلناه قرآناً عربياً لعلكم تعقلون﴾، فكُتب لها الخلود بخلود الذكر.
2. **السعة والثراء اللفظي:** تمتلك أكبر معجم لغوي بين اللغات الحية، وبها ملايين الجذور والمفردات والمترادفات الدقيقة.
3. **الإعراب والاشتقاق:** نظام الاشتقاق يولد من الجذر الواحد عشرات الكلمات، والإعراب يحدد المعاني بدقة متناهية.
4. **البيان والجمال:** لغة الشعر والفصاحة والبلاغة التي تسحر الألباب.
5. **واجبنا نحوها:** الاعتزاز بها، والتحدث بها بفخر، وصيانتها من التغريب واللحن والتشويه.', 'اللغة الخالدة, لغة الضاد, جماليات اللغة العربية, سعة المعجم العربي, لغة القرآن', 1);


    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'النحو والصرف: تطبيقات عامة على قواعد الجزء الأول', 'أن يربط الطالب بين موضوعات النحو المدروسة (الاستثناء، النداء، الشرط، التعجب، المدح والذم، الإغراء والتحذير).', '# تطبيقات نحوية شاملة على منهج الفصل الأول

- استخراج أساليب الاستثناء والنداء والشرط والتعجب والمدح والذم والإغراء والتحذير من قطعة جامعة.
- إعراب الكلمات المستهدفة وتحديد موقعها وعلاماتها.
- التدرب على نماذج أسئلة الامتحانات الوزارية لشهادة التعليم الأساسي (الصف التاسع).', 2, true)
    RETURNING id INTO v_lesson_id;


    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'comprehensive_grammar', 'الربط البنائي', 'القدرة على التمييز السريع بين الأساليب اللغوية المتعددة وإعراب مفرداتها.', 1, true);


    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'سؤال امتحاني وزاري', 'بين نوع الأسلوب في كل مما يأتي: 1- ما أعظمَ لغتنا! 2- نعمَ اللغةُ العربيةُ. 3- إياك وإهمالَها.', '1- أسلوب تعجب قياسي. 2- أسلوب مدح. 3- أسلوب تحذير.', 'التمييز الدقيق بين صيغ الأساليب النحوية.', 'easy', 1, true);


    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'ما نوع الأسلوب في جملة: «نِعْمَ العملُ المحافظةُ على لغةِ القرآن»؟', '["أسلوب مدح", "أسلوب ذم", "أسلوب تعجب", "أسلوب إغراء"]'::jsonb, '"أسلوب مدح"'::jsonb, 'بدأ بالفعل (نِعْمَ) فهو أسلوب مدح صريح.', 'easy', 1, true);


    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc1_id, v_lesson_id, 1, '# تطبيقات نحوية شاملة على منهج الفصل الأول

- استخراج أساليب الاستثناء والنداء والشرط والتعجب والمدح والذم والإغراء والتحذير من قطعة جامعة.
- إعراب الكلمات المستهدفة وتحديد موقعها وعلاماتها.
- التدرب على نماذج أسئلة الامتحانات الوزارية لشهادة التعليم الأساسي (الصف التاسع).', 'تطبيقات نحوية عامة, مراجعة النحو تاسع, أساليب اللغة, امتحانات وزارية', 1);


    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'الإملاء: مراجعة إملائية شاملة وتطبيقات عامة', 'أن يتمكن الطالب من صياغة وكتابة نص عربي خلوٍ من الأخطاء الإملائية الشائعة.', '# مراجعة إملائية عامة

## القواعد الإملائية المستهدفة في الجزء الأول:
1. همزتا الوصل والقطع وضوابطهما.
2. الحذف في أول الكلمة (حذف ألف الوصل في البسملة وابن والـ التعريف).
3. الحذف في وسط الكلمة (حذف ألف لكن، الرحمن، هذا، أولئك).
4. الحذف في آخر الكلمة (حذف ألف ما الاستفهامية، وحروف العلة).
5. الزيادة (زيادة الألف الفارقة، وزيادة الواو في عمرو وأولئك).
6. وصل وفصل (ما) الكافة والزائدة والموصولة.', 3, true)
    RETURNING id INTO v_lesson_id;


    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'comprehensive_spelling', 'خلاصة قواعد الإملاء', 'إتقان الرسم الإملائي صمام أمان لسلامة التعبير والمعنى في الكتابة العربية.', 1, true);


    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'تصويب نص كامل', 'صوب الأخطاء الإملائية في: «بسمك اللهم، هاذا كتابٌ مفيد ولاكنه طويل، فعَمّا تبحث؟».', 'الصواب: «باسمك اللهم (تثبت الألف لعدم تمام البسملة)، هذا (بحذف الألف)، ولكنَّه (بحذف الألف)، فعمَّ تبحث؟ (بحذف ألف ما الاستفهامية)».', 'تطبيق متقن لجميع قواعد الحذف والزيادة.', 'medium', 1, true);


    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'أي الجمل التالية خالية تماماً من أي خطأ إملائي؟', '["بسم الله الرحمن الرحيم، نعمَ الرجالُ المهندسون أولو العزم", "باسم الله الرحمن الرحيم", "نعم الرجال المهندسوا", "أولاو العزم"]'::jsonb, '"بسم الله الرحمن الرحيم، نعمَ الرجالُ المهندسون أولو العزم"'::jsonb, 'حذفت ألف البسملة التامة، ولم تلحق واو جمع المذكر ألفاً، وكتبت أولو بواو زائدة صحيحة.', 'easy', 1, true);


    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc1_id, v_lesson_id, 1, '# مراجعة إملائية عامة

## القواعد الإملائية المستهدفة في الجزء الأول:
1. همزتا الوصل والقطع وضوابطهما.
2. الحذف في أول الكلمة (حذف ألف الوصل في البسملة وابن والـ التعريف).
3. الحذف في وسط الكلمة (حذف ألف لكن، الرحمن، هذا، أولئك).
4. الحذف في آخر الكلمة (حذف ألف ما الاستفهامية، وحروف العلة).
5. الزيادة (زيادة الألف الفارقة، وزيادة الواو في عمرو وأولئك).
6. وصل وفصل (ما) الكافة والزائدة والموصولة.', 'مراجعة إملائية شاملة, قواعد الإملاء تاسع, تصويب الأخطاء, الرسم الصحيح', 1);


    RAISE NOTICE 'Arabic Part 1 completed: 12 Units and 36 official Ministry lessons successfully populated.';
END $$;
