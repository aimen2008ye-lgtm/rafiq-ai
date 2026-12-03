\encoding UTF8
SELECT g.sort_order as grade, s.code as subject_code, l.id, l.title, u.title as unit_title
FROM lessons l 
JOIN units u ON l.unit_id = u.id 
JOIN parts p ON u.part_id = p.id 
JOIN grade_subjects gs ON p.grade_subject_id = gs.id 
JOIN subjects s ON gs.subject_id = s.id 
JOIN grades g ON gs.grade_id = g.id 
WHERE s.code = 'english'
ORDER BY g.sort_order, p.part_number, l.sort_order, l.id;
