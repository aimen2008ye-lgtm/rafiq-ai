SELECT json_object_agg(
    g.sort_order || '_' || s.code,
    parts_data
)
FROM grades g
JOIN grade_subjects gs ON gs.grade_id = g.id
JOIN subjects s ON s.id = gs.subject_id
CROSS JOIN LATERAL (
    SELECT json_object_agg(
        'part-' || p.part_number,
        units_data
    ) as parts_data
    FROM parts p
    CROSS JOIN LATERAL (
        SELECT json_agg(json_build_object(
            'id', u.id,
            'num', u.sort_order::text,
            'label', 'الوحدة ' || u.sort_order,
            'title', u.title
        ) ORDER BY u.sort_order) as units_data
        FROM units u
        WHERE u.part_id = p.id
    ) u_agg
    WHERE p.grade_subject_id = gs.id AND units_data IS NOT NULL
) p_agg
WHERE parts_data IS NOT NULL;
