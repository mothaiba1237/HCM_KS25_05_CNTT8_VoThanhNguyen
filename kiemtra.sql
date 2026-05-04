CREATE DATABASE ESportsManagement;
USE ESportsManagement;

CREATE TABLE team(
	team_id VARCHAR(10) PRIMARY KEY,
    team_name VARCHAR(255) NOT NULL,
    quoc_gia VARCHAR(255) NOT NULL UNIQUE,
    team_owner VARCHAR(255),
    team_yoe INT NOT NULL
);

CREATE TABLE player(
	player_id VARCHAR(10) PRIMARY KEY,
    fullname VARCHAR(255) NOT NULL,
    nickname VARCHAR(255) NOT NULL,
    player_index VARCHAR(255) NOT NULL,
    salary DECIMAL(15, 2),
    team_id VARCHAR(10),
    CONSTRAINT FOREIGN KEY (team_id) REFERENCES team(team_id)
);

CREATE TABLE mmatch(
	match_id VARCHAR(10) PRIMARY KEY,
    start_time DATE ,
	result VARCHAR(100) NOT NULL
);

CREATE TABLE match_statistic(
	kills INT NOT NULL,
    deaths INT NOT NULL,
    assists INT NOT NULL,
    match_id VARCHAR(10),
    player_id VARCHAR(10),
    CONSTRAINT FOREIGN KEY (match_id) REFERENCES mmatch(match_id),
    CONSTRAINT FOREIGN KEY (player_id) REFERENCES player(player_id)
);

ALTER TABLE mmatch
ADD giaithuong INT;

ALTER TABLE team
CHANGE quoc_gia khu_vuc VARCHAR(100);

DROP TABLE match_statistic;
DROP TABLE mmatch;

INSERT INTO team VALUES
	('T001', 'EA', 'THAI LAN', 'NNN', '2020'),
	('T002', 'FL', 'SINGAPORE', 'MMM', '2018'),
	('T003', 'GAM', 'VIET NAM', 'QQQ', '2019'),
	('T004', 'FW', 'DAI LOAN', 'HHH', '2021'),
	('T005', 'AG', 'TRUNG QUOC', NULL, '2017');

INSERT INTO player VALUES
	('P001', 'SSS', 'SSS', 'TOP', '20000000', 'T003'),
    ('P002', 'LEVI', 'LEVI', 'Jungler', '70000000', 'T003'),
    ('P003', 'AAA', 'AAA', 'TOP', '90000000', 'T001'),
    ('P004', 'BBB', 'BBB', 'AD', '20000000', 'T002'),
    ('P005', 'CCC', 'CCC', 'TOP', '12000000', 'T004');
    
INSERT INTO mmatch VALUES
	('MS_007', '2026-01-20', '1 : 3','100000'),
    ('MS_008', '2026-02-20', '2 : 3','20000'),
    ('MS_001', '2026-01-20', '3 : 1','350000'),
    ('MS_009', '2026-04-20', '3 : 1','21000'),
    ('MS_004', '2026-05-20', '3 : 1','200000');
    
INSERT INTO match_statistic VALUES
	('5', '3', '8', 'MS_007', 'P001'),
    ('7', '2', '11', 'MS_007', 'P002'),
    ('5', '3', '8', 'MS_004', 'P005'),
    ('5', '10', '8', 'MS_007', 'P003'),
    ('9', '3', '8', 'MS_008', 'P004');
    
SET SQL_SAFE_UPDATES = 0;
UPDATE player
SET salary = salary + salary * 0.1
WHERE player_index = 'Jungler';

DELETE FROM team
WHERE team_owner IS NULL;

SELECT * FROM player
WHERE salary BETWEEN 50000000 AND 150000000;

SELECT * FROM mmatch
WHERE match_id = 'MS_007';

SELECT nickname, player_index, khu_vuc
FROM player p
JOIN team t ON t.team_id = p.team_id
WHERE khu_vuc = 'VIET NAM'