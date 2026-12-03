
\encoding UTF8

BEGIN;

-- ==========================================
-- 1. أقسام الشرح التعليمي
-- ==========================================

WITH target AS (
    SELECT l.id
    FROM lessons l
    JOIN units u ON u.id = l.unit_id
    JOIN parts p ON p.id = u.part_id
    JOIN grade_subjects gs ON gs.id = p.grade_subject_id
    JOIN grades g ON g.id = gs.grade_id
    JOIN subjects s ON s.id = gs.subject_id
    WHERE g.sort_order = 9
      AND s.code = 'math'
      AND p.part_number = 1
      AND u.sort_order = 1
      AND l.sort_order = 1
)
INSERT INTO lesson_sections
    (lesson_id, section_type, title, content, sort_order, is_published)
SELECT
    target.id, v.section_type, v.title, v.content, v.sort_order, false
FROM target
CROSS JOIN (
    VALUES
    (
        1,
        'introduction',
        'تمهيد الدرس',
        'يمكن التعبير عن المجموعة بأكثر من طريقة. يعرض الدرس مثالًا للمقارنة بين طريقة السرد وطريقة الكتابة بالصفة المميزة: س = {٢، ٤، ٦}، ومجموعة الأعداد الفردية الأكبر من ٢ والأصغر من ٨.',
        1
    ),
    (
        2,
        'explanation',
        'طريقة السرد',
        'هي كتابة عناصر المجموعة واحدًا بعد الآخر داخل قوسين معقوفين، مع الفصل بينها بالفواصل. مثال: س = {٢، ٤، ٦}. في هذه الطريقة نذكر عناصر المجموعة نفسها.',
        2
    ),
    (
        3,
        'explanation',
        'الكتابة بالصفة المميزة',
        'هي وصف الخاصية المشتركة التي تميز عناصر المجموعة بدلًا من سرد جميع عناصرها. ويمكن التعبير عن هذه الصفة بأسلوب لفظي أو بأسلوب رمزي.',
        3
    ),
    (
        4,
        'explanation',
        'الأسلوب اللفظي والأسلوب الرمزي',
        'في الأسلوب اللفظي نصف المجموعة بالكلمات، مثل: مجموعة الأعداد الفردية الأكبر من ٢ والأصغر من ٨. وفي الأسلوب الرمزي نستخدم رمزًا للعنصر ونذكر الخاصية التي يجب أن تتحقق فيه، مثل: س = {أ : أ عدد زوجي، ١ < أ < ٧}. والرمز (:) يُقرأ حيث.',
        4
    ),
    (
        5,
        'summary',
        'خلاصة الدرس',
        'طريقة السرد تعني كتابة عناصر المجموعة نفسها. أما الصفة المميزة فتعني وصف الخاصية المشتركة لعناصرها. ويمكن كتابة الصفة المميزة لفظيًا أو رمزيًا.',
        5
    )
) AS v(sort_order, section_type, title, content)
ON CONFLICT (lesson_id, sort_order) DO NOTHING;


-- ==========================================
-- 2. الأمثلة المحلولة
-- ==========================================

WITH target AS (
    SELECT l.id
    FROM lessons l
    JOIN units u ON u.id = l.unit_id
    JOIN parts p ON p.id = u.part_id
    JOIN grade_subjects gs ON gs.id = p.grade_subject_id
    JOIN grades g ON g.id = gs.grade_id
    JOIN subjects s ON s.id = gs.subject_id
    WHERE g.sort_order = 9
      AND s.code = 'math'
      AND p.part_number = 1
      AND u.sort_order = 1
      AND l.sort_order = 1
)
INSERT INTO lesson_examples
    (lesson_id, title, problem, solution, explanation,
     difficulty, sort_order, is_published)
SELECT
    target.id,
    v.title,
    v.problem,
    v.solution,
    v.explanation,
    v.difficulty,
    v.sort_order,
    false
