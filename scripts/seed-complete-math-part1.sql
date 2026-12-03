-- ===========================================================================
-- Complete 22 Official Ministry Lessons for Mathematics - Part 1 (Grade 9)
-- 4 Units: Sets/Relations (7), Factoring/Fractions (8), Equations (4), Trigonometry (3)
-- Matching official textbook: كتب_الصف_التاسع/math_9_1.pdf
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

    SELECT id INTO v_subj_id FROM subjects WHERE code = 'math';
    IF v_subj_id IS NULL THEN
        RAISE EXCEPTION 'Subject math not found in subjects table.';
    END IF;

    INSERT INTO grade_subjects (grade_id, subject_id)
    VALUES (v_grade_id, v_subj_id)
    ON CONFLICT (grade_id, subject_id) DO UPDATE SET grade_id = EXCLUDED.grade_id
    RETURNING id INTO v_gs_id;

    -- Part 1
    INSERT INTO parts (grade_subject_id, part_number, title)
    VALUES (v_gs_id, 1, 'الرياضيات - الجزء الأول')
    ON CONFLICT (grade_subject_id, part_number) DO UPDATE SET title = EXCLUDED.title
    RETURNING id INTO v_part1_id;

    -- Document Part 1
    SELECT id INTO v_doc1_id FROM curriculum_documents WHERE file_url = 'كتب_الصف_التاسع/math_9_1.pdf' AND part_id = v_part1_id;
    IF v_doc1_id IS NULL THEN
        INSERT INTO curriculum_documents (grade_id, subject_id, part_id, title, file_url, processed)
        VALUES (v_grade_id, v_subj_id, v_part1_id, 'كتاب الرياضيات - الجزء الأول', 'كتب_الصف_التاسع/math_9_1.pdf', true)
        RETURNING id INTO v_doc1_id;
    ELSE
        UPDATE curriculum_documents SET title = 'كتاب الرياضيات - الجزء الأول', processed = true WHERE id = v_doc1_id;
    END IF;

    -- Clean old units and chunks for Part 1 cleanly
    DELETE FROM curriculum_chunks WHERE document_id = v_doc1_id;
    DELETE FROM units WHERE part_id = v_part1_id;


    INSERT INTO units (part_id, title, description, sort_order, is_published)
    VALUES (v_part1_id, 'الوحدة الأولى: المجموعات والعلاقات', 'طرق التعبير عن المجموعة، العمليات على المجموعات (الفرق والمتممة)، العلاقة المتعدية وعلاقة التكافؤ، التطبيق ومجموعة الأعداد الحقيقية والتطبيق الخطي.', 1, true)
    RETURNING id INTO v_unit_id;


    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'طرق التعبير عن المجموعة (السرد والصفة المميزة)', 'أن يتعرف الطالب على مفهوم المجموعة، وطرق التعبير عنها بطريقة السرد وطريقة الصفة المميزة (لفظياً ورمزياً).', '# طرق التعبير عن المجموعة

## 1. مفهوم المجموعة:
المجموعة هي تجمع من الأشياء المعرفة جيداً، ولها صفة مشتركة تميزها تماماً.

## 2. طرق التعبير عن المجموعة:
### أ) طريقة السرد (حصر العناصر):
كتابة جميع عناصر المجموعة داخل قوسين معقوفين { } مع الفصل بينها بفواصل دون تكرار العنصر، وبأي ترتيب.
- مثال: س = {٢، ٤، ٦، ٨}.

### ب) طريقة الصفة المميزة:
- أسلوب لفظي: س = مجموعة الأعداد الزوجية الأصغر من ١٠.
- أسلوب رمزي: س = {أ : أ عدد زوجي موجب، أ < ١٠}.', 1, true)
    RETURNING id INTO v_lesson_id;


    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'math_concept', 'مفهوم المجموعة', 'العنصر إما أن ينتمي (∈) أو لا ينتمي (∉) إلى المجموعة بوضوح تام.', 1, true);


    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'التعبير بالصفة المميزة', 'اكتب المجموعة س = {١، ٣، ٥، ٧، ٩} بالصفة المميزة رمزياً.', 'س = {أ : أ عدد فردي موجب، أ ≤ ٩}.', 'تحديد الخاصية المشتركة للعناصر رمزياً.', 'easy', 1, true);


    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'أي من المجموعات التالية مكتوبة بطريقة السرد؟', '["{٢، ٤، ٦}", "{أ : أ عدد زوجي}", "مجموعة الألوان", "{س : س حرف من حروف كلمة يمن}"]'::jsonb, '"{٢، ٤، ٦}"'::jsonb, 'طريقة السرد هي ذكر العناصر نفسها محصورة بين قوسي مجموعة.', 'easy', 1, true);


    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc1_id, v_lesson_id, 1, '# طرق التعبير عن المجموعة

## 1. مفهوم المجموعة:
المجموعة هي تجمع من الأشياء المعرفة جيداً، ولها صفة مشتركة تميزها تماماً.

## 2. طرق التعبير عن المجموعة:
### أ) طريقة السرد (حصر العناصر):
كتابة جميع عناصر المجموعة داخل قوسين معقوفين { } مع الفصل بينها بفواصل دون تكرار العنصر، وبأي ترتيب.
- مثال: س = {٢، ٤، ٦، ٨}.

### ب) طريقة الصفة المميزة:
- أسلوب لفظي: س = مجموعة الأعداد الزوجية الأصغر من ١٠.
- أسلوب رمزي: س = {أ : أ عدد زوجي موجب، أ < ١٠}.', 'طرق التعبير عن المجموعة, طريقة السرد, الصفة المميزة, رياضيات تاسع', 1);


    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'مجموعة الفرق والمجموعة المتممة', 'أن يحسب الطالب الفرق بين مجموعتين ومتممة مجموعة بالنسبة للمجموعة الشاملة ويمثلها بأشكال فن.', '# مجموعة الفرق والمجموعة المتممة

## 1. مجموعة الفرق (س - ص):
مجموعة العناصر التي تنتمي إلى س ولا تنتمي إلى ص: س - ص = {أ : أ ∈ س ، أ ∉ ص}.

## 2. المجموعة المتممة (سَ):
إذا كانت ك هي المجموعة الشاملة، فإن متممة س هي: سَ = ك - س = {أ : أ ∈ ك ، أ ∉ س}.

## 3. قوانين دي مورغان:
- (س ∪ ص)َ = سَ ∩ صَ
- (س ∩ ص)َ = سَ ∪ صَ', 2, true)
    RETURNING id INTO v_lesson_id;


    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'math_rule', 'قوانين دي مورغان', 'متممة الاتحاد تساوي تقاطع المتممات، ومتممة التقاطع تساوي اتحاد المتممات.', 1, true);


    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'إيجاد الفرق والمتممة', 'إذا كانت ك = {١، ٢، ٣، ٤، ٥}، س = {١، ٢، ٣}، ص = {٢، ٤}. أوجد س - ص ، سَ.', 'س - ص = {١، ٣}. سَ = ك - س = {٤، ٥}.', 'س - ص عناصر س التي ليست في ص، وسَ باقي عناصر ك خارج س.', 'easy', 1, true);


    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'إذا كانت س = {١، ٢، ٣}، ص = {٢، ٣، ٤}، فما هي عناصر س - ص؟', '["{١}", "{٤}", "{٢، ٣}", "{١، ٤}"]'::jsonb, '"{١}"'::jsonb, 'العنصر ١ ينتمي إلى س ولا ينتمي إلى ص.', 'easy', 1, true);


    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc1_id, v_lesson_id, 1, '# مجموعة الفرق والمجموعة المتممة

## 1. مجموعة الفرق (س - ص):
مجموعة العناصر التي تنتمي إلى س ولا تنتمي إلى ص: س - ص = {أ : أ ∈ س ، أ ∉ ص}.

## 2. المجموعة المتممة (سَ):
إذا كانت ك هي المجموعة الشاملة، فإن متممة س هي: سَ = ك - س = {أ : أ ∈ ك ، أ ∉ س}.

## 3. قوانين دي مورغان:
- (س ∪ ص)َ = سَ ∩ صَ
- (س ∩ ص)َ = سَ ∪ صَ', 'مجموعة الفرق, المجموعة المتممة, قوانين دي مورغان, أشكال فن, المجموعة الشاملة', 1);


    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'العلاقة المتعدية', 'أن يحدد الطالب ما إذا كانت العلاقة المعرفة على مجموعة متعدية أم لا جبرياً وبيانياً وبالمخطط السهمي.', '# العلاقة المتعدية

## تعريف العلاقة المتعدية:
تكون العلاقة ع المعرفة على المجموعة س متعدية إذا تحقق الشرط الآتي لجميع عناصر س:
إذا كان (أ ، ب) ∈ ع وكان (ب ، جـ) ∈ ع ، فإن **(أ ، جـ) ∈ ع**.

