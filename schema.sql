-- ============================================================
-- Eliofit (Pettouch Gym) Complete Supabase Database Schema
-- ============================================================

-- 1. Exercises Table (تمارين الجيم)
CREATE TABLE IF NOT EXISTS exercises (
  id SERIAL PRIMARY KEY,
  name TEXT NOT NULL,
  muscle_group TEXT DEFAULT 'Other',
  description TEXT,
  video_url TEXT,
  icon TEXT
);

-- التعديل الآمن في حالة وجود الجدول سابقاً بدون هذه الأعمدة:
ALTER TABLE exercises ADD COLUMN IF NOT EXISTS muscle_group TEXT DEFAULT 'Other';
ALTER TABLE exercises ADD COLUMN IF NOT EXISTS description TEXT;
ALTER TABLE exercises ADD COLUMN IF NOT EXISTS video_url TEXT;
ALTER TABLE exercises ADD COLUMN IF NOT EXISTS icon TEXT;

-- 2. Daily Workout Logs (سجل التمارين اليومي)
CREATE TABLE IF NOT EXISTS daily_logs (
  id SERIAL PRIMARY KEY,
  exercise_id INT REFERENCES exercises(id) ON DELETE CASCADE,
  weight FLOAT NOT NULL,
  sets INT NOT NULL DEFAULT 3,
  reps INT NOT NULL DEFAULT 10,
  notes TEXT,
  created_at TIMESTAMP WITH TIME ZONE DEFAULT timezone('utc'::text, now())
);

-- 3. Routines & Routine Exercises (البرامج والروتينات التدريبية)
CREATE TABLE IF NOT EXISTS routines (
  id SERIAL PRIMARY KEY,
  name TEXT NOT NULL,
  created_at TIMESTAMP WITH TIME ZONE DEFAULT timezone('utc'::text, now())
);

CREATE TABLE IF NOT EXISTS routine_exercises (
  id SERIAL PRIMARY KEY,
  routine_id INT REFERENCES routines(id) ON DELETE CASCADE,
  exercise_id INT REFERENCES exercises(id) ON DELETE CASCADE,
  "order" INT NOT NULL DEFAULT 0
);

-- 4. InBody & Weekly Weight Logs (جدول الوزن الأسبوعي والإنبودي)
-- يمكن للـ AI إضافة وتعديل البيانات هنا مباشرة
CREATE TABLE IF NOT EXISTS inbody_logs (
  id SERIAL PRIMARY KEY,
  weight FLOAT NOT NULL,                  -- الوزن الكلي (kg/lb)
  muscle_mass FLOAT,                      -- الكتلة العضلية (SMM)
  body_fat_mass FLOAT,                    -- كتلة الدهون
  body_fat_percentage FLOAT,              -- نسبة الدهون (%)
  water_percentage FLOAT,                 -- نسبة الماء (%)
  visceral_fat_level INT,                 -- مستوى الدهون الحشوية
  bmr INT,                                -- معدل الحرق اليومي (BMR)
  notes TEXT,                             -- ملاحظات الـ AI أو التقرير
  created_at TIMESTAMP WITH TIME ZONE DEFAULT timezone('utc'::text, now())
);

-- Index for fast sorting by date
CREATE INDEX IF NOT EXISTS idx_inbody_logs_created_at ON inbody_logs(created_at DESC);
CREATE INDEX IF NOT EXISTS idx_daily_logs_created_at ON daily_logs(created_at DESC);

-- Seed Starter Exercises
INSERT INTO exercises (name, muscle_group, description) VALUES
  ('Bench Press', 'Chest', 'Barbell chest press'),
  ('Incline Dumbbell Press', 'Chest', 'Upper chest focus'),
  ('Pull-Ups', 'Back', 'Bodyweight back builder'),
  ('Barbell Row', 'Back', 'Heavy back movement'),
  ('Squats', 'Legs', 'King of leg exercises'),
  ('Leg Press', 'Legs', 'Machine leg press'),
  ('Overhead Press', 'Shoulders', 'Standing shoulder press'),
  ('Lateral Raises', 'Shoulders', 'Side delt isolation'),
  ('Bicep Curls', 'Arms', 'Standing dumbbell curl'),
  ('Tricep Pushdown', 'Arms', 'Cable tricep work'),
  ('Plank', 'Core', 'Static core hold'),
  ('Leg Raises', 'Core', 'Lower abs focus')
ON CONFLICT DO NOTHING;
