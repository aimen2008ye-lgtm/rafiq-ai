-- ============================================================================
-- COMPLETE GRADE 12 MATHEMATICS SEED (40 Lessons across 7 Units)
-- Extracted directly from official Yemeni textbook 'math_12.pdf'
-- ============================================================================

DO $MATH12_SEED$
DECLARE
    v_grade_id integer;
    v_subj_id integer;
    v_gs_id integer;
    v_part1_id integer;
    v_part2_id integer;
    v_unit_id integer;
    v_lesson_id integer;
    v_doc1_id integer;
    v_doc2_id integer;
BEGIN
    -- 1. Identify Grade 12
    SELECT id INTO v_grade_id FROM grades WHERE sort_order = 12;
    IF v_grade_id IS NULL THEN
        RAISE EXCEPTION 'Grade 12 not found in grades table.';
    END IF;
    SELECT id INTO v_subj_id FROM subjects WHERE code = 'math';
    IF v_subj_id IS NULL THEN
        RAISE EXCEPTION 'Subject math not found in subjects table.';
    END IF;

    -- 2. Upsert grade_subjects
    INSERT INTO grade_subjects (grade_id, subject_id)
    VALUES (v_grade_id, v_subj_id)
    ON CONFLICT (grade_id, subject_id) DO UPDATE SET grade_id = EXCLUDED.grade_id
    RETURNING id INTO v_gs_id;

    -- Delete previous parts for clean sync
    DELETE FROM parts WHERE grade_subject_id = v_gs_id;

    -- 3. Insert Part 1: الأعداد المركبة، مبدأ العد وذات الحدين، الاحتمالات، القطوع المخروطية
    INSERT INTO parts (grade_subject_id, part_number, title)
    VALUES (v_gs_id, 1, 'الجزء الأول: الأعداد المركبة، مبدأ العد، الاحتمالات، والقطوع المخروطية')
    RETURNING id INTO v_part1_id;

    -- Register document for Part 1
    SELECT id INTO v_doc1_id FROM curriculum_documents WHERE file_url = 'كتب_الصف_الثالث_الثانوي/math_12.pdf' AND part_id = v_part1_id;
    IF v_doc1_id IS NULL THEN
        INSERT INTO curriculum_documents (grade_id, subject_id, part_id, title, file_url, processed)
        VALUES (v_grade_id, v_subj_id, v_part1_id, 'كتاب الرياضيات - الجزء الأول (المركبة، مبدأ العد، الاحتمالات، القطوع)', 'كتب_الصف_الثالث_الثانوي/math_12.pdf', true)
        RETURNING id INTO v_doc1_id;
    END IF;

    -- Unit 1: الوحدة الأولى: الأعداد المركبة
    INSERT INTO units (part_id, title, description, sort_order, is_published)
    VALUES (v_part1_id, 'الوحدة الأولى: الأعداد المركبة', 'تعريف العدد المركب، العمليات الحسابية (الجمع، الطرح، الضرب، القسمة)، الصورة القطبية، قوى وجذور العدد المركب، وحل المعادلات من الدرجة الثانية.', 1, true)
    RETURNING id INTO v_unit_id;

    -- Lesson 1: العدد المركب
    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'العدد المركب', 'أن يتعرف الطالب على الحاجة لتوسيع مجموعة الأعداد الحقيقية، والوحدة التخيلية ت = √(-1)، وتعريف العدد المركب ع = س + ت ص وجزأيه الحقيقي والتخيلي.', '# العدد المركب

## 1. الحاجة لتوسيع مجموعة الأعداد الحقيقية:
في مجموعة الأعداد الحقيقية (ح)، لا يوجد حل للمعادلة $x^2 + 1 = 0$ لأن مربع أي عدد حقيقي موجب دائماً أو صفر. لذا تم إدخال العدد التخيلي $i$ (ت) بحيث:
$$i = \sqrt{-1} \implies i^2 = -1$$

## 2. تعريف العدد المركب:
العدد المركب هو كل عدد يكتب على الصورة:
$$z = x + y i$$
حيث:
- $x$ هو **الجزء الحقيقي** ويرمز له بالرمز $\text{Re}(z)$.
- $y$ هو **الجزء التخيلي** ويرمز له بالرمز $\text{Im}(z)$.
- إذا كان $y = 0$ كان العدد حقيقياً بحتاً ($z = x \in \mathbb{R}$).
- إذا كان $x = 0$ وكان $y \neq 0$ كان العدد تخيلياً بحتاً ($z = y i$).

## 3. تساوي عددين مركبين:
يتساوى العددان المركبان $z_1 = x_1 + y_1 i$ و $z_2 = x_2 + y_2 i$ إذا وفقط إذا تساوى جزآهما الحقيقيان وتساوى جزآهما التخيليان:
$$x_1 = x_2 \quad \text{و} \quad y_1 = y_2$$', 1, true)
    RETURNING id INTO v_lesson_id;

    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'concept', 'مفهوم العدد المركب', 'العدد المركب زوج مرتب (س، ص) من الأعداد الحقيقية يعبر عن نقطة في مستوى أرجاند.', 1, true);
    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'rule', 'شرط التساوي', 'الحقيقي يساوي الحقيقي، والتخيلي يساوي التخيلي.', 2, true);
    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'تساوي عددين مركبين', 'إذا كان (2س - 1) + 3ت = 5 + (ص + 1)ت، فأوجد قيمتي س، ص الحقيقيتين.', 'بمساواة الجزأين الحقيقيين: 2س - 1 = 5 => 2س = 6 => س = 3.
بمساواة الجزأين التخيليين: ص + 1 = 3 => ص = 2.', 'تطبيق شرط تساوي عددين مركبين.', 'easy', 1, true);
    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'ما هو الجزء التخيلي للعدد المركب ع = 7 - 4ت؟', '["-4", "4", "7", "-4ت"]'::jsonb, '"-4"'::jsonb, 'الجزء التخيلي هو معامل الوحدة التخيلية ت بإشارته وهو -4.', 'easy', 1, true);
    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc1_id, v_lesson_id, 1, '# العدد المركب

## 1. الحاجة لتوسيع مجموعة الأعداد الحقيقية:
في مجموعة الأعداد الحقيقية (ح)، لا يوجد حل للمعادلة $x^2 + 1 = 0$ لأن مربع أي عدد حقيقي موجب دائماً أو صفر. لذا تم إدخال العدد التخيلي $i$ (ت) بحيث:
$$i = \sqrt{-1} \implies i^2 = -1$$

## 2. تعريف العدد المركب:
العدد المركب هو كل عدد يكتب على الصورة:
$$z = x + y i$$
حيث:
- $x$ هو **الجزء الحقيقي** ويرمز له بالرمز $\text{Re}(z)$.
- $y$ هو **الجزء التخيلي** ويرمز له بالرمز $\text{Im}(z)$.
- إذا كان $y = 0$ كان العدد حقيقياً بحتاً ($z = x \in \mathbb{R}$).
- إذا كان $x = 0$ وكان $y \neq 0$ كان العدد تخيلياً بحتاً ($z = y i$).

## 3. تساوي عددين مركبين:
يتساوى العددان المركبان $z_1 = x_1 + y_1 i$ و $z_2 = x_2 + y_2 i$ إذا وفقط إذا تساوى جزآهما الحقيقيان وتساوى جزآهما التخيليان:
$$x_1 = x_2 \quad \text{و} \quad y_1 = y_2$$', 'الرياضيات, الثالث الثانوي, الأعداد المركبة, الوحدة التخيلية, الجزء الحقيقي, الجزء التخيلي, تساوي عددين مركبين', 1);

    -- Lesson 2: جمع وطرح الأعداد المركبة
    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'جمع وطرح الأعداد المركبة', 'أن يجري الطالب عمليتي جمع وطرح الأعداد المركبة جبرياً وهندسياً في مستوى أرجاند ويتعرف على خواص الجمع.', '# جمع وطرح الأعداد المركبة

## 1. قاعدة الجمع:
لجمع عددين مركبين، نجمع الجزأين الحقيقيين معاً، والجزأين التخيليين معاً:
$$(x_1 + y_1 i) + (x_2 + y_2 i) = (x_1 + x_2) + (y_1 + y_2) i$$

## 2. خواص عملية الجمع في الأعداد المركبة (ك):
1. **الانغلاق:** مجموع أي عددين مركبين هو عدد مركب.
2. **الإبدال:** $z_1 + z_2 = z_2 + z_1$.
3. **التجميع:** $(z_1 + z_2) + z_3 = z_1 + (z_2 + z_3)$.
4. **العنصر المحايد الجمعي:** هو الصفر $0 = 0 + 0i$.
5. **النظير الجمعي:** لكل عدد $z = x + yi$ نظير جمعي هو $-z = -x - yi$.

## 3. قاعدة الطرح:
$$z_1 - z_2 = z_1 + (-z_2) = (x_1 - x_2) + (y_1 - y_2) i$$', 2, true)
    RETURNING id INTO v_lesson_id;

    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'rule', 'قاعدة جمع وطرح الأعداد المركبة', 'تتم بجمع الحدود المتشابهة: الحقيقي مع الحقيقي والتخيلي مع التخيلي.', 1, true);
    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'طرح عددين مركبين', 'احسب: (5 + 2ت) - (3 - 4ت)', '(5 - 3) + (2 - (-4))ت = 2 + 6ت.', 'طرحنا الحقيقي من الحقيقي (5 - 3 = 2) والتخيلي من التخيلي (2 - (-4) = 6).', 'easy', 1, true);
    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'ما ناتج جمع العددين المركبين: (3 + 5ت) + (2 - 7ت)؟', '["5 - 2ت", "5 + 2ت", "1 - 2ت", "6 - 35ت"]'::jsonb, '"5 - 2ت"'::jsonb, '(3 + 2) + (5 - 7)ت = 5 - 2ت.', 'easy', 1, true);
    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc1_id, v_lesson_id, 1, '# جمع وطرح الأعداد المركبة

## 1. قاعدة الجمع:
لجمع عددين مركبين، نجمع الجزأين الحقيقيين معاً، والجزأين التخيليين معاً:
$$(x_1 + y_1 i) + (x_2 + y_2 i) = (x_1 + x_2) + (y_1 + y_2) i$$

## 2. خواص عملية الجمع في الأعداد المركبة (ك):
1. **الانغلاق:** مجموع أي عددين مركبين هو عدد مركب.
2. **الإبدال:** $z_1 + z_2 = z_2 + z_1$.
3. **التجميع:** $(z_1 + z_2) + z_3 = z_1 + (z_2 + z_3)$.
4. **العنصر المحايد الجمعي:** هو الصفر $0 = 0 + 0i$.
5. **النظير الجمعي:** لكل عدد $z = x + yi$ نظير جمعي هو $-z = -x - yi$.

## 3. قاعدة الطرح:
$$z_1 - z_2 = z_1 + (-z_2) = (x_1 - x_2) + (y_1 - y_2) i$$', 'جمع الأعداد المركبة, طرح الأعداد المركبة, النظير الجمعي, المحايد الجمعي, خواص الجمع', 1);

    -- Lesson 3: ضرب وقسمة الأعداد المركبة ومرافق العدد المركب
    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'ضرب وقسمة الأعداد المركبة ومرافق العدد المركب', 'أن يتقن الطالب ضرب الأعداد المركبة مع مراعاة ت² = -1، وحساب مرافق العدد ومقياسه، وقسمة الأعداد المركبة بالضرب في مرافق المقام.', '# ضرب وقسمة الأعداد المركبة

## 1. ضرب الأعداد المركبة:
يتم الضرب بالتوزيع العادي مع التعويض عن كل $i^2 = -1$:
$$(x_1 + y_1 i)(x_2 + y_2 i) = (x_1 x_2 - y_1 y_2) + (x_1 y_2 + x_2 y_1) i$$

## 2. مرافق العدد المركب (Conjugate):
إذا كان $z = x + yi$ فإن مرافقه يرمز له بالرمز $\bar{z}$ وهو:
$$\bar{z} = x - yi$$
- حاصل ضرب أي عدد مركب في مرافقه هو **عدد حقيقي موجب أو صفر**:
$$z \cdot \bar{z} = x^2 + y^2 = |z|^2$$

## 3. قسمة الأعداد المركبة:
لقسمة عددين مركبين نضرب البسط والمقام في مرافق المقام للتخلص من الوحدة التخيلية في المقام:
$$\frac{z_1}{z_2} = \frac{z_1 \cdot \bar{z}_2}{z_2 \cdot \bar{z}_2} = \frac{z_1 \cdot \bar{z}_2}{|z_2|^2}$$', 3, true)
    RETURNING id INTO v_lesson_id;

    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'rule', 'قاعدة القسمة والإنطاق', 'لا يجوز بقاء الوحدة التخيلية ت في المقام، ويتم التخلص منها بالضرب في مرافق المقام.', 1, true);
    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'قسمة عددين مركبين', 'اكتب بالصورة الجبرية س + ت ص: $\frac{2 + 4i}{1 + i}$', 'نضرب البسط والمقام في مرافق المقام (1 - i):
$\frac{(2 + 4i)(1 - i)}{(1 + i)(1 - i)} = \frac{2 - 2i + 4i - 4i^2}{1^2 + 1^2} = \frac{2 + 2i + 4}{2} = \frac{6 + 2i}{2} = 3 + i$.', 'استخدام مرافق المقام وتحويل الكسر إلى عدد مركب مبسط.', 'medium', 1, true);
    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'ما حاصل ضرب العدد المركب (3 + 2ت) في مرافقه (3 - 2ت)؟', '["13", "5", "9 - 4ت", "1"]'::jsonb, '"13"'::jsonb, 'س² + ص² = 3² + 2² = 9 + 4 = 13.', 'easy', 1, true);
    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc1_id, v_lesson_id, 1, '# ضرب وقسمة الأعداد المركبة

## 1. ضرب الأعداد المركبة:
يتم الضرب بالتوزيع العادي مع التعويض عن كل $i^2 = -1$:
$$(x_1 + y_1 i)(x_2 + y_2 i) = (x_1 x_2 - y_1 y_2) + (x_1 y_2 + x_2 y_1) i$$

## 2. مرافق العدد المركب (Conjugate):
إذا كان $z = x + yi$ فإن مرافقه يرمز له بالرمز $\bar{z}$ وهو:
$$\bar{z} = x - yi$$
- حاصل ضرب أي عدد مركب في مرافقه هو **عدد حقيقي موجب أو صفر**:
$$z \cdot \bar{z} = x^2 + y^2 = |z|^2$$

## 3. قسمة الأعداد المركبة:
لقسمة عددين مركبين نضرب البسط والمقام في مرافق المقام للتخلص من الوحدة التخيلية في المقام:
$$\frac{z_1}{z_2} = \frac{z_1 \cdot \bar{z}_2}{z_2 \cdot \bar{z}_2} = \frac{z_1 \cdot \bar{z}_2}{|z_2|^2}$$', 'ضرب الأعداد المركبة, قسمة الأعداد المركبة, مرافق العدد المركب, مستوى أرجاند', 1);

    -- Lesson 4: الصورة القطبية للعدد المركب
    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'الصورة القطبية للعدد المركب', 'أن يحسب الطالب مقياس العدد المركب ر وسعته الأساسية هـ، ويكتب العدد المركب بالصورة القطبية المثلثية ع = ر(جتا هـ + ت جا هـ).', '# الصورة القطبية (المثلثية) للعدد المركب

## 1. المقياس والسعة:
لأي عدد مركب $z = x + yi \neq 0$:
- **المقياس (Modulus $r$ أو $|z|$):**
$$r = |z| = \sqrt{x^2 + y^2}$$
- **السعة الأساسية (Argument $\theta$ أو $\text{Arg}(z)$):** هي الزاوية الموجهة التي يصنعها متجه العدد مع محور السينات الموجب:
$$\cos\theta = \frac{x}{r}, \quad \sin\theta = \frac{y}{r}, \quad -\pi < \theta \le \pi$$

## 2. كتابة العدد بالصورة القطبية:
$$z = r(\cos\theta + i\sin\theta)$$

## 3. الضرب والقسمة في الصورة القطبية:
إذا كان $z_1 = r_1(\cos\theta_1 + i\sin\theta_1)$ و $z_2 = r_2(\cos\theta_2 + i\sin\theta_2)$ فإن:
- **الضرب:** نضرب المقياسين ونجمع السعتين:
$$z_1 \cdot z_2 = r_1 r_2 [\cos(\theta_1 + \theta_2) + i\sin(\theta_1 + \theta_2)]$$
- **القسمة:** نقسم المقياسين ونطرح السعتين:
$$\frac{z_1}{z_2} = \frac{r_1}{r_2} [\cos(\theta_1 - \theta_2) + i\sin(\theta_1 - \theta_2)]$$', 4, true)
    RETURNING id INTO v_lesson_id;

    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'rule', 'مزايا الصورة القطبية', 'تحول عمليتي الضرب والقسمة المعقدتين في الجبر إلى ضرب وقسمة أعداد حقيقية وجمع وطرح زوايا.', 1, true);
    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'تحويل إلى الصورة القطبية', 'اكتب العدد ع = 1 + ت بالصورة القطبية.', 'x = 1, y = 1.
$r = \sqrt{1^2 + 1^2} = \sqrt{2}$.
$\cos\theta = 1/\sqrt{2}, \sin\theta = 1/\sqrt{2} \implies \theta = \frac{\pi}{4}$ (الربع الأول).
الصورة القطبية: $z = \sqrt{2}(\cos\frac{\pi}{4} + i\sin\frac{\pi}{4})$.', 'حساب المقياس والسعة من الإحداثيات الديكارتية.', 'medium', 1, true);
    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'عند ضرب عددين مركبين مكتوبين بالصورة القطبية، فإن سعة الناتج تساوي:', '["مجموع سعتي العددين", "حاصل ضرب السعتين", "الفرق بين السعتين", "مربع السعة الأولى"]'::jsonb, '"مجموع سعتي العددين"'::jsonb, 'في ضرب الأعداد المركبة قطبياً: نضرب المقياسين ونجمع السعتين.', 'easy', 1, true);
    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc1_id, v_lesson_id, 1, '# الصورة القطبية (المثلثية) للعدد المركب

## 1. المقياس والسعة:
لأي عدد مركب $z = x + yi \neq 0$:
- **المقياس (Modulus $r$ أو $|z|$):**
$$r = |z| = \sqrt{x^2 + y^2}$$
- **السعة الأساسية (Argument $\theta$ أو $\text{Arg}(z)$):** هي الزاوية الموجهة التي يصنعها متجه العدد مع محور السينات الموجب:
$$\cos\theta = \frac{x}{r}, \quad \sin\theta = \frac{y}{r}, \quad -\pi < \theta \le \pi$$

## 2. كتابة العدد بالصورة القطبية:
$$z = r(\cos\theta + i\sin\theta)$$