## ملاحظات هامة:
- إذا لم يوجد زوجان على صورة (أ ، ب) و(ب ، جـ) فإن العلاقة تعد متعدية لعدم وجود ما ينقض الشرط.
- يكفي وجود مثال معاكس واحد لنفي صفة التعدي عن العلاقة.', 3, true)
    RETURNING id INTO v_lesson_id;


    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'relation_property', 'شرط التعدي', 'انتقال الارتباط من أ إلى ب ومن ب إلى جـ يقتضي ارتباط أ بـ جـ مباشرة.', 1, true);


    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'فحص التعدي', 'لتكن س = {١، ٢، ٣}، ع = {(١ ، ٢)، (٢ ، ٣)، (١ ، ٣)}. هل ع متعدية؟', 'نعم متعدية، لأنه لما كان (١ ، ٢) ∈ ع و(٢ ، ٣) ∈ ع وُجد (١ ، ٣) ∈ ع.', 'تحقق شرط التعدي لجميع الأزواج.', 'easy', 1, true);


    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'متى تكون العلاقة ع على المجموعة س متعدية؟', '["إذا كان (أ، ب) ∈ ع و(ب، جـ) ∈ ع اقتضى (أ، جـ) ∈ ع", "إذا كان (أ، أ) ∈ ع دائماً", "إذا كان (أ، ب) ∈ ع اقتضى (ب، أ) ∈ ع", "إذا كانت خالية فقط"]'::jsonb, '"إذا كان (أ، ب) ∈ ع و(ب، جـ) ∈ ع اقتضى (أ، جـ) ∈ ع"'::jsonb, 'هذا هو التعريف الرياضي الدقيق لخاصية التعدي.', 'easy', 1, true);


    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc1_id, v_lesson_id, 1, '# العلاقة المتعدية

## تعريف العلاقة المتعدية:
تكون العلاقة ع المعرفة على المجموعة س متعدية إذا تحقق الشرط الآتي لجميع عناصر س:
إذا كان (أ ، ب) ∈ ع وكان (ب ، جـ) ∈ ع ، فإن **(أ ، جـ) ∈ ع**.

## ملاحظات هامة:
- إذا لم يوجد زوجان على صورة (أ ، ب) و(ب ، جـ) فإن العلاقة تعد متعدية لعدم وجود ما ينقض الشرط.
- يكفي وجود مثال معاكس واحد لنفي صفة التعدي عن العلاقة.', 'العلاقة المتعدية, خواص العلاقات, الأزواج المرتبة, المخطط السهمي', 1);


    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'علاقة التكافؤ وفصول التكافؤ', 'أن يتحقق الطالب من كون العلاقة علاقة تكافؤ (انعكاسية، تناظرية، متعدية) ويستخرج فصول التكافؤ وتجزئة المجموعة.', '# علاقة التكافؤ

## شروط علاقة التكافؤ الثلاثة:
تسمى العلاقة ع المعرفة على المجموعة س علاقة تكافؤ إذا كانت:
1. **انعكاسية:** (أ ، أ) ∈ ع لكل أ ∈ س.
2. **تناظرية:** إذا كان (أ ، ب) ∈ ع فإن (ب ، أ) ∈ ع.
3. **متعدية:** إذا كان (أ ، ب) ∈ ع وكان (ب ، جـ) ∈ ع فإن (أ ، جـ) ∈ ع.

## فصول التكافؤ وتجزئة المجموعة:
علاقة التكافؤ تجزئ المجموعة س إلى مجموعات جزئية غير خالية ومنفصلة مثنى مثنى يسمى كل منها **فصل تكافؤ**، واتحادها يساوي س.', 4, true)
    RETURNING id INTO v_lesson_id;


    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'equivalence', 'أهمية علاقة التكافؤ', 'التكافؤ يماثل مفهوم المساواة والتشابه في الرياضيات.', 1, true);


    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'علاقة التكافؤ', 'هل علاقة التساوي (=) على مجموعة الأعداد الحقيقية علاقة تكافؤ؟', 'نعم، لأنها انعكاسية (أ = أ)، وتناظرية (إذا أ = ب فإن ب = أ)، ومتعدية (إذا أ = ب و ب = جـ فإن أ = جـ).', 'تحققت الشروط الثلاثة معاً.', 'easy', 1, true);


    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'ما هي الشروط الثلاثة الواجب توافرها في العلاقة لتكون علاقة تكافؤ؟', '["انعكاسية وتناظرية ومتعدية", "انعكاسية فقط", "تناظرية ومتعدية فقط", "شاملة ومتباينة"]'::jsonb, '"انعكاسية وتناظرية ومتعدية"'::jsonb, 'علاقة التكافؤ تجمع الخصائص الثلاث: الانعكاس والتناظر والتعدي.', 'easy', 1, true);


    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc1_id, v_lesson_id, 1, '# علاقة التكافؤ

## شروط علاقة التكافؤ الثلاثة:
تسمى العلاقة ع المعرفة على المجموعة س علاقة تكافؤ إذا كانت:
1. **انعكاسية:** (أ ، أ) ∈ ع لكل أ ∈ س.
2. **تناظرية:** إذا كان (أ ، ب) ∈ ع فإن (ب ، أ) ∈ ع.
3. **متعدية:** إذا كان (أ ، ب) ∈ ع وكان (ب ، جـ) ∈ ع فإن (أ ، جـ) ∈ ع.

## فصول التكافؤ وتجزئة المجموعة:
علاقة التكافؤ تجزئ المجموعة س إلى مجموعات جزئية غير خالية ومنفصلة مثنى مثنى يسمى كل منها **فصل تكافؤ**، واتحادها يساوي س.', 'علاقة التكافؤ, فصول التكافؤ, انعكاسية, تناظرية, متعدية, تجزئة المجموعة', 1);


    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'التطبيق (المفهوم، المدى، وأنواعه)', 'أن يميز الطالب التطبيق من بين العلاقات، ويحدد مجاله ومجاله المقابل ومداه، ويميز التطبيق المتباين والشامل والتقابل.', '# مفهوم التطبيق وأنواعه

## 1. متى تكون العلاقة تطبيقاً؟
العلاقة ت من س إلى ص تكون تطبيقاً (دالة) إذا ارتبط كل عنصر من س بعنصر واحد فقط من ص.
- **المجال:** المجموعة س.
- **المجال المقابل:** المجموعة ص.
- **المدى:** مجموعة صور عناصر المجال في المجال المقابل (المدى ⊆ ص).

## 2. أنواع التطبيق:
1. **تطبيق شامل:** إذا كان المدى = المجال المقابل.
2. **تطبيق متباين:** إذا كانت الصور مختلفة للعناصر المختلفة (أ ≠ ب -> ت(أ) ≠ ت(ب)).
3. **تطبيق تقابل (أحادي):** إذا كان شاملاً ومتبايناً في آن واحد.', 5, true)
    RETURNING id INTO v_lesson_id;


    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'mapping_types', 'التطبيق التقابل', 'التطبيق التقابل يسمح بوجود تطبيق عكسي (ت^-1).', 1, true);


    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'تحديد نوع التطبيق', 'إذا كان س = {١، ٢}، ص = {٣، ٥}، ت(س) = ٢س + ١. هل التطبيق تقابل؟', 'ت(١) = ٣، ت(٢) = ٥. المدى = {٣، ٥} = ص (شامل). الصور مختلفة (متباين). إذاً التطبيق تقابل.', 'تحقق الشمول والتباين معاً.', 'medium', 1, true);


    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'متى يكون التطبيق شاملاً؟', '["إذا كان مدى التطبيق يساوي مجاله المقابل", "إذا ارتبط عنصران بنفس الصورة", "إذا كان مجاله خالياً", "إذا كان خطياً فقط"]'::jsonb, '"إذا كان مدى التطبيق يساوي مجاله المقابل"'::jsonb, 'الشمول يتحقق عندما تغطي الصور كافة عناصر المجال المقابل.', 'easy', 1, true);


    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc1_id, v_lesson_id, 1, '# مفهوم التطبيق وأنواعه

## 1. متى تكون العلاقة تطبيقاً؟
العلاقة ت من س إلى ص تكون تطبيقاً (دالة) إذا ارتبط كل عنصر من س بعنصر واحد فقط من ص.
- **المجال:** المجموعة س.
- **المجال المقابل:** المجموعة ص.
- **المدى:** مجموعة صور عناصر المجال في المجال المقابل (المدى ⊆ ص).

## 2. أنواع التطبيق:
1. **تطبيق شامل:** إذا كان المدى = المجال المقابل.
2. **تطبيق متباين:** إذا كانت الصور مختلفة للعناصر المختلفة (أ ≠ ب -> ت(أ) ≠ ت(ب)).
3. **تطبيق تقابل (أحادي):** إذا كان شاملاً ومتبايناً في آن واحد.', 'التطبيق, الدالة, المجال والمدى, تطبيق شامل, تطبيق متباين, تطبيق تقابل', 1);


    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'مجموعة الأعداد الحقيقية (ح) وخصائصها', 'أن يتعرف الطالب على اتحاد الأعداد النسبية وغير النسبية لتكوين ح، وتمثيلها على خط الأعداد، وخصائص العمليات عليها.', '# مجموعة الأعداد الحقيقية (ح)

## 1. بنية مجموعة الأعداد الحقيقية:
- **الأعداد النسبية (ن):** كل عدد يمكن كتابته على صورة أ/ب حيث ب ≠ ٠ (الكسور، الأعداد العشرية المنتهية والدورية).
- **الأعداد غير النسبية (نَ):** الأعداد التي لا يمكن كتابتها ككسر عشري منتهٍ أو دوري (الجذور الصماء كـ √٢، √٣، والنسبة التقريبية ط أو π).
- **ح = ن ∪ نَ** ، ن ∩ نَ = ∅.

