-- =====================================================================
--  CampusCollab : STUDY PARTNER FINDER database  (schema + sample data)
--  phpMyAdmin -> Import (no database selected) -> choose this file -> Go
--  * Safe to run again: tables use IF NOT EXISTS, sample rows are only added when missing.
--  * Uses the SAME database name as Contest/Thesis (campuscollab), so all three live together.
--  * Your existing data (students, posts, contest and thesis tables) is never deleted.
--  * REPAIR STEP: if an OLD, different version of a study-only table (StudySubject, StudySkill,
--    StudyPost, StudyPostSkill) is found - this caused  #1054 Unknown column 'SubjectID' -  those four
--    study-only tables are dropped and created again with the right columns. Sample rows come back below.
--  * Study has its OWN subjects (StudySubject) and its OWN skills (StudySkill / StudyPostSkill),
--    so contest and thesis skills are not mixed into the study pages.
--  * Sample students: Orchi Tanzeem, Zahin Raiyan Oyon, Sahrin Mushfika  (password: pass123)
-- =====================================================================
CREATE DATABASE IF NOT EXISTS campuscollab CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci;
USE campuscollab;

-- ---------------- repair step ----------------
-- A study table made by an older version has other columns, so CREATE TABLE IF NOT EXISTS would keep it
-- and the sample inserts fail with #1054. Count the old-looking study tables:
SET @db = DATABASE();
SET @bad = 0;
SET @bad = @bad + ((SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=@db AND LOWER(TABLE_NAME)='studysubject') > 0
  AND (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA=@db AND LOWER(TABLE_NAME)='studysubject' AND COLUMN_NAME IN ('SubjectID','SubjectName','SubjectArea')) < 3);
SET @bad = @bad + ((SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=@db AND LOWER(TABLE_NAME)='studyskill') > 0
  AND (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA=@db AND LOWER(TABLE_NAME)='studyskill' AND COLUMN_NAME IN ('SkillID','SkillName')) < 2);
SET @bad = @bad + ((SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=@db AND LOWER(TABLE_NAME)='studypost') > 0
  AND (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA=@db AND LOWER(TABLE_NAME)='studypost' AND COLUMN_NAME IN ('PostID','SubjectID','Deadline','TeamSize')) < 4);
SET @bad = @bad + ((SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=@db AND LOWER(TABLE_NAME)='studypostskill') > 0
  AND (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA=@db AND LOWER(TABLE_NAME)='studypostskill' AND COLUMN_NAME IN ('PostID','SkillID','RequiredLevel')) < 3);

-- if any is old: drop the four study-only tables (children first); if none is old this does nothing
SET @q = IF(@bad > 0, 'DROP TABLE IF EXISTS StudyPostSkill', 'DO 0');
PREPARE stmt FROM @q; EXECUTE stmt; DEALLOCATE PREPARE stmt;
SET @q = IF(@bad > 0, 'DROP TABLE IF EXISTS StudyPost', 'DO 0');
PREPARE stmt FROM @q; EXECUTE stmt; DEALLOCATE PREPARE stmt;
SET @q = IF(@bad > 0, 'DROP TABLE IF EXISTS StudySkill', 'DO 0');
PREPARE stmt FROM @q; EXECUTE stmt; DEALLOCATE PREPARE stmt;
SET @q = IF(@bad > 0, 'DROP TABLE IF EXISTS StudySubject', 'DO 0');
PREPARE stmt FROM @q; EXECUTE stmt; DEALLOCATE PREPARE stmt;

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

-- subjects a study post can be about (replaces Contest / ResearchTopic); SubjectArea = the field of the subject
CREATE TABLE IF NOT EXISTS StudySubject (
  SubjectID INT AUTO_INCREMENT PRIMARY KEY,
  SubjectName VARCHAR(150) NOT NULL,
  SubjectArea VARCHAR(60) NOT NULL
) ENGINE=InnoDB;

-- skills that matter for studying together (separate from the contest/thesis Skill table)
CREATE TABLE IF NOT EXISTS StudySkill (
  SkillID INT AUTO_INCREMENT PRIMARY KEY,
  SkillName VARCHAR(100) NOT NULL
) ENGINE=InnoDB;

