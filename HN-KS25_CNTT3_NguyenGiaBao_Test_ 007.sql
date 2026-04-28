CREATE DATABASE F1_Championship_Management;
USE F1_Championship_Management;

-- Cau 1
CREATE TABLE Constructors (
    team_id VARCHAR(5) PRIMARY KEY NOT NULL,
    team_name VARCHAR(100) NOT NULL UNIQUE,
    engine_supplier VARCHAR(100) NOT NULL,
    base_country VARCHAR(50) NOT NULL,
    budget_cap DECIMAL(15,2) NOT NULL
);

CREATE TABLE Racers (
    driver_id VARCHAR(5) PRIMARY KEY NOT NULL,
    full_name VARCHAR(100) NOT NULL,
    team_id VARCHAR(5) NOT NULL,
    nationality VARCHAR(50) NOT NULL,
    permanent_number INT NOT NULL UNIQUE,
    FOREIGN KEY (team_id) REFERENCES Constructors(team_id)
);

CREATE TABLE GrandPrix (
    race_id VARCHAR(5) PRIMARY KEY NOT NULL,
    race_name VARCHAR(100) NOT NULL UNIQUE,
    circuit_name VARCHAR(100) NOT NULL,
    race_date DATE NOT NULL,
    total_laps INT NOT NULL
);

CREATE TABLE RaceScores (
    result_id INT PRIMARY KEY NOT NULL AUTO_INCREMENT,
    race_id VARCHAR(5) NOT NULL,
    driver_id VARCHAR(5) NOT NULL,
    grid_position INT NOT NULL,
    finish_position INT,
    points INT NOT NULL,
    FOREIGN KEY (race_id) REFERENCES GrandPrix(race_id),
    FOREIGN KEY (driver_id) REFERENCES Racers(driver_id)
);

-- Cau 2
ALTER TABLE RaceScores 
ADD CONSTRAINT UC_Race_Driver UNIQUE (race_id, driver_id);

-- Cau 3
INSERT INTO Constructors (team_id, team_name, engine_supplier, base_country, budget_cap) 
VALUES
('T01', 'Red Bull Racing', 'Honda RBPT', 'Austria', 135000000.00),
('T02', 'Mercedes-AMG PETRONAS', 'Mercedes', 'Germany', 135000000.00),
('T03', 'Scuderia Ferrari', 'Ferrari', 'Italy', 135000000.00),
('T04', 'McLaren Formula 1', 'Mercedes', 'UK', 135000000.00),
('T05', 'Aston Martin Aramco', 'Mercedes', 'UK', 135000000.00);

INSERT INTO Racers (driver_id, full_name, team_id, nationality, permanent_number) 
VALUES
('D01', 'Max Verstappen', 'T01', 'Netherlands', 1),
('D02', 'Sergio Perez', 'T01', 'Mexico', 11),
('D03', 'Lewis Hamilton', 'T02', 'UK', 44),
('D04', 'Charles Leclerc', 'T03', 'Monaco', 16),
('D05', 'Lando Norris', 'T04', 'UK', 4);

INSERT INTO GrandPrix (race_id, race_name, circuit_name, race_date, total_laps) 
VALUES
('R01', 'Bahrain Grand Prix', 'Bahrain International Circuit', '2025-03-02', 57),
('R02', 'Saudi Arabian GP', 'Jeddah Corniche Circuit', '2025-03-09', 50),
('R03', 'Australian Grand Prix', 'Albert Park Circuit', '2025-03-23', 58),
('R04', 'Japanese Grand Prix', 'Suzuka International Circuit', '2025-04-06', 53);

INSERT INTO RaceScores (result_id, race_id, driver_id, grid_position, finish_position, points) 
VALUES
(1, 'R01', 'D01', 1, 1, 25),
(2, 'R01', 'D02', 4, 2, 18),
(3, 'R01', 'D03', 9, 7, 6),
(4, 'R02', 'D01', 1, 1, 25),
(5, 'R02', 'D04', 2, 3, 15),
(6, 'R03', 'D05', 3, 1, 25),
(7, 'R03', 'D01', 1, NULL, 0);

SELECT team_id, team_name, engine_supplier 
FROM Constructors;
SELECT driver_id, full_name, team_id 
FROM Racers;
SELECT race_id, race_name 
FROM GrandPrix;
SELECT result_id, race_id, driver_id, points 
FROM RaceScores;

-- Cau 4
UPDATE RaceScores 
SET points = points + 1 
WHERE driver_id = 'D01' 
AND race_id = 'R01';

SELECT driver_id, race_id, points 
FROM RaceScores;

-- Cau 5
UPDATE Constructors 
SET engine_supplier = 'Ferrari' 
WHERE team_id = 'T02';

SELECT team_id, team_name, engine_supplier 
FROM Constructors;

-- Cau 6
DELETE FROM RaceScores 
WHERE finish_position IS NULL;

SELECT result_id, driver_id, finish_position 
FROM RaceScores;

-- Cau 7
ALTER TABLE RaceScores 
ADD CONSTRAINT CHK_Points_Range CHECK (points >= 0 AND points <= 26);

-- Cau 8
ALTER TABLE Constructors 
MODIFY engine_supplier VARCHAR(100) DEFAULT 'Unknown';

-- Cau 9
ALTER TABLE Racers 
ADD contract_expiry DATE;

DESC Racers;

-- Cau 10
SELECT race_id, race_name, race_date 
FROM GrandPrix 
WHERE race_date BETWEEN '2025-03-01' AND '2025-03-31';

-- Cau 11
SELECT full_name, nationality 
FROM Racers 
WHERE team_id = 'T01';

-- Cau 12
SELECT team_id, team_name, budget_cap 
FROM Constructors 
ORDER BY budget_cap DESC;

-- Cau 13
SELECT full_name, permanent_number 
FROM Racers 
ORDER BY permanent_number DESC 
LIMIT 3;

-- Cau 14
SELECT race_name, circuit_name 
FROM GrandPrix 
ORDER BY race_date ASC 
LIMIT 2 OFFSET 1;

-- Cau 15
UPDATE RaceScores 
SET points = 0 
WHERE finish_position IS NULL;

SELECT result_id, driver_id, points 
FROM RaceScores;

-- Cau 16
UPDATE Racers 
SET nationality = UPPER(nationality);

SELECT driver_id, full_name, nationality 
FROM Racers;