## 2. خصائص العمليات في ح:
الانغلاق، الإبدال، التجميع، وجود العنصر المحايد (٠ للجمع، ١ للضرب)، وجود النظير (الجمعي والضربي)، وتوزيع الضرب على الجمع.', 6, true)
    RETURNING id INTO v_lesson_id;


    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'number_system', 'خط الأعداد الحقيقية', 'يوجد تناظر أحادي بين كل نقطة على خط الأعداد وعدد حقيقي وحيد.', 1, true);


    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'تصنيف الأعداد', 'صنف الأعداد الآتية إلى نسبية وغير نسبية: (٣/٤ ، √٥ ، ٠.٣٣٣... ، π).', 'نسبية: ٣/٤ (كسر اعتيادي)، ٠.٣٣٣... (عشري دوري). غير نسبية: √٥ (جذر أصم)، π (عدد حقيقي غير نسبي).', 'الأعداد النسبية تتضمن المنتهية والدورية، وغير النسبية صماء وغير دورية.', 'easy', 1, true);


    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'مجموعة الأعداد الحقيقية (ح) هي اتحاد مجموعتين هما:', '["الأعداد النسبية (ن) والأعداد غير النسبية (نَ)", "الأعداد الطبيعية والصحيحة فقط", "الأعداد الفردية والزوجية", "الكسور والأعداد السالبة فقط"]'::jsonb, '"الأعداد النسبية (ن) والأعداد غير النسبية (نَ)"'::jsonb, 'ح = ن ∪ نَ حيث ن تقاطع نَ يساوي فاي.', 'easy', 1, true);


    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc1_id, v_lesson_id, 1, '# مجموعة الأعداد الحقيقية (ح)

## 1. بنية مجموعة الأعداد الحقيقية:
- **الأعداد النسبية (ن):** كل عدد يمكن كتابته على صورة أ/ب حيث ب ≠ ٠ (الكسور، الأعداد العشرية المنتهية والدورية).
- **الأعداد غير النسبية (نَ):** الأعداد التي لا يمكن كتابتها ككسر عشري منتهٍ أو دوري (الجذور الصماء كـ √٢، √٣، والنسبة التقريبية ط أو π).
- **ح = ن ∪ نَ** ، ن ∩ نَ = ∅.

## 2. خصائص العمليات في ح:
الانغلاق، الإبدال، التجميع، وجود العنصر المحايد (٠ للجمع، ١ للضرب)، وجود النظير (الجمعي والضربي)، وتوزيع الضرب على الجمع.', 'الأعداد الحقيقية, الأعداد النسبية وغير النسبية, الجذور الصماء, خط الأعداد, خصائص العمليات', 1);


    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'التطبيق الخطي وتمثيله بيانياً', 'أن يتعرف الطالب على قاعدة التطبيق الخطي ت(س) = أ س + ب، وتمثيله بيانياً بمستقيم في المستوى الإحداثي، وإيجاد الميل والمقطعين.', '# التطبيق الخطي

## 1. الصورة العامة للتطبيق الخطي:
ت(س) = أ س + ب ، حيث أ، ب ∈ ح ، أ ≠ ٠.
- رسمه البياني في المستوى الإحداثي عبارة عن **خط مستقيم**.
- إذا كانت ب = ٠: ت(س) = أ س يمر المستقيم بنقطة الأصل (٠ ، ٠).

## 2. ميل الخط المستقيم:
الميل م = التغير الرأسي / التغير الأفقي = (ص٢ - ص١) / (س٢ - س١).
- المقطع الصادي: هو النقطة (٠ ، ب).
- المقطع السيني: بالتعويض عن ت(س) = ٠ -> س = -ب / أ.', 7, true)
    RETURNING id INTO v_lesson_id;


    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'linear_function', 'الرسم البياني', 'يكفي تعيين نقطتين مختلفتين لرسم المستقيم الذي يمثل التطبيق الخطي بيانيا.', 1, true);


    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'تمثيل تطبيق خطي', 'مثل بيانياً التطبيق الخطي: ت(س) = ٢س - ١.', 'نختار قيمتين لـ س: عندما س = ٠ -> ت(٠) = -١ النقطة (٠ ، -١). عندما س = ٢ -> ت(٢) = ٣ النقطة (٢ ، ٣). نصل بين النقطتين بمستقيم.', 'المستقيم يقطع محور الصادات عند -1 وميله موجب 2.', 'easy', 1, true);


    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'ما الشكل البياني للتطبيق الخطي ت(س) = أ س + ب في المستوى الإحداثي؟', '["خط مستقيم", "منحنى مكافئ", "دائرة", "نقطة واحدة"]'::jsonb, '"خط مستقيم"'::jsonb, 'التطبيق الخطي من الدرجة الأولى يمثل دائماً بخط مستقيم.', 'easy', 1, true);


    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc1_id, v_lesson_id, 1, '# التطبيق الخطي

## 1. الصورة العامة للتطبيق الخطي:
ت(س) = أ س + ب ، حيث أ، ب ∈ ح ، أ ≠ ٠.
- رسمه البياني في المستوى الإحداثي عبارة عن **خط مستقيم**.
- إذا كانت ب = ٠: ت(س) = أ س يمر المستقيم بنقطة الأصل (٠ ، ٠).

## 2. ميل الخط المستقيم:
الميل م = التغير الرأسي / التغير الأفقي = (ص٢ - ص١) / (س٢ - س١).
- المقطع الصادي: هو النقطة (٠ ، ب).
- المقطع السيني: بالتعويض عن ت(س) = ٠ -> س = -ب / أ.', 'التطبيق الخطي, رسم الخط المستقيم, الميل والمقطع, المستوى الإحداثي', 1);


    INSERT INTO units (part_id, title, description, sort_order, is_published)
    VALUES (v_part1_id, 'الوحدة الثانية: تحليل المقادير الجبرية والكسور', 'مراجعة طرق التحليل، المقدار الثلاثي، إكمال المربع، مكعبين، التجميع، وضرب وقسمة وجمع وطرح الكسور الجبرية والمضاعف المشترك الأصغر.', 2, true)
    RETURNING id INTO v_unit_id;


    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'مراجعة طرق التحليل (العامل المشترك والفرق بين مربعين)', 'أن يتقن الطالب إخراج العامل المشترك الأعلى (ع.م.أ) وتحليل الفرق بين مربعين س² - ص² = (س - ص)(س + ص).', '# مراجعة طرق التحليل الأساسية

## 1. إخراج العامل المشترك الأعلى (ع.م.أ):
أول خطوة في أي تحليل جبري: أ س + أ ص = أ (س + ص).

## 2. تحليل الفرق بين مربعين:
س² - ص² = (س - ص)(س + ص).
- مثال: ٤س² - ٩ = (٢س - ٣)(٢س + ٣).
- ملاحظة: مجموع المربعين س² + ص² لا يحلل في مجموعة الأعداد الحقيقية.', 1, true)
    RETURNING id INTO v_lesson_id;


    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'factoring_rule', 'قاعدة الفرق بين مربعين', 'جذر الأول ناقص جذر الثاني في جذر الأول زائد جذر الثاني.', 1, true);


    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'تحليل مركب', 'حلل تحليلاً كاملاً: ٣س³ - ١٢س.', 'نخرج ع.م.أ (٣س): ٣س (س² - ٤) = ٣س (س - ٢)(س + ٢).', 'إخراج العامل المشترك يليه تحليل الفرق بين مربعين.', 'easy', 1, true);


    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'ما تحليل المقدار: س² - ٢٥؟', '["(س - ٥)(س + ٥)", "(س - ٥)²", "(س + ٥)²", "س(س - ٢٥)"]'::jsonb, '"(س - ٥)(س + ٥)"'::jsonb, 'فرق بين مربعين: جذر الأول وجذر الثاني بعلامتين مختلفتين.', 'easy', 1, true);


    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc1_id, v_lesson_id, 1, '# مراجعة طرق التحليل الأساسية

## 1. إخراج العامل المشترك الأعلى (ع.م.أ):
أول خطوة في أي تحليل جبري: أ س + أ ص = أ (س + ص).

## 2. تحليل الفرق بين مربعين:
س² - ص² = (س - ص)(س + ص).
- مثال: ٤س² - ٩ = (٢س - ٣)(٢س + ٣).
- ملاحظة: مجموع المربعين س² + ص² لا يحلل في مجموعة الأعداد الحقيقية.', 'التحليل الجبري, العامل المشترك الأكبر, الفرق بين مربعين, جبر تاسع', 1);


    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'تحليل المقدار الثلاثي (البسيط وغير البسيط والمربع الكامل)', 'أن يحلل الطالب المقدار الثلاثي البسيط س² + ب س + جـ وغير البسيط أ س² + ب س + جـ والمربع الكامل.', '# تحليل المقدار الثلاثي

## 1. المقدار الثلاثي البسيط (معامل س² = ١):
س² + ب س + جـ = (س + م)(س + ن) حيث م × ن = جـ ، م + ن = ب.

