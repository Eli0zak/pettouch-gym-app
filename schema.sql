-- Exercises table
CREATE TABLE IF NOT EXISTS exercises (
  id SERIAL PRIMARY KEY,
  name TEXT NOT NULL,
  muscle_group TEXT DEFAULT 'Other',
  description TEXT,
  video_url TEXT,
  icon TEXT
);

-- Workout logs table
CREATE TABLE IF NOT EXISTS daily_logs (
  id SERIAL PRIMARY KEY,
  exercise_id INT REFERENCES exercises(id),
  weight FLOAT NOT NULL,
  sets INT NOT NULL DEFAULT 3,
  reps INT NOT NULL DEFAULT 10,
  notes TEXT,
  created_at TIMESTAMP WITH TIME ZONE DEFAULT timezone('utc'::text, now())
);

-- Routines table
CREATE TABLE IF NOT EXISTS routines (
  id SERIAL PRIMARY KEY,
  name TEXT NOT NULL,
  created_at TIMESTAMP WITH TIME ZONE DEFAULT timezone('utc'::text, now())
);

CREATE TABLE IF NOT EXISTS routine_exercises (
  id SERIAL PRIMARY KEY,
  routine_id INT REFERENCES routines(id) ON DELETE CASCADE,
  exercise_id INT REFERENCES exercises(id),
  "order" INT NOT NULL DEFAULT 0
);

-- Seed sample exercises (Full Body starter)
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
