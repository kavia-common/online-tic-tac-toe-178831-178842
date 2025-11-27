-- Initial schema for Tic Tac Toe application (MySQL)

-- Create database if it doesn't exist and use it
CREATE DATABASE IF NOT EXISTS myapp;
USE myapp;

-- Players table
CREATE TABLE IF NOT EXISTS players (
  id BIGINT AUTO_INCREMENT PRIMARY KEY,
  name VARCHAR(64) NOT NULL,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB;

-- Rooms table
CREATE TABLE IF NOT EXISTS rooms (
  id BIGINT AUTO_INCREMENT PRIMARY KEY,
  code VARCHAR(16) NOT NULL UNIQUE,
  status ENUM('waiting','in_progress','finished') NOT NULL DEFAULT 'waiting',
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  player_x_id BIGINT NULL,
  player_o_id BIGINT NULL,
  next_player ENUM('X','O') DEFAULT 'X',
  winner ENUM('X','O','draw') NULL,
  CONSTRAINT fk_rooms_player_x FOREIGN KEY (player_x_id) REFERENCES players(id),
  CONSTRAINT fk_rooms_player_o FOREIGN KEY (player_o_id) REFERENCES players(id)
) ENGINE=InnoDB;

-- Moves table
CREATE TABLE IF NOT EXISTS moves (
  id BIGINT AUTO_INCREMENT PRIMARY KEY,
  room_id BIGINT NOT NULL,
  player_id BIGINT NOT NULL,
  symbol ENUM('X','O') NOT NULL,
  cell TINYINT NOT NULL,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  CONSTRAINT uq_room_cell UNIQUE KEY uq_room_cell (room_id, cell),
  CONSTRAINT fk_moves_room FOREIGN KEY (room_id) REFERENCES rooms(id),
  CONSTRAINT fk_moves_player FOREIGN KEY (player_id) REFERENCES players(id)
) ENGINE=InnoDB;

-- Results table
CREATE TABLE IF NOT EXISTS results (
  id BIGINT AUTO_INCREMENT PRIMARY KEY,
  room_id BIGINT NOT NULL UNIQUE,
  winner ENUM('X','O','draw') NOT NULL,
  finished_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  move_count INT NOT NULL,
  CONSTRAINT fk_results_room FOREIGN KEY (room_id) REFERENCES rooms(id)
) ENGINE=InnoDB;