## 2. المقدار الثلاثي غير البسيط (معامل س² ≠ ١):
أ س² + ب س + جـ يحلل بطريقة المقص أو بتجزئة الحد الأوسط.

## 3. المقدار الثلاثي المربع الكامل:
شروطه: الحد الأول مربع موجب، والحد الثالث مربع موجب، والحد الأوسط = ± ٢ × جذر الأول × جذر الثالث.
- تحليله: (جذر الأول ± جذر الثالث)².', 2, true)
    RETURNING id INTO v_lesson_id;


    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'quadratic_factoring', 'اختبار المربع الكامل', 'الحد الأوسط = ± ٢ جذر(الأول × الثالث).', 1, true);


    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'تحليل مقدار بسيط', 'حلل المقدار: س² - ٥س + ٦.', '(س - ٢)(س - ٣)؛ لأن (-٢) × (-٣) = +٦ ، (-٢) + (-٣) = -٥.', 'البحث عن عددين حاصل ضربهما 6 ومجموعهما -5.', 'easy', 1, true);


    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'ما تحليل المقدار الثلاثي المربع الكامل: س² + ٦س + ٩؟', '["(س + ٣)²", "(س - ٣)²", "(س + ٣)(س - ٣)", "(س + ٩)(س + ١)"]'::jsonb, '"(س + ٣)²"'::jsonb, 'مربع كامل لأن الحد الأوسط يساوي ٢ × س × ٣ = ٦س.', 'easy', 1, true);


    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc1_id, v_lesson_id, 1, '# تحليل المقدار الثلاثي

## 1. المقدار الثلاثي البسيط (معامل س² = ١):
س² + ب س + جـ = (س + م)(س + ن) حيث م × ن = جـ ، م + ن = ب.

## 2. المقدار الثلاثي غير البسيط (معامل س² ≠ ١):
أ س² + ب س + جـ يحلل بطريقة المقص أو بتجزئة الحد الأوسط.

## 3. المقدار الثلاثي المربع الكامل:
شروطه: الحد الأول مربع موجب، والحد الثالث مربع موجب، والحد الأوسط = ± ٢ × جذر الأول × جذر الثالث.
- تحليله: (جذر الأول ± جذر الثالث)².', 'تحليل المقدار الثلاثي, المقدار الثلاثي البسيط, المربع الكامل, طريقة المقص', 1);


    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'التحليل بإكمال المربع', 'أن يحلل الطالب المقادير الجبرية الرباعية أو ذات القوى الرابعة بطريقة إكمال المربع وتحويلها لفرق بين مربعين.', '# التحليل بإكمال المربع

## متى نستخدم إكمال المربع؟
يستخدم لتحليل مقادير مثل: س⁴ + ٤ص⁴ (مجموع مربعين لقوى زوجية) أو مقادير ثلاثية ليست مربعات كاملة.

## خطوات إكمال المربع لمقدار س⁴ + ٤ص⁴:
1. نوجد الحد الأوسط الناقص ليكون مربعاً كاملاً: ٢ × جذر الأول × جذر الثاني = ٢ × س² × ٢ص² = ٤س² ص².
2. نضيف ونطرح هذا الحد الأوسط: (س⁴ + ٤س² ص² + ٤ص⁴) - ٤س² ص².
3. القوس الأول مربع كامل: (س² + ٢ص²)² - (٢س ص)².
4. نحلل الناتج كفرق بين مربعين: (س² + ٢ص² - ٢س ص)(س² + ٢ص² + ٢س ص).', 3, true)
    RETURNING id INTO v_lesson_id;


    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'factoring_method', 'فكرة إكمال المربع', 'إضافة وطرح نفس المقدار يحافظ على قيمة المقدار ويحوله لصيغة قابلة للتحليل.', 1, true);


    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'تحليل بإكمال المربع', 'حلل المقدار: س⁴ + ٦٤.', 'الحد الأوسط = ٢ × س² × ٨ = ١٦س².
المقدار = (س⁴ + ١٦س² + ٦٤) - ١٦س²
= (س² + ٨)² - (٤س)²
= (س² + ٨ - ٤س)(س² + ٨ + ٤س).', 'إضافة وطرح 16س² ثم تحليل الفرق بين مربعين.', 'medium', 1, true);


    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'ما الحد الواجب إضافته وطرحه لإكمال مربع المقدار: س⁴ + ٤؟', '["٤س²", "٢س²", "٨س²", "١٦س²"]'::jsonb, '"٤س²"'::jsonb, 'الحد الأوسط = ٢ × جذر(س⁴) × جذر(٤) = ٢ × س² × ٢ = ٤س².', 'easy', 1, true);


    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc1_id, v_lesson_id, 1, '# التحليل بإكمال المربع

## متى نستخدم إكمال المربع؟
يستخدم لتحليل مقادير مثل: س⁴ + ٤ص⁴ (مجموع مربعين لقوى زوجية) أو مقادير ثلاثية ليست مربعات كاملة.

## خطوات إكمال المربع لمقدار س⁴ + ٤ص⁴:
1. نوجد الحد الأوسط الناقص ليكون مربعاً كاملاً: ٢ × جذر الأول × جذر الثاني = ٢ × س² × ٢ص² = ٤س² ص².
2. نضيف ونطرح هذا الحد الأوسط: (س⁴ + ٤س² ص² + ٤ص⁴) - ٤س² ص².
3. القوس الأول مربع كامل: (س² + ٢ص²)² - (٢س ص)².
4. نحلل الناتج كفرق بين مربعين: (س² + ٢ص² - ٢س ص)(س² + ٢ص² + ٢س ص).', 'إكمال المربع, س⁴ + ٤ص⁴, فرق بين مربعين, جبر تاسع', 1);


    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'مجموع مكعبين والفرق بينهما', 'أن يتقن الطالب تحليل مجموع مكعبين س³ + ص³ والفرق بين مكعبين س³ - ص³ إلى قوس صغير وقوس كبير.', '# مجموع مكعبين والفرق بينهما

## 1. مجموع المكعبين:
س³ + ص³ = (س + ص)(س² - س ص + ص²)
- القوس الصغير: (جذر الأول + جذر الثاني).
- القوس الكبير: (مربع الأول - الأول × الثاني + مربع الثاني).

## 2. الفرق بين مكعبين:
س³ - ص³ = (س - ص)(س² + س ص + ص²)
- القوس الصغير: (جذر الأول - جذر الثاني).
- القوس الكبير: (مربع الأول + الأول × الثاني + مربع الثاني).

## ملاحظة هامة:
القوس الكبير الناتج عن تحليل المكعبين لا يحلل في مجموعة الأعداد الحقيقية ح.', 4, true)
    RETURNING id INTO v_lesson_id;


    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'cube_factoring', 'إشارات القوسين', 'إشارة القوس الصغير تماثل إشارة المقدار الأصلي، وإشارة الحد الأوسط في القوس الكبير تخالفها دائماً.', 1, true);


    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'تحليل مكعبين', 'حلل المقدارين: ١) س³ - ٨ ، ٢) ٢٧س³ + ١.', '١) س³ - ٨ = (س - ٢)(س² + ٢س + ٤).
٢) ٢٧س³ + ١ = (٣س + ١)(٩س² - ٣س + ١).', 'تطبيق قانون القوس الصغير والكبير مع مراعاة الإشارات بدقة.', 'easy', 1, true);


    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'ما القوس الكبير الناتج عن تحليل: س³ - ٢٧؟', '["(س² + ٣س + ٩)", "(س² - ٣س + ٩)", "(س² + ٦س + ٩)", "(س - ٩)"]'::jsonb, '"(س² + ٣س + ٩)"'::jsonb, 'القوس الصغير (س - ٣)، والكبير: مربع الأول س² + الأول في الثاني ٣س + مربع الأخير ٩.', 'easy', 1, true);


    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc1_id, v_lesson_id, 1, '# مجموع مكعبين والفرق بينهما

## 1. مجموع المكعبين:
س³ + ص³ = (س + ص)(س² - س ص + ص²)
- القوس الصغير: (جذر الأول + جذر الثاني).
- القوس الكبير: (مربع الأول - الأول × الثاني + مربع الثاني).

## 2. الفرق بين مكعبين:
س³ - ص³ = (س - ص)(س² + س ص + ص²)
- القوس الصغير: (جذر الأول - جذر الثاني).
- القوس الكبير: (مربع الأول + الأول × الثاني + مربع الثاني).

## ملاحظة هامة:
القوس الكبير الناتج عن تحليل المكعبين لا يحلل في مجموعة الأعداد الحقيقية ح.', 'مجموع مكعبين, الفرق بين مكعبين, قوس صغير وكبير, س³ - ص³, جبر تاسع', 1);


    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'التحليل بالتجميع', 'أن يحلل الطالب المقادير الرباعية فأكثر بتجميع الحدود ذات العوامل المشتركة ثم استخراج القوس المشترك.', '# التحليل بالتجميع للمقادير الرباعية

## فكرة التحليل بالتجميع:
إذا كان المقدار يتكون من 4 حدود فأكثر، نقسمه إلى مجموعات ثنائية أو ثلاثية:

### الطريقة الأولى (٢ + ٢):
تجميع كل حدين بينهما عامل مشترك:
أ س + أ ص + ب س + ب ص = أ(س + ص) + ب(س + ص)
نخرج القوس المشترك (س + ص): = (س + ص)(أ + ب).