## 3. الضرب والقسمة في الصورة القطبية:
إذا كان $z_1 = r_1(\cos\theta_1 + i\sin\theta_1)$ و $z_2 = r_2(\cos\theta_2 + i\sin\theta_2)$ فإن:
- **الضرب:** نضرب المقياسين ونجمع السعتين:
$$z_1 \cdot z_2 = r_1 r_2 [\cos(\theta_1 + \theta_2) + i\sin(\theta_1 + \theta_2)]$$
- **القسمة:** نقسم المقياسين ونطرح السعتين:
$$\frac{z_1}{z_2} = \frac{r_1}{r_2} [\cos(\theta_1 - \theta_2) + i\sin(\theta_1 - \theta_2)]$$', 'الصورة القطبية, المقياس, السعة الأساسية, ضرب وقسمة الأعداد القطبية', 1);

    -- Lesson 5: القوى والجذور (مبرهنة ديموافر)
    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'القوى والجذور (مبرهنة ديموافر)', 'أن يطبق الطالب مبرهنة ديموافر لحساب قوى الأعداد المركبة وإيجاد الجذور النونية وتعيينها هندسياً في دائرة الوحدة.', '# مبرهنة ديموافر والجذور النونية

## 1. مبرهنة ديموافر (De Moivre''s Theorem):
لأي عدد صحيح $n$:
$$[r(\cos\theta + i\sin\theta)]^n = r^n [\cos(n\theta) + i\sin(n\theta)]$$

## 2. الجذور النونية للعدد المركب:
لأي عدد مركب $z = r(\cos\theta + i\sin\theta)$ يوجد $n$ من الجذور النونية المختلفة:
$$z_k = r^{1/n} \left[ \cos\left(\frac{\theta + 2k\pi}{n}\right) + i\sin\left(\frac{\theta + 2k\pi}{n}\right) \right]$$
حيث $k = 0, 1, 2, \dots, n-1$.
- تمثل الجذور النونية بيانياً رؤوس مضلع منتظم عدد أضلاعه $n$ داخل دائرة نصف قطرها $r^{1/n}$.', 5, true)
    RETURNING id INTO v_lesson_id;

    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'theorem', 'مبرهنة ديموافر', 'تمكن من رفع أي عدد مركب لأسس كبيرة أو استخراج جذوره بكفاءة فائقة.', 1, true);
    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'تطبيق ديموافر', 'احسب $[\cos(30^\circ) + i\sin(30^\circ)]^4$ بالصورة الجبرية.', 'حسب ديموافر: $\cos(4 \times 30^\circ) + i\sin(4 \times 30^\circ) = \cos(120^\circ) + i\sin(120^\circ) = -\frac{1}{2} + i\frac{\sqrt{3}}{2}$.', 'ضربنا الزاوية في 4 وعوضنا بالقيم المثلثية لزاوية الربع الثاني 120 درجة.', 'medium', 1, true);
    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'كم عدداً من الجذور التكعيبية المختلفة يمتلك أي عدد مركب غير صفري؟', '["ثلاثة جذور", "جذر واحد", "جذران", "ستة جذور"]'::jsonb, '"ثلاثة جذور"'::jsonb, 'كل عدد مركب يمتلك بالضبط n من الجذور النونية المختلفة (3 جذور للتكعيبية).', 'easy', 1, true);
    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc1_id, v_lesson_id, 1, '# مبرهنة ديموافر والجذور النونية

## 1. مبرهنة ديموافر (De Moivre''s Theorem):
لأي عدد صحيح $n$:
$$[r(\cos\theta + i\sin\theta)]^n = r^n [\cos(n\theta) + i\sin(n\theta)]$$

## 2. الجذور النونية للعدد المركب:
لأي عدد مركب $z = r(\cos\theta + i\sin\theta)$ يوجد $n$ من الجذور النونية المختلفة:
$$z_k = r^{1/n} \left[ \cos\left(\frac{\theta + 2k\pi}{n}\right) + i\sin\left(\frac{\theta + 2k\pi}{n}\right) \right]$$
حيث $k = 0, 1, 2, \dots, n-1$.
- تمثل الجذور النونية بيانياً رؤوس مضلع منتظم عدد أضلاعه $n$ داخل دائرة نصف قطرها $r^{1/n}$.', 'ديموافر, القوى, الجذور النونية, الجذور التكعيبية للواحد الصحيح', 1);

    -- Lesson 6: حل المعادلة من الدرجة الثانية في مجموعة الأعداد المركبة
    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'حل المعادلة من الدرجة الثانية في مجموعة الأعداد المركبة', 'أن يحل الطالب المعادلات التربيعية أس² + ب س + جـ = 0 ذات المعاملات الحقيقية أو المركبة باستخدام المميز والقانون العام في ك.', '# حل المعادلة من الدرجة الثانية في ك

## 1. القانون العام:
لحل المعادلة $a z^2 + b z + c = 0$ ($a \neq 0$):
نحسب المميز:
$$\Delta = b^2 - 4ac$$

## 2. الحالات حسب إشارة المميز:
- إذا كان $\Delta > 0$: جذران حقيقيان مختلفان.
- إذا كان $\Delta = 0$: جذر حقيقي وحيد مكرر.
- إذا كان $\Delta < 0$: جذران مركبان مترافقان:
$$z = \frac{-b \pm i\sqrt{|\Delta|}}{2a}$$

## 3. تكوين المعادلة التربيعية بمعلومية جذريها:
إذا كان جذرا المعادلة هما $z_1$ و $z_2$ فإن المعادلة هي:
$$z^2 - (z_1 + z_2)z + (z_1 \cdot z_2) = 0$$
أي: س² - (مجموع الجذرين)س + (حاصل ضرب الجذرين) = 0.', 6, true)
    RETURNING id INTO v_lesson_id;

    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'rule', 'ترافق الجذور', 'إذا كانت معاملات المعادلة التربيعية أعداداً حقيقية وكان المميز سالباً، فإن الجذرين مترافقان دائماً.', 1, true);
    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'حل معادلة تربيعية مميزها سالب', 'حل المعادلة: z² - 2z + 5 = 0 في مجموعة الأعداد المركبة ك.', 'a = 1, b = -2, c = 5.
Δ = (-2)² - 4(1)(5) = 4 - 20 = -16 = 16 i².
$z = \frac{-(-2) \pm \sqrt{16 i^2}}{2(1)} = \frac{2 \pm 4i}{2} = 1 \pm 2i$.
الجذران هما: 1 + 2i و 1 - 2i.', 'تطبيق القانون العام للجذور المركبة المترافقة.', 'medium', 1, true);
    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'ما هما جذرا المعادلة: س² + 9 = 0 في مجموعة الأعداد المركبة ك؟', '["± 3ت", "± 3", "3ت فقط", "± 9ت"]'::jsonb, '"± 3ت"'::jsonb, 'س² = -9 = 9ت² => س = ± 3ت.', 'easy', 1, true);
    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc1_id, v_lesson_id, 1, '# حل المعادلة من الدرجة الثانية في ك

## 1. القانون العام:
لحل المعادلة $a z^2 + b z + c = 0$ ($a \neq 0$):
نحسب المميز:
$$\Delta = b^2 - 4ac$$

## 2. الحالات حسب إشارة المميز:
- إذا كان $\Delta > 0$: جذران حقيقيان مختلفان.
- إذا كان $\Delta = 0$: جذر حقيقي وحيد مكرر.
- إذا كان $\Delta < 0$: جذران مركبان مترافقان:
$$z = \frac{-b \pm i\sqrt{|\Delta|}}{2a}$$

## 3. تكوين المعادلة التربيعية بمعلومية جذريها:
إذا كان جذرا المعادلة هما $z_1$ و $z_2$ فإن المعادلة هي:
$$z^2 - (z_1 + z_2)z + (z_1 \cdot z_2) = 0$$
أي: س² - (مجموع الجذرين)س + (حاصل ضرب الجذرين) = 0.', 'حل المعادلة التربيعية, المميز, الجذور المركبة المترافقة, مجموع الجذرين وحاصل ضربهما', 1);

    -- Unit 2: الوحدة الثانية: مبدأ العد ومبرهنة ذات الحدين
    INSERT INTO units (part_id, title, description, sort_order, is_published)
    VALUES (v_part1_id, 'الوحدة الثانية: مبدأ العد ومبرهنة ذات الحدين', 'طرائق ومبادئ العد الأساسية، التباديل وخواصها، التوافيق وقوانينها، ومبرهنة ذات الحدين وإيجاد الحد العام والحدود الوسطى.', 2, true)
    RETURNING id INTO v_unit_id;

    -- Lesson 1: مبدأ العد
    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'مبدأ العد', 'أن يتعرف الطالب على مبدأ الضرب ومبدأ الجمع في العد ويطبقهما لحل مسائل الاختيار والترتيب والتشكيل.', '# مبدأ العد الأساسي

## 1. نص مبدأ العد (مبدأ الضرب):
إذا كان بالإمكان إجراء عملية ما على مرحلتين، بحيث تتم المرحلة الأولى بـ $m$ من الطرق، وتتم المرحلة الثانية بـ $n$ من الطرق، فإن عدد الطرق الكلي لإجراء العمليتين معاً هو:
$$\text{Total} = m \times n$$
- ويعمم المبدأ لأي عدد $k$ من المراحل: $n_1 \times n_2 \times \dots \times n_k$.

## 2. مبدأ الجمع (إجراء أحد الأمرين):
إذا كان لدينا عمليتان متنافيتان لا يمكن إجراؤهما معاً، وتتم الأولى بـ $m$ طريقة والثانية بـ $n$ طريقة، فإن عدد طرق إجراء العملية الأولى **أو** الثانية هو: $m + n$.', 1, true)
    RETURNING id INTO v_lesson_id;

    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'concept', 'الفرق بين (و) و (أو)', '(و) تعني ضرب المراحل المتتابعة، و (أو) تعني جمع الخيارات البديلة المنفصلة.', 1, true);
    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'تكوين أعداد', 'كم عدداً مكوناً من ثلاثة أرقام يمكن تكوينه من الأرقام {1، 2، 3، 4، 5} إذا سمح بتكرار الرقم؟', 'عدد طرق اختيار الآحاد = 5.
عدد طرق اختيار العشرات = 5.
عدد طرق اختيار المئات = 5.
العدد الكلي = 5 × 5 × 5 = 125 عدداً.', 'تطبيق مبدأ العد مع السماح بالتكرار.', 'easy', 1, true);
    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'بكم طريقة يمكن لشخص اختيار وجبة تتكون من طبق رئيسي من بين 4 أصناف، وعصير من بين 3 أصناف؟', '["12 طريقة", "7 طرق", "1 طريقة", "64 طريقة"]'::jsonb, '"12 طريقة"'::jsonb, 'حسب مبدأ العد الأساسي: 4 × 3 = 12 طريقة.', 'easy', 1, true);
    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc1_id, v_lesson_id, 1, '# مبدأ العد الأساسي

## 1. نص مبدأ العد (مبدأ الضرب):
إذا كان بالإمكان إجراء عملية ما على مرحلتين، بحيث تتم المرحلة الأولى بـ $m$ من الطرق، وتتم المرحلة الثانية بـ $n$ من الطرق، فإن عدد الطرق الكلي لإجراء العمليتين معاً هو:
$$\text{Total} = m \times n$$
- ويعمم المبدأ لأي عدد $k$ من المراحل: $n_1 \times n_2 \times \dots \times n_k$.

## 2. مبدأ الجمع (إجراء أحد الأمرين):
إذا كان لدينا عمليتان متنافيتان لا يمكن إجراؤهما معاً، وتتم الأولى بـ $m$ طريقة والثانية بـ $n$ طريقة، فإن عدد طرق إجراء العملية الأولى **أو** الثانية هو: $m + n$.', 'مبدأ العد, مبدأ الضرب, مبدأ الجمع, تكوين الأعداد, طرائق العد', 1);

    -- Lesson 2: التباديل
    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'التباديل', 'أن يتقن الطالب مفهوم التباديل وحساب مضروب العدد ن! وحساب ن ل ر وتطبيقها في ترتيب الأشياء ومسائل الجلوس وتكوين الكلمات والأعداد دون تكرار.', '# التباديل (Permutations)

## 1. مضروب العدد الطبيعي (Factorial):
$$n! = n(n-1)(n-2)\dots(2)(1), \quad 0! = 1, \quad 1! = 1$$
العلاقة التكرارية: $n! = n \times (n-1)!$

## 2. تعريف التباديل ($^n P_r$ أو $P(n, r)$):
التباديل هي عدد طرق ترتيب $r$ من الأشياء المختارة من بين $n$ من الأشياء المختلفة (الترتيب مهم جداً):
$$^n P_r = \frac{n!}{(n-r)!} = n(n-1)(n-2)\dots(n-r+1)$$
- حالات خاصة:
  - $^n P_n = n!$
  - $^n P_1 = n$
  - $^n P_0 = 1$', 2, true)
    RETURNING id INTO v_lesson_id;

    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'rule', 'متى نستخدم التباديل؟', 'نستخدم التباديل عندما يكون الترتيب مهماً ومؤثراً (مثل المراكز الأولى، تشكيل الكلمات، وتوزيع وظائف محددة).', 1, true);
    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'حساب التباديل', 'احسب قيمة: ⁶P₃', '⁶P₃ = 6 × 5 × 4 = 120.', 'ضرب ثلاثة أعداد صحيحة متتالية تنازلياً بدءاً من 6.', 'easy', 1, true);
    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'ما قيمة التباديل ⁴P₄؟', '["24", "16", "1", "4"]'::jsonb, '"24"'::jsonb, '⁴P₄ = 4! = 4 × 3 × 2 × 1 = 24.', 'easy', 1, true);
    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc1_id, v_lesson_id, 1, '# التباديل (Permutations)

## 1. مضروب العدد الطبيعي (Factorial):
$$n! = n(n-1)(n-2)\dots(2)(1), \quad 0! = 1, \quad 1! = 1$$
العلاقة التكرارية: $n! = n \times (n-1)!$

## 2. تعريف التباديل ($^n P_r$ أو $P(n, r)$):
التباديل هي عدد طرق ترتيب $r$ من الأشياء المختارة من بين $n$ من الأشياء المختلفة (الترتيب مهم جداً):
$$^n P_r = \frac{n!}{(n-r)!} = n(n-1)(n-2)\dots(n-r+1)$$
- حالات خاصة:
  - $^n P_n = n!$
  - $^n P_1 = n$
  - $^n P_0 = 1$', 'التباديل, مضروب العدد, ترتيب الأشياء, ن ل ر', 1);

    -- Lesson 3: التوافيق
    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'التوافيق', 'أن يتقن الطالب مفهوم التوافيق (الترتيب غير مهم)، وقوانين التوافيق وقانون التبسيط وقانون الجمع لمثلث باسكال.', '# التوافيق (Combinations)

## 1. تعريف التوافيق ($^n C_r$ أو $\binom{n}{r}$):
عدد طرق اختيار مجموعة من $r$ عنصراً من بين $n$ عنصراً دون مراعاة لترتيب العناصر:
$$\binom{n}{r} = \frac{^n P_r}{r!} = \frac{n!}{r!(n-r)!}$$

## 2. أهم خواص وقوانين التوافيق:
1. $\binom{n}{0} = \binom{n}{n} = 1$.
2. $\binom{n}{1} = n$.
3. **قانون التبسيط:** $\binom{n}{r} = \binom{n}{n-r}$.
4. **تساوي التوافيق:** إذا كان $\binom{n}{x} = \binom{n}{y}$ فإن: $x = y$ أو $x + y = n$.
5. **قانون جمع التوافيق (مثلث باسكال):**
$$\binom{n}{r} + \binom{n}{r+1} = \binom{n+1}{r+1}$$', 3, true)
    RETURNING id INTO v_lesson_id;

    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'rule', 'قانون التبسيط', 'يفيد في تقليل الحسابات، فمثلاً توافيق 100 فوق 98 تساوي توافيق 100 فوق 2.', 1, true);
    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'تطبيق قانون التبسيط', 'احسب قيمة $\binom{8}{6}$.', 'حسب قانون التبسيط: $\binom{8}{6} = \binom{8}{8-6} = \binom{8}{2} = \frac{8 \times 7}{2 \times 1} = 28$.', 'تبسيط الحساب من 6 حدود إلى حدين فقط.', 'easy', 1, true);
    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'إذا كان ⁿC₃ = ⁿC₅، فما قيمة ن؟', '["8", "15", "2", "3"]'::jsonb, '"8"'::jsonb, 'حسب قانون تساوي التوافيق: ن = 3 + 5 = 8.', 'easy', 1, true);
    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc1_id, v_lesson_id, 1, '# التوافيق (Combinations)

## 1. تعريف التوافيق ($^n C_r$ أو $\binom{n}{r}$):
عدد طرق اختيار مجموعة من $r$ عنصراً من بين $n$ عنصراً دون مراعاة لترتيب العناصر:
$$\binom{n}{r} = \frac{^n P_r}{r!} = \frac{n!}{r!(n-r)!}$$

## 2. أهم خواص وقوانين التوافيق:
1. $\binom{n}{0} = \binom{n}{n} = 1$.
2. $\binom{n}{1} = n$.
3. **قانون التبسيط:** $\binom{n}{r} = \binom{n}{n-r}$.
4. **تساوي التوافيق:** إذا كان $\binom{n}{x} = \binom{n}{y}$ فإن: $x = y$ أو $x + y = n$.
5. **قانون جمع التوافيق (مثلث باسكال):**
$$\binom{n}{r} + \binom{n}{r+1} = \binom{n+1}{r+1}$$', 'التوافيق, قانون التبسيط, مثلث باسكال, اختيار المجموعات', 1);

    -- Lesson 4: مبرهنة ذات الحدين
    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'مبرهنة ذات الحدين', 'أن ينشر الطالب ذات الحدين لمرفوع قوى ن، ويستخدم قانون الحد العام لإيجاد رتبة وقيمة أي حد والحد الأوسط والحد الخالي من س.', '# مبرهنة ذات الحدين

## 1. نص المبرهنة:
لأي عددين $x, y$ وأي عدد صحيح موجب $n$:
$$(x + y)^n = \binom{n}{0}x^n + \binom{n}{1}x^{n-1}y + \binom{n}{2}x^{n-2}y^2 + \dots + \binom{n}{n}y^n = \sum_{r=0}^n \binom{n}{r}x^{n-r}y^r$$
- عدد حدود المفكوك يساوي $n + 1$.
- مجموع أسس $x$ و $y$ في أي حد يساوي دائماً $n$.

## 2. قانون الحد العام ($T_{r+1}$):
$$T_{r+1} = \binom{n}{r} x^{n-r} y^r$$

## 3. الحد الأوسط:
- إذا كانت $n$ زوجية: يوجد حد أوسط واحد رتبته $\frac{n}{2} + 1$.
- إذا كانت $n$ فردية: يوجد حدان أوسطان رتبتاهما $\frac{n+1}{2}$ و $\frac{n+3}{2}$.', 4, true)
    RETURNING id INTO v_lesson_id;

    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'rule', 'حساب الحد الخالي من س', 'نجمع أسس س في قانون الحد العام ونساويها بالصفر لاستخراج قيمة ر.', 1, true);
    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'إيجاد الحد الأوسط', 'أوجد رتبة الحد الأوسط في مفكوك: (س + 2)⁶.', 'ن = 6 (زوجي)، إذن يوجد حد أوسط واحد.
