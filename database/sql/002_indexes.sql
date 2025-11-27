-- Helpful indexes for Tic Tac Toe schema

USE myapp;

-- Rooms: lookup by code
CREATE INDEX IF NOT EXISTS idx_rooms_code ON rooms (code);

-- Moves: lookup by room and player
CREATE INDEX IF NOT EXISTS idx_moves_room ON moves (room_id);
CREATE INDEX IF NOT EXISTS idx_moves_player ON moves (player_id);

-- Players: optional index on name for quick search
CREATE INDEX IF NOT EXISTS idx_players_name ON players (name);