### الطريقة الثانية (٣ + ١):
تجميع ثلاثة حدود تمثل مقداراً ثلاثياً مربعاً كاملاً مع حد رابع مربع، ليتحول إلى فرق بين مربعين:
(س² - ٢س ص + ص²) - ٩ = (س - ص)² - ٣² = (س - ص - ٣)(س - ص + ٣).', 5, true)
    RETURNING id INTO v_lesson_id;


    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'grouping_method', 'تجميع الحدود', 'الهدف الوصول إلى عامل مشترك ثنائي أو صيغة فرق بين مربعين.', 1, true);


    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'تحليل بالتجميع', 'حلل المقدار: س³ + ٢س² + ٣س + ٦.', 'نجزئ: (س³ + ٢س²) + (٣س + ٦) = س²(س + ٢) + ٣(س + ٢) = (س + ٢)(س² + ٣).', 'إخراج العامل المشترك من كل زوج ثم استخراج القوس المشترك.', 'easy', 1, true);


    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'ما تحليل المقدار: أ س + ب س + أ ص + ب ص؟', '["(أ + ب)(س + ص)", "(أ - ب)(س - ص)", "(أ س)(ب ص)", "(أ + س)(ب + ص)"]'::jsonb, '"(أ + ب)(س + ص)"'::jsonb, 'س(أ + ب) + ص(أ + ب) = (أ + ب)(س + ص).', 'easy', 1, true);


    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc1_id, v_lesson_id, 1, '# التحليل بالتجميع للمقادير الرباعية

## فكرة التحليل بالتجميع:
إذا كان المقدار يتكون من 4 حدود فأكثر، نقسمه إلى مجموعات ثنائية أو ثلاثية:

### الطريقة الأولى (٢ + ٢):
تجميع كل حدين بينهما عامل مشترك:
أ س + أ ص + ب س + ب ص = أ(س + ص) + ب(س + ص)
نخرج القوس المشترك (س + ص): = (س + ص)(أ + ب).

### الطريقة الثانية (٣ + ١):
تجميع ثلاثة حدود تمثل مقداراً ثلاثياً مربعاً كاملاً مع حد رابع مربع، ليتحول إلى فرق بين مربعين:
(س² - ٢س ص + ص²) - ٩ = (س - ص)² - ٣² = (س - ص - ٣)(س - ص + ٣).', 'التحليل بالتجميع, مقادير رباعية, القوس المشترك, فرق بين مربعين بالتجميع', 1);


    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'ضرب وقسمة الكسور الجبرية واختصارها', 'أن يبسط الطالب الكسر الجبري إلى أبسط صورة ويجري عمليتي الضرب والقسمة مع تحديد مجال الكسر.', '# ضرب وقسمة الكسور الجبرية

## 1. تبسيط الكسر الجبري ومجاله:
- مجال الكسر الجبري = ح - {أصفار المقام}.
- التبسيط: نحلل البسط والمقام تحليلاً كاملاً ونحذف العوامل المشتركة.

## 2. ضرب الكسور الجبرية:
(ن١ / د١) × (ن٢ / د٢) = (ن١ × ن٢) / (د١ × د٢) مع الاختصار.
- المجال = ح - {أصفار مقامي الكسرين}.

## 3. قسمة الكسور الجبرية:
نحول عملية القسمة إلى ضرب بقلب الكسر الثاني (المقسوم عليه):
(ن١ / د١) ÷ (ن٢ / د٢) = (ن١ / د١) × (د٢ / ن٢).
- المجال = ح - {أصفار مقامي الكسرين وبسط الكسر الثاني}.', 6, true)
    RETURNING id INTO v_lesson_id;


    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'algebraic_fractions', 'مجال قسمة الكسور', 'في القسمة يستثنى من المجال: مقام الكسر الأول، ومقام الكسر الثاني، وبسط الكسر الثاني.', 1, true);


    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'تبسيط كسر', 'بسط الكسر: (س² - ٤) / (س + ٢).', 'نحلل البسط: (س - ٢)(س + ٢) / (س + ٢) = س - ٢ (حيث س ≠ -٢).', 'حذف العامل المشترك (س + ٢) من البسط والمقام.', 'easy', 1, true);


    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'ما هو مجال الكسر الجبري: ٥ / (س - ٣)؟', '["ح - {٣}", "ح - {-٣}", "ح - {٠}", "ح"]'::jsonb, '"ح - {٣}"'::jsonb, 'مجموعة الأعداد الحقيقية ما عدا القيمة التي تجعل المقام صفراً (س = ٣).', 'easy', 1, true);


    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc1_id, v_lesson_id, 1, '# ضرب وقسمة الكسور الجبرية

## 1. تبسيط الكسر الجبري ومجاله:
- مجال الكسر الجبري = ح - {أصفار المقام}.
- التبسيط: نحلل البسط والمقام تحليلاً كاملاً ونحذف العوامل المشتركة.

## 2. ضرب الكسور الجبرية:
(ن١ / د١) × (ن٢ / د٢) = (ن١ × ن٢) / (د١ × د٢) مع الاختصار.
- المجال = ح - {أصفار مقامي الكسرين}.

## 3. قسمة الكسور الجبرية:
نحول عملية القسمة إلى ضرب بقلب الكسر الثاني (المقسوم عليه):
(ن١ / د١) ÷ (ن٢ / د٢) = (ن١ / د١) × (د٢ / ن٢).
- المجال = ح - {أصفار مقامي الكسرين وبسط الكسر الثاني}.', 'الكسور الجبرية, ضرب الكسور, قسمة الكسور الجبرية, مجال الكسر, أصفار المقام', 1);


    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'المضاعف المشترك الأصغر للمقادير الجبرية (م.م.أ)', 'أن يحسب الطالب المضاعف المشترك الأصغر للمقادير الجبرية بعد تحليلها لأخذ العوامل المشتركة وغير المشتركة بأكبر أُس.', '# المضاعف المشترك الأصغر للمقادير (م.م.أ)

## تعريف م.م.أ الجبري:
هو حاصل ضرب **جميع العوامل الأولية المشتركة وغير المشتركة بأكبر أُس**.

## خطوات إيجاده:
1. نحلل كل مقدار جبري إلى عوامله الأولية تحليلاً كاملاً.
2. نحدد العوامل العددية ونجد م.م.أ لها.
3. نأخذ جميع العوامل الرمزية والأقواس المختلفة بأعلى تكرار (أكبر أُس).

## أهميته:
م.م.أ هو الأساس الرياضي لتوحيد المقامات في جمع وطرح الكسور الجبرية.', 7, true)
    RETURNING id INTO v_lesson_id;


    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'lcm_method', 'م.م.أ مقابل ع.م.أ', 'ع.م.أ: المشتركة فقط بأصغر أس. م.م.أ: المشتركة وغير المشتركة بأكبر أس.', 1, true);


    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'إيجاد م.م.أ لمقدارين', 'أوجد م.م.أ للمقدارين: س² - ٤ ، س² - ٤س + ٤.', 'س² - ٤ = (س - ٢)(س + ٢).
س² - ٤س + ٤ = (س - ٢)².
م.م.أ = (س - ٢)² (س + ٢).', 'أخذنا القوس المشترك بأكبر أس (س - ٢)² والقوس غير المشترك (س + ٢).', 'medium', 1, true);


    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'ما هو م.م.أ للحدين: ٦س²ص و ٤س ص³؟', '["١٢ س² ص³", "٢٤ س³ ص⁴", "٢ س ص", "١٢ س ص"]'::jsonb, '"١٢ س² ص³"'::jsonb, 'م.م.أ للأعداد ٦ و ٤ هو ١٢، والرموز بأكبر أس: س² و ص³.', 'easy', 1, true);


    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc1_id, v_lesson_id, 1, '# المضاعف المشترك الأصغر للمقادير (م.م.أ)

## تعريف م.م.أ الجبري:
هو حاصل ضرب **جميع العوامل الأولية المشتركة وغير المشتركة بأكبر أُس**.

## خطوات إيجاده:
1. نحلل كل مقدار جبري إلى عوامله الأولية تحليلاً كاملاً.
2. نحدد العوامل العددية ونجد م.م.أ لها.
3. نأخذ جميع العوامل الرمزية والأقواس المختلفة بأعلى تكرار (أكبر أُس).

## أهميته:
م.م.أ هو الأساس الرياضي لتوحيد المقامات في جمع وطرح الكسور الجبرية.', 'المضاعف المشترك الأصغر, م.م.أ للمقادير الجبرية, العوامل المشتركة وغير المشتركة, أكبر أس', 1);


    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'جمع وطرح الكسور الجبرية وتوحيد المقامات', 'أن يوحد الطالب المقامات باستخدام م.م.أ ويجري عمليتي جمع وطرح الكسور الجبرية واختصار الناتج.', '# جمع وطرح الكسور الجبرية

