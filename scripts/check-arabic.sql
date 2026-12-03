\encoding UTF8

SELECT
    content LIKE '%الدرس%' AS has_lesson_word,
    content LIKE '%المجموعة%' AS has_group_word,
    content LIKE '%طريقة السرد%' AS has_sard_method,
    content LIKE '%الفكرة الأساسية%' AS has_intro,
    length(content) AS content_length
FROM lessons
WHERE id = 1;