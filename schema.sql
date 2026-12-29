CREATE DATABASE IF NOT EXISTS tft;
use tft;

CREATE TABLE ranker
(
    puuid         VARCHAR(100) PRIMARY KEY,
    game_name     VARCHAR(64),
    tag_line      VARCHAR(16),
    tier          VARCHAR(16) NOT NULL,
    league_points INT         NOT NULL,
    wins          INT         NOT NULL,
    losses        INT         NOT NULL,
    updated_at    DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);
CREATE INDEX idx_ranker_league_pints ON ranker (league_points);

CREATE TABLE tft_match
(
    id            BIGINT PRIMARY KEY AUTO_INCREMENT,
    riot_match_id VARCHAR(32) UNIQUE,
    patch         VARCHAR(10) NOT NULL,
    played_at     DATETIME    NOT NULL
);
CREATE INDEX idx_tft_match_patch ON tft_match (patch);

CREATE TABLE board
(
    id         BIGINT PRIMARY KEY AUTO_INCREMENT,
    match_id   BIGINT,
    placement  TINYINT  NOT NULL,
    last_round SMALLINT NOT NULL,
    CONSTRAINT fk_board_match FOREIGN KEY (match_id) REFERENCES tft_match (id) ON DELETE CASCADE
);

CREATE TABLE board_unit
(
    id          BIGINT PRIMARY KEY AUTO_INCREMENT,
    board_id    BIGINT,
    champion_id VARCHAR(64) NOT NULL,
    star        TINYINT     NOT NULL,
    CONSTRAINT fk_board_unit_board FOREIGN KEY (board_id) REFERENCES board (id) ON DELETE CASCADE
);
CREATE INDEX idx_board_unit_champion_id ON board_unit (champion_id);

CREATE TABLE board_unit_item
(
    board_unit_id BIGINT      NOT NULL,
    slot          TINYINT     NOT NULL,
    item_id       VARCHAR(64) NOT NULL,
    CONSTRAINT pk_board_unit_slot PRIMARY KEY (board_unit_id, slot),
    CONSTRAINT fk_board_unit_id FOREIGN KEY (board_unit_id) REFERENCES board_unit(id) ON DELETE CASCADE
);

CREATE TABLE champion
(
    id VARCHAR(64) PRIMARY KEY,
    name VARCHAR(64),
    cost TINYINT
);

CREATE TABLE item
(
    id VARCHAR(64) PRIMARY KEY,
    name VARCHAR(64)
)