## خطوات جمع وطرح الكسور الجبرية:
1. نحلل بسط ومقام كل كسر تحليلاً كاملاً ونبسط كل كسر بمفرده إن أمكن.
2. نحدد مجال العملية = ح - {جميع أصفار المقامات}.
3. نوجد م.م.أ للمقامات (المقام المشترك الموحد).
4. نقسم المقام الموحد على مقام كل كسر ونضرب الناتج في بسطه المقابل.
5. نجمع أو نطرح البسوط الناتجة على المقام الموحد.
6. نجمع الحدود المتشابهة في البسط ونحلله لاختصاره مع المقام لأبسط صورة.', 8, true)
    RETURNING id INTO v_lesson_id;


    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'fractions_operations', 'توحيد المقامات', 'لا يجوز جمع أو طرح بسطي كسرين إلا بعد توحيد مقاميهما على م.م.أ.', 1, true);


    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'جمع كسرين متفقي المقام', 'احسب: (س + ٣)/(س - ١) + (٢س - ٥)/(س - ١).', 'المقام موحد = (س - ١).
البسط = (س + ٣) + (٢س - ٥) = ٣س - ٢.
الناتج = (٣س - ٢) / (س - ١).', 'جمع البسوط مباشرة على نفس المقام.', 'easy', 1, true);


    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'ما الناتج من جمع الكسرين: ١/س + ١/ص؟', '["(ص + س) / (س ص)", "٢ / (س + ص)", "١ / (س ص)", "(س + ص) / ٢"]'::jsonb, '"(ص + س) / (س ص)"'::jsonb, 'توحيد المقامات بضرب الكسر الأول في ص والثاني في س: ص/(س ص) + س/(س ص) = (ص + س)/(س ص).', 'easy', 1, true);


    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc1_id, v_lesson_id, 1, '# جمع وطرح الكسور الجبرية

## خطوات جمع وطرح الكسور الجبرية:
1. نحلل بسط ومقام كل كسر تحليلاً كاملاً ونبسط كل كسر بمفرده إن أمكن.
2. نحدد مجال العملية = ح - {جميع أصفار المقامات}.
3. نوجد م.م.أ للمقامات (المقام المشترك الموحد).
4. نقسم المقام الموحد على مقام كل كسر ونضرب الناتج في بسطه المقابل.
5. نجمع أو نطرح البسوط الناتجة على المقام الموحد.
6. نجمع الحدود المتشابهة في البسط ونحلله لاختصاره مع المقام لأبسط صورة.', 'جمع وطرح الكسور الجبرية, توحيد المقامات, م.م.أ للمقامات, تبسيط الكسور', 1);


    INSERT INTO units (part_id, title, description, sort_order, is_published)
    VALUES (v_part1_id, 'الوحدة الثالثة: المعادلات', 'معادلة الدرجة الأولى ذات متغيرين، نظام المعادلات الخطية بالحذف والتعويض، معادلات الدرجة الثانية في متغير واحد، والمسائل التطبيقية.', 3, true)
    RETURNING id INTO v_unit_id;


    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'معادلة الدرجة الأولى ذات متغيرين وتمثيلها بيانياً', 'أن يتعرف الطالب على الصورة العامة أ س + ب ص = جـ، ويحدد أزواج الحلول ويمثلها بيانياً بمستقيم في المستوى الإحداثي.', '# معادلة الدرجة الأولى ذات متغيرين

## 1. الصورة العامة:
أ س + ب ص = جـ ، حيث أ، ب، جـ ∈ ح ، وأ، ب لا يساويان الصفر معاً.

## 2. حل المعادلة:
- للمعادلة الواحدة **عدد لا نهائي من الحلول** (أزواج مرتبة (س ، ص) تحقق المعادلة).
- لإيجاد الحلول: نضع ص بدلالة س: ص = (جـ - أ س) / ب ، ونعوض بقيم اختيارية لـ س.

## 3. التمثيل البياني:
تمثل بيانياً بـ **خط مستقيم** في المستوى الديكارتي.
- نقطة التقاطع مع محور السينات (نضع ص = ٠).
- نقطة التقاطع مع محور الصادات (نضع س = ٠).', 1, true)
    RETURNING id INTO v_lesson_id;


    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'linear_equation', 'مستقيم المعادلة', 'كل نقطة تقع على المستقيم تمثل زوجاً مرتباً يحقق المعادلة.', 1, true);


    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'إيجاد أزواج مرتبة', 'أوجد حلين للمعادلة: س + ص = ٥ ومثلها بيانياً.', 'إذا س = ٠ -> ص = ٥ النقطة (٠ ، ٥).
إذا ص = ٠ -> س = ٥ النقطة (٥ ، ٠).
المستقيم يمر بالنقطتين (٠ ، ٥) و (٥ ، ٠).', 'تحديد المقطعين السيني والصادي لتسهيل الرسم.', 'easy', 1, true);


    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'كم عدد الحلول لمعادلة الدرجة الأولى ذات المتغيرين: ٢س + ص = ٧؟', '["عدد لا نهائي من الحلول (أزواج مرتبة)", "حل واحد فقط", "حلان فقط", "لا يوجد حل"]'::jsonb, '"عدد لا نهائي من الحلول (أزواج مرتبة)"'::jsonb, 'المعادلة الخطية المنفردة بمتغيرين لها عدد لا نهائي من الحلول تمثل نقط المستقيم.', 'easy', 1, true);


    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc1_id, v_lesson_id, 1, '# معادلة الدرجة الأولى ذات متغيرين

## 1. الصورة العامة:
أ س + ب ص = جـ ، حيث أ، ب، جـ ∈ ح ، وأ، ب لا يساويان الصفر معاً.

## 2. حل المعادلة:
- للمعادلة الواحدة **عدد لا نهائي من الحلول** (أزواج مرتبة (س ، ص) تحقق المعادلة).
- لإيجاد الحلول: نضع ص بدلالة س: ص = (جـ - أ س) / ب ، ونعوض بقيم اختيارية لـ س.

## 3. التمثيل البياني:
تمثل بيانياً بـ **خط مستقيم** في المستوى الديكارتي.
- نقطة التقاطع مع محور السينات (نضع ص = ٠).
- نقطة التقاطع مع محور الصادات (نضع س = ٠).', 'معادلة الدرجة الأولى بمتغيرين, أ س + ب ص = جـ, التمثيل البياني, أزواج الحلول', 1);


    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'نظام المعادلات من الدرجة الأولى في متغيرين (الحذف والتعويض)', 'أن يحل الطالب نظاماً من معادلتين خطيتين جبرياً بطريقتي الحذف والتعويض وبيانياً بنقطة التقاطع.', '# حل نظام من معادلتين خطيتين

## 1. طريقة التعويض:
1. نعزل أحد المتغيرين (س أو ص) في إحدى المعادلتين.
2. نعوض عن قيمته في المعادلة الأخرى لنحصل على معادلة بمتغير واحد فنحسب قيمته.
3. نعوض بالمتغير المعلوم لإيجاد المتغير الثاني.

## 2. طريقة الحذف (جمع أو طرح):
1. نجعل معاملي أحد المتغيرين متساويين في القيمة ومختلفين في الإشارة بضرب إحدى المعادلتين أو كلتيهما.
2. نجمع المعادلتين ليحذف المتغير، فنحل المعادلة الناتجة.

## 3. الحالات البيانية للنظام:
- مستقيمان متقاطعان: حل وحيد (س₀ ، ص₀).
- مستقيمان متوازيان: لا يوجد حل (مجموعة الحل = ∅).
- مستقيمان منطبقان: عدد لا نهائي من الحلول.', 2, true)
    RETURNING id INTO v_lesson_id;


    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'system_solving', 'طريقة الحذف', 'أسرع وأدق الطرق الجبرية لحل الأنظمة الخطية.', 1, true);


    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'حل نظام بالحذف', 'حل النظام: س + ص = ٧ ، س - ص = ٣.', 'بجمع المعادلتين مباشرة: ٢س = ١٠ -> س = ٥.
نعوض في الأولى: ٥ + ص = ٧ -> ص = ٢.
مجموعة الحل م.ح = {(٥ ، ٢)}.', 'حذف المتغير ص بجمع المعادلتين ثم إيجاد قيمة س وص.', 'easy', 1, true);


    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'ما حل النظام: س + ص = ٤ ، س - ص = ٠؟', '["{(٢ ، ٢)}", "{(٣ ، ١)}", "{(٤ ، ٠)}", "{(١ ، ٣)}"]'::jsonb, '"{(٢ ، ٢)}"'::jsonb, 'بجمع المعادلتين: ٢س = ٤ -> س = ٢، ومنها ص = ٢.', 'easy', 1, true);


    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc1_id, v_lesson_id, 1, '# حل نظام من معادلتين خطيتين

## 1. طريقة التعويض:
1. نعزل أحد المتغيرين (س أو ص) في إحدى المعادلتين.
2. نعوض عن قيمته في المعادلة الأخرى لنحصل على معادلة بمتغير واحد فنحسب قيمته.
3. نعوض بالمتغير المعلوم لإيجاد المتغير الثاني.

## 2. طريقة الحذف (جمع أو طرح):
1. نجعل معاملي أحد المتغيرين متساويين في القيمة ومختلفين في الإشارة بضرب إحدى المعادلتين أو كلتيهما.
2. نجمع المعادلتين ليحذف المتغير، فنحل المعادلة الناتجة.

