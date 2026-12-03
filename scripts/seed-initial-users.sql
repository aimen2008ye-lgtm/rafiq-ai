\encoding UTF8

INSERT INTO users (username, full_name, password_hash, role, grade_id)
VALUES 
  ('admin', 'مدير المنصة - رفيق AI', 'dc6915620480ad0c19b6d7200f546152:52cc6b143ca94fd7b8d202df757f8b4904f669698bd6f4e993beb7e394127170c9d2604b16b74442872a9ad40bccc503ccf112e2261b9ac920dee59e8ee7c9c4', 'admin', 12),
  ('student', 'طالب يمني متفوق', '4e73959ed029586e3f761b01a8816b20:f6d58bb1ced3a6aefaa13d94df09d04b74a2f022da6739eeb25d969586de4f6241869fab49c5f9d7c010b3ddb407865ff2c2923d272396c9e8112fe7d419e149', 'student', 9)
ON CONFLICT (username) DO UPDATE 
SET password_hash = EXCLUDED.password_hash, role = EXCLUDED.role;

UPDATE lessons SET is_published = true WHERE id = 1;
