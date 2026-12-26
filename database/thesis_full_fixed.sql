-- =====================================================================
--  CampusCollab : THESIS PARTNER FINDER database  (schema + sample data)
--  phpMyAdmin -> Import (no database selected) -> choose this file -> Go
--  * Safe to run again: tables use IF NOT EXISTS, sample rows are only added when missing.
--  * Uses the SAME database name as the Contest version (campuscollab), so both can live together.
--  * Existing tables and data are NEVER dropped or deleted.
--  * Sample students: Orchi Tanzeem, Zahin Raiyan Oyon, Sahrin Mushfika  (password: pass123)
-- =====================================================================
CREATE DATABASE IF NOT EXISTS campuscollab CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci;
USE campuscollab;

CREATE TABLE IF NOT EXISTS Department (
  DeptID INT AUTO_INCREMENT PRIMARY KEY,
  DeptName VARCHAR(100) NOT NULL,
  DeptHead VARCHAR(100) NULL
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS Student (
  StudentID INT AUTO_INCREMENT PRIMARY KEY,
  Name VARCHAR(100) NOT NULL,
  Email VARCHAR(100) NOT NULL UNIQUE,
  Password VARCHAR(255) NOT NULL,
  Phone VARCHAR(30) NULL,
  DeptID INT NULL,
  FOREIGN KEY (DeptID) REFERENCES Department(DeptID) ON DELETE SET NULL
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS Skill (
  SkillID INT AUTO_INCREMENT PRIMARY KEY,
  SkillName VARCHAR(100) NOT NULL
) ENGINE=InnoDB;

-- ---- AUTO-REPAIR: an older ThesisPost/ResearchTopic without the right columns is dropped so it is rebuilt below ----
DROP PROCEDURE IF EXISTS cc_repair;
DELIMITER //
CREATE PROCEDURE cc_repair()
BEGIN
  IF EXISTS (SELECT 1 FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='ThesisPost')
     AND NOT EXISTS (SELECT 1 FROM information_schema.COLUMNS WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='ThesisPost' AND COLUMN_NAME='TopicID') THEN
    DROP TABLE ThesisPost;
  END IF;
  IF EXISTS (SELECT 1 FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='ResearchTopic')
     AND NOT EXISTS (SELECT 1 FROM information_schema.COLUMNS WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='ResearchTopic' AND COLUMN_NAME='TopicID') THEN
    SET FOREIGN_KEY_CHECKS=0; DROP TABLE IF EXISTS ThesisPost; DROP TABLE ResearchTopic; SET FOREIGN_KEY_CHECKS=1;
  END IF;
END//
DELIMITER ;
CALL cc_repair();
DROP PROCEDURE cc_repair;

-- research topics (replaces the Contest table); ResearchInterest = the research area of the topic
CREATE TABLE IF NOT EXISTS ResearchTopic (
  TopicID INT AUTO_INCREMENT PRIMARY KEY,
  TopicName VARCHAR(150) NOT NULL,
  ResearchInterest VARCHAR(60) NOT NULL
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS Post (
  PostID INT AUTO_INCREMENT PRIMARY KEY,
  StudentID INT NOT NULL,
  Category VARCHAR(30) NOT NULL DEFAULT 'Contest',
  Title VARCHAR(200) NOT NULL,
  Description TEXT,
  PostDate DATETIME DEFAULT CURRENT_TIMESTAMP,
  Status VARCHAR(20) NOT NULL DEFAULT 'Open',
  FOREIGN KEY (StudentID) REFERENCES Student(StudentID) ON DELETE CASCADE
) ENGINE=InnoDB;

-- extra columns of a Thesis post (replaces ContestPost)
CREATE TABLE IF NOT EXISTS ThesisPost (
  PostID INT PRIMARY KEY,
  TopicID INT NOT NULL,
  Deadline DATE,
  TeamSize INT,
  FOREIGN KEY (PostID) REFERENCES Post(PostID) ON DELETE CASCADE,
  FOREIGN KEY (TopicID) REFERENCES ResearchTopic(TopicID) ON DELETE CASCADE
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS PostSkill (
  PostID INT NOT NULL,
  SkillID INT NOT NULL,
  RequiredLevel VARCHAR(5) NOT NULL DEFAULT '1',
  PRIMARY KEY (PostID, SkillID),
  FOREIGN KEY (PostID) REFERENCES Post(PostID) ON DELETE CASCADE,
  FOREIGN KEY (SkillID) REFERENCES Skill(SkillID) ON DELETE CASCADE
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS JoinRequest (
  RequestID INT AUTO_INCREMENT PRIMARY KEY,
  PostID INT NOT NULL,
  RequesterID INT NOT NULL,
  Status VARCHAR(20) NOT NULL DEFAULT 'Pending',
  RequestDate DATETIME DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (PostID) REFERENCES Post(PostID) ON DELETE CASCADE,
  FOREIGN KEY (RequesterID) REFERENCES Student(StudentID) ON DELETE CASCADE
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS Notification (
  NotificationID INT AUTO_INCREMENT PRIMARY KEY,
  StudentID INT NOT NULL,
  Text VARCHAR(255) NOT NULL,
  IsRead TINYINT(1) NOT NULL DEFAULT 0,
  CreatedAt DATETIME DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (StudentID) REFERENCES Student(StudentID) ON DELETE CASCADE
) ENGINE=InnoDB;

-- copies of accounts removed with "Delete My Account" (no password kept)
CREATE TABLE IF NOT EXISTS DeletedStudent (
  DeletedID INT AUTO_INCREMENT PRIMARY KEY,
  StudentID INT NOT NULL,
  Name VARCHAR(100),
  Email VARCHAR(100),
  Phone VARCHAR(30),
  DeptID INT NULL,
  DeptName VARCHAR(100) NULL,
  DeletedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB;

-- ---------------- sample data ----------------

INSERT INTO Department (DeptName, DeptHead) SELECT 'CSE','Dr. Rahman' FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM Department WHERE DeptName='CSE');
INSERT INTO Department (DeptName, DeptHead) SELECT 'EEE','Dr. Karim' FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM Department WHERE DeptName='EEE');
INSERT INTO Department (DeptName, DeptHead) SELECT 'BBA','Dr. Sultana' FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM Department WHERE DeptName='BBA');
INSERT INTO ResearchTopic (TopicName, ResearchInterest) SELECT 'Crop Disease Detection','Machine Learning' FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM ResearchTopic WHERE TopicName='Crop Disease Detection');
INSERT INTO ResearchTopic (TopicName, ResearchInterest) SELECT 'Smart Energy Metering','IoT and Embedded' FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM ResearchTopic WHERE TopicName='Smart Energy Metering');
INSERT INTO ResearchTopic (TopicName, ResearchInterest) SELECT 'Bangla Sentiment Analysis','Natural Language Processing' FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM ResearchTopic WHERE TopicName='Bangla Sentiment Analysis');
INSERT INTO ResearchTopic (TopicName, ResearchInterest) SELECT 'Consumer Behaviour in E-Commerce','Business Research' FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM ResearchTopic WHERE TopicName='Consumer Behaviour in E-Commerce');
INSERT INTO ResearchTopic (TopicName, ResearchInterest) SELECT 'Renewable Energy Forecasting','Power Systems' FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM ResearchTopic WHERE TopicName='Renewable Energy Forecasting');
INSERT INTO Skill (SkillName) SELECT 'Programming' FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM Skill WHERE SkillName='Programming');
INSERT INTO Skill (SkillName) SELECT 'Hardware' FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM Skill WHERE SkillName='Hardware');
INSERT INTO Skill (SkillName) SELECT 'Data Analysis' FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM Skill WHERE SkillName='Data Analysis');
INSERT INTO Skill (SkillName) SELECT 'Machine Learning' FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM Skill WHERE SkillName='Machine Learning');
INSERT INTO Skill (SkillName) SELECT 'Business Plan' FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM Skill WHERE SkillName='Business Plan');
INSERT INTO Skill (SkillName) SELECT 'Research Writing' FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM Skill WHERE SkillName='Research Writing');
INSERT INTO Skill (SkillName) SELECT 'Literature Review' FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM Skill WHERE SkillName='Literature Review');
INSERT INTO Skill (SkillName) SELECT 'Statistical Analysis' FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM Skill WHERE SkillName='Statistical Analysis');
INSERT INTO Skill (SkillName) SELECT 'Survey Design' FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM Skill WHERE SkillName='Survey Design');
INSERT INTO Skill (SkillName) SELECT 'LaTeX' FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM Skill WHERE SkillName='LaTeX');
INSERT INTO Skill (SkillName) SELECT 'Lab Experiments' FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM Skill WHERE SkillName='Lab Experiments');