## 3. الحالات البيانية للنظام:
- مستقيمان متقاطعان: حل وحيد (س₀ ، ص₀).
- مستقيمان متوازيان: لا يوجد حل (مجموعة الحل = ∅).
- مستقيمان منطبقان: عدد لا نهائي من الحلول.', 'نظام معادلتين خطيتين, طريقة الحذف, طريقة التعويض, الحل البياني, نقطة التقاطع', 1);


    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'معادلات الدرجة الثانية في متغير واحد (التحليل والقانون العام)', 'أن يحل الطالب المعادلة التربيعية أ س² + ب س + جـ = ٠ بالتحليل وبالقانون العام، ويحدد طبيعة الجذرين بالمميز ب² - ٤أ جـ.', '# معادلات الدرجة الثانية في متغير واحد

## 1. الصورة القياسية:
أ س² + ب س + جـ = ٠ ، حيث أ ≠ ٠.

## 2. طرق الحل الجبرية:
### أ) بالتحليل:
نحلل المقدار الثلاثي إلى قوسين ونطبق خاصية الضرب الصفري: إذا كان أ × ب = ٠ فإن أ = ٠ أو ب = ٠.

### ب) بالقانون العام:
س = [ -ب ± √(ب² - ٤أ جـ) ] / (٢أ)

## 3. المميز (المميز Δ = ب² - ٤أ جـ):
- إذا كان Δ > ٠: للمعادلة **جذران حقيقيان مختلفان**.
- إذا كان Δ = ٠: للمعادلة **جذر حقيقي واحد مكرر** (حل وحيد).
- إذا كان Δ < ٠: **لا يوجد حل حقيقي** (م.ح = ∅ في ح).', 3, true)
    RETURNING id INTO v_lesson_id;


    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'quadratic_formula', 'المميز ودلالته', 'قيمة ما تحت الجذر تحدد عدد الجذور الحقيقية وطبيعتها دون الحاجة لحل المعادلة كاملاً.', 1, true);


    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'حل بالقانون العام', 'حل المعادلة: س² - ٤س + ٣ = ٠.', 'أ = ١ ، ب = -٤ ، جـ = ٣.
المميز = (-٤)² - ٤(١)(٣) = ١٦ - ١٢ = ٤ > ٠ (يوجد جذران مختلفان).
س = [ -(-٤) ± √٤ ] / ٢ = [ ٤ ± ٢ ] / ٢.
إما س = ٦/٢ = ٣ ، أو س = ٢/٢ = ١. م.ح = {١ ، ٣}.', 'تطبيق دقيق للقانون العام والمميز.', 'medium', 1, true);


    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'ما طبيعة جذري المعادلة التربيعية إذا كانت قيمة المميز (ب² - ٤أ جـ) سالبة (أقل من الصفر)؟', '["لا يوجد جذور حقيقية (م.ح = ∅ في ح)", "جذران حقيقيان مختلفان", "جذر حقيقي مكرر", "ثلاثة جذور"]'::jsonb, '"لا يوجد جذور حقيقية (م.ح = ∅ في ح)"'::jsonb, 'لأنه لا يوجد جذر تربيعي لعدد سالب في مجموعة الأعداد الحقيقية ح.', 'easy', 1, true);


    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc1_id, v_lesson_id, 1, '# معادلات الدرجة الثانية في متغير واحد

## 1. الصورة القياسية:
أ س² + ب س + جـ = ٠ ، حيث أ ≠ ٠.

## 2. طرق الحل الجبرية:
### أ) بالتحليل:
نحلل المقدار الثلاثي إلى قوسين ونطبق خاصية الضرب الصفري: إذا كان أ × ب = ٠ فإن أ = ٠ أو ب = ٠.

### ب) بالقانون العام:
س = [ -ب ± √(ب² - ٤أ جـ) ] / (٢أ)

## 3. المميز (المميز Δ = ب² - ٤أ جـ):
- إذا كان Δ > ٠: للمعادلة **جذران حقيقيان مختلفان**.
- إذا كان Δ = ٠: للمعادلة **جذر حقيقي واحد مكرر** (حل وحيد).
- إذا كان Δ < ٠: **لا يوجد حل حقيقي** (م.ح = ∅ في ح).', 'المعادلة التربيعية, القانون العام, المميز, ب² - ٤أ جـ, أ س² + ب س + جـ = ٠', 1);


    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'مسائل تطبيقية حياتية على المعادلات', 'أن يترجم الطالب المسائل اللفظية والحياتية والهندسية إلى معادلات خطية أو تربيعية ويحلها ويتحقق من صحة الحل.', '# حل المسائل اللفظية والتطبيقية بالمعادلات

## خطوات حل المسألة اللفظية:
1. قراءة المسألة بدقة وتحديد المطلوب والمعطيات.
2. فرض الرموز المناسبة للمجاهيل (نفرض العدد س، أو الطول س والعرض ص).
3. ترجمة العلاقات والعبارات اللفظية إلى معادلات رياضية:
   - عددان مجموعهما ١٠: س + ص = ١٠.
   - مستطيل طوله يزيد عن عرضه بمقدار ٢: س = ص + ٢.
   - مساحة المستطيل: س × ص = ٢٤.
4. حل المعادلة الناتجة بالطريقة المناسبة.
5. مراجعة الحل والتأكد من منطقيته (رفض الأطوال والأعمار السالبة).', 4, true)
    RETURNING id INTO v_lesson_id;


    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'applied_math', 'ترجمة المسألة', 'تحويل اللغة العادية إلى لغة الرموز الرياضية هو جوهر حل المسائل.', 1, true);


    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'مسألة أعداد', 'عددان طبيعيان مجموعهما ١٥ والفرق بينهما ٣. ما هما العددان؟', 'نفرض العددين س و ص.
س + ص = ١٥
س - ص = ٣
بالجمع: ٢س = ١٨ -> س = ٩. نعوض: ٩ + ص = ١٥ -> ص = ٦. العددان هما ٩ و ٦.', 'تكوين نظام معادلتين خطيتين وحله بالحذف.', 'easy', 1, true);


    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'مستطيل محيطه ٢٠ سم، فإذا كان نصف المحيط (الطول + العرض) يساوي ١٠ سم، وطوله يزيد عن عرضه بمقدار ٢ سم، فما طوله؟', '["٦ سم", "٤ سم", "٨ سم", "٥ سم"]'::jsonb, '"٦ سم"'::jsonb, 'س + ص = ١٠ ، س - ص = ٢ -> ٢س = ١٢ -> س (الطول) = ٦ سم.', 'easy', 1, true);


    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc1_id, v_lesson_id, 1, '# حل المسائل اللفظية والتطبيقية بالمعادلات

## خطوات حل المسألة اللفظية:
1. قراءة المسألة بدقة وتحديد المطلوب والمعطيات.
2. فرض الرموز المناسبة للمجاهيل (نفرض العدد س، أو الطول س والعرض ص).
3. ترجمة العلاقات والعبارات اللفظية إلى معادلات رياضية:
   - عددان مجموعهما ١٠: س + ص = ١٠.
   - مستطيل طوله يزيد عن عرضه بمقدار ٢: س = ص + ٢.
   - مساحة المستطيل: س × ص = ٢٤.
4. حل المعادلة الناتجة بالطريقة المناسبة.
5. مراجعة الحل والتأكد من منطقيته (رفض الأطوال والأعمار السالبة).', 'مسائل لفظية, تطبيقات المعادلات, مسائل هندسية, فرض المجاهيل, جبر تاسع', 1);


    INSERT INTO units (part_id, title, description, sort_order, is_published)
    VALUES (v_part1_id, 'الوحدة الرابعة: حساب المثلثات', 'العلاقات العددية في مثلث قائم الزاوية (فيثاغورس وإقليدس)، النسب المثلثية للزاوية الحادة (جا، جتا، ظا)، والنسب المثلثية للزوايا الخاصة (30°، 45°، 60°).', 4, true)
    RETURNING id INTO v_unit_id;


    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'العلاقات العددية في مثلث قائم الزاوية (فيثاغورس وإقليدس)', 'أن يطبق الطالب مبرهنة فيثاغورس ونظريات إقليدس لحساب أطوال الأضلاع والمساقط والارتفاع في المثلث القائم.', '# العلاقات العددية في المثلث القائم الزاوية

## 1. مبرهنة فيثاغورس:
في المثلث القائم الزاوية: **مربع طول الوتر = مجموع مربعي طولي ضلعي القائمة**.
- أ جـ² = أ ب² + ب جـ².

## 2. مبرهنات إقليدس (إذا أُسقط عمود ب د من رأس القائمة ب على الوتر أ جـ):
1. مربع طول ضلع القائمة = مسقطه على الوتر × طول الوتر:
   - أ ب² = أ د × أ جـ
   - ب جـ² = جـ د × أ جـ
2. مربع طول الارتفاع = حاصل ضرب مسقطي ضلعي القائمة على الوتر:
   - ب د² = أ د × جـ د
3. طول الارتفاع = حاصل ضرب ضلعي القائمة مقسوماً على الوتر:
   - ب د = (أ ب × ب جـ) / أ جـ', 1, true)
    RETURNING id INTO v_lesson_id;


    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'geometry_theorem', 'مبرهنة إقليدس', 'تربط بين ضلعي القائمة والوتر ومساقط الأضلاع وارتفاع المثلث القائم.', 1, true);


    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'تطبيق إقليدس', 'مثلث أ ب جـ قائم في ب، ب د عمودي على أ جـ. إذا كان أ د = ٤ سم، جـ د = ٩ سم. احسب طول الارتفاع ب د.', 'حسب مبرهنة إقليدس: ب د² = أ د × جـ د = ٤ × ٩ = ٣٦.