رتبة الحد الأوسط = ن/2 + 1 = 6/2 + 1 = 4 (أي الحد الرابع T₄).', 'تطبيق قانون رتبة الحد الأوسط للأس الزوجي.', 'easy', 1, true);
    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'ما رتبة الحد الخالي من س في أي مفكوك؟', '["الحد الذي يكون فيه أس س مساوياً للصفر", "الحد الأول دائماً", "الحد الأخير دائماً", "الحد الأوسط"]'::jsonb, '"الحد الذي يكون فيه أس س مساوياً للصفر"'::jsonb, 'خلو الحد من المتغير س يعني أن س مرفوع للأس صفر س⁰ = 1.', 'easy', 1, true);
    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc1_id, v_lesson_id, 1, '# مبرهنة ذات الحدين

## 1. نص المبرهنة:
لأي عددين $x, y$ وأي عدد صحيح موجب $n$:
$$(x + y)^n = \binom{n}{0}x^n + \binom{n}{1}x^{n-1}y + \binom{n}{2}x^{n-2}y^2 + \dots + \binom{n}{n}y^n = \sum_{r=0}^n \binom{n}{r}x^{n-r}y^r$$
- عدد حدود المفكوك يساوي $n + 1$.
- مجموع أسس $x$ و $y$ في أي حد يساوي دائماً $n$.

## 2. قانون الحد العام ($T_{r+1}$):
$$T_{r+1} = \binom{n}{r} x^{n-r} y^r$$

## 3. الحد الأوسط:
- إذا كانت $n$ زوجية: يوجد حد أوسط واحد رتبته $\frac{n}{2} + 1$.
- إذا كانت $n$ فردية: يوجد حدان أوسطان رتبتاهما $\frac{n+1}{2}$ و $\frac{n+3}{2}$.', 'مبرهنة ذات الحدين, الحد العام, الحد الأوسط, الحد الخالي من س', 1);

    -- Unit 3: الوحدة الثالثة: الاحتمالات
    INSERT INTO units (part_id, title, description, sort_order, is_published)
    VALUES (v_part1_id, 'الوحدة الثالثة: الاحتمالات', 'مبرهنات الاحتمال الأساسية، بناء النموذج الاحتمالي، الاحتمال الشرطي وقانون الضرب والحوادث المستقلة، متتاليات التكرارات المستقلة وقانون الاحتمال الثنائي، والسحب مع الإعادة وبدون إعادة.', 3, true)
    RETURNING id INTO v_unit_id;

    -- Lesson 1: بعض المبرهنات الأساسية في الاحتمالات
    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'بعض المبرهنات الأساسية في الاحتمالات', 'أن يتعرف الطالب على فضاء العينة، والحادثة، وبديهيات الاحتمال، وقوانين الاتحاد والتقاطع والفرق والحادثة المتممة.', '# المبرهنات الأساسية في الاحتمالات

## 1. بديهيات الاحتمال لكولموجوروف:
لأي حادثة $A$ في فضاء العينة $\Omega$:
1. $0 \le P(A) \le 1$.
2. احتمال الحادثة المؤكدة: $P(\Omega) = 1$.
3. احتمال الحادثة المستحيلة: $P(\phi) = 0$.

## 2. أهم القوانين والمبرهنات:
- **الحادثة المتممة:** $P(A'') = 1 - P(A)$.
- **قانون جمع الاحتمالات (الاتحاد):**
$$P(A \cup B) = P(A) + P(B) - P(A \cap B)$$
إذا كانت الحادثتان متنافيتين ($A \cap B = \phi$) فإن: $P(A \cup B) = P(A) + P(B)$.
- **احتمال الفرق (وقوع أ وعدم وقوع ب):**
$$P(A - B) = P(A) - P(A \cap B) = P(A \cap B'')$$', 1, true)
    RETURNING id INTO v_lesson_id;

    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'rule', 'قانون الاتحاد العام', 'نطرح التقاطع لعدم تكرار عد العناصر المشتركة مرتين.', 1, true);
    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'حساب احتمال الاتحاد', 'إذا كان ل(أ) = 0.6، ل(ب) = 0.5، ل(أ ∩ ب) = 0.3. احسب ل(أ U ب).', 'ل(أ U ب) = ل(أ) + ل(ب) - ل(أ ∩ ب) = 0.6 + 0.5 - 0.3 = 0.8.', 'تطبيق قانون جمع الاحتمالات المباشر.', 'easy', 1, true);
    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'إذا كانت الحادثتان أ و ب متنافيتين، فإن احتمال تقاطعهما ل(أ ∩ ب) يساوي:', '["صفر", "1", "ل(أ) × ل(ب)", "0.5"]'::jsonb, '"صفر"'::jsonb, 'الحوادث المتنافية يستحيل وقوعها معاً وتقاطعها المجموعة الخالية فاحتمالها صفر.', 'easy', 1, true);
    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc1_id, v_lesson_id, 1, '# المبرهنات الأساسية في الاحتمالات

## 1. بديهيات الاحتمال لكولموجوروف:
لأي حادثة $A$ في فضاء العينة $\Omega$:
1. $0 \le P(A) \le 1$.
2. احتمال الحادثة المؤكدة: $P(\Omega) = 1$.
3. احتمال الحادثة المستحيلة: $P(\phi) = 0$.

## 2. أهم القوانين والمبرهنات:
- **الحادثة المتممة:** $P(A'') = 1 - P(A)$.
- **قانون جمع الاحتمالات (الاتحاد):**
$$P(A \cup B) = P(A) + P(B) - P(A \cap B)$$
إذا كانت الحادثتان متنافيتين ($A \cap B = \phi$) فإن: $P(A \cup B) = P(A) + P(B)$.
- **احتمال الفرق (وقوع أ وعدم وقوع ب):**
$$P(A - B) = P(A) - P(A \cap B) = P(A \cap B'')$$', 'الاحتمالات, فضاء العينة, الحوادث المتنافية, الحادثة المتممة, قانون الجمع', 1);

    -- Lesson 2: بناء النموذج الاحتمالي
    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'بناء النموذج الاحتمالي', 'أن ينشئ الطالب فضاء عينة لتجربة عشوائية، ويحدد التوزيع الاحتمالي للنواتج المتساوية الفرص والنواتج غير المتساوية.', '# بناء النموذج الاحتمالي

## 1. مفهوم النموذج الاحتمالي:
النموذج الاحتمالي لتجربة عشوائية يتكون من:
1. فضاء العينة $\Omega = \{\omega_1, \omega_2, \dots, \omega_n\}$.
2. تعيين احتمال لكل ناتج $P(\omega_i) = p_i$ بحيث:
   - $p_i \ge 0$ لكل $i$.
   - $\sum_{i=1}^n p_i = 1$.

## 2. النواتج المتساوية الفرص (التوزيع المنتظم):
إذا كانت جميع نواتج فضاء العينة متساوية الاحتمال (مثل إلقاء حجر نرد منتظم أو قطعة نقود متزنة)، فإن احتمال أي حادثة $A$ هو:
$$P(A) = \frac{\text{عدد عناصر الحادثة } A}{\text{عدد عناصر فضاء العينة } \Omega} = \frac{n(A)}{n(\Omega)}$$', 2, true)
    RETURNING id INTO v_lesson_id;

    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'concept', 'شرطا النموذج الاحتمالي', 'كل احتمال غير سالب، ومجموع احتمالات فضاء العينة الكلي يساوي 1 دائماً.', 1, true);
    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'رمي حجر نرد', 'عند رمي حجر نرد منتظم مرة واحدة، ما احتمال الحصول على عدد أولي؟', 'فضاء العينة: Ω = {1، 2، 3، 4، 5، 6} و n(Ω) = 6.
الأعداد الأولية: A = {2، 3، 5} و n(A) = 3.
P(A) = 3 / 6 = 1/2 = 0.5.', 'قسمة عدد عناصر الحادثة على فضاء العينة المنتظم.', 'easy', 1, true);
    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'في أي نموذج احتمالي سليم، مجموع احتمالات جميع عناصر فضاء العينة يساوي:', '["1", "صفر", "100", "لا نهائي"]'::jsonb, '"1"'::jsonb, 'مجموع احتمالات جميع النواتج الممكنة في فضاء العينة يساوي الواحد الصحيح دائماً.', 'easy', 1, true);
    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc1_id, v_lesson_id, 1, '# بناء النموذج الاحتمالي

## 1. مفهوم النموذج الاحتمالي:
النموذج الاحتمالي لتجربة عشوائية يتكون من:
1. فضاء العينة $\Omega = \{\omega_1, \omega_2, \dots, \omega_n\}$.
2. تعيين احتمال لكل ناتج $P(\omega_i) = p_i$ بحيث:
   - $p_i \ge 0$ لكل $i$.
   - $\sum_{i=1}^n p_i = 1$.

## 2. النواتج المتساوية الفرص (التوزيع المنتظم):
إذا كانت جميع نواتج فضاء العينة متساوية الاحتمال (مثل إلقاء حجر نرد منتظم أو قطعة نقود متزنة)، فإن احتمال أي حادثة $A$ هو:
$$P(A) = \frac{\text{عدد عناصر الحادثة } A}{\text{عدد عناصر فضاء العينة } \Omega} = \frac{n(A)}{n(\Omega)}$$', 'النموذج الاحتمالي, فضاء العينة, النواتج المتساوية, حجر النرد', 1);

    -- Lesson 3: الاحتمال الشرطي وقانون الضرب والحوادث المستقلة
    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'الاحتمال الشرطي وقانون الضرب والحوادث المستقلة', 'أن يحسب الطالب الاحتمال الشرطي ل(أ|ب)، ويطبق قانون الضرب ل(أ ∩ ب)، ويميز بين الحوادث المستقلة والحوادث غير المستقلة.', '# الاحتمال الشرطي والحوادث المستقلة

## 1. الاحتمال الشرطي (Conditional Probability):
احتمال وقوع الحادثة $A$ بشرط وقوع الحادثة $B$ مسبقاً (حيث $P(B) > 0$):
$$P(A|B) = \frac{P(A \cap B)}{P(B)}$$

## 2. قانون الضرب في الاحتمالات:
$$P(A \cap B) = P(B) \cdot P(A|B) = P(A) \cdot P(B|A)$$

## 3. الحوادث المستقلة (Independent Events):
يقال إن الحادثتين $A$ و $B$ مستقلتان إذا كان وقوع إحداهما لا يؤثر إطلاقاً على احتمال وقوع الأخرى. وشرط الاستقلال هو:
$$P(A \cap B) = P(A) \times P(B)$$
أو بصيغة أخرى: $P(A|B) = P(A)$.', 3, true)
    RETURNING id INTO v_lesson_id;

    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'rule', 'شرط استقلال حادثتين', 'احتمال التقاطع يساوي حاصل ضرب احتمال الحادثتين.', 1, true);
    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'حساب الاحتمال الشرطي', 'إذا كان ل(أ ∩ ب) = 0.2 ول(ب) = 0.5، فاحسب ل(أ | ب).', 'ل(أ | ب) = ل(أ ∩ ب) / ل(ب) = 0.2 / 0.5 = 2/5 = 0.4.', 'تطبيق قانون الاحتمال الشرطي المباشر.', 'easy', 1, true);
    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'إذا كانت الحادثتان أ، ب مستقلتين وكان ل(أ) = 0.4 ول(ب) = 0.5، فإن ل(أ ∩ ب) يساوي:', '["0.20", "0.90", "0.10", "0"]'::jsonb, '"0.20"'::jsonb, 'في الحوادث المستقلة: ل(أ ∩ ب) = ل(أ) × ل(ب) = 0.4 × 0.5 = 0.20.', 'easy', 1, true);
    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc1_id, v_lesson_id, 1, '# الاحتمال الشرطي والحوادث المستقلة

## 1. الاحتمال الشرطي (Conditional Probability):
احتمال وقوع الحادثة $A$ بشرط وقوع الحادثة $B$ مسبقاً (حيث $P(B) > 0$):
$$P(A|B) = \frac{P(A \cap B)}{P(B)}$$

## 2. قانون الضرب في الاحتمالات:
$$P(A \cap B) = P(B) \cdot P(A|B) = P(A) \cdot P(B|A)$$

## 3. الحوادث المستقلة (Independent Events):
يقال إن الحادثتين $A$ و $B$ مستقلتان إذا كان وقوع إحداهما لا يؤثر إطلاقاً على احتمال وقوع الأخرى. وشرط الاستقلال هو:
$$P(A \cap B) = P(A) \times P(B)$$
أو بصيغة أخرى: $P(A|B) = P(A)$.', 'الاحتمال الشرطي, قانون الضرب, الحوادث المستقلة, شجرة الاحتمالات', 1);

    -- Lesson 4: متتاليات التكرارات المستقلة وقانون الاحتمال الثنائي
    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'متتاليات التكرارات المستقلة وقانون الاحتمال الثنائي', 'أن يتعرف الطالب على تجربة برنولي ذات الناتجين (نجاح وفشل)، ويطبق قانون التوزيع ذي الحدين لحساب احتمالات تكرار النجاح.', '# تجارب برنولي والتوزيع ذو الحدين

## 1. تجربة برنولي (Bernoulli Trial):
تجربة عشوائية لها ناتجان فقط:
- **النجاح (S):** باحتمال $p$.
- **الفشل (F):** باحتمال $q = 1 - p$.

## 2. قانون الاحتمال الثنائي (Binomial Distribution):
إذا كررت تجربة برنولي $n$ من المرات المستقلة، فإن احتمال الحصول على $k$ من النجاحات بالضبط يُعطى بالقانون:
$$P(X = k) = \binom{n}{k} p^k (1 - p)^{n - k}, \quad k = 0, 1, 2, \dots, n$$
- **التوقع الرياضي (المتوسط الحسابي):** $\mu = E(X) = n p$.
- **التباين:** $\sigma^2 = n p q = n p (1 - p)$.', 4, true)
    RETURNING id INTO v_lesson_id;

    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'law', 'قانون برنولي للاحتمال الثنائي', 'يجمع بين التوافيق ونظرية ذات الحدين لحساب احتمالات تكرار الأحداث المستقلة.', 1, true);
    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'تطبيق قانون الاحتمال الثنائي', 'ألقيت قطعة نقود متزنة 3 مرات. ما احتمال ظهور الصورة (H) مرتين بالضبط؟', 'ن = 3، النجاح p = 0.5، الفشل q = 0.5، k = 2.
$P(X = 2) = \binom{3}{2} (0.5)^2 (0.5)^{3-2} = 3 \times 0.25 \times 0.5 = 0.375 = \frac{3}{8}$.', 'تطبيق قانون التوزيع ذي الحدين لـ k = 2 من n = 3.', 'medium', 1, true);
    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'ما هو التوقع الرياضي E(X) لمتغير عشوائي ذي حدين معاملاته ن = 20 و احتمال النجاح p = 0.4؟', '["8", "50", "4.8", "12"]'::jsonb, '"8"'::jsonb, 'التوقع الرياضي لذي الحدين: E(X) = n × p = 20 × 0.4 = 8.', 'easy', 1, true);
    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc1_id, v_lesson_id, 1, '# تجارب برنولي والتوزيع ذو الحدين

## 1. تجربة برنولي (Bernoulli Trial):
تجربة عشوائية لها ناتجان فقط:
- **النجاح (S):** باحتمال $p$.
- **الفشل (F):** باحتمال $q = 1 - p$.

## 2. قانون الاحتمال الثنائي (Binomial Distribution):
إذا كررت تجربة برنولي $n$ من المرات المستقلة، فإن احتمال الحصول على $k$ من النجاحات بالضبط يُعطى بالقانون:
$$P(X = k) = \binom{n}{k} p^k (1 - p)^{n - k}, \quad k = 0, 1, 2, \dots, n$$
- **التوقع الرياضي (المتوسط الحسابي):** $\mu = E(X) = n p$.
- **التباين:** $\sigma^2 = n p q = n p (1 - p)$.', 'الاحتمال الثنائي, تجربة برنولي, التوزيع ذو الحدين, التوقع الرياضي, التباين', 1);

    -- Lesson 5: السحب مع الإعادة وبدون إعادة
    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'السحب مع الإعادة وبدون إعادة', 'أن يميز الطالب بين مسائل السحب مع الإعادة (حوادث مستقلة، ثبات فضاء العينة) والسحب بدون إعادة (حوادث غير مستقلة، تناقص فضاء العينة بالتوافيق).', '# السحب مع الإعادة وبدون إعادة

## 1. السحب مع الإعادة (مع الإرجاع):
- يعاد العنصر المسحوب إلى الوعاء قبل إجراء السحبة التالية.
- فضاء العينة ونسب الكرات تبقى **ثابتة تماماً**.
- السحبات **مستقلة** عن بعضها البعض، ونطبق مبدأ الضرب أو قانون الاحتمال الثنائي.

## 2. السحب بدون إعادة (بدون إرجاع):
- لا يعاد العنصر المسحوب، فينقص عدد عناصر فضاء العينة عنصراً في كل سحبة.
- السحبات **غير مستقلة** وتعتمد على نتائج السحب السابقة.
- لحساب الاحتمال نستخدم التوافيق عندما تسحب دفعة واحدة أو بالتتابع دون إرجاع:
$$P(A) = \frac{\binom{m_1}{r_1} \times \binom{m_2}{r_2}}{\binom{N}{n}}$$', 5, true)
    RETURNING id INTO v_lesson_id;

    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'rule', 'المقارنة بين طريقتي السحب', 'مع الإعادة = حوادث مستقلة وفضاء ثابت. بدون إعادة = حوادث مشروطة وفضاء متناقص وتوافيق.', 1, true);
    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'سحب كرات بدون إعادة', 'صندوق يحتوي 4 كرات بيضاء و 6 كرات حمراء. سحبت كرتان معاً عشوائياً. ما احتمال أن تكون الكرتان بيضاوين؟', 'العدد الكلي للكرات N = 10، نسحب منها n = 2.
عدد عناصر فضاء العينة = $\binom{10}{2} = 45$.
عدد طرق سحب كرتين بيضاوين = $\binom{4}{2} = 6$.
الاحتمال = 6 / 45 = 2 / 15.', 'استخدام التوافيق للسحب بدون إعادة.', 'medium', 1, true);
    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'عند سحب بطاقات بالتتابع مع الإعادة، فإن السحبات المتتالية تعتبر حوادث:', '["مستقلة تماماً", "متنافية", "غير مستقلة", "مستحيلة"]'::jsonb, '"مستقلة تماماً"'::jsonb, 'إرجاع البطاقة يعيد فضاء العينة لحالته الأولى فلا تؤثر السحبة الأولى على الثانية.', 'easy', 1, true);
    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc1_id, v_lesson_id, 1, '# السحب مع الإعادة وبدون إعادة

## 1. السحب مع الإعادة (مع الإرجاع):
- يعاد العنصر المسحوب إلى الوعاء قبل إجراء السحبة التالية.
- فضاء العينة ونسب الكرات تبقى **ثابتة تماماً**.
- السحبات **مستقلة** عن بعضها البعض، ونطبق مبدأ الضرب أو قانون الاحتمال الثنائي.

