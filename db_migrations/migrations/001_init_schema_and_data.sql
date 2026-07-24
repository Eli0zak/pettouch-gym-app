-- ============================================================
-- Eliofit (Pettouch Gym) - Full Monthly Plan + InBody Analysis
-- Generated: 2026-07-24
-- Goal: Muscle gain (Bulking Clean), Target weight: 68.9kg
-- ============================================================

-- ============================================================
-- SECTION 1: ENSURE ALL EXERCISES EXIST
-- ============================================================

INSERT INTO exercises (name, muscle_group, description, video_url) VALUES
  ('Leg Press', 'Legs', 'Machine leg press. Never lock knees.', 'https://www.youtube.com/watch?v=IZxyE5px7oU'),
  ('Lat Pulldown', 'Back', 'Wide grip pulldown to upper chest.', 'https://www.youtube.com/watch?v=CAt0O-s2sM8'),
  ('Chest Press', 'Chest', 'Machine chest press, mid-chest level.', 'https://www.youtube.com/watch?v=vUjs2O7j_0U'),
  ('Seated Row', 'Back', 'Cable row, retract scapula, drive elbows back.', 'https://www.youtube.com/watch?v=R0iB9l9V1y4'),
  ('Shoulder Press Machine', 'Shoulders', 'Machine overhead press, neutral grip, controlled descent.', 'https://www.youtube.com/watch?v=qEwKCR5JCog'),
  ('Plank', 'Core', 'Static hold, neutral spine, core engaged.', 'https://www.youtube.com/watch?v=pSHjTRCQxIw'),
  ('Hyper-extension', 'Back', 'Lower back + glute extension, no hyperextension at top.', NULL),
  ('Crunches', 'Core', 'Standard ab crunches.', NULL),
  ('Pull-ups Narrow', 'Back', 'Close-grip pull-ups for lat thickness.', NULL),
  ('Treadmill HIIT', 'Cardio', '3min: 1min @ 10km/h + 2min @ 5km/h.', NULL),
  ('Lateral Raises', 'Shoulders', 'Light weight, side delt isolation, raise to shoulder level.', NULL),
  ('Bicep Curls', 'Arms', 'Dumbbell curls, controlled tempo, no swinging.', NULL)
ON CONFLICT DO NOTHING;

-- ============================================================
-- SECTION 2: FULL BODY BASELINE ROUTINE (Month 1)
-- Pattern: 3-4 Days/Week, Repeat cycle. Focus: Form + Progressive Overload.
-- ============================================================

INSERT INTO routines (name, created_at)
VALUES ('Full Body Baseline (Month 1)', timezone('utc'::text, now()))
RETURNING id;

-- Link exercises to routine in order. A is "heavy compound focus", B adds isolation.
-- In the app, the user alternates between completing all exercises per session.
INSERT INTO routine_exercises (routine_id, exercise_id, "order")
SELECT 
  r.id AS routine_id,
  e.id AS exercise_id,
  e.rank AS "order"
FROM (VALUES
  ('Leg Press', 1),
  ('Lat Pulldown', 2),
  ('Chest Press', 3),
  ('Seated Row', 4),
  ('Shoulder Press Machine', 5),
  ('Hyper-extension', 6),
  ('Plank', 7),
  ('Crunches', 8),
  ('Pull-ups Narrow', 9),
  ('Treadmill HIIT', 10),
  ('Lateral Raises', 11),
  ('Bicep Curls', 12)
) AS v(name, rank)
JOIN exercises e ON e.name = v.name
JOIN routines r ON r.name = 'Full Body Baseline (Month 1)';

-- ============================================================
-- SECTION 3: INBODY SCAN ANALYSIS & GOALS
-- ============================================================

INSERT INTO inbody_logs (
  weight, 
  muscle_mass, 
  body_fat_mass, 
  body_fat_percentage, 
  water_percentage, 
  visceral_fat_level, 
  bmr, 
  notes, 
  created_at
) VALUES (
  -- Vital Stats
  58.4,   
  28.1,   
  8.2,    
  14.1,   
  36.8,   
  3,      
  1453,   

  -- Comprehensive AI Report
  E'Date: 2026-07-24 | Age: 23 | Height: 177cm.

Analysis:
- Weight 58.4kg is BELOW the normal range (58.6-79.3kg).
- Muscle Mass (SMM) 28.1kg is acceptable but has room for growth.
- Body Fat 14.1% is lean and healthy (ideal range).
- Protein 10.0kg is at the lower limit. Increase protein intake immediately.
- Visceral Fat Level 3 is excellent.
BMR 1453 is below target range (1335-1549 lower bound hit).

InBody Score: 69 (Good, but not optimal).

Goal:
- Target Weight: 68.9kg (+10.5kg total).
- Target Muscle Gain: +8.4kg lean mass.
- Strategy: Clean Bulk (surplus +300 to +500 kcal/day).
- Priority: Protein intake >1.6g/kg/day => ~95g+ minimum daily.

Training Plan (Month 1):
- Routine: Full Body Baseline, 3-4 days/week.
- Exercises: Leg Press, Lat Pulldown, Chest Press, Seated Row, Shoulder Press, Plank, Hyper-extension, Crunches, Pull-ups, Treadmill HIIT, Lateral Raises, Bicep Curls.
- Volume: 3 sets x 12 reps each (except abs/cardio).
- Progressive Overload: Increase weight every 1-2 weeks when form is perfect.

Tracking Metrics:
- Weight target progression: 58.4 -> 61.0 -> 63.5 -> 66.0 -> 68.9kg (by end of Month 4).
- Muscle Mass target progression: 28.1 -> 29.5 -> 31.0 -> 33.0 -> 36.5kg.
- Re-scan every 4 weeks to verify lean mass gain vs fat gain.',

  '2026-07-24'
);