ب د = √٣٦ = ٦ سم.', 'تطبيق مباشر لقانون مربع الارتفاع.', 'easy', 1, true);


    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'في مثلث قائم الزاوية طولا ضلعي قائمته ٣ سم و ٤ سم، فما طول وتره بحسب مبرهنة فيثاغورس؟', '["٥ سم", "٧ سم", "٦ سم", "٢٥ سم"]'::jsonb, '"٥ سم"'::jsonb, 'الوتر² = ٣² + ٤² = ٩ + ١٦ = ٢٥ -> الوتر = √٢٥ = ٥ سم.', 'easy', 1, true);


    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc1_id, v_lesson_id, 1, '# العلاقات العددية في المثلث القائم الزاوية

## 1. مبرهنة فيثاغورس:
في المثلث القائم الزاوية: **مربع طول الوتر = مجموع مربعي طولي ضلعي القائمة**.
- أ جـ² = أ ب² + ب جـ².

## 2. مبرهنات إقليدس (إذا أُسقط عمود ب د من رأس القائمة ب على الوتر أ جـ):
1. مربع طول ضلع القائمة = مسقطه على الوتر × طول الوتر:
   - أ ب² = أ د × أ جـ
   - ب جـ² = جـ د × أ جـ
2. مربع طول الارتفاع = حاصل ضرب مسقطي ضلعي القائمة على الوتر:
   - ب د² = أ د × جـ د
3. طول الارتفاع = حاصل ضرب ضلعي القائمة مقسوماً على الوتر:
   - ب د = (أ ب × ب جـ) / أ جـ', 'مبرهنة فيثاغورس, مبرهنة إقليدس, مثلث قائم الزاوية, مساقط الأضلاع, الارتفاع والوتر', 1);


    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'النسب المثلثية للزاوية الحادة (جا، جتا، ظا)', 'أن يحسب الطالب جيب الزاوية (جا)، وجيب تمامها (جتا)، وظلها (ظا) في المثلث القائم، ويتقن المتطابقة جا²هـ + جتا²هـ = ١.', '# النسب المثلثية للزاوية الحادة

## 1. تعريف النسب المثلثية للزاوية الحادة هـ في مثلث قائم:
- **جيب الزاوية (جا هـ / sin):** المقابل / الوتر.
- **جيب تمام الزاوية (جتا هـ / cos):** المجاور / الوتر.
- **ظل الزاوية (ظا هـ / tan):** المقابل / المجاور = جا هـ / جتا هـ.

## 2. العلاقات الأساسية الهامة:
1. **المتطابقة الفيثاغورسية الذهبية:** جا² هـ + جتا² هـ = ١ (لكل زاوية حادة هـ).
2. **الزاويتان المتتامتان (مجموعهما ٩٠°):**
   - جا (٩٠° - هـ) = جتا هـ
   - جتا (٩٠° - هـ) = جا هـ
   - ظا هـ × ظا (٩٠° - هـ) = ١', 2, true)
    RETURNING id INTO v_lesson_id;


    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'trig_identity', 'المتطابقة الذهبية', 'جا²هـ + جتا²هـ = ١، ومنها: جا هـ = √(١ - جتا²هـ)، جتا هـ = √(١ - جا²هـ).', 1, true);


    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'حساب النسب المثلثية', 'في مثلث قائم، المقابل = ٦ سم، المجاور = ٨ سم، الوتر = ١٠ سم للزاوية هـ. احسب جا هـ ، جتا هـ ، ظا هـ.', 'جا هـ = ٦ / ١٠ = ٠.٦
جتا هـ = ٨ / ١٠ = ٠.٨
ظا هـ = ٦ / ٨ = ٣ / ٤ = ٠.٧٥
تحقق: ٠.٦² + ٠.٨² = ٠.٣٦ + ٠.٦٤ = ١ صحيح.', 'تطبيق القوانين المباشرة للنسب المثلثية.', 'easy', 1, true);


    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'ما قيمة المقدار: جا² ٥٠° + جتا² ٥٠°؟', '["١", "٠", "٠.٥", "٢"]'::jsonb, '"١"'::jsonb, 'المتطابقة الفيثاغورسية: جا²هـ + جتا²هـ = ١ دائماً لأي زاوية هـ.', 'easy', 1, true);


    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc1_id, v_lesson_id, 1, '# النسب المثلثية للزاوية الحادة

## 1. تعريف النسب المثلثية للزاوية الحادة هـ في مثلث قائم:
- **جيب الزاوية (جا هـ / sin):** المقابل / الوتر.
- **جيب تمام الزاوية (جتا هـ / cos):** المجاور / الوتر.
- **ظل الزاوية (ظا هـ / tan):** المقابل / المجاور = جا هـ / جتا هـ.

## 2. العلاقات الأساسية الهامة:
1. **المتطابقة الفيثاغورسية الذهبية:** جا² هـ + جتا² هـ = ١ (لكل زاوية حادة هـ).
2. **الزاويتان المتتامتان (مجموعهما ٩٠°):**
   - جا (٩٠° - هـ) = جتا هـ
   - جتا (٩٠° - هـ) = جا هـ
   - ظا هـ × ظا (٩٠° - هـ) = ١', 'حساب المثلثات, جا وجتا وظا, جيب وجيب تمام وظل, الزاوية الحادة, جا²هـ + جتا²هـ = 1', 1);


    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'النسب المثلثية للزوايا الخاصة (30°، 45°، 60°) وتطبيقاتها', 'أن يحفظ الطالب النسب المثلثية للزوايا الخاصة ٣٠°، ٤٥°، ٦٠° ويستخدمها في حل المعادلات المثلثية وحساب الارتفاعات.', '# النسب المثلثية للزوايا الخاصة (30° ، 45° ، 60°)

## جدول النسب المثلثية للزوايا الشهيرة:
| الزاوية هـ | جا هـ | جتا هـ | ظا هـ |
|:---:|:---:|:---:|:---:|
| **30°** | ١ / ٢ | √٣ / ٢ | ١ / √٣ |
| **45°** | ١ / √٢ | ١ / √٢ | ١ |
| **60°** | √٣ / ٢ | ١ / ٢ | √٣ |

## ملاحظات هامة:
- جا ٣٠° = جتا ٦٠° = ٠.٥ (لأنهما زاويتان متتامتان ٣٠ + ٦٠ = ٩٠°).
- ظا ٤٥° = ١ دائماً لأن ضلعي القائمة متساويان في المثلث القائم متطابق الضلعين.

## تطبيقات عملية:
إيجاد ارتفاعات الأبراج والمآذن وعرض الأنهار باستخدام زوايا الارتفاع والانخفاض.', 3, true)
    RETURNING id INTO v_lesson_id;


    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'special_angles', 'المثلث الثلاثيني الستيني', 'طول الضلع المقابل للزاوية ٣٠° في المثلث القائم يساوي نصف طول الوتر دائماً.', 1, true);


    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'حساب قيمة مقدار', 'أوجد قيمة المقدار: ٢ جا ٣٠° + ظا ٤٥° - جتا ٦٠°.', '= ٢ × (١/٢) + ١ - (١/٢) = ١ + ١ - ٠.٥ = ١.٥ (أو ٣/٢).', 'التعويض بالقيم المثلثية المحفوظة للزوايا الخاصة.', 'easy', 1, true);


    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'ما هي قيمة جتا ٦٠° في حساب المثلثات؟', '["١ / ٢", "√٣ / ٢", "١", "١ / √٣"]'::jsonb, '"١ / ٢"'::jsonb, 'جتا ٦٠° تساوي جا ٣٠° وتساوي نصفاً (١/٢).', 'easy', 1, true);


    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc1_id, v_lesson_id, 1, '# النسب المثلثية للزوايا الخاصة (30° ، 45° ، 60°)

## جدول النسب المثلثية للزوايا الشهيرة:
| الزاوية هـ | جا هـ | جتا هـ | ظا هـ |
|:---:|:---:|:---:|:---:|
| **30°** | ١ / ٢ | √٣ / ٢ | ١ / √٣ |
| **45°** | ١ / √٢ | ١ / √٢ | ١ |
| **60°** | √٣ / ٢ | ١ / ٢ | √٣ |

## ملاحظات هامة:
- جا ٣٠° = جتا ٦٠° = ٠.٥ (لأنهما زاويتان متتامتان ٣٠ + ٦٠ = ٩٠°).
- ظا ٤٥° = ١ دائماً لأن ضلعي القائمة متساويان في المثلث القائم متطابق الضلعين.

## تطبيقات عملية:
إيجاد ارتفاعات الأبراج والمآذن وعرض الأنهار باستخدام زوايا الارتفاع والانخفاض.', 'الزوايا الخاصة, جا 30, جتا 60, ظا 45, حساب المثلثات, المثلث الثلاثيني الستيني', 1);


    RAISE NOTICE 'Math Part 1 completed: 4 Units and 22 official Ministry lessons successfully populated.';
END $$;