## 2. السحب بدون إعادة (بدون إرجاع):
- لا يعاد العنصر المسحوب، فينقص عدد عناصر فضاء العينة عنصراً في كل سحبة.
- السحبات **غير مستقلة** وتعتمد على نتائج السحب السابقة.
- لحساب الاحتمال نستخدم التوافيق عندما تسحب دفعة واحدة أو بالتتابع دون إرجاع:
$$P(A) = \frac{\binom{m_1}{r_1} \times \binom{m_2}{r_2}}{\binom{N}{n}}$$', 'السحب مع الإعادة, السحب بدون إعادة, الصناديق والكرات, التوافيق في الاحتمال', 1);

    -- Unit 4: الوحدة الرابعة: القطوع المخروطية
    INSERT INTO units (part_id, title, description, sort_order, is_published)
    VALUES (v_part1_id, 'الوحدة الرابعة: القطوع المخروطية', 'المخروط الدائري القائم والقطوع المخروطية، القطع المكافئ، القطع الناقص، القطع الزائد، انسحاب المحاور الإحداثية، ودوران المحاور الإحداثية.', 4, true)
    RETURNING id INTO v_unit_id;

    -- Lesson 1: تمهيد (المخروط الدائري القائم والقطوع المخروطية)
    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'تمهيد (المخروط الدائري القائم والقطوع المخروطية)', 'أن يتعرف الطالب على كيفية نشوء القطوع المخروطية من تقاطع مستوى مع مخروط دائري قائم مزدوج، وتعريف الاختلاف المركزي هـ.', '# مدخل إلى القطوع المخروطية

## 1. توليد القطوع المخروطية هندسياً:
تنشأ القطوع المخروطية من قطع مستوى لمخروط دائري قائم مزدوج:
1. **الدائرة:** المستوى القاطع عمودي على محور المخروط.
2. **القطع المكافئ (Parabola):** المستوى القاطع يوازي أحد رواسم المخروط.
3. **القطع الناقص (Ellipse):** المستوى القاطع يقطع جميع الرواسم ولا يوازي المحور ولا يعامده.
4. **القطع الزائد (Hyperbola):** المستوى القاطع يوازي محور المخروط ويقطع فرعي المخروط معاً.

## 2. التعريف العام الموحد للقطع المخروطي:
هو المحل الهندسي لنقطة $M(x, y)$ تتحرك في المستوى بحيث تكون النسبة بين بعدها عن نقطة ثابتة (البؤرة $F$) وبعدها عن مستقيم ثابت (الدليل $D$) نسبة ثابتة تسمى **الاختلاف المركزي ($e$)**:
$$\frac{MF}{MD} = e$$
- إذا كان $e = 1$ فالقطع **مكافئ**.
- إذا كان $0 < e < 1$ فالقطع **ناقص** (والدائرة حالة خاصة $e = 0$).
- إذا كان $e > 1$ فالقطع **زائد**.', 1, true)
    RETURNING id INTO v_lesson_id;

    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'concept', 'مفهوم الاختلاف المركزي', 'النسبة الثابتة e تحدد هوية ونوع القطع المخروطي وشكله الهندسي بدقة.', 1, true);
    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'تحديد نوع القطع من الاختلاف المركزي', 'قطع مخروطي اختلافه المركزي e = 0.75، ما نوع هذا القطع؟ ولماذا؟', 'بما أن 0 < 0.75 < 1، فإن القطع هو قطع ناقص (Ellipse).', 'مقارنة قيمة الاختلاف المركزي بالقواعد القياسية.', 'easy', 1, true);
    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'ينشأ القطع المكافئ عندما يقطع المستوى المخروط الدائري القائم بشرط أن يكون المستوى:', '["موازياً لأحد رواسم المخروط", "عمودياً على محور المخروط", "موازياً لمحور المخروط قاطعاً لفرعيه", "ماراً برأس المخروط"]'::jsonb, '"موازياً لأحد رواسم المخروط"'::jsonb, 'موازاة الراسم تنتج منحنياً مفتوحاً وحيداً باختلاف مركزي e = 1 هو القطع المكافئ.', 'easy', 1, true);
    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc1_id, v_lesson_id, 1, '# مدخل إلى القطوع المخروطية

## 1. توليد القطوع المخروطية هندسياً:
تنشأ القطوع المخروطية من قطع مستوى لمخروط دائري قائم مزدوج:
1. **الدائرة:** المستوى القاطع عمودي على محور المخروط.
2. **القطع المكافئ (Parabola):** المستوى القاطع يوازي أحد رواسم المخروط.
3. **القطع الناقص (Ellipse):** المستوى القاطع يقطع جميع الرواسم ولا يوازي المحور ولا يعامده.
4. **القطع الزائد (Hyperbola):** المستوى القاطع يوازي محور المخروط ويقطع فرعي المخروط معاً.

## 2. التعريف العام الموحد للقطع المخروطي:
هو المحل الهندسي لنقطة $M(x, y)$ تتحرك في المستوى بحيث تكون النسبة بين بعدها عن نقطة ثابتة (البؤرة $F$) وبعدها عن مستقيم ثابت (الدليل $D$) نسبة ثابتة تسمى **الاختلاف المركزي ($e$)**:
$$\frac{MF}{MD} = e$$
- إذا كان $e = 1$ فالقطع **مكافئ**.
- إذا كان $0 < e < 1$ فالقطع **ناقص** (والدائرة حالة خاصة $e = 0$).
- إذا كان $e > 1$ فالقطع **زائد**.', 'القطوع المخروطية, المخروط المزدوج, رواسم المخروط, الاختلاف المركزي e', 1);

    -- Lesson 2: القطع المكافئ
    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'القطع المكافئ', 'أن يستنتج الطالب معادلات القطع المكافئ بالوضع القياسي ويحدد إحداثيات البؤرة والرأس ومعادلة الدليل والمحور وطول الوتر البؤري العمودي.', '# القطع المكافئ (Parabola)

## 1. المعادلات بالوضع القياسي (الرأس عند نقطة الأصل (0، 0)):

### أ) المحور هو محور السينات:
- **مفتوح نحو اليمين ($a > 0$):**
  - المعادلة: $y^2 = 4ax$
  - البؤرة: $F(a, 0)$
  - معادلة الدليل: $x = -a$
- **مفتوح نحو اليسار:** $y^2 = -4ax$ (البؤرة: $(-a, 0)$، الدليل: $x = a$).

### ب) المحور هو محور الصادات:
- **مفتوح لأعلى ($a > 0$):**
  - المعادلة: $x^2 = 4ay$
  - البؤرة: $F(0, a)$
  - معادلة الدليل: $y = -a$
- **مفتوح لأسفل:** $x^2 = -4ay$ (البؤرة: $(0, -a)$، الدليل: $y = a$).

## 2. طول الوتر البؤري العمودي على المحور:
يساوي دائماً القيمة المطلقة لـ $|4a|$.', 2, true)
    RETURNING id INTO v_lesson_id;

    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'rule', 'عناصر القطع المكافئ', 'البعد بين الرأس والبؤرة يساوي أ، والبعد بين الرأس والدليل يساوي أ، والبعد بين البؤرة والدليل يساوي 2أ.', 1, true);
    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'استخراج عناصر قطع مكافئ', 'أوجد البؤرة ومعادلة الدليل وطول الوتر البؤري للقطع: y² = 16x.', 'بالمقارنة مع y² = 4ax: 4a = 16 => a = 4.
الرأس: (0، 0).
البؤرة تقع على محور السينات الموجب: F(4, 0).
معادلة الدليل: x = -4.
طول الوتر البؤري العمودي = 4a = 16 وحدة.', 'تطبيق الصورة القياسية للقطع المكافئ السيني الموجب.', 'easy', 1, true);
    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'ما معادلة دليل القطع المكافئ الذي معادلته س² = -8ص؟', '["ص = 2", "ص = -2", "س = 2", "س = -2"]'::jsonb, '"ص = 2"'::jsonb, 'بالمقارنة: 4أ = 8 => أ = 2، القطع مفتوح لأسفل دليله ص = أ = 2.', 'easy', 1, true);
    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc1_id, v_lesson_id, 1, '# القطع المكافئ (Parabola)

## 1. المعادلات بالوضع القياسي (الرأس عند نقطة الأصل (0، 0)):

### أ) المحور هو محور السينات:
- **مفتوح نحو اليمين ($a > 0$):**
  - المعادلة: $y^2 = 4ax$
  - البؤرة: $F(a, 0)$
  - معادلة الدليل: $x = -a$
- **مفتوح نحو اليسار:** $y^2 = -4ax$ (البؤرة: $(-a, 0)$، الدليل: $x = a$).

### ب) المحور هو محور الصادات:
- **مفتوح لأعلى ($a > 0$):**
  - المعادلة: $x^2 = 4ay$
  - البؤرة: $F(0, a)$
  - معادلة الدليل: $y = -a$
- **مفتوح لأسفل:** $x^2 = -4ay$ (البؤرة: $(0, -a)$، الدليل: $y = a$).

## 2. طول الوتر البؤري العمودي على المحور:
يساوي دائماً القيمة المطلقة لـ $|4a|$.', 'القطع المكافئ, البؤرة, الدليل, الوتر البؤري العمودي, معادلة القطع المكافئ', 1);

    -- Lesson 3: القطع الناقص
    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'القطع الناقص', 'أن يتعرف الطالب على معادلة القطع الناقص بالوضع القياسي، وعلاقة الثوابت ج² = أ² - ب²، والبؤرتين والرؤوس والأقطار والاختلاف المركزي هـ < 1.', '# القطع الناقص (Ellipse)

## 1. التعريف الهندسي:
المحل الهندسي لنقطة يكون مجموع بعديها عن نقطتين ثابتتين (البؤرتين) مساوياً لمقدار ثابت هو طول المحور الأكبر $2a$:
$$MF_1 + MF_2 = 2a$$

## 2. الصور القياسية (المركز عند نقطة الأصل (0، 0)):
- **المحور الأكبر على محور السينات:**
$$\frac{x^2}{a^2} + \frac{y^2}{b^2} = 1 \quad (a > b)$$
  - الرأسان: $(\pm a, 0)$
  - البؤرتان: $(\pm c, 0)$ حيث $c^2 = a^2 - b^2$
  - القطبان (نهايتا المحور الأصغر): $(0, \pm b)$
  - طول المحور الأكبر = $2a$، وطول المحور الأصغر = $2b$
  - البعد البؤري = $2c$
  - الاختلاف المركزي: $e = \frac{c}{a} < 1$
- **المحور الأكبر على محور الصادات:** $\frac{x^2}{b^2} + \frac{y^2}{a^2} = 1$.', 3, true)
    RETURNING id INTO v_lesson_id;

    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'rule', 'العلاقة الذهبية للقطع الناقص', 'ج² = أ² - ب²، حيث أ هو الثابت الأكبر دائماً في القطع الناقص.', 1, true);
    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'إيجاد عناصر القطع الناقص', 'أوجد البؤرتين والاختلاف المركزي للقطع: x²/25 + y²/9 = 1.', 'أ² = 25 => أ = 5. ب² = 9 => ب = 3.
ج² = أ² - ب² = 25 - 9 = 16 => ج = 4.
البؤرتان هما: (4، 0) و (-4، 0).
الاختلاف المركزي: هـ = ج / أ = 4 / 5 = 0.8.', 'تطبيق القوانين القياسية للقطع الناقص السيني.', 'medium', 1, true);
    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'ما العلاقة الصحيحة بين ثوابت القطع الناقص أ، ب، ج؟', '["ج² = أ² - ب²", "ج² = أ² + ب²", "أ² = ب² - ج²", "ب² = أ² + ج²"]'::jsonb, '"ج² = أ² - ب²"'::jsonb, 'في القطع الناقص أ هو الأكبر وترتبط الثوابت بالعلاقة ج² = أ² - ب².', 'easy', 1, true);
    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc1_id, v_lesson_id, 1, '# القطع الناقص (Ellipse)

## 1. التعريف الهندسي:
المحل الهندسي لنقطة يكون مجموع بعديها عن نقطتين ثابتتين (البؤرتين) مساوياً لمقدار ثابت هو طول المحور الأكبر $2a$:
$$MF_1 + MF_2 = 2a$$

## 2. الصور القياسية (المركز عند نقطة الأصل (0، 0)):
- **المحور الأكبر على محور السينات:**
$$\frac{x^2}{a^2} + \frac{y^2}{b^2} = 1 \quad (a > b)$$
  - الرأسان: $(\pm a, 0)$
  - البؤرتان: $(\pm c, 0)$ حيث $c^2 = a^2 - b^2$
  - القطبان (نهايتا المحور الأصغر): $(0, \pm b)$
  - طول المحور الأكبر = $2a$، وطول المحور الأصغر = $2b$
  - البعد البؤري = $2c$
  - الاختلاف المركزي: $e = \frac{c}{a} < 1$
- **المحور الأكبر على محور الصادات:** $\frac{x^2}{b^2} + \frac{y^2}{a^2} = 1$.', 'القطع الناقص, المحور الأكبر, المحور الأصغر, البعد البؤري, الاختلاف المركزي', 1);

    -- Lesson 4: القطع الزائد
    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'القطع الزائد', 'أن يتعرف الطالب على معادلة القطع الزائد بالوضع القياسي، وعلاقة الثوابت ج² = أ² + ب²، والرأسين والبؤرتين ومعادلتي خطي التقارب.', '# القطع الزائد (Hyperbola)

## 1. التعريف الهندسي:
المحل الهندسي لنقطة يكون الفرق المطلق بين بعديها عن نقطتين ثابتتين (البؤرتين) مساوياً لمقدار ثابت $2a$:
$$|MF_1 - MF_2| = 2a$$

## 2. الصور القياسية (المركز عند (0، 0)):
- **المحور القاطع على محور السينات:**
$$\frac{x^2}{a^2} - \frac{y^2}{b^2} = 1$$
  - الرأسان: $(\pm a, 0)$
  - البؤرتان: $(\pm c, 0)$ حيث $c^2 = a^2 + b^2$ ($c > a$)
  - طول المحور القاطع = $2a$، وطول المحور المرافق = $2b$
  - الاختلاف المركزي: $e = \frac{c}{a} > 1$
  - معادلتا خطي التقارب: $y = \pm \frac{b}{a} x$
- **المحور القاطع على محور الصادات:** $\frac{y^2}{a^2} - \frac{x^2}{b^2} = 1$.', 4, true)
    RETURNING id INTO v_lesson_id;

    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'rule', 'خطوط التقارب', 'مستقيمان يقترب منهما فرعا القطع الزائد إلى ما لا نهاية دون أن يمساهما، ومعادلتهما تصفر الطرف الأيمن للمعادلة.', 1, true);
    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'حساب الاختلاف المركزي لقطع زائد', 'قطع زائد معادلته x²/16 - y²/9 = 1. أوجد اختلافه المركزي ومعادلتي خطي التقارب.', 'أ² = 16 => أ = 4. ب² = 9 => ب = 3.
ج² = أ² + ب² = 16 + 9 = 25 => ج = 5.
الاختلاف المركزي: هـ = ج / أ = 5 / 4 = 1.25 (أكبر من 1).
معادلتا خطي التقارب: ص = ± (3/4)س.', 'تطبيق قوانين القطع الزائد وخطي التقارب.', 'medium', 1, true);
    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'ما معادلتا خطي التقارب للقطع الزائد: س²/أ² - ص²/ب² = 1؟', '["ص = ± (ب/أ) س", "ص = ± (أ/ب) س", "ص = ± أ ب س", "ص = ± جـ س"]'::jsonb, '"ص = ± (ب/أ) س"'::jsonb, 'بجعل الطرف الأيمن مساوياً للصفر: ص² = (ب²/أ²)س² => ص = ± (ب/أ)س.', 'easy', 1, true);
    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc1_id, v_lesson_id, 1, '# القطع الزائد (Hyperbola)

## 1. التعريف الهندسي:
المحل الهندسي لنقطة يكون الفرق المطلق بين بعديها عن نقطتين ثابتتين (البؤرتين) مساوياً لمقدار ثابت $2a$:
$$|MF_1 - MF_2| = 2a$$

## 2. الصور القياسية (المركز عند (0، 0)):
- **المحور القاطع على محور السينات:**
$$\frac{x^2}{a^2} - \frac{y^2}{b^2} = 1$$
  - الرأسان: $(\pm a, 0)$
  - البؤرتان: $(\pm c, 0)$ حيث $c^2 = a^2 + b^2$ ($c > a$)
  - طول المحور القاطع = $2a$، وطول المحور المرافق = $2b$
  - الاختلاف المركزي: $e = \frac{c}{a} > 1$
  - معادلتا خطي التقارب: $y = \pm \frac{b}{a} x$
- **المحور القاطع على محور الصادات:** $\frac{y^2}{a^2} - \frac{x^2}{b^2} = 1$.', 'القطع الزائد, المحور القاطع, خطوط التقارب, الاختلاف المركزي e > 1', 1);

    -- Lesson 5: انسحاب المحاور الإحداثية
    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'انسحاب المحاور الإحداثية', 'أن يطبق الطالب قوانين نقل المحاور الإحداثية س = س'' + د، ص = ص'' + هـ لكتابة معادلات القطوع عند إزاحة المركز أو الرأس إلى النقطة (د، هـ).', '# انسحاب المحاور الإحداثية

## 1. قوانين الانسحاب:
إذا نقلت نقطة الأصل $(0, 0)$ إلى نقطة جديدة $O''(d, h)$ مع بقاء اتجاه المحاور ثابتاً، فإن العلاقة بين الإحداثيات القديمة $(x, y)$ والجديدة $(x'', y'')$ هي:
$$x = x'' + d \implies x'' = x - d$$
$$y = y'' + h \implies y'' = y - h$$

## 2. معادلات القطوع بعد الانسحاب:
- **القطع المكافئ (رأسه عند (د، هـ)):**
$$(y - h)^2 = 4a(x - d)$$
- **القطع الناقص (مركزه عند (د، هـ)):**
$$\frac{(x - d)^2}{a^2} + \frac{(y - h)^2}{b^2} = 1$$
- **القطع الزائد (مركزه عند (د، هـ)):**
$$\frac{(x - d)^2}{a^2} - \frac{(y - h)^2}{b^2} = 1$$', 5, true)
    RETURNING id INTO v_lesson_id;

    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'rule', 'طريقة إكمال المربع', 'نستخدم إكمال المربع للتحويل من الصورة العامة المفكوكة إلى الصورة القياسية بعد الانسحاب.', 1, true);
    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'إيجاد رأس قطع مكافئ منسحب', 'أوجد رأس القطع المكافئ الذي معادلته: (ص - 3)² = 8(س + 1).', 'بالمقارنة مع الصورة القياسية: (ص - هـ)² = 4أ(س - د):
