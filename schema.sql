-- schema.sql
-- Schema Design Assignment
--
-- Scenario chosen: Sports League
--
-- Instructions:
--   1. Write \c to connect to your database.
--   2. Write DROP TABLE IF EXISTS statements in reverse dependency order.
--   3. Write CREATE TABLE statements in dependency order (parent tables first).
--      Use REFERENCES other_table(other_table_id) for every foreign key.
--      Use UNIQUE (col1, col2) on your association table's two foreign key columns.
--   4. Seed each table with at least 3 rows of realistic data.
--   5. Run: psql -f schema.sql  (Mac) or  sudo -u postgres psql -f schema.sql  (WSL)
--      Run it a second time to confirm it runs cleanly.

-- ============================================================
-- Step 1: Connect to your database
-- ============================================================
\c Sports_League_db


-- ============================================================
-- Step 2: Drop tables in reverse dependency order
-- (most dependent first, so foreign key constraints aren't violated)
-- ============================================================
DROP TABLE IF EXISTS league_games;
DROP TABLE IF EXISTS games;
DROP TABLE IF EXISTS team_players;
DROP TABLE IF EXISTS leagues;
DROP TABLE IF EXISTS teams;
DROP TABLE IF EXISTS players;


-- ============================================================
-- Step 3: Create tables in dependency order
-- (parent tables first, then tables that reference them)
-- ============================================================

-- Parent tables
 CREATE TABLE players (
    player_id SERIAL  PRIMARY KEY,
    player_name TEXT    NOT NULL
);

CREATE TABLE teams (
    team_id SERIAL PRIMARY KEY,
    team_name TEXT NOT NULL
);

CREATE TABLE leagues (
    league_id SERIAL PRIMARY KEY,
    league_name TEXT NOT NULL
);

-- Join/ Child tables
CREATE TABLE team_players (
    team_id INTEGER REFERENCES teams(team_id),
    player_id INTEGER REFERENCES players(player_id),
    PRIMARY KEY (team_id, player_id)
);

CREATE TABLE games (
    game_id SERIAL PRIMARY KEY,
    game_name TEXT NOT NULL,
    home_team_id INTEGER REFERENCES teams(team_id),
    away_team_id INTEGER REFERENCES teams(team_id)
);

CREATE TABLE league_games (
    league_id INTEGER REFERENCES leagues(league_id),
    game_id INTEGER REFERENCES games(game_id),
    PRIMARY KEY (league_id, game_id)
);


-- ============================================================
-- Step 4: Seed each table with at least 3 rows
-- ============================================================
INSERT INTO players (player_name) VALUES
('Pedri'),
('Lamine Yamal'),
('Mbappe'),
('Bellingham');

INSERT INTO teams (team_name) VALUES
('FC Barcelona'), ('Real Madrid CF');

INSERT INTO team_players (team_id, player_id) VALUES
(1, 1), -- Pedri -> Barcelona
(1, 2), -- Lamine Yamal -> Barcelona
(2, 3), -- Mbappe -> Real Madrid
(2, 4); -- Bellingham -> Real Madrid

INSERT INTO games (game_name, home_team_id, away_team_id) VALUES
('Matchday 1', 1, 2);

INSERT INTO leagues (league_name) VALUES 
('La Liga'),
('Premier League');

INSERT INTO league_games (league_id, game_id) VALUES
(1, 1); -- Matchday 1 is in La Liga