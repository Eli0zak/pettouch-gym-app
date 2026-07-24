-- ============================================================
-- Eliofit (Pettouch Gym) - Insert Today's Session (2026-07-24)
-- ============================================================

-- Step 1: Insert missing exercises from today's session if they don't exist

INSERT INTO exercises (name, muscle_group, description) VALUES
  ('Seated Row', 'Back', 'Cable back row for width and thickness'),
  ('Shoulder Press Machine', 'Shoulders', 'Machine shoulder press'),
  ('Hyper-extension', 'Back', 'Lower back and glute extension'),
  ('Crunches', 'Core', 'Abdominal crunches'),
  ('Pull-ups Narrow', 'Back', 'Close grip pull-ups'),
  ('Treadmill HIIT', 'Cardio', 'High intensity interval treadmill')
ON CONFLICT DO NOTHING;

-- Step 2: Insert today's workout log
-- Note: exercise_ids 1-based on seed order. Best to use subqueries for safety.

INSERT INTO daily_logs (exercise_id, weight, sets, reps, notes, created_at)
VALUES
  ( (SELECT id FROM exercises WHERE name = 'Leg Press' LIMIT 1),            10.0,  3, 12, '5kg plate per side + machine weight', '2026-07-24' ),
  ( (SELECT id FROM exercises WHERE name = 'Seated Row' LIMIT 1),           20.0,  2, 12, 'First 2 sets @ 20kg',                 '2026-07-24' ),
  ( (SELECT id FROM exercises WHERE name = 'Seated Row' LIMIT 1),           26.0,  1, 12, 'Third set @ 26kg (PR attempt)',       '2026-07-24' ),
  ( (SELECT id FROM exercises WHERE name = 'Shoulder Press Machine' LIMIT 1), 10.0,3, 12, '5kg plate per side + machine',       '2026-07-24' ),
  ( (SELECT id FROM exercises WHERE name = 'Hyper-extension' LIMIT 1),       0.0, 3, 12, 'Bodyweight, controlled tempo',        '2026-07-24' ),
  ( (SELECT id FROM exercises WHERE name = 'Crunches' LIMIT 1),             0.0, 1, 50, '50 reps continuous',                   '2026-07-24' ),
  ( (SELECT id FROM exercises WHERE name = 'Pull-ups Narrow' LIMIT 1),       0.0, 1,  5, 'Close grip, bodyweight',               '2026-07-24' ),
  ( (SELECT id FROM exercises WHERE name = 'Treadmill HIIT' LIMIT 1),       0.0, 0,  0, '3min: 1min @ 10km/h + 2min @ 5km/h', '2026-07-24' );

-- Step 3: Insert InBody scan data
-- Source: InBody CSV scan (2026-07-24)

INSERT INTO inbody_logs (
  weight, muscle_mass, body_fat_mass, body_fat_percentage, water_percentage, visceral_fat_level, bmr, notes, created_at
) VALUES (
  58.4,   -- Total Weight (kg)
  28.1,   -- SMM (kg)
  8.2,    -- Body Fat Mass (kg)
  14.1,   -- PBF (%)
  36.8,   -- TBW (%)
  3,      -- Visceral Fat Level (1-20)
  1453,   -- BMR (kcal)
  'Full Body Baseline + InBody scan. Goal: muscle gain. Weight below normal (target: 68.9kg). Low protein/increase calories needed.',
  '2026-07-24'
);
