CREATE DATABASE ESportsManagement;
USE ESportsManagement;

DROP database esportsmanagement;

CREATE TABLE Teams (
	team_id VARCHAR(10) PRIMARY KEY,
    team_name VARCHAR(150) NOT NULL,
    team_nation VARCHAR(50) NOT NULL,
    team_owner VARCHAR (50) NULL,
    foundation INT NOT NULL CHECK(foundation > 0)
);

CREATE TABLE Players (
	player_id VARCHAR(10) PRIMARY KEY,
    player_name VARCHAR (50) NOT NULL,
    Nickname VARCHAR(50) NOT NULL,
    player_pos VARCHAR(20) NOT NULL,
    salary DECIMAL(18,2) DEFAULT 0,
    team_id VARCHAR(10),
    CONSTRAINT FK_team_id FOREIGN KEY (team_id) REFERENCES Teams(team_id)
);

CREATE TABLE Matches (
	match_id VARCHAR(10) PRIMARY KEY,
    match_start_time TIME DEFAULT (CURRENT_TIME),
    match_score VARCHAR(6) NOT NULL CHECK(match_score LIKE '%:%'),
	team_id_1 VARCHAR(10),
    team_id_2 VARCHAR(10),
    CONSTRAINT FK_team_id_1 FOREIGN KEY (team_id_1) REFERENCES Teams(team_id),
    CONSTRAINT FK_team_id_2 FOREIGN KEY (team_id_2) REFERENCES Teams(team_id)
);

CREATE TABLE Match_Statistics (
	match_statistic_id VARCHAR(10) PRIMARY KEY,
    kills INT NOT NULL CHECK(kills >= 0),
    deaths INT NOT NULL CHECK(deaths >= 0),
    assists INT NOT NULL CHECK(assists >= 0),
    match_id VARCHAR(10),
    player_id VARCHAR(10),
    CONSTRAINT FK_match_id FOREIGN KEY (match_id) REFERENCES Matches(match_id),
    CONSTRAINT FK_player_id FOREIGN KEY (player_id) REFERENCES Players(player_id)
);

ALTER TABLE Matches 
ADD COLUMN prize DECIMAL(18,2) NOT NULL;

ALTER TABLE Teams
RENAME COLUMN team_nation TO area;

-- DROP TABLE Match_Statistics;
-- DROP TABLE Matches;

INSERT INTO Teams VALUES
('T001', 'MISO TEAM', 'Korea', 'Kim Young Su', 2011),
('T002', 'KING', 'USA', 'Rick', 2008),
('T003', 'BK TEAM', 'Vietnam', 'Trương Hoàng Hữu', 2009),
('T004', 'PHANTOM TEAM', 'Vietnam', 'Hà Văn Tốt', 2008),
('T005', 'CHINA SQUAD', 'China', 'Hao Han', 2015);

INSERT INTO Teams VALUES
('T006', 'BACKING TEAM', 'China', NULL, 2005);

INSERT INTO Players VALUES
('P001', 'Nguyễn Văn A', 'Dragon', 'Jungler', 2000000, 'T003'),
('P002', 'Jackie', 'NotFear', 'Topper', 3500000, 'T002'),
('P003', 'Jue She Yong', 'Raider', 'Jungler', 2000000, 'T001'),
('P004', 'Lê Văn B', 'Stomer', 'Support', 2500000, 'T004'),
('P005', 'Shi Ban Min', 'Jet', 'Midder', 4500000, 'T005');

INSERT INTO Matches VALUES
('MS_001', null, '2:3', 'T004', 'T001', 10000000),
('MS_002', null, '3:3', 'T002', 'T003', 10000000),
('MS_003', null, '4:2', 'T005', 'T004', 10000000),
('MS_004', null, '2:5', 'T003', 'T001', 10000000),
('MS_007', null, '1:3', 'T002', 'T005', 10000000);

INSERT INTO Match_Statistics VALUES
('MST_001', 5, 9, 10, 'MS_007', 'P002'),
('MST_002', 6, 5, 9, 'MS_002', 'P004'),
('MST_003', 4, 10, 3, 'MS_004', 'P003'),
('MST_004', 2, 1, 1, 'MS_001', 'P001'),
('MST_005', 5, 6, 7, 'MS_003', 'P005');

SET SQL_SAFE_UPDATES = 0;
UPDATE Players
SET salary = salary * 1.2
WHERE player_pos = 'Jungler';

DELETE FROM Teams WHERE team_owner IS NULL;

SELECT * FROM Players WHERE salary >= 5000000 AND salary <= 150000000;
SELECT * FROM Matches WHERE match_id = 'MS_007';
SELECT p.Nickname, p.player_pos FROM Players p, Teams t WHERE p.team_id = t.team_id AND t.area = 'Vietnam'; 