د = -1، هـ = 3.
رأس القطع هو النقطة (د، هـ) = (-1، 3).', 'مقارنة مباشرة لاستخراج إحداثيات الرأس الجديد.', 'easy', 1, true);
    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'ما مركز القطع الناقص الذي معادلته: (س - 2)² / 9 + (ص + 5)² / 4 = 1؟', '["(2، -5)", "(-2، 5)", "(2، 5)", "(9، 4)"]'::jsonb, '"(2، -5)"'::jsonb, 'د = 2، هـ = -5، إذن المركز هو (د، هـ) = (2، -5).', 'easy', 1, true);
    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc1_id, v_lesson_id, 1, '# انسحاب المحاور الإحداثية

## 1. قوانين الانسحاب:
إذا نقلت نقطة الأصل $(0, 0)$ إلى نقطة جديدة $O''(d, h)$ مع بقاء اتجاه المحاور ثابتاً، فإن العلاقة بين الإحداثيات القديمة $(x, y)$ والجديدة $(x'', y'')$ هي:
$$x = x'' + d \implies x'' = x - d$$
$$y = y'' + h \implies y'' = y - h$$

## 2. معادلات القطوع بعد الانسحاب:
- **القطع المكافئ (رأسه عند (د، هـ)):**
$$(y - h)^2 = 4a(x - d)$$
- **القطع الناقص (مركزه عند (د، هـ)):**
$$\frac{(x - d)^2}{a^2} + \frac{(y - h)^2}{b^2} = 1$$
- **القطع الزائد (مركزه عند (د، هـ)):**
$$\frac{(x - d)^2}{a^2} - \frac{(y - h)^2}{b^2} = 1$$', 'انسحاب المحاور, إكمال المربع, رأس القطع المنسحب, مركز القطع المنسحب', 1);

    -- Lesson 6: دوران المحاور الإحداثية
    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'دوران المحاور الإحداثية', 'أن يتعرف الطالب على قوانين تدوير المحاور الإحداثية بزاوية θ للتخلص من الحد المشتمل على حاصل الضرب س ص في المعادلة العامة من الدرجة الثانية.', '# دوران المحاور الإحداثية

## 1. معادلات الدوران:
إذا دُوّرت المحاور الإحداثية بزاوية $\theta$ عكس عقارب الساعة حول نقطة الأصل، فإن:
$$x = x''\cos\theta - y''\sin\theta$$
$$y = x''\sin\theta + y''\cos\theta$$

## 2. المعادلة العامة من الدرجة الثانية في متغيرين:
$$A x^2 + B xy + C y^2 + D x + E y + F = 0$$
- للتخلص من الحد $B xy$ ندور المحاور بزاوية $\theta$ حيث:
$$\cot(2\theta) = \frac{A - C}{B} \quad \text{أو} \quad \tan(2\theta) = \frac{B}{A - C}$$

## 3. تصنيف القطوع بالمميز $\Delta = B^2 - 4AC$:
- إذا كان $B^2 - 4AC < 0$: فالقطع **ناقص** (أو دائرة إذا كان $A = C$ و $B = 0$).
- إذا كان $B^2 - 4AC = 0$: فالقطع **مكافئ**.
- إذا كان $B^2 - 4AC > 0$: فالقطع **زائد**.', 6, true)
    RETURNING id INTO v_lesson_id;

    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'rule', 'المميز العام للقطوع المخروطية', 'المقدار ب² - 4 أ جـ يحدد هوية القطع المخروطي دون الحاجة لتدوير المحاور.', 1, true);
    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'تصنيف قطع مخروطي بواسطة المميز', 'صنف القطع المخروطي: x² + 4xy + 4y² - 2x + 1 = 0.', 'A = 1, B = 4, C = 4.
المميز = B² - 4AC = 4² - 4(1)(4) = 16 - 16 = 0.
بما أن المميز يساوي صفراً، فإن المعادلة تمثل قطعاً مكافئاً.', 'تطبيق قاعدة المميز العام للقطوع المخروطية.', 'medium', 1, true);
    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'تكون المعادلة العامة من الدرجة الثانية Ax² + Bxy + Cy² + ... تمثل قطعاً زائداً إذا كان المميز (B² - 4AC):', '["موجباً (أكبر من الصفر)", "سالباً (أقل من الصفر)", "يساوي صفراً", "يساوي 1 دائماً"]'::jsonb, '"موجباً (أكبر من الصفر)"'::jsonb, 'المميز الموجب B² - 4AC > 0 يدل دائماً على قطع زائد.', 'easy', 1, true);
    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc1_id, v_lesson_id, 1, '# دوران المحاور الإحداثية

## 1. معادلات الدوران:
إذا دُوّرت المحاور الإحداثية بزاوية $\theta$ عكس عقارب الساعة حول نقطة الأصل، فإن:
$$x = x''\cos\theta - y''\sin\theta$$
$$y = x''\sin\theta + y''\cos\theta$$

## 2. المعادلة العامة من الدرجة الثانية في متغيرين:
$$A x^2 + B xy + C y^2 + D x + E y + F = 0$$
- للتخلص من الحد $B xy$ ندور المحاور بزاوية $\theta$ حيث:
$$\cot(2\theta) = \frac{A - C}{B} \quad \text{أو} \quad \tan(2\theta) = \frac{B}{A - C}$$

## 3. تصنيف القطوع بالمميز $\Delta = B^2 - 4AC$:
- إذا كان $B^2 - 4AC < 0$: فالقطع **ناقص** (أو دائرة إذا كان $A = C$ و $B = 0$).
- إذا كان $B^2 - 4AC = 0$: فالقطع **مكافئ**.
- إذا كان $B^2 - 4AC > 0$: فالقطع **زائد**.', 'دوران المحاور, الحد س ص, زاوية الدوران, مميز المعادلة العامة من الدرجة الثانية', 1);

    -- 4. Insert Part 2: الهندسة الفضائية، التفاضل، والتكامل
    INSERT INTO parts (grade_subject_id, part_number, title)
    VALUES (v_gs_id, 2, 'الجزء الثاني: الهندسة الفضائية، التفاضل، والتكامل وتطبيقاتهما')
    RETURNING id INTO v_part2_id;

    -- Register document for Part 2
    SELECT id INTO v_doc2_id FROM curriculum_documents WHERE file_url = 'كتب_الصف_الثالث_الثانوي/math_12.pdf' AND part_id = v_part2_id;
    IF v_doc2_id IS NULL THEN
        INSERT INTO curriculum_documents (grade_id, subject_id, part_id, title, file_url, processed)
        VALUES (v_grade_id, v_subj_id, v_part2_id, 'كتاب الرياضيات - الجزء الثاني (الهندسة الفضائية، التفاضل، التكامل)', 'كتب_الصف_الثالث_الثانوي/math_12.pdf', true)
        RETURNING id INTO v_doc2_id;
    END IF;

    -- Unit 5: الوحدة الخامسة: الهندسة الفضائية
    INSERT INTO units (part_id, title, description, sort_order, is_published)
    VALUES (v_part2_id, 'الوحدة الخامسة: الهندسة الفضائية', 'المستقيم العمودي على مستوى، مبرهنات التعامد والتوازي في الفراغ، العمود والمائل، ومفهوم وقياس الزاوية الزوجية والمستويات المتعامدة.', 5, true)
    RETURNING id INTO v_unit_id;

    -- Lesson 1: المستقيم العمودي على مستوى
    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'المستقيم العمودي على مستوى', 'أن يتعرف الطالب على تعريف المستقيم العمودي على مستوى، ومبرهنة تعامد مستقيم مع مستقيمين متقاطعين في مستوى، ونتائجها الفضائية.', '# المستقيم العمودي على مستوى

## 1. التعريف الهندسي:
يقال إن المستقيم $L$ عمودي على المستوى $\pi$ إذا كان عمودياً على **جميع المستقيمات** الواقعة في المستوى $\pi$ والمارة بنقطة تقاطعه معه (أثر المستقيم في المستوى).

## 2. المبرهنة الأساسية للتعامد:
إذا كان مستقيم عمودياً على مستقيمين متقاطعين في مستوى، فإنه يكون **عمودياً على المستوى بأكمله** وموازياً أو عمودياً على أي مستقيم فيه.

## 3. نتائج هامة:
1. من نقطة معلومة (سواء كانت واقعة على المستوى أو خارجه)، يمر مستقيم وحيد عمودي على مستوى معلوم.
2. المستقيمان العموديان على مستوى واحد متوازيان.
3. المستويان العموديان على مستقيم واحد متوازيان.', 1, true)
    RETURNING id INTO v_lesson_id;

    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'theorem', 'مبرهنة التعامد الفضائي', 'يكفي إثبات تعامد المستقيم مع مستقيمين متقاطعين داخل المستوى لإثبات تعامده مع المستوى كله.', 1, true);
    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'إثبات تعامد مستقيم مع مستوى', 'في هرم ثلاثي رأسه م وقاعدته مثلث أ ب ج، إذا كان المستقيم م أ عمودياً على كلاً من أ ب و أ ج، فما علاقة م أ بمستوى القاعدة (أ ب ج)؟', 'بما أن المستقيمين أ ب و أ ج متقاطعان في النقطة أ ويقعان في مستوى القاعدة، والمستقيم م أ عمودي على كل منهما، إذن حسب المبرهنة الأساسية يكون م أ عمودياً على مستوى القاعدة (أ ب ج) بأكمله.', 'تطبيق مبرهنة التعامد مع مستقيمين متقاطعين.', 'medium', 1, true);
    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'لكي يكون مستقيم عمودياً على مستوى، يكفي أن يكون عمودياً على:', '["مستقيمين متقاطعين في ذلك المستوى", "مستقيم واحد فقط في المستوى", "مستقيمين متوازيين في المستوى", "أي مستقيم مائل"]'::jsonb, '"مستقيمين متقاطعين في ذلك المستوى"'::jsonb, 'نص المبرهنة الأساسية: تعامد مستقيم مع مستقيمين متقاطعين يقتضي تعامده مع المستوى ككل.', 'easy', 1, true);
    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc2_id, v_lesson_id, 1, '# المستقيم العمودي على مستوى

## 1. التعريف الهندسي:
يقال إن المستقيم $L$ عمودي على المستوى $\pi$ إذا كان عمودياً على **جميع المستقيمات** الواقعة في المستوى $\pi$ والمارة بنقطة تقاطعه معه (أثر المستقيم في المستوى).

## 2. المبرهنة الأساسية للتعامد:
إذا كان مستقيم عمودياً على مستقيمين متقاطعين في مستوى، فإنه يكون **عمودياً على المستوى بأكمله** وموازياً أو عمودياً على أي مستقيم فيه.

## 3. نتائج هامة:
1. من نقطة معلومة (سواء كانت واقعة على المستوى أو خارجه)، يمر مستقيم وحيد عمودي على مستوى معلوم.
2. المستقيمان العموديان على مستوى واحد متوازيان.
3. المستويان العموديان على مستقيم واحد متوازيان.', 'الهندسة الفضائية, المستقيم العمودي على مستوى, مبرهنة التعامد, المستويات المتوازية', 1);

    -- Lesson 2: العمود والمائل ونظرية الأعمدة الثلاثة
    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'العمود والمائل ونظرية الأعمدة الثلاثة', 'أن يقارن الطالب بين طول العمود وطول المائل ومسقطه، ويطبق نظرية الأعمدة الثلاثة في البراهين الفضائية وحساب الأبعاد.', '# العمود والمائل ونظرية الأعمدة الثلاثة

## 1. العمود والمائل ومسقطه:
لتكن $A$ نقطة خارج المستوى $\pi$:
- $AB$ هو القطعة العمودية من $A$ على $\pi$ (طول العمود هو أقصر بعد من النقطة إلى المستوى).
- $AC$ يسمى مستقيماً مائلاً على المستوى، و $BC$ هو **مسقط** المائل على المستوى.
- في المثلث القائم $ABC$:
$$AC^2 = AB^2 + BC^2$$
طول المائل دائماً أكبر من طول العمود، والمائلان المتساويان لهما مسقطان متساويان والعكس صحيح.

## 2. نظرية الأعمدة الثلاثة:
إذا رُسم من نقطة خارج مستوى عمود على المستوى (العمود الأول)، ورُسم من موقع هذا العمود مستقيم عمودي على مستقيم واقع في المستوى (العمود الثاني)، فإن المستقيم الواصل بين النقطة الخارجية ونقطة التقاطع يكون **عمودياً على المستقيم الواقع في المستوى** (العمود الثالث).', 2, true)
    RETURNING id INTO v_lesson_id;

    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'theorem', 'نظرية الأعمدة الثلاثة', 'أقوى أداة هندسية لحساب الزوايا والأبعاد والمثلثات القائمة في الفراغ ثلاثي الأبعاد.', 1, true);
    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'حساب طول مائل', 'رُسم عمود طوله 6 سم من نقطة على مستوى، ورُسم مائل من نفس النقطة طول مسقطه على المستوى 8 سم. احسب طول المائل.', 'المثلث قائم الزاوية بين العمود والمسقط والمائل:
المائل² = 6² + 8² = 36 + 64 = 100.
طول المائل = √100 = 10 سم.', 'تطبيق مبرهنة فيثاغورس في المثلث القائم المشكل من العمود والمسقط.', 'easy', 1, true);
    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'أقصر مسافة تفصل نقطة خارج مستوى عن ذلك المستوى هي طول:', '["القطعة المستقيمة العمودية الساقطة منها على المستوى", "أي مستقيم مائل مرسوم منها", "مسقط المائل", "قطر المستوى"]'::jsonb, '"القطعة المستقيمة العمودية الساقطة منها على المستوى"'::jsonb, 'العمود يمثل دائماً أقصر بعد ممكن من نقطة إلى مستوى أو مستقيم.', 'easy', 1, true);
    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc2_id, v_lesson_id, 1, '# العمود والمائل ونظرية الأعمدة الثلاثة

## 1. العمود والمائل ومسقطه:
لتكن $A$ نقطة خارج المستوى $\pi$:
- $AB$ هو القطعة العمودية من $A$ على $\pi$ (طول العمود هو أقصر بعد من النقطة إلى المستوى).
- $AC$ يسمى مستقيماً مائلاً على المستوى، و $BC$ هو **مسقط** المائل على المستوى.
- في المثلث القائم $ABC$:
$$AC^2 = AB^2 + BC^2$$
طول المائل دائماً أكبر من طول العمود، والمائلان المتساويان لهما مسقطان متساويان والعكس صحيح.

## 2. نظرية الأعمدة الثلاثة:
إذا رُسم من نقطة خارج مستوى عمود على المستوى (العمود الأول)، ورُسم من موقع هذا العمود مستقيم عمودي على مستقيم واقع في المستوى (العمود الثاني)، فإن المستقيم الواصل بين النقطة الخارجية ونقطة التقاطع يكون **عمودياً على المستقيم الواقع في المستوى** (العمود الثالث).', 'العمود والمائل, نظرية الأعمدة الثلاثة, مسقط المستقيم, المثلث القائم الفضائي', 1);

    -- Lesson 3: الزاوية الزوجية والمستويات المتعامدة
    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'الزاوية الزوجية والمستويات المتعامدة', 'أن يعرف الطالب الزاوية الزوجية وحرفها ووجهيها، والزاوية المستوية العائدة لها، وشروط تعامد مستويين.', '# الزاوية الزوجية وتعامد المستويات

## 1. مفهوم الزاوية الزوجية (Dihedral Angle):
هي الشكل الهندسي المكون من نصفي مستويين (وجها الزاوية الزوجية) لهما حافة مشتركة (حرف الزاوية الزوجية).

## 2. الزاوية المستوية العائدة للزاوية الزوجية:
لقياس الزاوية الزوجية نأخذ نقطة على حرفها ونرسم منها شعاعين، كل شعاع عمودي على الحرف وواقع في أحد الوجهين. الزاوية المحصورة بين هذين الشعاعين تسمى **الزاوية المستوية العائدة**، وقياسها هو قياس الزاوية الزوجية.

## 3. تعامد المستويات:
يتعامد مستويان إذا وفقط إذا كان قياس الزاوية الزوجية بينهما $90^\circ$.
- **مبرهنة تعامد المستويين:** إذا احتوى أحد مستويين على مستقيم عمودي على المستوى الآخر، فإن المستويين يكونان **متعامدين**.', 3, true)
    RETURNING id INTO v_lesson_id;

    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'rule', 'شرط تعامد مستويين', 'يكفي وجود مستقيم وحيد في أحدهما عمودي على الآخر ليصبح المستويان متعامدين.', 1, true);
    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'قياس الزاوية الزوجية', 'إذا كان قياس الزاوية المستوية العائدة لزاوية زوجية يساوي 60 درجة، فما قياس الزاوية الزوجية؟ وما نوعها؟', 'قياس الزاوية الزوجية يساوي تماماً قياس زاويتها العائدة = 60 درجة، ونوعها زاوية زوجية حادة.', 'تطابق قياس الزاوية الزوجية مع زاويتها المستوية العائدة.', 'easy', 1, true);
    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'يتعامد مستويان إذا احتوى أحدهما على مستقيم:', '["عمودي على المستوى الآخر", "يوازي المستوى الآخر", "يتقاطع مع المستوى الآخر بزاوية حادة", "يوازي حرف الزاوية"]'::jsonb, '"عمودي على المستوى الآخر"'::jsonb, 'مبرهنة تعامد المستويات المعتمدة في المنهج.', 'easy', 1, true);
    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc2_id, v_lesson_id, 1, '# الزاوية الزوجية وتعامد المستويات

## 1. مفهوم الزاوية الزوجية (Dihedral Angle):
هي الشكل الهندسي المكون من نصفي مستويين (وجها الزاوية الزوجية) لهما حافة مشتركة (حرف الزاوية الزوجية).

## 2. الزاوية المستوية العائدة للزاوية الزوجية:
لقياس الزاوية الزوجية نأخذ نقطة على حرفها ونرسم منها شعاعين، كل شعاع عمودي على الحرف وواقع في أحد الوجهين. الزاوية المحصورة بين هذين الشعاعين تسمى **الزاوية المستوية العائدة**، وقياسها هو قياس الزاوية الزوجية.

## 3. تعامد المستويات:
يتعامد مستويان إذا وفقط إذا كان قياس الزاوية الزوجية بينهما $90^\circ$.
- **مبرهنة تعامد المستويين:** إذا احتوى أحد مستويين على مستقيم عمودي على المستوى الآخر، فإن المستويين يكونان **متعامدين**.', 'الزاوية الزوجية, حرف الزاوية الزوجية, الزاوية المستوية العائدة, تعامد المستويات', 1);

    -- Unit 6: الوحدة السادسة: التفاضل
    INSERT INTO units (part_id, title, description, sort_order, is_published)
    VALUES (v_part2_id, 'الوحدة السادسة: التفاضل', 'نهايات واتصال الدوال المثلثية، المشتقات، قاعدة التسلسل، مشتقة الدالة الضمنية، مشتقة الدالة اللوغاريتمية والأسية، مشتقة الدوال المثلثية، مبرهنتا رول والقيمة المتوسطة، القيم القصوى، ودراسة تغير الدالة.', 6, true)
    RETURNING id INTO v_unit_id;

    -- Lesson 1: نهايات واتصال الدوال المثلثية
    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'نهايات واتصال الدوال المثلثية', 'أن يحسب الطالب نهايات الدوال المثلثية باستخدام مبرهنة نها (جا س / س) = 1 عند اقتراب س من الصفر بالراديان والتحقق من اتصالها.', '# نهايات واتصال الدوال المثلثية

