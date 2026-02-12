-- ============================================================
-- Antigravitey — PostgreSQL Schema
-- Run this in Supabase SQL Editor to create all tables.
-- ============================================================

-- ==================== TEAMS ====================
CREATE TABLE IF NOT EXISTS teams (
  id          UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  name        TEXT NOT NULL,
  club_code   TEXT,
  league      TEXT,
  season      TEXT,
  logo_url    TEXT,
  created_at  TIMESTAMPTZ DEFAULT now(),
  updated_at  TIMESTAMPTZ DEFAULT now()
);

-- ==================== PLAYERS ====================
CREATE TABLE IF NOT EXISTS players (
  id          UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  team_id     UUID REFERENCES teams(id) ON DELETE CASCADE,
  first_name  TEXT NOT NULL,
  last_name   TEXT NOT NULL,
  jersey_no   INT,
  position    TEXT CHECK (position IN (
                'GK','LW','LB','CB','RB','RW','PV'
              )),
  hand        TEXT CHECK (hand IN ('L','R','BOTH')),
  nuliga_id   TEXT,
  photo_url   TEXT,
  created_at  TIMESTAMPTZ DEFAULT now(),
  updated_at  TIMESTAMPTZ DEFAULT now()
);

-- ==================== MATCHES ====================
CREATE TABLE IF NOT EXISTS matches (
  id           UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  home_team_id UUID REFERENCES teams(id),
  away_team_id UUID REFERENCES teams(id),
  match_date   TIMESTAMPTZ NOT NULL,
  venue        TEXT,
  home_score   INT DEFAULT 0,
  away_score   INT DEFAULT 0,
  half         INT DEFAULT 1 CHECK (half IN (1, 2)),
  status       TEXT DEFAULT 'scheduled'
                 CHECK (status IN ('scheduled','live','completed')),
  nuliga_match_id TEXT,
  source       TEXT CHECK (source IN ('manual','nuliga','ics')),
  created_at   TIMESTAMPTZ DEFAULT now(),
  updated_at   TIMESTAMPTZ DEFAULT now()
);

-- ==================== EVENT SHOTS ====================
CREATE TABLE IF NOT EXISTS event_shots (
  id              UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  match_id        UUID NOT NULL REFERENCES matches(id) ON DELETE CASCADE,
  
  -- Defensive Pivot: shooter ↔ goalkeeper
  shooter_id      UUID NOT NULL REFERENCES players(id),
  goalkeeper_id   UUID REFERENCES players(id),
  
  -- Spatial data
  origin_x        REAL NOT NULL,
  origin_y        REAL NOT NULL,
  target_col      INT NOT NULL CHECK (target_col BETWEEN 0 AND 2),
  target_row      INT NOT NULL CHECK (target_row BETWEEN 0 AND 2),
  
  -- Context
  result          TEXT NOT NULL CHECK (result IN ('goal','save','miss','post','block')),
  shot_type       TEXT CHECK (shot_type IN (
                    'standing','jump','spin','hip','penalty','fast_break','counter'
                  )),
  game_time_sec   INT,
  half            INT CHECK (half IN (1, 2)),
  is_fast_break   BOOLEAN DEFAULT FALSE,
  
  -- Sync metadata  
  synced          BOOLEAN DEFAULT FALSE,
  created_at      TIMESTAMPTZ DEFAULT now()
);

-- ==================== INDEXES ====================
CREATE INDEX IF NOT EXISTS idx_shots_match     ON event_shots(match_id);
CREATE INDEX IF NOT EXISTS idx_shots_shooter   ON event_shots(shooter_id);
CREATE INDEX IF NOT EXISTS idx_shots_keeper    ON event_shots(goalkeeper_id);
CREATE INDEX IF NOT EXISTS idx_shots_origin    ON event_shots(origin_x, origin_y);
CREATE INDEX IF NOT EXISTS idx_shots_target    ON event_shots(target_col, target_row);
CREATE INDEX IF NOT EXISTS idx_players_team    ON players(team_id);

-- ==================== RLS POLICIES (basic) ====================
ALTER TABLE teams ENABLE ROW LEVEL SECURITY;
ALTER TABLE players ENABLE ROW LEVEL SECURITY;
ALTER TABLE matches ENABLE ROW LEVEL SECURITY;
ALTER TABLE event_shots ENABLE ROW LEVEL SECURITY;

-- Allow all authenticated users to read/write (refine later per-team).
CREATE POLICY "Allow authenticated access" ON teams
  FOR ALL USING (auth.role() = 'authenticated');
CREATE POLICY "Allow authenticated access" ON players
  FOR ALL USING (auth.role() = 'authenticated');
CREATE POLICY "Allow authenticated access" ON matches
  FOR ALL USING (auth.role() = 'authenticated');
CREATE POLICY "Allow authenticated access" ON event_shots
  FOR ALL USING (auth.role() = 'authenticated');