INSERT INTO Student (Name, Email, Password, Phone, DeptID) SELECT 'Orchi Tanzeem','orchi.tanzeem@campus.edu','pass123','01711000001',(SELECT DeptID FROM Department WHERE DeptName='CSE' LIMIT 1) FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM Student WHERE Email='orchi.tanzeem@campus.edu');
INSERT INTO Student (Name, Email, Password, Phone, DeptID) SELECT 'Zahin Raiyan Oyon','zahin.oyon@campus.edu','pass123','01711000002',(SELECT DeptID FROM Department WHERE DeptName='EEE' LIMIT 1) FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM Student WHERE Email='zahin.oyon@campus.edu');
INSERT INTO Student (Name, Email, Password, Phone, DeptID) SELECT 'Sahrin Mushfika','sahrin.mushfika@campus.edu','pass123','01711000003',(SELECT DeptID FROM Department WHERE DeptName='BBA' LIMIT 1) FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM Student WHERE Email='sahrin.mushfika@campus.edu');

INSERT INTO Post (StudentID, Category, Title, Description) SELECT StudentID,'Thesis','Need a co-researcher for crop disease thesis','Leaf images are collected. Need someone strong in model training and writing.' FROM Student WHERE Email='orchi.tanzeem@campus.edu' AND NOT EXISTS (SELECT 1 FROM Post WHERE Title='Need a co-researcher for crop disease thesis');
INSERT INTO ThesisPost (PostID, TopicID, Deadline, TeamSize) SELECT p.PostID,(SELECT TopicID FROM ResearchTopic WHERE TopicName='Crop Disease Detection' LIMIT 1),DATE_ADD(CURDATE(), INTERVAL 30 DAY),3 FROM Post p WHERE p.Title='Need a co-researcher for crop disease thesis' AND NOT EXISTS (SELECT 1 FROM ThesisPost x WHERE x.PostID=p.PostID);
INSERT INTO PostSkill (PostID, SkillID, RequiredLevel) SELECT p.PostID,(SELECT SkillID FROM Skill WHERE SkillName='Machine Learning' LIMIT 1),'1' FROM Post p WHERE p.Title='Need a co-researcher for crop disease thesis' AND NOT EXISTS (SELECT 1 FROM PostSkill y WHERE y.PostID=p.PostID AND y.SkillID=(SELECT SkillID FROM Skill WHERE SkillName='Machine Learning' LIMIT 1));
INSERT INTO PostSkill (PostID, SkillID, RequiredLevel) SELECT p.PostID,(SELECT SkillID FROM Skill WHERE SkillName='Programming' LIMIT 1),'1' FROM Post p WHERE p.Title='Need a co-researcher for crop disease thesis' AND NOT EXISTS (SELECT 1 FROM PostSkill y WHERE y.PostID=p.PostID AND y.SkillID=(SELECT SkillID FROM Skill WHERE SkillName='Programming' LIMIT 1));
INSERT INTO Post (StudentID, Category, Title, Description) SELECT StudentID,'Thesis','Thesis partner for smart meter prototype','I build the circuit, need someone for the data side and the paper.' FROM Student WHERE Email='zahin.oyon@campus.edu' AND NOT EXISTS (SELECT 1 FROM Post WHERE Title='Thesis partner for smart meter prototype');
INSERT INTO ThesisPost (PostID, TopicID, Deadline, TeamSize) SELECT p.PostID,(SELECT TopicID FROM ResearchTopic WHERE TopicName='Smart Energy Metering' LIMIT 1),DATE_ADD(CURDATE(), INTERVAL 30 DAY),2 FROM Post p WHERE p.Title='Thesis partner for smart meter prototype' AND NOT EXISTS (SELECT 1 FROM ThesisPost x WHERE x.PostID=p.PostID);
INSERT INTO PostSkill (PostID, SkillID, RequiredLevel) SELECT p.PostID,(SELECT SkillID FROM Skill WHERE SkillName='Hardware' LIMIT 1),'1' FROM Post p WHERE p.Title='Thesis partner for smart meter prototype' AND NOT EXISTS (SELECT 1 FROM PostSkill y WHERE y.PostID=p.PostID AND y.SkillID=(SELECT SkillID FROM Skill WHERE SkillName='Hardware' LIMIT 1));
INSERT INTO PostSkill (PostID, SkillID, RequiredLevel) SELECT p.PostID,(SELECT SkillID FROM Skill WHERE SkillName='Data Analysis' LIMIT 1),'1' FROM Post p WHERE p.Title='Thesis partner for smart meter prototype' AND NOT EXISTS (SELECT 1 FROM PostSkill y WHERE y.PostID=p.PostID AND y.SkillID=(SELECT SkillID FROM Skill WHERE SkillName='Data Analysis' LIMIT 1));
INSERT INTO Post (StudentID, Category, Title, Description) SELECT StudentID,'Thesis','Bangla sentiment thesis, 2 spots left','Looking for people who like language data and writing literature reviews.' FROM Student WHERE Email='sahrin.mushfika@campus.edu' AND NOT EXISTS (SELECT 1 FROM Post WHERE Title='Bangla sentiment thesis, 2 spots left');
INSERT INTO ThesisPost (PostID, TopicID, Deadline, TeamSize) SELECT p.PostID,(SELECT TopicID FROM ResearchTopic WHERE TopicName='Bangla Sentiment Analysis' LIMIT 1),DATE_ADD(CURDATE(), INTERVAL 30 DAY),3 FROM Post p WHERE p.Title='Bangla sentiment thesis, 2 spots left' AND NOT EXISTS (SELECT 1 FROM ThesisPost x WHERE x.PostID=p.PostID);
INSERT INTO PostSkill (PostID, SkillID, RequiredLevel) SELECT p.PostID,(SELECT SkillID FROM Skill WHERE SkillName='Literature Review' LIMIT 1),'1' FROM Post p WHERE p.Title='Bangla sentiment thesis, 2 spots left' AND NOT EXISTS (SELECT 1 FROM PostSkill y WHERE y.PostID=p.PostID AND y.SkillID=(SELECT SkillID FROM Skill WHERE SkillName='Literature Review' LIMIT 1));
INSERT INTO PostSkill (PostID, SkillID, RequiredLevel) SELECT p.PostID,(SELECT SkillID FROM Skill WHERE SkillName='Programming' LIMIT 1),'1' FROM Post p WHERE p.Title='Bangla sentiment thesis, 2 spots left' AND NOT EXISTS (SELECT 1 FROM PostSkill y WHERE y.PostID=p.PostID AND y.SkillID=(SELECT SkillID FROM Skill WHERE SkillName='Programming' LIMIT 1));
INSERT INTO Post (StudentID, Category, Title, Description) SELECT StudentID,'Thesis','Survey-based thesis on online shopping habits','Need a partner for survey design and the statistics chapter.' FROM Student WHERE Email='orchi.tanzeem@campus.edu' AND NOT EXISTS (SELECT 1 FROM Post WHERE Title='Survey-based thesis on online shopping habits');
INSERT INTO ThesisPost (PostID, TopicID, Deadline, TeamSize) SELECT p.PostID,(SELECT TopicID FROM ResearchTopic WHERE TopicName='Consumer Behaviour in E-Commerce' LIMIT 1),DATE_ADD(CURDATE(), INTERVAL 30 DAY),2 FROM Post p WHERE p.Title='Survey-based thesis on online shopping habits' AND NOT EXISTS (SELECT 1 FROM ThesisPost x WHERE x.PostID=p.PostID);
INSERT INTO PostSkill (PostID, SkillID, RequiredLevel) SELECT p.PostID,(SELECT SkillID FROM Skill WHERE SkillName='Survey Design' LIMIT 1),'1' FROM Post p WHERE p.Title='Survey-based thesis on online shopping habits' AND NOT EXISTS (SELECT 1 FROM PostSkill y WHERE y.PostID=p.PostID AND y.SkillID=(SELECT SkillID FROM Skill WHERE SkillName='Survey Design' LIMIT 1));
INSERT INTO PostSkill (PostID, SkillID, RequiredLevel) SELECT p.PostID,(SELECT SkillID FROM Skill WHERE SkillName='Statistical Analysis' LIMIT 1),'1' FROM Post p WHERE p.Title='Survey-based thesis on online shopping habits' AND NOT EXISTS (SELECT 1 FROM PostSkill y WHERE y.PostID=p.PostID AND y.SkillID=(SELECT SkillID FROM Skill WHERE SkillName='Statistical Analysis' LIMIT 1));
INSERT INTO Post (StudentID, Category, Title, Description) SELECT StudentID,'Thesis','Solar output forecasting thesis partner','Dataset is ready. Need someone for forecasting and a clean report.' FROM Student WHERE Email='zahin.oyon@campus.edu' AND NOT EXISTS (SELECT 1 FROM Post WHERE Title='Solar output forecasting thesis partner');
INSERT INTO ThesisPost (PostID, TopicID, Deadline, TeamSize) SELECT p.PostID,(SELECT TopicID FROM ResearchTopic WHERE TopicName='Renewable Energy Forecasting' LIMIT 1),DATE_ADD(CURDATE(), INTERVAL 30 DAY),3 FROM Post p WHERE p.Title='Solar output forecasting thesis partner' AND NOT EXISTS (SELECT 1 FROM ThesisPost x WHERE x.PostID=p.PostID);
INSERT INTO PostSkill (PostID, SkillID, RequiredLevel) SELECT p.PostID,(SELECT SkillID FROM Skill WHERE SkillName='Data Analysis' LIMIT 1),'1' FROM Post p WHERE p.Title='Solar output forecasting thesis partner' AND NOT EXISTS (SELECT 1 FROM PostSkill y WHERE y.PostID=p.PostID AND y.SkillID=(SELECT SkillID FROM Skill WHERE SkillName='Data Analysis' LIMIT 1));
INSERT INTO PostSkill (PostID, SkillID, RequiredLevel) SELECT p.PostID,(SELECT SkillID FROM Skill WHERE SkillName='Research Writing' LIMIT 1),'1' FROM Post p WHERE p.Title='Solar output forecasting thesis partner' AND NOT EXISTS (SELECT 1 FROM PostSkill y WHERE y.PostID=p.PostID AND y.SkillID=(SELECT SkillID FROM Skill WHERE SkillName='Research Writing' LIMIT 1));
INSERT INTO Post (StudentID, Category, Title, Description) SELECT StudentID,'Thesis','Writer and LaTeX person for ML thesis','Experiments are done, need help writing and formatting the thesis.' FROM Student WHERE Email='sahrin.mushfika@campus.edu' AND NOT EXISTS (SELECT 1 FROM Post WHERE Title='Writer and LaTeX person for ML thesis');
INSERT INTO ThesisPost (PostID, TopicID, Deadline, TeamSize) SELECT p.PostID,(SELECT TopicID FROM ResearchTopic WHERE TopicName='Crop Disease Detection' LIMIT 1),DATE_ADD(CURDATE(), INTERVAL 30 DAY),2 FROM Post p WHERE p.Title='Writer and LaTeX person for ML thesis' AND NOT EXISTS (SELECT 1 FROM ThesisPost x WHERE x.PostID=p.PostID);
INSERT INTO PostSkill (PostID, SkillID, RequiredLevel) SELECT p.PostID,(SELECT SkillID FROM Skill WHERE SkillName='Research Writing' LIMIT 1),'1' FROM Post p WHERE p.Title='Writer and LaTeX person for ML thesis' AND NOT EXISTS (SELECT 1 FROM PostSkill y WHERE y.PostID=p.PostID AND y.SkillID=(SELECT SkillID FROM Skill WHERE SkillName='Research Writing' LIMIT 1));
INSERT INTO PostSkill (PostID, SkillID, RequiredLevel) SELECT p.PostID,(SELECT SkillID FROM Skill WHERE SkillName='LaTeX' LIMIT 1),'1' FROM Post p WHERE p.Title='Writer and LaTeX person for ML thesis' AND NOT EXISTS (SELECT 1 FROM PostSkill y WHERE y.PostID=p.PostID AND y.SkillID=(SELECT SkillID FROM Skill WHERE SkillName='LaTeX' LIMIT 1));
INSERT INTO Post (StudentID, Category, Title, Description) SELECT StudentID,'Thesis','Embedded coder for energy meter thesis','Sensors are ready. Need a programmer comfortable with hardware.' FROM Student WHERE Email='orchi.tanzeem@campus.edu' AND NOT EXISTS (SELECT 1 FROM Post WHERE Title='Embedded coder for energy meter thesis');
INSERT INTO ThesisPost (PostID, TopicID, Deadline, TeamSize) SELECT p.PostID,(SELECT TopicID FROM ResearchTopic WHERE TopicName='Smart Energy Metering' LIMIT 1),DATE_ADD(CURDATE(), INTERVAL 30 DAY),3 FROM Post p WHERE p.Title='Embedded coder for energy meter thesis' AND NOT EXISTS (SELECT 1 FROM ThesisPost x WHERE x.PostID=p.PostID);
INSERT INTO PostSkill (PostID, SkillID, RequiredLevel) SELECT p.PostID,(SELECT SkillID FROM Skill WHERE SkillName='Programming' LIMIT 1),'1' FROM Post p WHERE p.Title='Embedded coder for energy meter thesis' AND NOT EXISTS (SELECT 1 FROM PostSkill y WHERE y.PostID=p.PostID AND y.SkillID=(SELECT SkillID FROM Skill WHERE SkillName='Programming' LIMIT 1));
INSERT INTO PostSkill (PostID, SkillID, RequiredLevel) SELECT p.PostID,(SELECT SkillID FROM Skill WHERE SkillName='Hardware' LIMIT 1),'1' FROM Post p WHERE p.Title='Embedded coder for energy meter thesis' AND NOT EXISTS (SELECT 1 FROM PostSkill y WHERE y.PostID=p.PostID AND y.SkillID=(SELECT SkillID FROM Skill WHERE SkillName='Hardware' LIMIT 1));
INSERT INTO Post (StudentID, Category, Title, Description) SELECT StudentID,'Thesis','NLP thesis: need a data cleaner and analyst','Raw social media text needs cleaning and statistical analysis.' FROM Student WHERE Email='zahin.oyon@campus.edu' AND NOT EXISTS (SELECT 1 FROM Post WHERE Title='NLP thesis: need a data cleaner and analyst');
INSERT INTO ThesisPost (PostID, TopicID, Deadline, TeamSize) SELECT p.PostID,(SELECT TopicID FROM ResearchTopic WHERE TopicName='Bangla Sentiment Analysis' LIMIT 1),DATE_ADD(CURDATE(), INTERVAL 30 DAY),3 FROM Post p WHERE p.Title='NLP thesis: need a data cleaner and analyst' AND NOT EXISTS (SELECT 1 FROM ThesisPost x WHERE x.PostID=p.PostID);
INSERT INTO PostSkill (PostID, SkillID, RequiredLevel) SELECT p.PostID,(SELECT SkillID FROM Skill WHERE SkillName='Data Analysis' LIMIT 1),'1' FROM Post p WHERE p.Title='NLP thesis: need a data cleaner and analyst' AND NOT EXISTS (SELECT 1 FROM PostSkill y WHERE y.PostID=p.PostID AND y.SkillID=(SELECT SkillID FROM Skill WHERE SkillName='Data Analysis' LIMIT 1));
INSERT INTO PostSkill (PostID, SkillID, RequiredLevel) SELECT p.PostID,(SELECT SkillID FROM Skill WHERE SkillName='Statistical Analysis' LIMIT 1),'1' FROM Post p WHERE p.Title='NLP thesis: need a data cleaner and analyst' AND NOT EXISTS (SELECT 1 FROM PostSkill y WHERE y.PostID=p.PostID AND y.SkillID=(SELECT SkillID FROM Skill WHERE SkillName='Statistical Analysis' LIMIT 1));
INSERT INTO Post (StudentID, Category, Title, Description) SELECT StudentID,'Thesis','Business thesis: market analysis partner','Studying small online sellers. Need numbers and a business plan section.' FROM Student WHERE Email='sahrin.mushfika@campus.edu' AND NOT EXISTS (SELECT 1 FROM Post WHERE Title='Business thesis: market analysis partner');
INSERT INTO ThesisPost (PostID, TopicID, Deadline, TeamSize) SELECT p.PostID,(SELECT TopicID FROM ResearchTopic WHERE TopicName='Consumer Behaviour in E-Commerce' LIMIT 1),DATE_ADD(CURDATE(), INTERVAL 30 DAY),3 FROM Post p WHERE p.Title='Business thesis: market analysis partner' AND NOT EXISTS (SELECT 1 FROM ThesisPost x WHERE x.PostID=p.PostID);
INSERT INTO PostSkill (PostID, SkillID, RequiredLevel) SELECT p.PostID,(SELECT SkillID FROM Skill WHERE SkillName='Business Plan' LIMIT 1),'1' FROM Post p WHERE p.Title='Business thesis: market analysis partner' AND NOT EXISTS (SELECT 1 FROM PostSkill y WHERE y.PostID=p.PostID AND y.SkillID=(SELECT SkillID FROM Skill WHERE SkillName='Business Plan' LIMIT 1));
INSERT INTO PostSkill (PostID, SkillID, RequiredLevel) SELECT p.PostID,(SELECT SkillID FROM Skill WHERE SkillName='Statistical Analysis' LIMIT 1),'1' FROM Post p WHERE p.Title='Business thesis: market analysis partner' AND NOT EXISTS (SELECT 1 FROM PostSkill y WHERE y.PostID=p.PostID AND y.SkillID=(SELECT SkillID FROM Skill WHERE SkillName='Statistical Analysis' LIMIT 1));
INSERT INTO Post (StudentID, Category, Title, Description) SELECT StudentID,'Thesis','Lab-based renewable energy thesis','Need someone to help with lab experiments and the literature review.' FROM Student WHERE Email='orchi.tanzeem@campus.edu' AND NOT EXISTS (SELECT 1 FROM Post WHERE Title='Lab-based renewable energy thesis');
INSERT INTO ThesisPost (PostID, TopicID, Deadline, TeamSize) SELECT p.PostID,(SELECT TopicID FROM ResearchTopic WHERE TopicName='Renewable Energy Forecasting' LIMIT 1),DATE_ADD(CURDATE(), INTERVAL 30 DAY),2 FROM Post p WHERE p.Title='Lab-based renewable energy thesis' AND NOT EXISTS (SELECT 1 FROM ThesisPost x WHERE x.PostID=p.PostID);
INSERT INTO PostSkill (PostID, SkillID, RequiredLevel) SELECT p.PostID,(SELECT SkillID FROM Skill WHERE SkillName='Lab Experiments' LIMIT 1),'1' FROM Post p WHERE p.Title='Lab-based renewable energy thesis' AND NOT EXISTS (SELECT 1 FROM PostSkill y WHERE y.PostID=p.PostID AND y.SkillID=(SELECT SkillID FROM Skill WHERE SkillName='Lab Experiments' LIMIT 1));
INSERT INTO PostSkill (PostID, SkillID, RequiredLevel) SELECT p.PostID,(SELECT SkillID FROM Skill WHERE SkillName='Literature Review' LIMIT 1),'1' FROM Post p WHERE p.Title='Lab-based renewable energy thesis' AND NOT EXISTS (SELECT 1 FROM PostSkill y WHERE y.PostID=p.PostID AND y.SkillID=(SELECT SkillID FROM Skill WHERE SkillName='Literature Review' LIMIT 1));