## 1. المبرهنة الأساسية لنهايات الدوال الدائرية:
$$\lim_{x \to 0} \frac{\sin x}{x} = 1, \quad \lim_{x \to 0} \frac{\tan x}{x} = 1$$
حيث الزاوية مقاسة بالتقدير الدائري (الراديان).
- النتائج المباشرة:
$$\lim_{x \to 0} \frac{\sin(ax)}{bx} = \frac{a}{b}, \quad \lim_{x \to 0} \frac{\tan(ax)}{bx} = \frac{a}{b}$$
$$\lim_{x \to 0} \frac{1 - \cos x}{x} = 0, \quad \lim_{x \to 0} \frac{1 - \cos x}{x^2} = \frac{1}{2}$$

## 2. اتصال الدوال المثلثية:
دوال الجيب وجيب التمام متصلة على جميع الأعداد الحقيقية $\mathbb{R}$، بينما دالة الظل متصلة على مجالها (ما عدا مضاعفات الفردية لـ $\frac{\pi}{2}$).', 1, true)
    RETURNING id INTO v_lesson_id;

    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'rule', 'مبرهنة الراديان', 'لا تطبق المبرهنة إلا إذا كانت الزاوية بالراديان وتسعى نحو الصفر حصراً.', 1, true);
    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'نهاية مثلثية تتضمن جتا', 'احسب: $\lim_{x \to 0} \frac{1 - \cos x}{x^2}$', 'نضرب البسط والمقام في المرافق (1 + cos x):
$\lim_{x \to 0} \frac{1 - \cos^2 x}{x^2 (1 + \cos x)} = \lim_{x \to 0} \frac{\sin^2 x}{x^2} \cdot \frac{1}{1 + \cos x} = (1)^2 \cdot \frac{1}{1 + 1} = \frac{1}{2}$.', 'تحويل البسط إلى جيب باستخدام المتطابقة sin²x = 1 - cos²x.', 'medium', 1, true);
    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'ما قيمة النهاية: lim (x -> 0) [sin(6x) / (3x)]؟', '["2", "6", "1/2", "0"]'::jsonb, '"2"'::jsonb, 'حسب المبرهنة الأساسية: a / b = 6 / 3 = 2.', 'easy', 1, true);
    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc2_id, v_lesson_id, 1, '# نهايات واتصال الدوال المثلثية

## 1. المبرهنة الأساسية لنهايات الدوال الدائرية:
$$\lim_{x \to 0} \frac{\sin x}{x} = 1, \quad \lim_{x \to 0} \frac{\tan x}{x} = 1$$
حيث الزاوية مقاسة بالتقدير الدائري (الراديان).
- النتائج المباشرة:
$$\lim_{x \to 0} \frac{\sin(ax)}{bx} = \frac{a}{b}, \quad \lim_{x \to 0} \frac{\tan(ax)}{bx} = \frac{a}{b}$$
$$\lim_{x \to 0} \frac{1 - \cos x}{x} = 0, \quad \lim_{x \to 0} \frac{1 - \cos x}{x^2} = \frac{1}{2}$$

## 2. اتصال الدوال المثلثية:
دوال الجيب وجيب التمام متصلة على جميع الأعداد الحقيقية $\mathbb{R}$، بينما دالة الظل متصلة على مجالها (ما عدا مضاعفات الفردية لـ $\frac{\pi}{2}$).', 'التفاضل, نهايات الدوال المثلثية, اتصال الدوال المثلثية, مبرهنة الجيب', 1);

    -- Lesson 2: المشتقات وقواعد الاشتقاق الأساسية
    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'المشتقات وقواعد الاشتقاق الأساسية', 'أن يتعرف الطالب على التعريف الرياضي للمشتقة الأولى كمعامل تزايد تفاضلي ويتقن قواعد اشتقاق الثابت، وكثيرات الحدود، وحاصل الضرب وخارج القسمة.', '# المشتقات وقواعد الاشتقاق

## 1. تعريف المشتقة الأولى:
$$f''(x) = \lim_{\Delta x \to 0} \frac{f(x + \Delta x) - f(x)}{\Delta x}$$

## 2. القواعد الجبرية للاشتقاق:
1. $\frac{d}{dx}(c) = 0$.
2. $\frac{d}{dx}(x^n) = n x^{n-1}$.
3. **مشتقة حاصل ضرب دالتين:**
$$(f \cdot g)'' = f'' \cdot g + f \cdot g''$$
4. **مشتقة خارج قسمة دالتين:**
$$\left(\frac{f}{g}\right)'' = \frac{f'' \cdot g - f \cdot g''}{g^2}$$
5. **مشتقة الجذر التربيعي:**
$$(\sqrt{u})'' = \frac{u''}{2\sqrt{u}}$$', 2, true)
    RETURNING id INTO v_lesson_id;

    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'rule', 'قاعدة القسمة', '(مشتق البسط × المقام - مشتق المقام × البسط) مقسوماً على (المقام تربيع).', 1, true);
    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'مشتقة خارج قسمة', 'أوجد مشتقة: د(س) = $\frac{2x + 1}{x - 3}$.', 'د''(س) = $\frac{(2)(x - 3) - (1)(2x + 1)}{(x - 3)^2} = \frac{2x - 6 - 2x - 1}{(x - 3)^2} = \frac{-7}{(x - 3)^2}$.', 'تطبيق قاعدة اشتقاق خارج القسمة وتبسيط البسط.', 'medium', 1, true);
    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'ما هي مشتقة الدالة د(س) = 4س³ - 5س² + 8؟', '["12س² - 10س", "12س³ - 10س", "4س² - 10س", "12س² - 10"]'::jsonb, '"12س² - 10س"'::jsonb, '4(3)س² - 5(2)س + 0 = 12س² - 10س.', 'easy', 1, true);
    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc2_id, v_lesson_id, 1, '# المشتقات وقواعد الاشتقاق

## 1. تعريف المشتقة الأولى:
$$f''(x) = \lim_{\Delta x \to 0} \frac{f(x + \Delta x) - f(x)}{\Delta x}$$

## 2. القواعد الجبرية للاشتقاق:
1. $\frac{d}{dx}(c) = 0$.
2. $\frac{d}{dx}(x^n) = n x^{n-1}$.
3. **مشتقة حاصل ضرب دالتين:**
$$(f \cdot g)'' = f'' \cdot g + f \cdot g''$$
4. **مشتقة خارج قسمة دالتين:**
$$\left(\frac{f}{g}\right)'' = \frac{f'' \cdot g - f \cdot g''}{g^2}$$
5. **مشتقة الجذر التربيعي:**
$$(\sqrt{u})'' = \frac{u''}{2\sqrt{u}}$$', 'قواعد الاشتقاق, مشتقة الضرب, مشتقة القسمة, مشتقة القوة, المشتقة الأولى', 1);

    -- Lesson 3: مشتقة تركيب دالتين (قاعدة التسلسل)
    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'مشتقة تركيب دالتين (قاعدة التسلسل)', 'أن يطبق الطالب قاعدة السلسلة (التسلسل) لاشتقاق الدوال المركبة ص = د(ع) و ع = ر(س) ودوال القوس المرفوع لقوة.', '# قاعدة التسلسل (Chain Rule)

## 1. نص قاعدة التسلسل:
إذا كانت $y = f(u)$ قابلة للاشتقاق بالنسبة إلى $u$، وكانت $u = g(x)$ قابلة للاشتقاق بالنسبة إلى $x$، فإن الدالة المركبة $y = f(g(x))$ قابلة للاشتقاق بالنسبة إلى $x$ وتكون:
$$\frac{dy}{dx} = \frac{dy}{du} \cdot \frac{du}{dx}$$

## 2. مشتقة القوس المرفوع لقوة:
إذا كانت $y = [u(x)]^n$ فإن:
$$\frac{dy}{dx} = n [u(x)]^{n-1} \cdot u''(x)$$', 3, true)
    RETURNING id INTO v_lesson_id;

    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'rule', 'قاعدة القوس', 'ننزل الأس ونطرح منه 1 ثم نضرب في مشتقة ما داخل القوس.', 1, true);
    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'تطبيق قاعدة التسلسل', 'أوجد مشتقة ص = (2س² - 3س)⁵.', 'ص'' = 5(2س² - 3س)⁴ · (4س - 3).', 'نزلنا الأس 5 وضربنا في مشتقة الدالة الداخلية (4س - 3).', 'easy', 1, true);
    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'إذا كان ص = ع³ و ع = 2س + 1، فإن دص/دس تساوي:', '["6(2س + 1)²", "3(2س + 1)²", "6س²", "12(2س + 1)"]'::jsonb, '"6(2س + 1)²"'::jsonb, 'دص/دع = 3ع²، دع/دس = 2، دص/دس = 3ع² × 2 = 6ع² = 6(2س + 1)².', 'easy', 1, true);
    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc2_id, v_lesson_id, 1, '# قاعدة التسلسل (Chain Rule)

## 1. نص قاعدة التسلسل:
إذا كانت $y = f(u)$ قابلة للاشتقاق بالنسبة إلى $u$، وكانت $u = g(x)$ قابلة للاشتقاق بالنسبة إلى $x$، فإن الدالة المركبة $y = f(g(x))$ قابلة للاشتقاق بالنسبة إلى $x$ وتكون:
$$\frac{dy}{dx} = \frac{dy}{du} \cdot \frac{du}{dx}$$

## 2. مشتقة القوس المرفوع لقوة:
إذا كانت $y = [u(x)]^n$ فإن:
$$\frac{dy}{dx} = n [u(x)]^{n-1} \cdot u''(x)$$', 'قاعدة التسلسل, قاعدة السلسلة, مشتقة تركيب دالتين, مشتقة القوس', 1);

    -- Lesson 4: مشتقة الدالة الضمنية
    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'مشتقة الدالة الضمنية', 'أن يميز الطالب بين الدالة الصريحة والدالة الضمنية، ويشتق العلاقات الضمنية د(س، ص) = 0 بالنسبة للمتغير س واستخراج دص/دس.', '# الاشتقاق الضمني

## 1. الدالة الصريحة والضمنية:
- **الدالة الصريحة:** تكون ص مفصولة في طرف بمفردها كدالة في س: $y = f(x)$.
- **الدالة الضمنية:** تكون س و ص ممتزجتين معاً في علاقة معادلة: $F(x, y) = 0$، مثل $x^2 + y^2 = 25$.

## 2. طريقة الاشتقاق الضمني:
1. نشتق طرفي المعادلة بالنسبة إلى س حداً بحداً.
2. عند اشتقاق أي حد يحتوي على المتغير ص، نشتقه بالطرق المعتادة ونضربه في $\frac{dy}{dx}$ (أو ص'') تطبيقاً لقاعدة التسلسل.
3. نجمع جميع الحدود التي تحتوي على $\frac{dy}{dx}$ في طرف واحد وبقية الحدود في الطرف الآخر.
4. نأخذ $\frac{dy}{dx}$ عاملاً مشتركاً ونقسم لإيجاد قيمته.', 4, true)
    RETURNING id INTO v_lesson_id;

    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'rule', 'ملاحظة ذهبية في الاشتقاق الضمني', 'مشتقة ص² بالنسبة لـ س هي 2ص ص''، ومشتقة س ص هي (1·ص + س·ص'').', 1, true);
    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'إيجاد ميل مماس لدائرة ضمنياً', 'أوجد دص/دس للدائرة: x² + y² = 25 عند النقطة (3، 4).', 'باشتقاق الطرفين بالنسبة لـ س:
2x + 2y y'' = 0 => 2y y'' = -2x => y'' = -x / y.
عند النقطة (3، 4): y'' = -3 / 4.', 'تطبيق خطوات الاشتقاق الضمني المباشر.', 'medium', 1, true);
    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'ما هي مشتقة الحد (س ص) بالنسبة للمتغير س؟', '["ص + س ص''", "ص''", "س ص''", "1 + ص''"]'::jsonb, '"ص + س ص''"'::jsonb, 'تطبيق قاعدة حاصل ضرب دالتين: مشتقة الأول (1) في الثاني (ص) + مشتقة الثاني (ص'') في الأول (س).', 'easy', 1, true);
    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc2_id, v_lesson_id, 1, '# الاشتقاق الضمني

## 1. الدالة الصريحة والضمنية:
- **الدالة الصريحة:** تكون ص مفصولة في طرف بمفردها كدالة في س: $y = f(x)$.
- **الدالة الضمنية:** تكون س و ص ممتزجتين معاً في علاقة معادلة: $F(x, y) = 0$، مثل $x^2 + y^2 = 25$.

## 2. طريقة الاشتقاق الضمني:
1. نشتق طرفي المعادلة بالنسبة إلى س حداً بحداً.
2. عند اشتقاق أي حد يحتوي على المتغير ص، نشتقه بالطرق المعتادة ونضربه في $\frac{dy}{dx}$ (أو ص'') تطبيقاً لقاعدة التسلسل.
3. نجمع جميع الحدود التي تحتوي على $\frac{dy}{dx}$ في طرف واحد وبقية الحدود في الطرف الآخر.
4. نأخذ $\frac{dy}{dx}$ عاملاً مشتركاً ونقسم لإيجاد قيمته.', 'الاشتقاق الضمني, الدالة الضمنية, الدالة الصريحة, ميل المماس ضمنياً', 1);

    -- Lesson 5: مشتقة الدالة اللوغاريتمية والأسية
    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'مشتقة الدالة اللوغاريتمية والأسية', 'أن يشتق الطالب الدالة اللوغاريتمية الطبيعية لو_هـ(س) والدالة الأسية هـ^س والدوال اللوغاريتمية والأسية للأساس أ.', '# مشتقات الدوال الأسية واللوغاريتمية

## 1. الدالة اللوغاريتمية الطبيعية ($y = \ln x$):
$$\frac{d}{dx}(\ln x) = \frac{1}{x} \quad (x > 0)$$
- وبشكل عام للدالة المركبة:
$$\frac{d}{dx}(\ln[u(x)]) = \frac{u''(x)}{u(x)}$$
(مشتقة ما بداخل اللوغاريتم مقسومة على ما بداخل اللوغاريتم).

## 2. الدالة الأسية الطبيعية ($y = e^x$):
$$\frac{d}{dx}(e^x) = e^x$$
- وللدالة المركبة:
$$\frac{d}{dx}(e^{u(x)}) = u''(x) \cdot e^{u(x)}$$

## 3. للدوال ذات الأساس العام $a$ ($a > 0, a \neq 1$):
- $\frac{d}{dx}(a^x) = a^x \ln a$
- $\frac{d}{dx}(\log_a x) = \frac{1}{x \ln a}$', 5, true)
    RETURNING id INTO v_lesson_id;

    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'rule', 'ميزة الدالة الأسية e^x', 'الدالة الوحيدة غير الصفرية التي تساوي مشتقتها نفسها.', 1, true);
    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'مشتقة لوغاريتمية', 'أوجد مشتقة: ص = ln(x² + 3x).', 'ص'' = $\frac{(x^2 + 3x)''}{x^2 + 3x} = \frac{2x + 3}{x^2 + 3x}$.', 'مشتقة البسط على نفس المقدار.', 'easy', 1, true);
    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'ما هي مشتقة الدالة: ص = e^(5x)؟', '["5 e^(5x)", "e^(5x)", "5x e^(5x-1)", "5 e^x"]'::jsonb, '"5 e^(5x)"'::jsonb, 'مشتقة الأس (5) مضروبة في نفس الدالة الأسية e^(5x).', 'easy', 1, true);
    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc2_id, v_lesson_id, 1, '# مشتقات الدوال الأسية واللوغاريتمية

## 1. الدالة اللوغاريتمية الطبيعية ($y = \ln x$):
$$\frac{d}{dx}(\ln x) = \frac{1}{x} \quad (x > 0)$$
- وبشكل عام للدالة المركبة:
$$\frac{d}{dx}(\ln[u(x)]) = \frac{u''(x)}{u(x)}$$
(مشتقة ما بداخل اللوغاريتم مقسومة على ما بداخل اللوغاريتم).

## 2. الدالة الأسية الطبيعية ($y = e^x$):
$$\frac{d}{dx}(e^x) = e^x$$
- وللدالة المركبة:
$$\frac{d}{dx}(e^{u(x)}) = u''(x) \cdot e^{u(x)}$$

## 3. للدوال ذات الأساس العام $a$ ($a > 0, a \neq 1$):
- $\frac{d}{dx}(a^x) = a^x \ln a$
- $\frac{d}{dx}(\log_a x) = \frac{1}{x \ln a}$', 'الدالة الأسية, الدالة اللوغاريتمية, الأساس الطبيعي e, مشتقة e^x, مشتقة ln x', 1);

    -- Lesson 6: مشتقة الدوال المثلثية
    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'مشتقة الدوال المثلثية', 'أن يشتق الطالب الدوال المثلثية الست (جا، جتا، ظا، ظتا، قا، قتا) ويطبق قاعدة التسلسل عليها.', '# مشتقات الدوال المثلثية الدائرية

## 1. القوانين الأساسية:
1. $\frac{d}{dx}(\sin u) = u'' \cdot \cos u$
2. $\frac{d}{dx}(\cos u) = -u'' \cdot \sin u$
3. $\frac{d}{dx}(\tan u) = u'' \cdot \sec^2 u$
4. $\frac{d}{dx}(\cot u) = -u'' \cdot \csc^2 u$
5. $\frac{d}{dx}(\sec u) = u'' \cdot \sec u \tan u$
6. $\frac{d}{dx}(\csc u) = -u'' \cdot \csc u \cot u$

## 2. قاعدة الإشارة:
كل دالة مثلثية تبدأ بحرف التاء (جتا، ظتا، قتا) مشتقتها تكون **سالبة الإشارة**.', 6, true)
    RETURNING id INTO v_lesson_id;

    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'rule', 'قاعدة الإشارة السالبة لـ (التاء)', 'مشتقات cos, cot, csc تأخذ إشارة سالبة دائماً.', 1, true);
    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'مشتقة دالة مثلثية مركبة', 'أوجد مشتقة: ص = sin(3x²).', 'ص'' = (3x²)'' · cos(3x²) = 6x cos(3x²).', 'مشتقة الزاوية 6x مضروبة في مشتقة الجيب جتا.', 'easy', 1, true);
    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'ما هي مشتقة الدالة: ص = tan(x)؟', '["sec²(x)", "-sec²(x)", "cot(x)", "sec(x) tan(x)"]'::jsonb, '"sec²(x)"'::jsonb, 'مشتقة ظل الزاوية هي مربع القاطع قا²(س).', 'easy', 1, true);
    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc2_id, v_lesson_id, 1, '# مشتقات الدوال المثلثية الدائرية

