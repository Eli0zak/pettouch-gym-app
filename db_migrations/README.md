# Eliofit Database Migrations

This folder contains SQL migration scripts for the Eliofit (Pettouch Gym) Supabase database.

## Files

| File | Description |
| :--- | :--- |
| `001_init_schema_and_data.sql` | Creates tables + inserts exercises, routines, InBody analysis, and today's workout |
| `002_session_2026-07-24.sql` | Backup of the first workout session logged for Zoz (2026-07-24) |

## Usage

Run these in Supabase SQL Editor:
```sql
\i '001_init_schema_and_data.sql';
```

## Tables Created

- `exercises` - Exercise library with video URLs
- `routines` - Workout routines/programs
- `routine_exercises` - Links exercises to routines with order
- `daily_logs` - Workout session logs
- `inbody_logs` - InBody scan data + AI analysis