-- extra columns of a Study post (replaces ContestPost / ThesisPost); Deadline = exam or submission date
CREATE TABLE IF NOT EXISTS StudyPost (
  PostID INT PRIMARY KEY,
  SubjectID INT NOT NULL,
  Deadline DATE,
  TeamSize INT,
  FOREIGN KEY (PostID) REFERENCES Post(PostID) ON DELETE CASCADE,
  FOREIGN KEY (SubjectID) REFERENCES StudySubject(SubjectID) ON DELETE CASCADE
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS StudyPostSkill (
  PostID INT NOT NULL,
  SkillID INT NOT NULL,
  RequiredLevel VARCHAR(5) NOT NULL DEFAULT '1',
  PRIMARY KEY (PostID, SkillID),
  FOREIGN KEY (PostID) REFERENCES Post(PostID) ON DELETE CASCADE,
  FOREIGN KEY (SkillID) REFERENCES StudySkill(SkillID) ON DELETE CASCADE
) ENGINE=InnoDB;

-- ---------------- sample data ----------------
INSERT INTO Department (DeptName, DeptHead) SELECT 'CSE','Dr. Rahman' FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM Department WHERE DeptName='CSE');
INSERT INTO Department (DeptName, DeptHead) SELECT 'EEE','Dr. Karim' FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM Department WHERE DeptName='EEE');
INSERT INTO Department (DeptName, DeptHead) SELECT 'BBA','Dr. Sultana' FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM Department WHERE DeptName='BBA');

INSERT INTO StudySubject (SubjectName, SubjectArea) SELECT 'Java','Programming' FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM StudySubject WHERE SubjectName='Java');
INSERT INTO StudySubject (SubjectName, SubjectArea) SELECT 'Mathematics','Mathematics' FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM StudySubject WHERE SubjectName='Mathematics');
INSERT INTO StudySubject (SubjectName, SubjectArea) SELECT 'Machine Learning','Artificial Intelligence' FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM StudySubject WHERE SubjectName='Machine Learning');
INSERT INTO StudySubject (SubjectName, SubjectArea) SELECT 'Web Technology','Web Development' FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM StudySubject WHERE SubjectName='Web Technology');
INSERT INTO StudySubject (SubjectName, SubjectArea) SELECT 'Economics','Business and Economics' FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM StudySubject WHERE SubjectName='Economics');
INSERT INTO StudySubject (SubjectName, SubjectArea) SELECT 'Accounting','Business and Economics' FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM StudySubject WHERE SubjectName='Accounting');
INSERT INTO StudySubject (SubjectName, SubjectArea) SELECT 'DLC (Digital Logic and Circuits)','Electronics' FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM StudySubject WHERE SubjectName='DLC (Digital Logic and Circuits)');
INSERT INTO StudySubject (SubjectName, SubjectArea) SELECT 'IEC (Introduction to Electrical Circuits)','Electronics' FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM StudySubject WHERE SubjectName='IEC (Introduction to Electrical Circuits)');
INSERT INTO StudySkill (SkillName) SELECT 'Problem Solving' FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM StudySkill WHERE SkillName='Problem Solving');
INSERT INTO StudySkill (SkillName) SELECT 'Explaining Concepts' FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM StudySkill WHERE SkillName='Explaining Concepts');
INSERT INTO StudySkill (SkillName) SELECT 'Note Taking' FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM StudySkill WHERE SkillName='Note Taking');
INSERT INTO StudySkill (SkillName) SELECT 'Past Paper Practice' FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM StudySkill WHERE SkillName='Past Paper Practice');
INSERT INTO StudySkill (SkillName) SELECT 'Coding Practice' FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM StudySkill WHERE SkillName='Coding Practice');
INSERT INTO StudySkill (SkillName) SELECT 'Exam Strategy' FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM StudySkill WHERE SkillName='Exam Strategy');
INSERT INTO StudySkill (SkillName) SELECT 'Time Management' FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM StudySkill WHERE SkillName='Time Management');
INSERT INTO StudySkill (SkillName) SELECT 'Group Discussion' FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM StudySkill WHERE SkillName='Group Discussion');
INSERT INTO StudySkill (SkillName) SELECT 'Mathematical Reasoning' FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM StudySkill WHERE SkillName='Mathematical Reasoning');
INSERT INTO StudySkill (SkillName) SELECT 'Assignment Writing' FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM StudySkill WHERE SkillName='Assignment Writing');