FROM target
CROSS JOIN (
    VALUES
    (
        'كتابة مجموعة الأعداد الزوجية بالصفة المميزة',
        'اكتب المجموعة التي عناصرها الأعداد الزوجية المحصورة بين ١ و٧ بالصفة المميزة.',
        'س = {أ : أ عدد زوجي، ١ < أ < ٧}',
        'الأعداد الزوجية التي تحقق الشرط هي ٢ و٤ و٦، ولذلك تمثل العبارة المجموعة نفسها بطريقة الصفة المميزة.',
        'easy',
        1
    ),
    (
        'كتابة مجموعة الأعداد الفردية بالصفة المميزة',
        'اكتب مجموعة الأعداد الفردية الأكبر من ٢ والأصغر من ٨ بالصفة المميزة.',
        'ص = {ب : ب عدد فردي، ٢ < ب < ٨}',
        'الأعداد الفردية التي تحقق الشرط هي ٣ و٥ و٧.',
        'easy',
        2
    ),
    (
        'تمثيل الحروف الهجائية',
        'إذا كانت س مجموعة الحروف الهجائية العربية، فاكتبها بالصفة المميزة رمزيًا.',
        'س = {أ : أ أحد الحروف الهجائية العربية}',
        'استخدمنا الرمز أ لتمثيل العنصر، ثم حددنا الخاصية التي تميز عناصر المجموعة، وهي أن العنصر أحد الحروف الهجائية العربية.',
        'medium',
        3
    )
) AS v(title, problem, solution, explanation, difficulty, sort_order)
ON CONFLICT (lesson_id, sort_order) DO NOTHING;


-- ==========================================
-- 3. التدريبات والأسئلة
-- ==========================================

WITH target AS (
    SELECT l.id
    FROM lessons l
    JOIN units u ON u.id = l.unit_id
    JOIN parts p ON p.id = u.part_id
    JOIN grade_subjects gs ON gs.id = p.grade_subject_id
    JOIN grades g ON g.id = gs.grade_id
    JOIN subjects s ON s.id = gs.subject_id
    WHERE g.sort_order = 9
      AND s.code = 'math'
      AND p.part_number = 1
      AND u.sort_order = 1
      AND l.sort_order = 1
)
INSERT INTO lesson_exercises
    (lesson_id, question_type, question, choices, correct_answer,
     explanation, difficulty, sort_order, is_active)
SELECT
    target.id,
    'short_answer',
    v.question,
    NULL,
    to_jsonb(v.correct_answer::text),
    v.explanation,
    v.difficulty,
    v.sort_order,
    false
FROM target
CROSS JOIN (
    VALUES
    (
        'اكتب المجموعة {١١، ١٣، ١٥، ١٧، ١٩} بالصفة المميزة رمزيًا.',
        '{أ : أ عدد فردي، ١٠ < أ < ٢٠}',
        'عناصر المجموعة أعداد فردية أكبر من ١٠ وأصغر من ٢٠.',
        'easy',
        1
    ),
    (
        'اكتب المجموعة {١٠، ١١، ١٢، ١٣، ١٤} بالصفة المميزة رمزيًا.',
        '{أ : أ عدد صحيح، ٩ < أ < ١٥}',
        'الأعداد الصحيحة المحصورة بين ٩ و١٥ هي ١٠ و١١ و١٢ و١٣ و١٤.',
        'medium',
        2
    ),
    (
        'اكتب بطريقة السرد مجموعة الأعداد الفردية التي تقع بين ١٦ و٢٦.',
        '{١٧، ١٩، ٢١، ٢٣، ٢٥}',
        'الأعداد الفردية الأكبر من ١٦ والأصغر من ٢٦ هي ١٧ و١٩ و٢١ و٢٣ و٢٥.',
        'medium',
        3
    )
) AS v(question, correct_answer, explanation, difficulty, sort_order)
ON CONFLICT (lesson_id, sort_order) DO NOTHING;

COMMIT;