## 1. القوانين الأساسية:
1. $\frac{d}{dx}(\sin u) = u'' \cdot \cos u$
2. $\frac{d}{dx}(\cos u) = -u'' \cdot \sin u$
3. $\frac{d}{dx}(\tan u) = u'' \cdot \sec^2 u$
4. $\frac{d}{dx}(\cot u) = -u'' \cdot \csc^2 u$
5. $\frac{d}{dx}(\sec u) = u'' \cdot \sec u \tan u$
6. $\frac{d}{dx}(\csc u) = -u'' \cdot \csc u \cot u$

## 2. قاعدة الإشارة:
كل دالة مثلثية تبدأ بحرف التاء (جتا، ظتا، قتا) مشتقتها تكون **سالبة الإشارة**.', 'مشتقات الدوال المثلثية, جيب, جيب التمام, ظل, قاطع, قاطع تمام', 1);

    -- Lesson 7: مبرهنتا رول والقيمة المتوسطة
    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'مبرهنتا رول والقيمة المتوسطة', 'أن يتحقق الطالب من شروط مبرهنة رول ومبرهنة القيمة المتوسطة في فترة مغلقة [أ، ب] ويجد النقطة جـ التي تحقق المبرهنتين.', '# مبرهنتا رول والقيمة المتوسطة

## 1. مبرهنة رول (Rolle''s Theorem):
إذا كانت الدالة $f(x)$:
1. متصلة على الفترة المغلقة $[a, b]$.
2. قابلة للاشتقاق على الفترة المفتوحة $(a, b)$.
3. $f(a) = f(b)$.
فإنه توجد على الأقل نقطة $c \in (a, b)$ يكون عندها:
$$f''(c) = 0$$
(أي يوجد مماس أفقي يوازي محور السينات).

## 2. مبرهنة القيمة المتوسطة (Mean Value Theorem):
إذا كانت $f(x)$ متصلة على $[a, b]$ وقابلة للاشتقاق على $(a, b)$، فإنه توجد على الأقل نقطة $c \in (a, b)$ تحقق:
$$f''(c) = \frac{f(b) - f(a)}{b - a}$$
(ميل المماس عند جـ يساوي ميل القاطع المار بنقطتي طرفي الفترة).', 7, true)
    RETURNING id INTO v_lesson_id;

    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'theorem', 'التفسير الهندسي لمبرهنة القيمة المتوسطة', 'يوجد مماس لمنحنى الدالة يوازي القاطع الواصل بين طرفي المنحنى.', 1, true);
    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'تطبيق مبرهنة رول', 'بين أن الدالة د(س) = س² - 4س تحقق شروط مبرهنة رول على [0، 4] وأوجد قيمة جـ.', '1. متصلة على [0، 4] وقابلة للاشتقاق على (0، 4) لأنها كثيرة حدود.
2. د(0) = 0، د(4) = 16 - 16 = 0 => د(0) = د(4).
تحققت الشروط. نشتق: د''(س) = 2س - 4.
د''(جـ) = 2جـ - 4 = 0 => 2جـ = 4 => جـ = 2 تنتمي لـ (0، 4).', 'إثبات الشروط وحل المعادلة د''(جـ) = 0.', 'medium', 1, true);
    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'تنص مبرهنة رول على وجود نقطة جـ في الفترة المفتوحة بحيث يكون د''(جـ) مساوياً لـ:', '["صفر", "1", "ميل القاطع", "د(أ)"]'::jsonb, '"صفر"'::jsonb, 'شرط مبرهنة رول أن يكون المماس أفقياً وميله د''(جـ) = 0.', 'easy', 1, true);
    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc2_id, v_lesson_id, 1, '# مبرهنتا رول والقيمة المتوسطة

## 1. مبرهنة رول (Rolle''s Theorem):
إذا كانت الدالة $f(x)$:
1. متصلة على الفترة المغلقة $[a, b]$.
2. قابلة للاشتقاق على الفترة المفتوحة $(a, b)$.
3. $f(a) = f(b)$.
فإنه توجد على الأقل نقطة $c \in (a, b)$ يكون عندها:
$$f''(c) = 0$$
(أي يوجد مماس أفقي يوازي محور السينات).

## 2. مبرهنة القيمة المتوسطة (Mean Value Theorem):
إذا كانت $f(x)$ متصلة على $[a, b]$ وقابلة للاشتقاق على $(a, b)$، فإنه توجد على الأقل نقطة $c \in (a, b)$ تحقق:
$$f''(c) = \frac{f(b) - f(a)}{b - a}$$
(ميل المماس عند جـ يساوي ميل القاطع المار بنقطتي طرفي الفترة).', 'مبرهنة رول, مبرهنة القيمة المتوسطة, المماس الأفقي, ميل القاطع', 1);

    -- Lesson 8: القيم القصوى (العظمى والصغرى)
    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'القيم القصوى (العظمى والصغرى)', 'أن يعين الطالب النقاط الحرجة للدالة، ويحدد فترات التزايد والتناقص، ويصنف القيم العظمى والصغرى المحلية باختبار المشتقة الأولى والثانية.', '# القيم القصوى وفترات التزايد والتناقص

## 1. النقاط الحرجة:
تسمى النقطة $c$ في مجال الدالة نقطة حرجة إذا كان:
$$f''(c) = 0 \quad \text{أو} \quad f''(c) \text{ غير موجودة}$$

## 2. فترات التزايد والتناقص (إشارة المشتقة الأولى):
- $f''(x) > 0$ على فترة => الدالة **متزايدة**.
- $f''(x) < 0$ على فترة => الدالة **متناقصة**.

## 3. تصنيف القيم القصوى:
- **اختبار المشتقة الأولى:** إذا تغيرت إشارة $f''(x)$ من الموجب إلى السالب فالنقطة **عظمى محلية**، وإذا تغيرت من السالب إلى الموجب فالنقطة **صغرى محلية**.
- **اختبار المشتقة الثانية:**
  - إذا كان $f''''(c) < 0$: قيمة **عظمى محلية**.
  - إذا كان $f''''(c) > 0$: قيمة **صغرى محلية**.
  - إذا كان $f''''(c) = 0$: يفشل الاختبار ونلجأ للمشتقة الأولى.', 8, true)
    RETURNING id INTO v_lesson_id;

    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'rule', 'اختبار المشتقة الثانية', 'سالب يعني قمة مقعرة لأسفل (عظمى)، موجب يعني قاع مقعر لأعلى (صغرى).', 1, true);
    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'إيجاد القيم القصوى', 'أوجد القيم القصوى المحلية للدالة: د(س) = 2x³ - 6x.', 'د''(س) = 6x² - 6 = 0 => 6(x² - 1) = 0 => x = 1 أو x = -1.
د''''(س) = 12x.
عند x = 1: د''''(1) = 12 > 0 => صغرى محلية قيمتها د(1) = 2 - 6 = -4.
عند x = -1: د''''(-1) = -12 < 0 => عظمى محلية قيمتها د(-1) = -2 + 6 = 4.', 'تطبيق اختبار المشتقة الثانية على النقاط الحرجة.', 'medium', 1, true);
    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'إذا كانت النقطة س = جـ نقطة حرجة وكان د''''(جـ) > 0، فإن للدالة عند هذه النقطة:', '["قيمة صغرى محلية", "قيمة عظمى محلية", "نقطة انقلاب", "قيمة غير معرفة"]'::jsonb, '"قيمة صغرى محلية"'::jsonb, 'المشتقة الثانية الموجبة تعني تقعر لأعلى فتكون النقطة قاعاً (صغرى محلية).', 'easy', 1, true);
    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc2_id, v_lesson_id, 1, '# القيم القصوى وفترات التزايد والتناقص

## 1. النقاط الحرجة:
تسمى النقطة $c$ في مجال الدالة نقطة حرجة إذا كان:
$$f''(c) = 0 \quad \text{أو} \quad f''(c) \text{ غير موجودة}$$

## 2. فترات التزايد والتناقص (إشارة المشتقة الأولى):
- $f''(x) > 0$ على فترة => الدالة **متزايدة**.
- $f''(x) < 0$ على فترة => الدالة **متناقصة**.

## 3. تصنيف القيم القصوى:
- **اختبار المشتقة الأولى:** إذا تغيرت إشارة $f''(x)$ من الموجب إلى السالب فالنقطة **عظمى محلية**، وإذا تغيرت من السالب إلى الموجب فالنقطة **صغرى محلية**.
- **اختبار المشتقة الثانية:**
  - إذا كان $f''''(c) < 0$: قيمة **عظمى محلية**.
  - إذا كان $f''''(c) > 0$: قيمة **صغرى محلية**.
  - إذا كان $f''''(c) = 0$: يفشل الاختبار ونلجأ للمشتقة الأولى.', 'النقاط الحرجة, التزايد والتناقص, القيم العظمى والصغرى, اختبار المشتقة الثانية', 1);

    -- Lesson 9: دراسة تغيّر الدالة ورسم بيانها
    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'دراسة تغيّر الدالة ورسم بيانها', 'أن يستقصي الطالب خصائص الدالة (المجال، التناظر، نقاط التقاطع مع المحاور، المستقيمات المقاربة، فترات التزايد والتقعر ونقاط الانقلاب) ويرسم منحناها بيانياً.', '# دراسة تغيّر الدوال ورسم المنحنيات

## 1. خطوات المخطط العام لدراسة الدالة:
1. **تعيين مجال تعريف الدالة.**
2. **دراسة التناظر:** زوجية ($f(-x) = f(x)$ متناظرة حول الصادات)، فردية ($f(-x) = -f(x)$ متناظرة حول نقطة الأصل).
3. **نقاط التقاطع:** مع الصادات نضع $x = 0$، ومع السينات نضع $y = 0$.
4. **المستقيمات المقاربة (للدوال الكسرية):**
   - رأسي: عند أصفار المقام ($x = a$).
   - أفقي: عند حساب النهاية عند اللانهاية ($y = \lim_{x \to \pm\infty} f(x)$).
5. **المشتقة الأولى:** لتحديد التزايد والتناقص والنقاط الحرجة.
6. **المشتقة الثانية:** لتحديد فترات التقعر ونقاط الانقلاب ($f''''(x) = 0$).
7. **جدول التغيرات الشامل ورسم المنحنى.**', 9, true)
    RETURNING id INTO v_lesson_id;

    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'concept', 'نقطة الانقلاب', 'نقطة يفصل عندها المنحنى بين تقعر لأعلى وتقعر لأسفل وتكون المشتقة الثانية عندها صفراً وتغير إشارتها.', 1, true);
    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'إيجاد نقاط الانقلاب', 'أوجد نقطة الانقلاب لمنحنى: د(س) = x³ - 3x² + 2.', 'د''(س) = 3x² - 6x.
د''''(س) = 6x - 6 = 0 => 6x = 6 => x = 1.
قبل 1 المشتقة الثانية سالبة (مقعر لأسفل)، وبعد 1 موجبة (مقعر لأعلى).
إذن توجد نقطة انقلاب عند x = 1، وقيمتها د(1) = 1 - 3 + 2 = 0.
نقطة الانقلاب هي (1، 0).', 'تطبيق شروط نقطة الانقلاب بالمشتقة الثانية.', 'medium', 1, true);
    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'المستقيم المقارب الأفقي للدالة د(س) = (2س + 1) / (س - 3) هو:', '["ص = 2", "س = 3", "ص = 3", "س = -1/2"]'::jsonb, '"ص = 2"'::jsonb, 'نهاية الدالة عند س تسعى للانهاية هي معامل س في البسط على معامل س في المقام = 2 / 1 = 2.', 'easy', 1, true);
    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc2_id, v_lesson_id, 1, '# دراسة تغيّر الدوال ورسم المنحنيات

## 1. خطوات المخطط العام لدراسة الدالة:
1. **تعيين مجال تعريف الدالة.**
2. **دراسة التناظر:** زوجية ($f(-x) = f(x)$ متناظرة حول الصادات)، فردية ($f(-x) = -f(x)$ متناظرة حول نقطة الأصل).
3. **نقاط التقاطع:** مع الصادات نضع $x = 0$، ومع السينات نضع $y = 0$.
4. **المستقيمات المقاربة (للدوال الكسرية):**
   - رأسي: عند أصفار المقام ($x = a$).
   - أفقي: عند حساب النهاية عند اللانهاية ($y = \lim_{x \to \pm\infty} f(x)$).