INSERT INTO Student (Name, Email, Password, Phone, DeptID) SELECT 'Orchi Tanzeem','orchi.tanzeem@campus.edu','pass123','01711000001',(SELECT DeptID FROM Department WHERE DeptName='CSE' LIMIT 1) FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM Student WHERE Email='orchi.tanzeem@campus.edu');
INSERT INTO Student (Name, Email, Password, Phone, DeptID) SELECT 'Zahin Raiyan Oyon','zahin.oyon@campus.edu','pass123','01711000002',(SELECT DeptID FROM Department WHERE DeptName='EEE' LIMIT 1) FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM Student WHERE Email='zahin.oyon@campus.edu');
INSERT INTO Student (Name, Email, Password, Phone, DeptID) SELECT 'Sahrin Mushfika','sahrin.mushfika@campus.edu','pass123','01711000003',(SELECT DeptID FROM Department WHERE DeptName='BBA' LIMIT 1) FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM Student WHERE Email='sahrin.mushfika@campus.edu');

INSERT INTO Post (StudentID, Category, Title, Description) SELECT StudentID,'Study','Java OOP revision partner for the final','Want to go through inheritance, interfaces and collections with practice problems.' FROM Student WHERE Email='orchi.tanzeem@campus.edu' AND NOT EXISTS (SELECT 1 FROM Post WHERE Title='Java OOP revision partner for the final');
INSERT INTO StudyPost (PostID, SubjectID, Deadline, TeamSize) SELECT p.PostID,(SELECT SubjectID FROM StudySubject WHERE SubjectName='Java' LIMIT 1),DATE_ADD(CURDATE(), INTERVAL 30 DAY),3 FROM Post p WHERE p.Title='Java OOP revision partner for the final' AND NOT EXISTS (SELECT 1 FROM StudyPost x WHERE x.PostID=p.PostID);
INSERT INTO StudyPostSkill (PostID, SkillID, RequiredLevel) SELECT p.PostID,(SELECT SkillID FROM StudySkill WHERE SkillName='Coding Practice' LIMIT 1),'1' FROM Post p WHERE p.Title='Java OOP revision partner for the final' AND NOT EXISTS (SELECT 1 FROM StudyPostSkill y WHERE y.PostID=p.PostID AND y.SkillID=(SELECT SkillID FROM StudySkill WHERE SkillName='Coding Practice' LIMIT 1));
INSERT INTO StudyPostSkill (PostID, SkillID, RequiredLevel) SELECT p.PostID,(SELECT SkillID FROM StudySkill WHERE SkillName='Problem Solving' LIMIT 1),'1' FROM Post p WHERE p.Title='Java OOP revision partner for the final' AND NOT EXISTS (SELECT 1 FROM StudyPostSkill y WHERE y.PostID=p.PostID AND y.SkillID=(SELECT SkillID FROM StudySkill WHERE SkillName='Problem Solving' LIMIT 1));
INSERT INTO Post (StudentID, Category, Title, Description) SELECT StudentID,'Study','Calculus and linear algebra study group','Weekly sessions solving past questions. Need someone who explains clearly.' FROM Student WHERE Email='zahin.oyon@campus.edu' AND NOT EXISTS (SELECT 1 FROM Post WHERE Title='Calculus and linear algebra study group');
INSERT INTO StudyPost (PostID, SubjectID, Deadline, TeamSize) SELECT p.PostID,(SELECT SubjectID FROM StudySubject WHERE SubjectName='Mathematics' LIMIT 1),DATE_ADD(CURDATE(), INTERVAL 30 DAY),4 FROM Post p WHERE p.Title='Calculus and linear algebra study group' AND NOT EXISTS (SELECT 1 FROM StudyPost x WHERE x.PostID=p.PostID);
INSERT INTO StudyPostSkill (PostID, SkillID, RequiredLevel) SELECT p.PostID,(SELECT SkillID FROM StudySkill WHERE SkillName='Mathematical Reasoning' LIMIT 1),'1' FROM Post p WHERE p.Title='Calculus and linear algebra study group' AND NOT EXISTS (SELECT 1 FROM StudyPostSkill y WHERE y.PostID=p.PostID AND y.SkillID=(SELECT SkillID FROM StudySkill WHERE SkillName='Mathematical Reasoning' LIMIT 1));
INSERT INTO StudyPostSkill (PostID, SkillID, RequiredLevel) SELECT p.PostID,(SELECT SkillID FROM StudySkill WHERE SkillName='Explaining Concepts' LIMIT 1),'1' FROM Post p WHERE p.Title='Calculus and linear algebra study group' AND NOT EXISTS (SELECT 1 FROM StudyPostSkill y WHERE y.PostID=p.PostID AND y.SkillID=(SELECT SkillID FROM StudySkill WHERE SkillName='Explaining Concepts' LIMIT 1));
INSERT INTO StudyPostSkill (PostID, SkillID, RequiredLevel) SELECT p.PostID,(SELECT SkillID FROM StudySkill WHERE SkillName='Past Paper Practice' LIMIT 1),'1' FROM Post p WHERE p.Title='Calculus and linear algebra study group' AND NOT EXISTS (SELECT 1 FROM StudyPostSkill y WHERE y.PostID=p.PostID AND y.SkillID=(SELECT SkillID FROM StudySkill WHERE SkillName='Past Paper Practice' LIMIT 1));
INSERT INTO Post (StudentID, Category, Title, Description) SELECT StudentID,'Study','ML exam prep, 2 spots left','Going over regression, SVM and neural network basics before the midterm.' FROM Student WHERE Email='sahrin.mushfika@campus.edu' AND NOT EXISTS (SELECT 1 FROM Post WHERE Title='ML exam prep, 2 spots left');
INSERT INTO StudyPost (PostID, SubjectID, Deadline, TeamSize) SELECT p.PostID,(SELECT SubjectID FROM StudySubject WHERE SubjectName='Machine Learning' LIMIT 1),DATE_ADD(CURDATE(), INTERVAL 30 DAY),3 FROM Post p WHERE p.Title='ML exam prep, 2 spots left' AND NOT EXISTS (SELECT 1 FROM StudyPost x WHERE x.PostID=p.PostID);
INSERT INTO StudyPostSkill (PostID, SkillID, RequiredLevel) SELECT p.PostID,(SELECT SkillID FROM StudySkill WHERE SkillName='Problem Solving' LIMIT 1),'1' FROM Post p WHERE p.Title='ML exam prep, 2 spots left' AND NOT EXISTS (SELECT 1 FROM StudyPostSkill y WHERE y.PostID=p.PostID AND y.SkillID=(SELECT SkillID FROM StudySkill WHERE SkillName='Problem Solving' LIMIT 1));
INSERT INTO StudyPostSkill (PostID, SkillID, RequiredLevel) SELECT p.PostID,(SELECT SkillID FROM StudySkill WHERE SkillName='Note Taking' LIMIT 1),'1' FROM Post p WHERE p.Title='ML exam prep, 2 spots left' AND NOT EXISTS (SELECT 1 FROM StudyPostSkill y WHERE y.PostID=p.PostID AND y.SkillID=(SELECT SkillID FROM StudySkill WHERE SkillName='Note Taking' LIMIT 1));
INSERT INTO Post (StudentID, Category, Title, Description) SELECT StudentID,'Study','Web Tech lab partner: HTML, CSS, JS, PHP','Need a partner to practise lab tasks and review each other''s code.' FROM Student WHERE Email='orchi.tanzeem@campus.edu' AND NOT EXISTS (SELECT 1 FROM Post WHERE Title='Web Tech lab partner: HTML, CSS, JS, PHP');
INSERT INTO StudyPost (PostID, SubjectID, Deadline, TeamSize) SELECT p.PostID,(SELECT SubjectID FROM StudySubject WHERE SubjectName='Web Technology' LIMIT 1),DATE_ADD(CURDATE(), INTERVAL 30 DAY),2 FROM Post p WHERE p.Title='Web Tech lab partner: HTML, CSS, JS, PHP' AND NOT EXISTS (SELECT 1 FROM StudyPost x WHERE x.PostID=p.PostID);
INSERT INTO StudyPostSkill (PostID, SkillID, RequiredLevel) SELECT p.PostID,(SELECT SkillID FROM StudySkill WHERE SkillName='Coding Practice' LIMIT 1),'1' FROM Post p WHERE p.Title='Web Tech lab partner: HTML, CSS, JS, PHP' AND NOT EXISTS (SELECT 1 FROM StudyPostSkill y WHERE y.PostID=p.PostID AND y.SkillID=(SELECT SkillID FROM StudySkill WHERE SkillName='Coding Practice' LIMIT 1));
INSERT INTO StudyPostSkill (PostID, SkillID, RequiredLevel) SELECT p.PostID,(SELECT SkillID FROM StudySkill WHERE SkillName='Group Discussion' LIMIT 1),'1' FROM Post p WHERE p.Title='Web Tech lab partner: HTML, CSS, JS, PHP' AND NOT EXISTS (SELECT 1 FROM StudyPostSkill y WHERE y.PostID=p.PostID AND y.SkillID=(SELECT SkillID FROM StudySkill WHERE SkillName='Group Discussion' LIMIT 1));
INSERT INTO Post (StudentID, Category, Title, Description) SELECT StudentID,'Study','Economics: micro and macro summary group','Making shared summaries of each chapter and quizzing each other.' FROM Student WHERE Email='sahrin.mushfika@campus.edu' AND NOT EXISTS (SELECT 1 FROM Post WHERE Title='Economics: micro and macro summary group');
INSERT INTO StudyPost (PostID, SubjectID, Deadline, TeamSize) SELECT p.PostID,(SELECT SubjectID FROM StudySubject WHERE SubjectName='Economics' LIMIT 1),DATE_ADD(CURDATE(), INTERVAL 30 DAY),4 FROM Post p WHERE p.Title='Economics: micro and macro summary group' AND NOT EXISTS (SELECT 1 FROM StudyPost x WHERE x.PostID=p.PostID);
INSERT INTO StudyPostSkill (PostID, SkillID, RequiredLevel) SELECT p.PostID,(SELECT SkillID FROM StudySkill WHERE SkillName='Note Taking' LIMIT 1),'1' FROM Post p WHERE p.Title='Economics: micro and macro summary group' AND NOT EXISTS (SELECT 1 FROM StudyPostSkill y WHERE y.PostID=p.PostID AND y.SkillID=(SELECT SkillID FROM StudySkill WHERE SkillName='Note Taking' LIMIT 1));
INSERT INTO StudyPostSkill (PostID, SkillID, RequiredLevel) SELECT p.PostID,(SELECT SkillID FROM StudySkill WHERE SkillName='Exam Strategy' LIMIT 1),'1' FROM Post p WHERE p.Title='Economics: micro and macro summary group' AND NOT EXISTS (SELECT 1 FROM StudyPostSkill y WHERE y.PostID=p.PostID AND y.SkillID=(SELECT SkillID FROM StudySkill WHERE SkillName='Exam Strategy' LIMIT 1));
INSERT INTO Post (StudentID, Category, Title, Description) SELECT StudentID,'Study','Accounting problems: journal to final accounts','Looking for someone to solve practice problems with me every evening.' FROM Student WHERE Email='zahin.oyon@campus.edu' AND NOT EXISTS (SELECT 1 FROM Post WHERE Title='Accounting problems: journal to final accounts');
INSERT INTO StudyPost (PostID, SubjectID, Deadline, TeamSize) SELECT p.PostID,(SELECT SubjectID FROM StudySubject WHERE SubjectName='Accounting' LIMIT 1),DATE_ADD(CURDATE(), INTERVAL 30 DAY),3 FROM Post p WHERE p.Title='Accounting problems: journal to final accounts' AND NOT EXISTS (SELECT 1 FROM StudyPost x WHERE x.PostID=p.PostID);
INSERT INTO StudyPostSkill (PostID, SkillID, RequiredLevel) SELECT p.PostID,(SELECT SkillID FROM StudySkill WHERE SkillName='Problem Solving' LIMIT 1),'1' FROM Post p WHERE p.Title='Accounting problems: journal to final accounts' AND NOT EXISTS (SELECT 1 FROM StudyPostSkill y WHERE y.PostID=p.PostID AND y.SkillID=(SELECT SkillID FROM StudySkill WHERE SkillName='Problem Solving' LIMIT 1));
INSERT INTO StudyPostSkill (PostID, SkillID, RequiredLevel) SELECT p.PostID,(SELECT SkillID FROM StudySkill WHERE SkillName='Time Management' LIMIT 1),'1' FROM Post p WHERE p.Title='Accounting problems: journal to final accounts' AND NOT EXISTS (SELECT 1 FROM StudyPostSkill y WHERE y.PostID=p.PostID AND y.SkillID=(SELECT SkillID FROM StudySkill WHERE SkillName='Time Management' LIMIT 1));
INSERT INTO Post (StudentID, Category, Title, Description) SELECT StudentID,'Study','DLC: K-maps, flip-flops and counters','Need a partner to practise design problems and check each other''s circuits.' FROM Student WHERE Email='orchi.tanzeem@campus.edu' AND NOT EXISTS (SELECT 1 FROM Post WHERE Title='DLC: K-maps, flip-flops and counters');
INSERT INTO StudyPost (PostID, SubjectID, Deadline, TeamSize) SELECT p.PostID,(SELECT SubjectID FROM StudySubject WHERE SubjectName='DLC (Digital Logic and Circuits)' LIMIT 1),DATE_ADD(CURDATE(), INTERVAL 30 DAY),3 FROM Post p WHERE p.Title='DLC: K-maps, flip-flops and counters' AND NOT EXISTS (SELECT 1 FROM StudyPost x WHERE x.PostID=p.PostID);
INSERT INTO StudyPostSkill (PostID, SkillID, RequiredLevel) SELECT p.PostID,(SELECT SkillID FROM StudySkill WHERE SkillName='Problem Solving' LIMIT 1),'1' FROM Post p WHERE p.Title='DLC: K-maps, flip-flops and counters' AND NOT EXISTS (SELECT 1 FROM StudyPostSkill y WHERE y.PostID=p.PostID AND y.SkillID=(SELECT SkillID FROM StudySkill WHERE SkillName='Problem Solving' LIMIT 1));
INSERT INTO StudyPostSkill (PostID, SkillID, RequiredLevel) SELECT p.PostID,(SELECT SkillID FROM StudySkill WHERE SkillName='Past Paper Practice' LIMIT 1),'1' FROM Post p WHERE p.Title='DLC: K-maps, flip-flops and counters' AND NOT EXISTS (SELECT 1 FROM StudyPostSkill y WHERE y.PostID=p.PostID AND y.SkillID=(SELECT SkillID FROM StudySkill WHERE SkillName='Past Paper Practice' LIMIT 1));
INSERT INTO Post (StudentID, Category, Title, Description) SELECT StudentID,'Study','IEC: network theorems study buddy','Thevenin, Norton and superposition. I can explain, I need practice questions.' FROM Student WHERE Email='sahrin.mushfika@campus.edu' AND NOT EXISTS (SELECT 1 FROM Post WHERE Title='IEC: network theorems study buddy');
INSERT INTO StudyPost (PostID, SubjectID, Deadline, TeamSize) SELECT p.PostID,(SELECT SubjectID FROM StudySubject WHERE SubjectName='IEC (Introduction to Electrical Circuits)' LIMIT 1),DATE_ADD(CURDATE(), INTERVAL 30 DAY),2 FROM Post p WHERE p.Title='IEC: network theorems study buddy' AND NOT EXISTS (SELECT 1 FROM StudyPost x WHERE x.PostID=p.PostID);
INSERT INTO StudyPostSkill (PostID, SkillID, RequiredLevel) SELECT p.PostID,(SELECT SkillID FROM StudySkill WHERE SkillName='Explaining Concepts' LIMIT 1),'1' FROM Post p WHERE p.Title='IEC: network theorems study buddy' AND NOT EXISTS (SELECT 1 FROM StudyPostSkill y WHERE y.PostID=p.PostID AND y.SkillID=(SELECT SkillID FROM StudySkill WHERE SkillName='Explaining Concepts' LIMIT 1));
INSERT INTO StudyPostSkill (PostID, SkillID, RequiredLevel) SELECT p.PostID,(SELECT SkillID FROM StudySkill WHERE SkillName='Mathematical Reasoning' LIMIT 1),'1' FROM Post p WHERE p.Title='IEC: network theorems study buddy' AND NOT EXISTS (SELECT 1 FROM StudyPostSkill y WHERE y.PostID=p.PostID AND y.SkillID=(SELECT SkillID FROM StudySkill WHERE SkillName='Mathematical Reasoning' LIMIT 1));
INSERT INTO Post (StudentID, Category, Title, Description) SELECT StudentID,'Study','Java assignment help and code review','Group assignment due soon. Need someone to review code and help write the report.' FROM Student WHERE Email='zahin.oyon@campus.edu' AND NOT EXISTS (SELECT 1 FROM Post WHERE Title='Java assignment help and code review');
INSERT INTO StudyPost (PostID, SubjectID, Deadline, TeamSize) SELECT p.PostID,(SELECT SubjectID FROM StudySubject WHERE SubjectName='Java' LIMIT 1),DATE_ADD(CURDATE(), INTERVAL 30 DAY),3 FROM Post p WHERE p.Title='Java assignment help and code review' AND NOT EXISTS (SELECT 1 FROM StudyPost x WHERE x.PostID=p.PostID);
INSERT INTO StudyPostSkill (PostID, SkillID, RequiredLevel) SELECT p.PostID,(SELECT SkillID FROM StudySkill WHERE SkillName='Assignment Writing' LIMIT 1),'1' FROM Post p WHERE p.Title='Java assignment help and code review' AND NOT EXISTS (SELECT 1 FROM StudyPostSkill y WHERE y.PostID=p.PostID AND y.SkillID=(SELECT SkillID FROM StudySkill WHERE SkillName='Assignment Writing' LIMIT 1));
INSERT INTO StudyPostSkill (PostID, SkillID, RequiredLevel) SELECT p.PostID,(SELECT SkillID FROM StudySkill WHERE SkillName='Coding Practice' LIMIT 1),'1' FROM Post p WHERE p.Title='Java assignment help and code review' AND NOT EXISTS (SELECT 1 FROM StudyPostSkill y WHERE y.PostID=p.PostID AND y.SkillID=(SELECT SkillID FROM StudySkill WHERE SkillName='Coding Practice' LIMIT 1));
INSERT INTO Post (StudentID, Category, Title, Description) SELECT StudentID,'Study','Data and ML practice with Python','Cleaning data and training small models together for the lab.' FROM Student WHERE Email='sahrin.mushfika@campus.edu' AND NOT EXISTS (SELECT 1 FROM Post WHERE Title='Data and ML practice with Python');
INSERT INTO StudyPost (PostID, SubjectID, Deadline, TeamSize) SELECT p.PostID,(SELECT SubjectID FROM StudySubject WHERE SubjectName='Machine Learning' LIMIT 1),DATE_ADD(CURDATE(), INTERVAL 30 DAY),3 FROM Post p WHERE p.Title='Data and ML practice with Python' AND NOT EXISTS (SELECT 1 FROM StudyPost x WHERE x.PostID=p.PostID);
INSERT INTO StudyPostSkill (PostID, SkillID, RequiredLevel) SELECT p.PostID,(SELECT SkillID FROM StudySkill WHERE SkillName='Coding Practice' LIMIT 1),'1' FROM Post p WHERE p.Title='Data and ML practice with Python' AND NOT EXISTS (SELECT 1 FROM StudyPostSkill y WHERE y.PostID=p.PostID AND y.SkillID=(SELECT SkillID FROM StudySkill WHERE SkillName='Coding Practice' LIMIT 1));
INSERT INTO StudyPostSkill (PostID, SkillID, RequiredLevel) SELECT p.PostID,(SELECT SkillID FROM StudySkill WHERE SkillName='Group Discussion' LIMIT 1),'1' FROM Post p WHERE p.Title='Data and ML practice with Python' AND NOT EXISTS (SELECT 1 FROM StudyPostSkill y WHERE y.PostID=p.PostID AND y.SkillID=(SELECT SkillID FROM StudySkill WHERE SkillName='Group Discussion' LIMIT 1));
