-- 04_seed.sql
\connect app_db;

INSERT INTO measurements (measured_on, num, name, value) VALUES
  ('2025-12-01', 1, 'alpha',  12.345),
  ('2025-12-01', 2, 'beta',   67.890),
  ('2025-12-02', 1, 'alpha',  23.456),
  ('2025-12-02', 2, 'beta',   78.901),
  ('2025-12-03', 3, 'gamma', 100.000)
ON CONFLICT (measured_on, num, name)
DO UPDATE SET value = EXCLUDED.value;
