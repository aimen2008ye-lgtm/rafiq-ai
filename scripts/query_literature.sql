\encoding UTF8
SELECT g.sort_order as grade, s.code as subject_code, l.id, l.title, u.title as unit_title
FROM lessons l 
JOIN units u ON l.unit_id = u.id 
JOIN parts p ON u.part_id = p.id 
JOIN grade_subjects gs ON p.grade_subject_id = gs.id 
JOIN subjects s ON gs.subject_id = s.id 
JOIN grades g ON gs.grade_id = g.id 
WHERE s.code IN ('nosos', 'reading') OR (g.sort_order = 9 AND s.code = 'arabic' AND (l.title LIKE '%نصوص%' OR l.title LIKE '%شعري%' OR l.title LIKE '%عباد%'))
ORDER BY g.sort_order, s.code, l.sort_order, l.id;