5. **المشتقة الأولى:** لتحديد التزايد والتناقص والنقاط الحرجة.
6. **المشتقة الثانية:** لتحديد فترات التقعر ونقاط الانقلاب ($f''''(x) = 0$).
7. **جدول التغيرات الشامل ورسم المنحنى.**', 'دراسة تغير الدالة, رسم المنحنيات, نقاط الانقلاب, المستقيم المقارب الرأسي والأفقي, جدول التغيرات', 1);

    -- Unit 7: الوحدة السابعة: التكامل
    INSERT INTO units (part_id, title, description, sort_order, is_published)
    VALUES (v_part2_id, 'الوحدة السابعة: التكامل', 'التكامل المحدد، التكامل غير المحدد، التكامل بالتعويض، التكامل بالتجزئة، تكامل الدوال الكسرية، وتطبيقات التكامل في حساب مساحات المناطق المستوية والحجوم الدورانية.', 7, true)
    RETURNING id INTO v_unit_id;

    -- Lesson 1: التكامل المحدد
    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'التكامل المحدد', 'أن يتعرف الطالب على مجموع ريمان، ومفهوم التكامل المحدد كحساب لمساحة صافية، وخواص التكامل المحدد (الخطية، التبديل، التجزئة) وحسابه بالنظرية الأساسية.', '# التكامل المحدد

## 1. التعريف والرمز:
$$\int_a^b f(x) dx = [F(x)]_a^b = F(b) - F(a)$$
حيث $F(x)$ دالة أصلية لـ $f(x)$ على الفترة $[a, b]$.

## 2. أهم خواص التكامل المحدد:
1. $\int_a^a f(x) dx = 0$.
2. $\int_a^b f(x) dx = -\int_b^a f(x) dx$.
3. $\int_a^b k f(x) dx = k \int_a^b f(x) dx$.
4. **خاصية علاقة شال (التجزئة):**
$$\int_a^b f(x) dx = \int_a^c f(x) dx + \int_c^b f(x) dx$$
5. إذا كانت $f(x) \ge 0$ فإن $\int_a^b f(x) dx \ge 0$ ($a < b$).', 1, true)
    RETURNING id INTO v_lesson_id;

    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'rule', 'النظرية الأساسية لحساب التكامل', 'تربط بين عمليتي التفاضل والتكامل عبر الدالة الأصلية F(b) - F(a).', 1, true);
    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'حساب تكامل محدد', 'احسب قيمة: $\int_1^3 (2x + 1) dx$.', '$\int_1^3 (2x + 1) dx = [x^2 + x]_1^3 = (3^2 + 3) - (1^2 + 1) = (9 + 3) - (1 + 1) = 12 - 2 = 10$.', 'إيجاد الدالة الأصلية والتعويض بالحد الأعلى ناقصاً الحد الأدنى.', 'easy', 1, true);
    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'ما قيمة التكامل المحدد: ∫ من 5 إلى 5 للدالة (س³ + 7) دس؟', '["صفر", "125", "1", "غير معرف"]'::jsonb, '"صفر"'::jsonb, 'تكامل الدالة عندما يتساوى حداً التكامل الأعلى والأدنى يساوي صفراً دائماً.', 'easy', 1, true);
    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc2_id, v_lesson_id, 1, '# التكامل المحدد

## 1. التعريف والرمز:
$$\int_a^b f(x) dx = [F(x)]_a^b = F(b) - F(a)$$
حيث $F(x)$ دالة أصلية لـ $f(x)$ على الفترة $[a, b]$.

## 2. أهم خواص التكامل المحدد:
1. $\int_a^a f(x) dx = 0$.
2. $\int_a^b f(x) dx = -\int_b^a f(x) dx$.
3. $\int_a^b k f(x) dx = k \int_a^b f(x) dx$.
4. **خاصية علاقة شال (التجزئة):**
$$\int_a^b f(x) dx = \int_a^c f(x) dx + \int_c^b f(x) dx$$
5. إذا كانت $f(x) \ge 0$ فإن $\int_a^b f(x) dx \ge 0$ ($a < b$).', 'التكامل المحدد, خواص التكامل المحدد, النظرية الأساسية للتفاضل والتكامل, علاقة شال', 1);

    -- Lesson 2: التكامل غير المحدد
    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'التكامل غير المحدد', 'أن يتعرف الطالب على عائلة الدوال الأصلية وثابت التكامل الاختياري جـ، ويتقن القواعد الأساسية لتكامل الدوال الجبرية والمثلثية والأسية.', '# التكامل غير المحدد

## 1. التعريف:
$$\int f(x) dx = F(x) + C \iff F''(x) = f(x)$$

## 2. جدول التكاملات الأساسية:
1. $\int x^n dx = \frac{x^{n+1}}{n+1} + C \quad (n \neq -1)$
2. $\int \frac{1}{x} dx = \ln|x| + C$
3. $\int e^x dx = e^x + C$
4. $\int \cos x dx = \sin x + C$
5. $\int \sin x dx = -\cos x + C$
6. $\int \sec^2 x dx = \tan x + C$
7. $\int \csc^2 x dx = -\cot x + C$
8. $\int [u(x)]^n u''(x) dx = \frac{[u(x)]^{n+1}}{n+1} + C$', 2, true)
    RETURNING id INTO v_lesson_id;

    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'rule', 'قاعدة القوس والمشتقة', 'إذا كان القوس مضروباً في مشتقة ما بداخله، نهمل المشتقة ونضيف 1 للأس ونقسم عليه.', 1, true);
    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'تكامل قوس مضروب بمشتقته', 'احسب: $\int (x^2 + 1)^4 \cdot (2x) dx$.', 'مشتقة ما بداخل القوس (x² + 1) هي 2x وهي موجودة كعامل ضرب.
الناتج = $\frac{(x^2 + 1)^5}{5} + C$.', 'تطبيق مباشر لقاعدة دالة القوة مع مشتقتها.', 'easy', 1, true);
    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'ما ناتج تكامل: ∫ (1 / س) دس؟', '["ln|س| + جـ", "-1/س² + جـ", "س⁰ + جـ", "e^س + جـ"]'::jsonb, '"ln|س| + جـ"'::jsonb, 'تكامل 1/س هو اللوغاريتم الطبيعي للقيمة المطلقة لـ س.', 'easy', 1, true);
    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc2_id, v_lesson_id, 1, '# التكامل غير المحدد

## 1. التعريف:
$$\int f(x) dx = F(x) + C \iff F''(x) = f(x)$$

## 2. جدول التكاملات الأساسية:
1. $\int x^n dx = \frac{x^{n+1}}{n+1} + C \quad (n \neq -1)$
2. $\int \frac{1}{x} dx = \ln|x| + C$
3. $\int e^x dx = e^x + C$
4. $\int \cos x dx = \sin x + C$
5. $\int \sin x dx = -\cos x + C$
6. $\int \sec^2 x dx = \tan x + C$
7. $\int \csc^2 x dx = -\cot x + C$
8. $\int [u(x)]^n u''(x) dx = \frac{[u(x)]^{n+1}}{n+1} + C$', 'التكامل غير المحدد, الدالة الأصلية, ثابت التكامل, تكامل الدوال المثلثية, تكامل 1/س', 1);

    -- Lesson 3: التكامل بالتعويض
    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'التكامل بالتعويض', 'أن يستخدم الطالب طريقة تغيير المتغير ع = ر(س) لتحويل التكاملات المعقدة إلى تكاملات قياسية بسيطة.', '# التكامل بالتعويض (Integration by Substitution)

## 1. الفكرة والآلية:
تستخدم هذه الطريقة عندما يحتوي المقدار المراد مكاملته على دالة ومشتقتها مضروبة فيها أو جزء منها:
$$\int f(g(x)) g''(x) dx$$

## 2. خطوات الحل:
1. نفرض المتغير الجديد: $u = g(x)$.
2. نشتق بالنسبة لـ س: $du = g''(x) dx \implies dx = \frac{du}{g''(x)}$.
3. نعوض في التكامل ليصبح بدلالة $u$ فقط: $\int f(u) du$.
4. نجري التكامل البسيط بالنسبة لـ $u$.
5. نعيد المتغير الأصلي $x$ في الناتج النهائي.
- في التكامل المحدد، نغير حدي التكامل إلى حدود تناسب المتغير $u$.', 3, true)
    RETURNING id INTO v_lesson_id;

    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'rule', 'شرط نجاح التعويض', 'يجب أن تختفي جميع حدود المتغير الأصلي س تماماً ويصبح التكامل بدلالة u فقط.', 1, true);
    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'تكامل بالتعويض', 'احسب: $\int x \sqrt{x^2 + 9} dx$.', 'نفرض: u = x² + 9 => du = 2x dx => x dx = du / 2.
$\int \sqrt{u} \cdot \frac{du}{2} = \frac{1}{2} \int u^{1/2} du = \frac{1}{2} \cdot \frac{u^{3/2}}{3/2} + C = \frac{1}{3} (x^2 + 9)^{3/2} + C$.', 'استبدال ما بداخل الجذر بمتغير جديد واختصار x.', 'medium', 1, true);
    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'تعتبر طريقة التكامل بالتعويض العملية العكسية لقاعدة:', '["قاعدة التسلسل (السلسلة)", "قاعدة ضرب دالتين", "قاعدة القسمة", "مبرهنة رول"]'::jsonb, '"قاعدة التسلسل (السلسلة)"'::jsonb, 'التعويض يتعامل مع الدوال المركبة ومشتقة الدالة الداخلية التي تنتج من قاعدة التسلسل.', 'easy', 1, true);
    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc2_id, v_lesson_id, 1, '# التكامل بالتعويض (Integration by Substitution)

## 1. الفكرة والآلية:
تستخدم هذه الطريقة عندما يحتوي المقدار المراد مكاملته على دالة ومشتقتها مضروبة فيها أو جزء منها:
$$\int f(g(x)) g''(x) dx$$

## 2. خطوات الحل:
1. نفرض المتغير الجديد: $u = g(x)$.
2. نشتق بالنسبة لـ س: $du = g''(x) dx \implies dx = \frac{du}{g''(x)}$.
3. نعوض في التكامل ليصبح بدلالة $u$ فقط: $\int f(u) du$.
4. نجري التكامل البسيط بالنسبة لـ $u$.
5. نعيد المتغير الأصلي $x$ في الناتج النهائي.
- في التكامل المحدد، نغير حدي التكامل إلى حدود تناسب المتغير $u$.', 'التكامل بالتعويض, تغيير المتغير, تكامل الجذور, التكامل المحدد بالتعويض', 1);

    -- Lesson 4: التكامل بالتجزئة
    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'التكامل بالتجزئة', 'أن يطبق الطالب قانون التكامل بالتجزئة ∫ ص د(ع) = ص ع - ∫ ع د(ص) لتكامل حاصل ضرب دالتين مختلفتين.', '# التكامل بالتجزئة (Integration by Parts)

## 1. قانون التجزئة:
مشتق من قاعدة تفاضل حاصل ضرب دالتين:
$$\int u \cdot dv = u \cdot v - \int v \cdot du$$

## 2. معيار اختيار $u$ و $dv$:
نختار $u$ بحيث تكون دالة يسهل اشتقاقها وتبسيطها، ونختار $dv$ بحيث تكون دالة يسهل مكاملتها.
- ترتيب الأولوية لاختيار $u$ (قاعدة LIATE):
  1. الدوال اللوغاريتمية (Logarithmic).
  2. الدوال الجبرية وكثيرات الحدود (Algebraic).
  3. الدوال المثلثية (Trigonometric).
  4. الدوال الأسية (Exponential).', 4, true)
    RETURNING id INTO v_lesson_id;

    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'rule', 'صيغة التجزئة', 'u dv = u v - تكامل v du.', 1, true);
    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'تكامل بالتجزئة لـ x e^x', 'احسب: $\int x e^x dx$.', 'نفرض: u = x => du = dx.
dv = e^x dx => v = e^x.
القانون: $\int u dv = u v - \int v du$
= $x e^x - \int e^x dx = x e^x - e^x + C = e^x (x - 1) + C$.', 'تطبيق قانون التجزئة واختيار x للمفاضلة و e^x للمكاملة.', 'medium', 1, true);
    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'عند حساب تكامل: ∫ س جتا(س) دس بالتجزئة، الفرض الأنسب لـ (u) هو:', '["u = س", "u = جتا(س)", "u = س جتا(س)", "u = دس"]'::jsonb, '"u = س"'::jsonb, 'كثيرة الحدود س عند اشتقاقها تصبح 1 مما يبسط التكامل الناتج تماماً.', 'easy', 1, true);
    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc2_id, v_lesson_id, 1, '# التكامل بالتجزئة (Integration by Parts)

## 1. قانون التجزئة:
مشتق من قاعدة تفاضل حاصل ضرب دالتين:
$$\int u \cdot dv = u \cdot v - \int v \cdot du$$

## 2. معيار اختيار $u$ و $dv$:
نختار $u$ بحيث تكون دالة يسهل اشتقاقها وتبسيطها، ونختار $dv$ بحيث تكون دالة يسهل مكاملتها.
- ترتيب الأولوية لاختيار $u$ (قاعدة LIATE):
  1. الدوال اللوغاريتمية (Logarithmic).
  2. الدوال الجبرية وكثيرات الحدود (Algebraic).
  3. الدوال المثلثية (Trigonometric).
  4. الدوال الأسية (Exponential).', 'التكامل بالتجزئة, اختيار u و dv, قاعدة LIATE, تكامل الدوال الجبرية مع الأسية', 1);

    -- Lesson 5: تكامل الدوال الكسرية (الكسور الجزئية)
    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'تكامل الدوال الكسرية (الكسور الجزئية)', 'أن يحلل الطالب المقامات ويجزئ الدوال الكسرية إلى كسور جزئية بسيطة ليسهل مكاملتها باللوغاريتم الطبيعي.', '# تكامل الدوال الكسرية بالكسور الجزئية

## 1. شرط استخدام الكسور الجزئية:
أن تكون الدالة الكسرية حقيقية (درجة البسط أقل تماماً من درجة المقام). إذا كانت درجة البسط أكبر من أو تساوي درجة المقام، نستخدم **القسمة المطولة** أولاً.

## 2. تحليل المقام وتجزئة الكسور:
- **عوامل خطية غير مكررة:** $(x - a)(x - b)$:
$$\frac{P(x)}{(x - a)(x - b)} = \frac{A}{x - a} + \frac{B}{x - b}$$
- نوجد قيم الثوابت $A$ و $B$ بمساواة المعاملات أو التعويض بأصفار المقام.
- نكامل كل كسر جزئي باستخدام دالة اللوغاريتم الطبيعي: $\int \frac{A}{x - a} dx = A \ln|x - a| + C$.', 5, true)
    RETURNING id INTO v_lesson_id;

    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'rule', 'خطوات الكسور الجزئية', '1. التأكد أن درجة البسط أقل من المقام. 2. تحليل المقام إلى عوامل أولية. 3. تعيين الثوابت والمكاملة باللوغاريتم.', 1, true);
    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'تكامل بالكسور الجزئية', 'احسب: $\int \frac{1}{x^2 - 1} dx$.', 'المقام يتحلل: (x - 1)(x + 1).
$\frac{1}{(x - 1)(x + 1)} = \frac{A}{x - 1} + \frac{B}{x + 1}$.
بالضرب في المقام: 1 = A(x + 1) + B(x - 1).
عند x = 1: 1 = 2A => A = 1/2.
عند x = -1: 1 = -2B => B = -1/2.
التكامل: $\frac{1}{2} \int \frac{1}{x - 1} dx - \frac{1}{2} \int \frac{1}{x + 1} dx = \frac{1}{2} \ln|x - 1| - \frac{1}{2} \ln|x + 1| + C = \frac{1}{2} \ln\left|\frac{x - 1}{x + 1}\right| + C$.', 'تطبيق التجزئة وإيجاد الثوابت والمكاملة باللوغاريتم.', 'hard', 1, true);
    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'ما الخطوة الأولى الواجب إجراؤها عند مكاملة كسر نسبي درجة بسطه أكبر من درجة مقامه؟', '["إجراء القسمة المطولة", "التحليل المباشر للكسور الجزئية", "الضرب في المرافق", "التكامل بالتجزئة"]'::jsonb, '"إجراء القسمة المطولة"'::jsonb, 'يجب خفض درجة البسط بالقسمة المطولة للحصول على دالة كسرية حقيقية.', 'easy', 1, true);
    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc2_id, v_lesson_id, 1, '# تكامل الدوال الكسرية بالكسور الجزئية

## 1. شرط استخدام الكسور الجزئية:
أن تكون الدالة الكسرية حقيقية (درجة البسط أقل تماماً من درجة المقام). إذا كانت درجة البسط أكبر من أو تساوي درجة المقام، نستخدم **القسمة المطولة** أولاً.

## 2. تحليل المقام وتجزئة الكسور:
- **عوامل خطية غير مكررة:** $(x - a)(x - b)$:
$$\frac{P(x)}{(x - a)(x - b)} = \frac{A}{x - a} + \frac{B}{x - b}$$
- نوجد قيم الثوابت $A$ و $B$ بمساواة المعاملات أو التعويض بأصفار المقام.
- نكامل كل كسر جزئي باستخدام دالة اللوغاريتم الطبيعي: $\int \frac{A}{x - a} dx = A \ln|x - a| + C$.', 'الكسور الجزئية, تكامل الدوال الكسرية, القسمة المطولة, تحليل المقام', 1);

    -- Lesson 6: تطبيقات التكامل: حساب مساحات المناطق المستوية
    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'تطبيقات التكامل: حساب مساحات المناطق المستوية', 'أن يحسب الطالب المساحة المحصورة بين منحنى دالة ومحور السينات، والمساحة المحصورة بين منحنيين متقاطعين باستخدام التكامل المحدد.', '# حساب مساحات المناطق المستوية بالتكامل

## 1. المساحة بين منحنى دالة ومحور السينات:
المساحة $A$ المحصورة بين منحنى $y = f(x)$ ومحور السينات والمستقيمين $x = a$ و $x = b$ تُعطى بالقيمة المطلقة:
$$A = \int_a^b |f(x)| dx$$
- إذا كان المنحنى يقطع محور السينات في الفترة عند $c$، نجزئ التكامل:
$$A = \left|\int_a^c f(x) dx\right| + \left|\int_c^b f(x) dx\right|$$

## 2. المساحة المحصورة بين منحنيين:
إذا كان لدينا منحنيان $y = f(x)$ و $y = g(x)$ متقاطعان، نجد نقاط التقاطع بحل $f(x) = g(x)$ لتحديد حدود التكامل $[a, b]$:
$$A = \int_a^b [f(x) - g(x)] dx$$
حيث $f(x) \ge g(x)$ (المنحنى الأعلى ناقصاً المنحنى الأدنى).', 6, true)
    RETURNING id INTO v_lesson_id;

    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'application', 'القيمة الموجبة للمساحة', 'المساحة الهندسية مقدار فيزيائي موجب دائماً، لذا نستخدم القيمة المطلقة عند وجود أجزاء تحت المحور.', 1, true);
    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'حساب مساحة بين منحنى ومحور السينات', 'احسب المساحة المحصورة بين منحنى ص = x² ومحور السينات في الفترة [0، 2].', 'الدالة موجبة على الفترة [0، 2].
$A = \int_0^2 x^2 dx = \left[\frac{x^3}{3}\right]_0^2 = \frac{2^3}{3} - 0 = \frac{8}{3}$ وحدة مربعة.', 'تكامل س² هو س³/3 والتعويض بالحدود 0 و 2.', 'easy', 1, true);
    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'ما المساحة المحصورة بين المستقيم ص = 2س ومحور السينات في الفترة من س = 0 إلى س = 3؟', '["9 وحدات مربعة", "6 وحدات مربعة", "18 وحدة مربعة", "3 وحدات مربعة"]'::jsonb, '"9 وحدات مربعة"'::jsonb, 'تكامل 2س هو س²، بالتعويض من 0 إلى 3: 3² - 0 = 9 وحدات مربعة.', 'easy', 1, true);
    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc2_id, v_lesson_id, 1, '# حساب مساحات المناطق المستوية بالتكامل

## 1. المساحة بين منحنى دالة ومحور السينات:
المساحة $A$ المحصورة بين منحنى $y = f(x)$ ومحور السينات والمستقيمين $x = a$ و $x = b$ تُعطى بالقيمة المطلقة:
$$A = \int_a^b |f(x)| dx$$
- إذا كان المنحنى يقطع محور السينات في الفترة عند $c$، نجزئ التكامل:
$$A = \left|\int_a^c f(x) dx\right| + \left|\int_c^b f(x) dx\right|$$

## 2. المساحة المحصورة بين منحنيين:
إذا كان لدينا منحنيان $y = f(x)$ و $y = g(x)$ متقاطعان، نجد نقاط التقاطع بحل $f(x) = g(x)$ لتحديد حدود التكامل $[a, b]$:
$$A = \int_a^b [f(x) - g(x)] dx$$
حيث $f(x) \ge g(x)$ (المنحنى الأعلى ناقصاً المنحنى الأدنى).', 'حساب المساحات, التكامل المحدد, المساحة بين منحنيين, مساحة المنطقة المستوية', 1);

    -- Lesson 7: تطبيقات التكامل: الحجوم الدورانية
    INSERT INTO lessons (unit_id, title, learning_objectives, content, sort_order, is_published)
    VALUES (v_unit_id, 'تطبيقات التكامل: الحجوم الدورانية', 'أن يحسب الطالب حجم المجسم الدوراني المتولد من دوران منطقة مستوية حول محور السينات V = π ∫ y² dx أو حول محور الصادات دورة كاملة.', '# حساب الحجوم الدورانية بالتكامل

## 1. الدوران حول محور السينات (Ox):
إذا دارت المنطقة المستوية المحددة بمنحنى الدالة $y = f(x)$ ومحور السينات والمستقيمين $x = a$ و $x = b$ دورة كاملة ($360^\circ$) حول محور السينات، فإن حجم المجسم المتولد $V$ هو:
$$V = \pi \int_a^b y^2 dx = \pi \int_a^b [f(x)]^2 dx$$
(طريقة الأقراص الدائرية، حيث مساحة كل مقطع قرص هي $\pi r^2 = \pi y^2$).

## 2. الدوران حول محور الصادات (Oy):
إذا دارت المنطقة المحددة بمنحنى $x = g(y)$ ومحور الصادات بين $y = c$ و $y = d$ دورة كاملة حول محور الصادات، فإن الحجم هو:
$$V = \pi \int_c^d x^2 dy$$

## 3. الحجم الدوراني بين منحنيين:
$$V = \pi \int_a^b [f(x)^2 - g(x)^2] dx \quad (f(x) \ge g(x))$$', 7, true)
    RETURNING id INTO v_lesson_id;

    INSERT INTO lesson_sections (lesson_id, section_type, title, content, sort_order, is_published)
    VALUES (v_lesson_id, 'application', 'طريقة الأقراص الدائرية', 'تقسيم المجسم لشرائح دائرية رقيقة جداً سمكها dx ومساحتها باي ص² ومكاملتها.', 1, true);
    INSERT INTO lesson_examples (lesson_id, title, problem, solution, explanation, difficulty, sort_order, is_published)
    VALUES (v_lesson_id, 'حساب حجم مخروط دوراني', 'احسب حجم المجسم المتولد من دوران المستقيم ص = x حول محور السينات في الفترة [0، 3].', 'ص² = x².
$V = \pi \int_0^3 x^2 dx = \pi \left[\frac{x^3}{3}\right]_0^3 = \pi \left(\frac{27}{3} - 0\right) = 9\pi$ وحدة مكعبة.', 'تطبيق قانون الحجم الدوراني حول محور السينات π ∫ y² dx.', 'medium', 1, true);
    INSERT INTO lesson_exercises (lesson_id, question_type, question, choices, correct_answer, explanation, difficulty, sort_order, is_active)
    VALUES (v_lesson_id, 'multiple_choice', 'ما القانون المستخدم لحساب حجم المجسم المتولد من دوران منحنى ص = د(س) حول محور السينات من س=أ إلى س=ب؟', '["V = π ∫ [د(س)]² دس", "V = 2π ∫ د(س) دس", "V = ∫ [د(س)]² دس", "V = π² ∫ د(س) دس"]'::jsonb, '"V = π ∫ [د(س)]² دس"'::jsonb, 'قانون الأقراص الدائرية الأساسي المعتمد في المنهج الوزاري لحساب الحجوم الدورانية.', 'easy', 1, true);
    INSERT INTO curriculum_chunks (document_id, lesson_id, chunk_index, content, keywords, page_number)
    VALUES (v_doc2_id, v_lesson_id, 1, '# حساب الحجوم الدورانية بالتكامل

## 1. الدوران حول محور السينات (Ox):
إذا دارت المنطقة المستوية المحددة بمنحنى الدالة $y = f(x)$ ومحور السينات والمستقيمين $x = a$ و $x = b$ دورة كاملة ($360^\circ$) حول محور السينات، فإن حجم المجسم المتولد $V$ هو:
$$V = \pi \int_a^b y^2 dx = \pi \int_a^b [f(x)]^2 dx$$
(طريقة الأقراص الدائرية، حيث مساحة كل مقطع قرص هي $\pi r^2 = \pi y^2$).

## 2. الدوران حول محور الصادات (Oy):
إذا دارت المنطقة المحددة بمنحنى $x = g(y)$ ومحور الصادات بين $y = c$ و $y = d$ دورة كاملة حول محور الصادات، فإن الحجم هو:
$$V = \pi \int_c^d x^2 dy$$

## 3. الحجم الدوراني بين منحنيين:
$$V = \pi \int_a^b [f(x)^2 - g(x)^2] dx \quad (f(x) \ge g(x))$$', 'الحجوم الدورانية, دوران حول محور السينات, دوران حول محور الصادات, طريقة الأقراص, تطبيقات التكامل', 1);

    RAISE NOTICE 'Complete Grade 12 Math ingestion (40 lessons) finished successfully!';
END $MATH12_SEED$;