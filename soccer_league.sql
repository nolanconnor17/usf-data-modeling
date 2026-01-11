DROP DATABASE IF EXISTS soccer_league;
CREATE DATABASE soccer_league;
\c soccer_league

CREATE TABLE teams (
  id SERIAL PRIMARY KEY,
  name VARCHAR NOT NULL UNIQUE,
  city VARCHAR
);

CREATE TABLE players (
  id SERIAL PRIMARY KEY,
  name VARCHAR NOT NULL,
  birthday DATE,
  height INTEGER,
  current_team_id INTEGER NOT NULL REFERENCES teams(id)
);

CREATE TABLE referees (
  id SERIAL PRIMARY KEY,
  name VARCHAR NOT NULL UNIQUE
);

CREATE TABLE season (
  id SERIAL PRIMARY KEY,
  start_date DATE NOT NULL,
  end_date DATE NOT NULL,
  CHECK (end_date > start_date)
);

CREATE TABLE matches (
  id SERIAL PRIMARY KEY,
  home_team_id INTEGER NOT NULL REFERENCES teams(id),
  away_team_id INTEGER NOT NULL REFERENCES teams(id),
  location VARCHAR NOT NULL,
  match_date DATE NOT NULL,
  start_time TIME NOT NULL,
  season_id INTEGER NOT NULL REFERENCES season(id),

  head_referee_id INTEGER NOT NULL REFERENCES referees(id),
  assistant_referee_1_id INTEGER REFERENCES referees(id),
  assistant_referee_2_id INTEGER REFERENCES referees(id),

  CHECK (home_team_id <> away_team_id),
  CHECK (
    assistant_referee_1_id IS NULL OR assistant_referee_1_id <> head_referee_id
  ),
  CHECK (
    assistant_referee_2_id IS NULL OR assistant_referee_2_id <> head_referee_id
  ),
  CHECK (
    assistant_referee_1_id IS NULL OR assistant_referee_2_id IS NULL OR assistant_referee_1_id <> assistant_referee_2_id
  )
);

CREATE TABLE goals (
  id SERIAL PRIMARY KEY,
  player_id INTEGER NOT NULL REFERENCES players(id),
  match_id INTEGER NOT NULL REFERENCES matches(id)
);

CREATE INDEX idx_goals_match_id ON goals(match_id);
CREATE INDEX idx_goals_player_id ON goals(player_id);

CREATE TABLE lineups (
  id SERIAL PRIMARY KEY,
  player_id INTEGER NOT NULL REFERENCES players(id),
  match_id INTEGER NOT NULL REFERENCES matches(id),
  team_id INTEGER NOT NULL REFERENCES teams(id),
  UNIQUE (player_id, match_id)
);

CREATE INDEX idx_lineups_match_id ON lineups(match_id);

CREATE TABLE results (
  id SERIAL PRIMARY KEY,
  team_id INTEGER NOT NULL REFERENCES teams(id),
  match_id INTEGER NOT NULL REFERENCES matches(id),
  result VARCHAR NOT NULL,
  CHECK (result IN ('W','L','D')),
  UNIQUE (team_id, match_id)
);

-- -----------------------
-- Sample data
-- -----------------------

INSERT INTO teams (name, city) VALUES
  ('Lions FC', 'Tampa'),
  ('Tigers United', 'Orlando');

INSERT INTO players (name, birthday, height, current_team_id) VALUES
  ('Sam Jordan', '1998-05-10', 180, 1),
  ('Alex Ramos', '1997-08-21', 175, 2),
  ('Chris Lee', '2000-01-15', 182, 1);

INSERT INTO referees (name) VALUES
  ('Taylor Nguyen'),
  ('Jordan Smith'),
  ('Morgan Diaz');

INSERT INTO season (start_date, end_date) VALUES
  ('2025-08-01', '2026-05-31');

INSERT INTO matches (
  home_team_id, away_team_id, location, match_date, start_time, season_id,
  head_referee_id, assistant_referee_1_id, assistant_referee_2_id
) VALUES
  (1, 2, 'Lions Stadium', '2026-01-05', '19:00', 1, 1, 2, 3);

-- Lineups: who played for which team in the match
INSERT INTO lineups (player_id, match_id, team_id) VALUES
  (1, 1, 1),
  (3, 1, 1),
  (2, 1, 2);

-- Goals: track goals by player per match
INSERT INTO goals (player_id, match_id) VALUES
  (1, 1),
  (2, 1);

-- Results: one row per team per match
INSERT INTO results (team_id, match_id, result) VALUES
  (1, 1, 'D'),
  (2, 1, 'D');
