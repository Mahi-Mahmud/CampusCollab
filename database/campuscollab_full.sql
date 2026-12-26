-- =====================================================================
--  CampusCollab : COMPLETE database  (schema + sample data)
--  phpMyAdmin -> Import -> choose this file -> Go
--  * Safe to run again: tables use IF NOT EXISTS, sample rows are only added when missing.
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

CREATE TABLE IF NOT EXISTS Contest (
  ContestID INT AUTO_INCREMENT PRIMARY KEY,
  ContestName VARCHAR(150) NOT NULL,
  ContestType VARCHAR(60) NOT NULL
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

CREATE TABLE IF NOT EXISTS ContestPost (
  PostID INT PRIMARY KEY,
  ContestID INT NOT NULL,
  Deadline DATE,
  TeamSize INT,
  FOREIGN KEY (PostID) REFERENCES Post(PostID) ON DELETE CASCADE,
  FOREIGN KEY (ContestID) REFERENCES Contest(ContestID) ON DELETE CASCADE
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
INSERT INTO Contest (ContestName, ContestType) SELECT 'National Hackathon','Programming' FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM Contest WHERE ContestName='National Hackathon');
INSERT INTO Contest (ContestName, ContestType) SELECT 'Case Study Cup','Business' FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM Contest WHERE ContestName='Case Study Cup');
INSERT INTO Contest (ContestName, ContestType) SELECT 'Robo Carnival','Robotics' FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM Contest WHERE ContestName='Robo Carnival');
INSERT INTO Contest (ContestName, ContestType) SELECT 'Design Sprint','Design' FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM Contest WHERE ContestName='Design Sprint');
INSERT INTO Contest (ContestName, ContestType) SELECT 'Data Datathon','Data Science' FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM Contest WHERE ContestName='Data Datathon');
INSERT INTO Skill (SkillName) SELECT 'Programming' FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM Skill WHERE SkillName='Programming');
INSERT INTO Skill (SkillName) SELECT 'UI Design' FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM Skill WHERE SkillName='UI Design');
INSERT INTO Skill (SkillName) SELECT 'Hardware' FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM Skill WHERE SkillName='Hardware');
INSERT INTO Skill (SkillName) SELECT 'Data Analysis' FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM Skill WHERE SkillName='Data Analysis');
INSERT INTO Skill (SkillName) SELECT 'Public Speaking' FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM Skill WHERE SkillName='Public Speaking');
INSERT INTO Skill (SkillName) SELECT 'Business Plan' FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM Skill WHERE SkillName='Business Plan');
INSERT INTO Skill (SkillName) SELECT 'Machine Learning' FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM Skill WHERE SkillName='Machine Learning');
INSERT INTO Skill (SkillName) SELECT 'Graphic Design' FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM Skill WHERE SkillName='Graphic Design');
INSERT INTO Skill (SkillName) SELECT 'Video Editing' FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM Skill WHERE SkillName='Video Editing');
INSERT INTO Skill (SkillName) SELECT 'Research Writing' FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM Skill WHERE SkillName='Research Writing');
INSERT INTO Student (Name, Email, Password, Phone, DeptID) SELECT 'Orchi Tanzeem','orchi.tanzeem@campus.edu','pass123','01711000001',(SELECT DeptID FROM Department WHERE DeptName='CSE' LIMIT 1) FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM Student WHERE Email='orchi.tanzeem@campus.edu');
INSERT INTO Student (Name, Email, Password, Phone, DeptID) SELECT 'Zahin Raiyan Oyon','zahin.oyon@campus.edu','pass123','01711000002',(SELECT DeptID FROM Department WHERE DeptName='EEE' LIMIT 1) FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM Student WHERE Email='zahin.oyon@campus.edu');
INSERT INTO Student (Name, Email, Password, Phone, DeptID) SELECT 'Sahrin Mushfika','sahrin.mushfika@campus.edu','pass123','01711000003',(SELECT DeptID FROM Department WHERE DeptName='BBA' LIMIT 1) FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM Student WHERE Email='sahrin.mushfika@campus.edu');

INSERT INTO Post (StudentID, Category, Title, Description) SELECT StudentID,'Contest','Need a coder for the hackathon','Idea is ready, need a strong programmer to build the backend with me.' FROM Student WHERE Email='orchi.tanzeem@campus.edu' AND NOT EXISTS (SELECT 1 FROM Post WHERE Title='Need a coder for the hackathon');
INSERT INTO ContestPost (PostID, ContestID, Deadline, TeamSize) SELECT p.PostID,(SELECT ContestID FROM Contest WHERE ContestName='National Hackathon' LIMIT 1),DATE_ADD(CURDATE(), INTERVAL 30 DAY),4 FROM Post p WHERE p.Title='Need a coder for the hackathon' AND NOT EXISTS (SELECT 1 FROM ContestPost x WHERE x.PostID=p.PostID);
INSERT INTO PostSkill (PostID, SkillID, RequiredLevel) SELECT p.PostID,(SELECT SkillID FROM Skill WHERE SkillName='Programming' LIMIT 1),'1' FROM Post p WHERE p.Title='Need a coder for the hackathon' AND NOT EXISTS (SELECT 1 FROM PostSkill y WHERE y.PostID=p.PostID AND y.SkillID=(SELECT SkillID FROM Skill WHERE SkillName='Programming' LIMIT 1));
INSERT INTO PostSkill (PostID, SkillID, RequiredLevel) SELECT p.PostID,(SELECT SkillID FROM Skill WHERE SkillName='Data Analysis' LIMIT 1),'1' FROM Post p WHERE p.Title='Need a coder for the hackathon' AND NOT EXISTS (SELECT 1 FROM PostSkill y WHERE y.PostID=p.PostID AND y.SkillID=(SELECT SkillID FROM Skill WHERE SkillName='Data Analysis' LIMIT 1));
INSERT INTO Post (StudentID, Category, Title, Description) SELECT StudentID,'Contest','Frontend partner for National Hackathon','I do the server side, need someone for the UI.' FROM Student WHERE Email='zahin.oyon@campus.edu' AND NOT EXISTS (SELECT 1 FROM Post WHERE Title='Frontend partner for National Hackathon');
INSERT INTO ContestPost (PostID, ContestID, Deadline, TeamSize) SELECT p.PostID,(SELECT ContestID FROM Contest WHERE ContestName='National Hackathon' LIMIT 1),DATE_ADD(CURDATE(), INTERVAL 30 DAY),3 FROM Post p WHERE p.Title='Frontend partner for National Hackathon' AND NOT EXISTS (SELECT 1 FROM ContestPost x WHERE x.PostID=p.PostID);
INSERT INTO PostSkill (PostID, SkillID, RequiredLevel) SELECT p.PostID,(SELECT SkillID FROM Skill WHERE SkillName='UI Design' LIMIT 1),'1' FROM Post p WHERE p.Title='Frontend partner for National Hackathon' AND NOT EXISTS (SELECT 1 FROM PostSkill y WHERE y.PostID=p.PostID AND y.SkillID=(SELECT SkillID FROM Skill WHERE SkillName='UI Design' LIMIT 1));
INSERT INTO PostSkill (PostID, SkillID, RequiredLevel) SELECT p.PostID,(SELECT SkillID FROM Skill WHERE SkillName='Programming' LIMIT 1),'1' FROM Post p WHERE p.Title='Frontend partner for National Hackathon' AND NOT EXISTS (SELECT 1 FROM PostSkill y WHERE y.PostID=p.PostID AND y.SkillID=(SELECT SkillID FROM Skill WHERE SkillName='Programming' LIMIT 1));
INSERT INTO Post (StudentID, Category, Title, Description) SELECT StudentID,'Contest','Case Study Cup team, 2 spots left','Looking for people who like numbers and presenting to judges.' FROM Student WHERE Email='sahrin.mushfika@campus.edu' AND NOT EXISTS (SELECT 1 FROM Post WHERE Title='Case Study Cup team, 2 spots left');
INSERT INTO ContestPost (PostID, ContestID, Deadline, TeamSize) SELECT p.PostID,(SELECT ContestID FROM Contest WHERE ContestName='Case Study Cup' LIMIT 1),DATE_ADD(CURDATE(), INTERVAL 30 DAY),3 FROM Post p WHERE p.Title='Case Study Cup team, 2 spots left' AND NOT EXISTS (SELECT 1 FROM ContestPost x WHERE x.PostID=p.PostID);
INSERT INTO PostSkill (PostID, SkillID, RequiredLevel) SELECT p.PostID,(SELECT SkillID FROM Skill WHERE SkillName='Data Analysis' LIMIT 1),'1' FROM Post p WHERE p.Title='Case Study Cup team, 2 spots left' AND NOT EXISTS (SELECT 1 FROM PostSkill y WHERE y.PostID=p.PostID AND y.SkillID=(SELECT SkillID FROM Skill WHERE SkillName='Data Analysis' LIMIT 1));
INSERT INTO PostSkill (PostID, SkillID, RequiredLevel) SELECT p.PostID,(SELECT SkillID FROM Skill WHERE SkillName='Public Speaking' LIMIT 1),'1' FROM Post p WHERE p.Title='Case Study Cup team, 2 spots left' AND NOT EXISTS (SELECT 1 FROM PostSkill y WHERE y.PostID=p.PostID AND y.SkillID=(SELECT SkillID FROM Skill WHERE SkillName='Public Speaking' LIMIT 1));
INSERT INTO PostSkill (PostID, SkillID, RequiredLevel) SELECT p.PostID,(SELECT SkillID FROM Skill WHERE SkillName='Business Plan' LIMIT 1),'1' FROM Post p WHERE p.Title='Case Study Cup team, 2 spots left' AND NOT EXISTS (SELECT 1 FROM PostSkill y WHERE y.PostID=p.PostID AND y.SkillID=(SELECT SkillID FROM Skill WHERE SkillName='Business Plan' LIMIT 1));
INSERT INTO Post (StudentID, Category, Title, Description) SELECT StudentID,'Contest','Business plan partner for Case Cup','Need someone to write the business plan and financials.' FROM Student WHERE Email='orchi.tanzeem@campus.edu' AND NOT EXISTS (SELECT 1 FROM Post WHERE Title='Business plan partner for Case Cup');
INSERT INTO ContestPost (PostID, ContestID, Deadline, TeamSize) SELECT p.PostID,(SELECT ContestID FROM Contest WHERE ContestName='Case Study Cup' LIMIT 1),DATE_ADD(CURDATE(), INTERVAL 30 DAY),3 FROM Post p WHERE p.Title='Business plan partner for Case Cup' AND NOT EXISTS (SELECT 1 FROM ContestPost x WHERE x.PostID=p.PostID);
INSERT INTO PostSkill (PostID, SkillID, RequiredLevel) SELECT p.PostID,(SELECT SkillID FROM Skill WHERE SkillName='Business Plan' LIMIT 1),'1' FROM Post p WHERE p.Title='Business plan partner for Case Cup' AND NOT EXISTS (SELECT 1 FROM PostSkill y WHERE y.PostID=p.PostID AND y.SkillID=(SELECT SkillID FROM Skill WHERE SkillName='Business Plan' LIMIT 1));
INSERT INTO PostSkill (PostID, SkillID, RequiredLevel) SELECT p.PostID,(SELECT SkillID FROM Skill WHERE SkillName='Data Analysis' LIMIT 1),'1' FROM Post p WHERE p.Title='Business plan partner for Case Cup' AND NOT EXISTS (SELECT 1 FROM PostSkill y WHERE y.PostID=p.PostID AND y.SkillID=(SELECT SkillID FROM Skill WHERE SkillName='Data Analysis' LIMIT 1));
INSERT INTO Post (StudentID, Category, Title, Description) SELECT StudentID,'Contest','Robot line-follower build','Circuits are done. Need someone for the control code.' FROM Student WHERE Email='sahrin.mushfika@campus.edu' AND NOT EXISTS (SELECT 1 FROM Post WHERE Title='Robot line-follower build');
INSERT INTO ContestPost (PostID, ContestID, Deadline, TeamSize) SELECT p.PostID,(SELECT ContestID FROM Contest WHERE ContestName='Robo Carnival' LIMIT 1),DATE_ADD(CURDATE(), INTERVAL 30 DAY),3 FROM Post p WHERE p.Title='Robot line-follower build' AND NOT EXISTS (SELECT 1 FROM ContestPost x WHERE x.PostID=p.PostID);
INSERT INTO PostSkill (PostID, SkillID, RequiredLevel) SELECT p.PostID,(SELECT SkillID FROM Skill WHERE SkillName='Programming' LIMIT 1),'1' FROM Post p WHERE p.Title='Robot line-follower build' AND NOT EXISTS (SELECT 1 FROM PostSkill y WHERE y.PostID=p.PostID AND y.SkillID=(SELECT SkillID FROM Skill WHERE SkillName='Programming' LIMIT 1));
INSERT INTO PostSkill (PostID, SkillID, RequiredLevel) SELECT p.PostID,(SELECT SkillID FROM Skill WHERE SkillName='Public Speaking' LIMIT 1),'1' FROM Post p WHERE p.Title='Robot line-follower build' AND NOT EXISTS (SELECT 1 FROM PostSkill y WHERE y.PostID=p.PostID AND y.SkillID=(SELECT SkillID FROM Skill WHERE SkillName='Public Speaking' LIMIT 1));
INSERT INTO Post (StudentID, Category, Title, Description) SELECT StudentID,'Contest','Robo Carnival presenter wanted','Our robot is ready, we need a confident speaker for the demo.' FROM Student WHERE Email='zahin.oyon@campus.edu' AND NOT EXISTS (SELECT 1 FROM Post WHERE Title='Robo Carnival presenter wanted');
INSERT INTO ContestPost (PostID, ContestID, Deadline, TeamSize) SELECT p.PostID,(SELECT ContestID FROM Contest WHERE ContestName='Robo Carnival' LIMIT 1),DATE_ADD(CURDATE(), INTERVAL 30 DAY),3 FROM Post p WHERE p.Title='Robo Carnival presenter wanted' AND NOT EXISTS (SELECT 1 FROM ContestPost x WHERE x.PostID=p.PostID);
INSERT INTO PostSkill (PostID, SkillID, RequiredLevel) SELECT p.PostID,(SELECT SkillID FROM Skill WHERE SkillName='Public Speaking' LIMIT 1),'1' FROM Post p WHERE p.Title='Robo Carnival presenter wanted' AND NOT EXISTS (SELECT 1 FROM PostSkill y WHERE y.PostID=p.PostID AND y.SkillID=(SELECT SkillID FROM Skill WHERE SkillName='Public Speaking' LIMIT 1));
INSERT INTO PostSkill (PostID, SkillID, RequiredLevel) SELECT p.PostID,(SELECT SkillID FROM Skill WHERE SkillName='UI Design' LIMIT 1),'1' FROM Post p WHERE p.Title='Robo Carnival presenter wanted' AND NOT EXISTS (SELECT 1 FROM PostSkill y WHERE y.PostID=p.PostID AND y.SkillID=(SELECT SkillID FROM Skill WHERE SkillName='UI Design' LIMIT 1));
INSERT INTO Post (StudentID, Category, Title, Description) SELECT StudentID,'Contest','Design Sprint partner wanted','Redesigning the campus app in 48 hours. Need a UI person.' FROM Student WHERE Email='zahin.oyon@campus.edu' AND NOT EXISTS (SELECT 1 FROM Post WHERE Title='Design Sprint partner wanted');
INSERT INTO ContestPost (PostID, ContestID, Deadline, TeamSize) SELECT p.PostID,(SELECT ContestID FROM Contest WHERE ContestName='Design Sprint' LIMIT 1),DATE_ADD(CURDATE(), INTERVAL 30 DAY),3 FROM Post p WHERE p.Title='Design Sprint partner wanted' AND NOT EXISTS (SELECT 1 FROM ContestPost x WHERE x.PostID=p.PostID);
INSERT INTO PostSkill (PostID, SkillID, RequiredLevel) SELECT p.PostID,(SELECT SkillID FROM Skill WHERE SkillName='UI Design' LIMIT 1),'1' FROM Post p WHERE p.Title='Design Sprint partner wanted' AND NOT EXISTS (SELECT 1 FROM PostSkill y WHERE y.PostID=p.PostID AND y.SkillID=(SELECT SkillID FROM Skill WHERE SkillName='UI Design' LIMIT 1));
INSERT INTO PostSkill (PostID, SkillID, RequiredLevel) SELECT p.PostID,(SELECT SkillID FROM Skill WHERE SkillName='Public Speaking' LIMIT 1),'1' FROM Post p WHERE p.Title='Design Sprint partner wanted' AND NOT EXISTS (SELECT 1 FROM PostSkill y WHERE y.PostID=p.PostID AND y.SkillID=(SELECT SkillID FROM Skill WHERE SkillName='Public Speaking' LIMIT 1));
INSERT INTO Post (StudentID, Category, Title, Description) SELECT StudentID,'Contest','Design Sprint: coder for prototype','I design, need someone to turn it into a working prototype.' FROM Student WHERE Email='orchi.tanzeem@campus.edu' AND NOT EXISTS (SELECT 1 FROM Post WHERE Title='Design Sprint: coder for prototype');
INSERT INTO ContestPost (PostID, ContestID, Deadline, TeamSize) SELECT p.PostID,(SELECT ContestID FROM Contest WHERE ContestName='Design Sprint' LIMIT 1),DATE_ADD(CURDATE(), INTERVAL 30 DAY),2 FROM Post p WHERE p.Title='Design Sprint: coder for prototype' AND NOT EXISTS (SELECT 1 FROM ContestPost x WHERE x.PostID=p.PostID);
INSERT INTO PostSkill (PostID, SkillID, RequiredLevel) SELECT p.PostID,(SELECT SkillID FROM Skill WHERE SkillName='Programming' LIMIT 1),'1' FROM Post p WHERE p.Title='Design Sprint: coder for prototype' AND NOT EXISTS (SELECT 1 FROM PostSkill y WHERE y.PostID=p.PostID AND y.SkillID=(SELECT SkillID FROM Skill WHERE SkillName='Programming' LIMIT 1));
INSERT INTO PostSkill (PostID, SkillID, RequiredLevel) SELECT p.PostID,(SELECT SkillID FROM Skill WHERE SkillName='UI Design' LIMIT 1),'1' FROM Post p WHERE p.Title='Design Sprint: coder for prototype' AND NOT EXISTS (SELECT 1 FROM PostSkill y WHERE y.PostID=p.PostID AND y.SkillID=(SELECT SkillID FROM Skill WHERE SkillName='UI Design' LIMIT 1));
INSERT INTO Post (StudentID, Category, Title, Description) SELECT StudentID,'Contest','Datathon team needs data analyst','We have the dataset, need someone strong in analysis and charts.' FROM Student WHERE Email='sahrin.mushfika@campus.edu' AND NOT EXISTS (SELECT 1 FROM Post WHERE Title='Datathon team needs data analyst');
INSERT INTO ContestPost (PostID, ContestID, Deadline, TeamSize) SELECT p.PostID,(SELECT ContestID FROM Contest WHERE ContestName='Data Datathon' LIMIT 1),DATE_ADD(CURDATE(), INTERVAL 30 DAY),4 FROM Post p WHERE p.Title='Datathon team needs data analyst' AND NOT EXISTS (SELECT 1 FROM ContestPost x WHERE x.PostID=p.PostID);
INSERT INTO PostSkill (PostID, SkillID, RequiredLevel) SELECT p.PostID,(SELECT SkillID FROM Skill WHERE SkillName='Data Analysis' LIMIT 1),'1' FROM Post p WHERE p.Title='Datathon team needs data analyst' AND NOT EXISTS (SELECT 1 FROM PostSkill y WHERE y.PostID=p.PostID AND y.SkillID=(SELECT SkillID FROM Skill WHERE SkillName='Data Analysis' LIMIT 1));
INSERT INTO PostSkill (PostID, SkillID, RequiredLevel) SELECT p.PostID,(SELECT SkillID FROM Skill WHERE SkillName='Programming' LIMIT 1),'1' FROM Post p WHERE p.Title='Datathon team needs data analyst' AND NOT EXISTS (SELECT 1 FROM PostSkill y WHERE y.PostID=p.PostID AND y.SkillID=(SELECT SkillID FROM Skill WHERE SkillName='Programming' LIMIT 1));
INSERT INTO Post (StudentID, Category, Title, Description) SELECT StudentID,'Contest','Datathon partner, beginner friendly','Learning together. Any skill level is fine.' FROM Student WHERE Email='orchi.tanzeem@campus.edu' AND NOT EXISTS (SELECT 1 FROM Post WHERE Title='Datathon partner, beginner friendly');
INSERT INTO ContestPost (PostID, ContestID, Deadline, TeamSize) SELECT p.PostID,(SELECT ContestID FROM Contest WHERE ContestName='Data Datathon' LIMIT 1),DATE_ADD(CURDATE(), INTERVAL 30 DAY),2 FROM Post p WHERE p.Title='Datathon partner, beginner friendly' AND NOT EXISTS (SELECT 1 FROM ContestPost x WHERE x.PostID=p.PostID);
INSERT INTO PostSkill (PostID, SkillID, RequiredLevel) SELECT p.PostID,(SELECT SkillID FROM Skill WHERE SkillName='Data Analysis' LIMIT 1),'1' FROM Post p WHERE p.Title='Datathon partner, beginner friendly' AND NOT EXISTS (SELECT 1 FROM PostSkill y WHERE y.PostID=p.PostID AND y.SkillID=(SELECT SkillID FROM Skill WHERE SkillName='Data Analysis' LIMIT 1));
INSERT INTO PostSkill (PostID, SkillID, RequiredLevel) SELECT p.PostID,(SELECT SkillID FROM Skill WHERE SkillName='Business Plan' LIMIT 1),'1' FROM Post p WHERE p.Title='Datathon partner, beginner friendly' AND NOT EXISTS (SELECT 1 FROM PostSkill y WHERE y.PostID=p.PostID AND y.SkillID=(SELECT SkillID FROM Skill WHERE SkillName='Business Plan' LIMIT 1));
INSERT INTO Post (StudentID, Category, Title, Description) SELECT StudentID,'Contest','Hardware + UI partners for smart campus hackathon','Building a smart campus device. Need someone for the circuit and someone for the screen UI.' FROM Student WHERE Email='orchi.tanzeem@campus.edu' AND NOT EXISTS (SELECT 1 FROM Post WHERE Title='Hardware + UI partners for smart campus hackathon');
INSERT INTO ContestPost (PostID, ContestID, Deadline, TeamSize) SELECT p.PostID,(SELECT ContestID FROM Contest WHERE ContestName='National Hackathon' LIMIT 1),DATE_ADD(CURDATE(), INTERVAL 30 DAY),4 FROM Post p WHERE p.Title='Hardware + UI partners for smart campus hackathon' AND NOT EXISTS (SELECT 1 FROM ContestPost x WHERE x.PostID=p.PostID);
INSERT INTO PostSkill (PostID, SkillID, RequiredLevel) SELECT p.PostID,(SELECT SkillID FROM Skill WHERE SkillName='Hardware' LIMIT 1),'1' FROM Post p WHERE p.Title='Hardware + UI partners for smart campus hackathon' AND NOT EXISTS (SELECT 1 FROM PostSkill y WHERE y.PostID=p.PostID AND y.SkillID=(SELECT SkillID FROM Skill WHERE SkillName='Hardware' LIMIT 1));
INSERT INTO PostSkill (PostID, SkillID, RequiredLevel) SELECT p.PostID,(SELECT SkillID FROM Skill WHERE SkillName='UI Design' LIMIT 1),'1' FROM Post p WHERE p.Title='Hardware + UI partners for smart campus hackathon' AND NOT EXISTS (SELECT 1 FROM PostSkill y WHERE y.PostID=p.PostID AND y.SkillID=(SELECT SkillID FROM Skill WHERE SkillName='UI Design' LIMIT 1));
INSERT INTO Post (StudentID, Category, Title, Description) SELECT StudentID,'Contest','IoT hackathon: embedded coder needed','Sensors are ready. Need a programmer who is comfortable with hardware.' FROM Student WHERE Email='zahin.oyon@campus.edu' AND NOT EXISTS (SELECT 1 FROM Post WHERE Title='IoT hackathon: embedded coder needed');
INSERT INTO ContestPost (PostID, ContestID, Deadline, TeamSize) SELECT p.PostID,(SELECT ContestID FROM Contest WHERE ContestName='National Hackathon' LIMIT 1),DATE_ADD(CURDATE(), INTERVAL 30 DAY),3 FROM Post p WHERE p.Title='IoT hackathon: embedded coder needed' AND NOT EXISTS (SELECT 1 FROM ContestPost x WHERE x.PostID=p.PostID);
INSERT INTO PostSkill (PostID, SkillID, RequiredLevel) SELECT p.PostID,(SELECT SkillID FROM Skill WHERE SkillName='Programming' LIMIT 1),'1' FROM Post p WHERE p.Title='IoT hackathon: embedded coder needed' AND NOT EXISTS (SELECT 1 FROM PostSkill y WHERE y.PostID=p.PostID AND y.SkillID=(SELECT SkillID FROM Skill WHERE SkillName='Programming' LIMIT 1));
INSERT INTO PostSkill (PostID, SkillID, RequiredLevel) SELECT p.PostID,(SELECT SkillID FROM Skill WHERE SkillName='Hardware' LIMIT 1),'1' FROM Post p WHERE p.Title='IoT hackathon: embedded coder needed' AND NOT EXISTS (SELECT 1 FROM PostSkill y WHERE y.PostID=p.PostID AND y.SkillID=(SELECT SkillID FROM Skill WHERE SkillName='Hardware' LIMIT 1));
INSERT INTO Post (StudentID, Category, Title, Description) SELECT StudentID,'Contest','Robot needs a hardware builder','Software is done. Need someone to build the chassis and wire the motors.' FROM Student WHERE Email='sahrin.mushfika@campus.edu' AND NOT EXISTS (SELECT 1 FROM Post WHERE Title='Robot needs a hardware builder');
INSERT INTO ContestPost (PostID, ContestID, Deadline, TeamSize) SELECT p.PostID,(SELECT ContestID FROM Contest WHERE ContestName='Robo Carnival' LIMIT 1),DATE_ADD(CURDATE(), INTERVAL 30 DAY),3 FROM Post p WHERE p.Title='Robot needs a hardware builder' AND NOT EXISTS (SELECT 1 FROM ContestPost x WHERE x.PostID=p.PostID);
INSERT INTO PostSkill (PostID, SkillID, RequiredLevel) SELECT p.PostID,(SELECT SkillID FROM Skill WHERE SkillName='Hardware' LIMIT 1),'1' FROM Post p WHERE p.Title='Robot needs a hardware builder' AND NOT EXISTS (SELECT 1 FROM PostSkill y WHERE y.PostID=p.PostID AND y.SkillID=(SELECT SkillID FROM Skill WHERE SkillName='Hardware' LIMIT 1));
INSERT INTO Post (StudentID, Category, Title, Description) SELECT StudentID,'Contest','Robot control dashboard, UI designer wanted','Our robot has a tablet controller. Need a clean UI and someone to wire it to the code.' FROM Student WHERE Email='orchi.tanzeem@campus.edu' AND NOT EXISTS (SELECT 1 FROM Post WHERE Title='Robot control dashboard, UI designer wanted');
INSERT INTO ContestPost (PostID, ContestID, Deadline, TeamSize) SELECT p.PostID,(SELECT ContestID FROM Contest WHERE ContestName='Robo Carnival' LIMIT 1),DATE_ADD(CURDATE(), INTERVAL 30 DAY),3 FROM Post p WHERE p.Title='Robot control dashboard, UI designer wanted' AND NOT EXISTS (SELECT 1 FROM ContestPost x WHERE x.PostID=p.PostID);
INSERT INTO PostSkill (PostID, SkillID, RequiredLevel) SELECT p.PostID,(SELECT SkillID FROM Skill WHERE SkillName='UI Design' LIMIT 1),'1' FROM Post p WHERE p.Title='Robot control dashboard, UI designer wanted' AND NOT EXISTS (SELECT 1 FROM PostSkill y WHERE y.PostID=p.PostID AND y.SkillID=(SELECT SkillID FROM Skill WHERE SkillName='UI Design' LIMIT 1));
INSERT INTO PostSkill (PostID, SkillID, RequiredLevel) SELECT p.PostID,(SELECT SkillID FROM Skill WHERE SkillName='Programming' LIMIT 1),'1' FROM Post p WHERE p.Title='Robot control dashboard, UI designer wanted' AND NOT EXISTS (SELECT 1 FROM PostSkill y WHERE y.PostID=p.PostID AND y.SkillID=(SELECT SkillID FROM Skill WHERE SkillName='Programming' LIMIT 1));
INSERT INTO Post (StudentID, Category, Title, Description) SELECT StudentID,'Contest','Demo video editor and presenter for Robo Carnival','We need a short demo video and a confident presenter.' FROM Student WHERE Email='zahin.oyon@campus.edu' AND NOT EXISTS (SELECT 1 FROM Post WHERE Title='Demo video editor and presenter for Robo Carnival');
INSERT INTO ContestPost (PostID, ContestID, Deadline, TeamSize) SELECT p.PostID,(SELECT ContestID FROM Contest WHERE ContestName='Robo Carnival' LIMIT 1),DATE_ADD(CURDATE(), INTERVAL 30 DAY),3 FROM Post p WHERE p.Title='Demo video editor and presenter for Robo Carnival' AND NOT EXISTS (SELECT 1 FROM ContestPost x WHERE x.PostID=p.PostID);
INSERT INTO PostSkill (PostID, SkillID, RequiredLevel) SELECT p.PostID,(SELECT SkillID FROM Skill WHERE SkillName='Video Editing' LIMIT 1),'1' FROM Post p WHERE p.Title='Demo video editor and presenter for Robo Carnival' AND NOT EXISTS (SELECT 1 FROM PostSkill y WHERE y.PostID=p.PostID AND y.SkillID=(SELECT SkillID FROM Skill WHERE SkillName='Video Editing' LIMIT 1));
INSERT INTO PostSkill (PostID, SkillID, RequiredLevel) SELECT p.PostID,(SELECT SkillID FROM Skill WHERE SkillName='Public Speaking' LIMIT 1),'1' FROM Post p WHERE p.Title='Demo video editor and presenter for Robo Carnival' AND NOT EXISTS (SELECT 1 FROM PostSkill y WHERE y.PostID=p.PostID AND y.SkillID=(SELECT SkillID FROM Skill WHERE SkillName='Public Speaking' LIMIT 1));
INSERT INTO Post (StudentID, Category, Title, Description) SELECT StudentID,'Contest','UI/UX designer for campus app redesign','Redesigning the campus app in 48 hours. Need strong UI skills.' FROM Student WHERE Email='sahrin.mushfika@campus.edu' AND NOT EXISTS (SELECT 1 FROM Post WHERE Title='UI/UX designer for campus app redesign');
INSERT INTO ContestPost (PostID, ContestID, Deadline, TeamSize) SELECT p.PostID,(SELECT ContestID FROM Contest WHERE ContestName='Design Sprint' LIMIT 1),DATE_ADD(CURDATE(), INTERVAL 30 DAY),3 FROM Post p WHERE p.Title='UI/UX designer for campus app redesign' AND NOT EXISTS (SELECT 1 FROM ContestPost x WHERE x.PostID=p.PostID);
INSERT INTO PostSkill (PostID, SkillID, RequiredLevel) SELECT p.PostID,(SELECT SkillID FROM Skill WHERE SkillName='UI Design' LIMIT 1),'1' FROM Post p WHERE p.Title='UI/UX designer for campus app redesign' AND NOT EXISTS (SELECT 1 FROM PostSkill y WHERE y.PostID=p.PostID AND y.SkillID=(SELECT SkillID FROM Skill WHERE SkillName='UI Design' LIMIT 1));
INSERT INTO Post (StudentID, Category, Title, Description) SELECT StudentID,'Contest','Graphic designer and UI partner for Design Sprint','Branding plus screens. Looking for two design-minded teammates.' FROM Student WHERE Email='orchi.tanzeem@campus.edu' AND NOT EXISTS (SELECT 1 FROM Post WHERE Title='Graphic designer and UI partner for Design Sprint');
INSERT INTO ContestPost (PostID, ContestID, Deadline, TeamSize) SELECT p.PostID,(SELECT ContestID FROM Contest WHERE ContestName='Design Sprint' LIMIT 1),DATE_ADD(CURDATE(), INTERVAL 30 DAY),3 FROM Post p WHERE p.Title='Graphic designer and UI partner for Design Sprint' AND NOT EXISTS (SELECT 1 FROM ContestPost x WHERE x.PostID=p.PostID);
INSERT INTO PostSkill (PostID, SkillID, RequiredLevel) SELECT p.PostID,(SELECT SkillID FROM Skill WHERE SkillName='Graphic Design' LIMIT 1),'1' FROM Post p WHERE p.Title='Graphic designer and UI partner for Design Sprint' AND NOT EXISTS (SELECT 1 FROM PostSkill y WHERE y.PostID=p.PostID AND y.SkillID=(SELECT SkillID FROM Skill WHERE SkillName='Graphic Design' LIMIT 1));
INSERT INTO PostSkill (PostID, SkillID, RequiredLevel) SELECT p.PostID,(SELECT SkillID FROM Skill WHERE SkillName='UI Design' LIMIT 1),'1' FROM Post p WHERE p.Title='Graphic designer and UI partner for Design Sprint' AND NOT EXISTS (SELECT 1 FROM PostSkill y WHERE y.PostID=p.PostID AND y.SkillID=(SELECT SkillID FROM Skill WHERE SkillName='UI Design' LIMIT 1));
INSERT INTO Post (StudentID, Category, Title, Description) SELECT StudentID,'Contest','Hardware kiosk prototype, UI and hardware','Prototype a self-service kiosk. Need someone for the touchscreen UI and someone for the hardware.' FROM Student WHERE Email='zahin.oyon@campus.edu' AND NOT EXISTS (SELECT 1 FROM Post WHERE Title='Hardware kiosk prototype, UI and hardware');
INSERT INTO ContestPost (PostID, ContestID, Deadline, TeamSize) SELECT p.PostID,(SELECT ContestID FROM Contest WHERE ContestName='Design Sprint' LIMIT 1),DATE_ADD(CURDATE(), INTERVAL 30 DAY),4 FROM Post p WHERE p.Title='Hardware kiosk prototype, UI and hardware' AND NOT EXISTS (SELECT 1 FROM ContestPost x WHERE x.PostID=p.PostID);
INSERT INTO PostSkill (PostID, SkillID, RequiredLevel) SELECT p.PostID,(SELECT SkillID FROM Skill WHERE SkillName='Hardware' LIMIT 1),'1' FROM Post p WHERE p.Title='Hardware kiosk prototype, UI and hardware' AND NOT EXISTS (SELECT 1 FROM PostSkill y WHERE y.PostID=p.PostID AND y.SkillID=(SELECT SkillID FROM Skill WHERE SkillName='Hardware' LIMIT 1));
INSERT INTO PostSkill (PostID, SkillID, RequiredLevel) SELECT p.PostID,(SELECT SkillID FROM Skill WHERE SkillName='UI Design' LIMIT 1),'1' FROM Post p WHERE p.Title='Hardware kiosk prototype, UI and hardware' AND NOT EXISTS (SELECT 1 FROM PostSkill y WHERE y.PostID=p.PostID AND y.SkillID=(SELECT SkillID FROM Skill WHERE SkillName='UI Design' LIMIT 1));
INSERT INTO Post (StudentID, Category, Title, Description) SELECT StudentID,'Contest','Machine learning partner for Datathon','We have the dataset. Need someone for models and someone for analysis.' FROM Student WHERE Email='sahrin.mushfika@campus.edu' AND NOT EXISTS (SELECT 1 FROM Post WHERE Title='Machine learning partner for Datathon');
INSERT INTO ContestPost (PostID, ContestID, Deadline, TeamSize) SELECT p.PostID,(SELECT ContestID FROM Contest WHERE ContestName='Data Datathon' LIMIT 1),DATE_ADD(CURDATE(), INTERVAL 30 DAY),3 FROM Post p WHERE p.Title='Machine learning partner for Datathon' AND NOT EXISTS (SELECT 1 FROM ContestPost x WHERE x.PostID=p.PostID);
INSERT INTO PostSkill (PostID, SkillID, RequiredLevel) SELECT p.PostID,(SELECT SkillID FROM Skill WHERE SkillName='Machine Learning' LIMIT 1),'1' FROM Post p WHERE p.Title='Machine learning partner for Datathon' AND NOT EXISTS (SELECT 1 FROM PostSkill y WHERE y.PostID=p.PostID AND y.SkillID=(SELECT SkillID FROM Skill WHERE SkillName='Machine Learning' LIMIT 1));
INSERT INTO PostSkill (PostID, SkillID, RequiredLevel) SELECT p.PostID,(SELECT SkillID FROM Skill WHERE SkillName='Data Analysis' LIMIT 1),'1' FROM Post p WHERE p.Title='Machine learning partner for Datathon' AND NOT EXISTS (SELECT 1 FROM PostSkill y WHERE y.PostID=p.PostID AND y.SkillID=(SELECT SkillID FROM Skill WHERE SkillName='Data Analysis' LIMIT 1));
INSERT INTO Post (StudentID, Category, Title, Description) SELECT StudentID,'Contest','Data visualization UI for Datathon','Analysis is done, need a clean dashboard UI to present it.' FROM Student WHERE Email='orchi.tanzeem@campus.edu' AND NOT EXISTS (SELECT 1 FROM Post WHERE Title='Data visualization UI for Datathon');
INSERT INTO ContestPost (PostID, ContestID, Deadline, TeamSize) SELECT p.PostID,(SELECT ContestID FROM Contest WHERE ContestName='Data Datathon' LIMIT 1),DATE_ADD(CURDATE(), INTERVAL 30 DAY),3 FROM Post p WHERE p.Title='Data visualization UI for Datathon' AND NOT EXISTS (SELECT 1 FROM ContestPost x WHERE x.PostID=p.PostID);
INSERT INTO PostSkill (PostID, SkillID, RequiredLevel) SELECT p.PostID,(SELECT SkillID FROM Skill WHERE SkillName='Data Analysis' LIMIT 1),'1' FROM Post p WHERE p.Title='Data visualization UI for Datathon' AND NOT EXISTS (SELECT 1 FROM PostSkill y WHERE y.PostID=p.PostID AND y.SkillID=(SELECT SkillID FROM Skill WHERE SkillName='Data Analysis' LIMIT 1));
INSERT INTO PostSkill (PostID, SkillID, RequiredLevel) SELECT p.PostID,(SELECT SkillID FROM Skill WHERE SkillName='UI Design' LIMIT 1),'1' FROM Post p WHERE p.Title='Data visualization UI for Datathon' AND NOT EXISTS (SELECT 1 FROM PostSkill y WHERE y.PostID=p.PostID AND y.SkillID=(SELECT SkillID FROM Skill WHERE SkillName='UI Design' LIMIT 1));
INSERT INTO Post (StudentID, Category, Title, Description) SELECT StudentID,'Contest','Presenter and business plan writer for Case Study Cup','Looking for a speaker and someone good with numbers and plans.' FROM Student WHERE Email='zahin.oyon@campus.edu' AND NOT EXISTS (SELECT 1 FROM Post WHERE Title='Presenter and business plan writer for Case Study Cup');
INSERT INTO ContestPost (PostID, ContestID, Deadline, TeamSize) SELECT p.PostID,(SELECT ContestID FROM Contest WHERE ContestName='Case Study Cup' LIMIT 1),DATE_ADD(CURDATE(), INTERVAL 30 DAY),3 FROM Post p WHERE p.Title='Presenter and business plan writer for Case Study Cup' AND NOT EXISTS (SELECT 1 FROM ContestPost x WHERE x.PostID=p.PostID);
INSERT INTO PostSkill (PostID, SkillID, RequiredLevel) SELECT p.PostID,(SELECT SkillID FROM Skill WHERE SkillName='Public Speaking' LIMIT 1),'1' FROM Post p WHERE p.Title='Presenter and business plan writer for Case Study Cup' AND NOT EXISTS (SELECT 1 FROM PostSkill y WHERE y.PostID=p.PostID AND y.SkillID=(SELECT SkillID FROM Skill WHERE SkillName='Public Speaking' LIMIT 1));
INSERT INTO PostSkill (PostID, SkillID, RequiredLevel) SELECT p.PostID,(SELECT SkillID FROM Skill WHERE SkillName='Business Plan' LIMIT 1),'1' FROM Post p WHERE p.Title='Presenter and business plan writer for Case Study Cup' AND NOT EXISTS (SELECT 1 FROM PostSkill y WHERE y.PostID=p.PostID AND y.SkillID=(SELECT SkillID FROM Skill WHERE SkillName='Business Plan' LIMIT 1));
INSERT INTO Post (StudentID, Category, Title, Description) SELECT StudentID,'Contest','Research writer for Case Study Cup','Need someone who can research and write the case report.' FROM Student WHERE Email='sahrin.mushfika@campus.edu' AND NOT EXISTS (SELECT 1 FROM Post WHERE Title='Research writer for Case Study Cup');
INSERT INTO ContestPost (PostID, ContestID, Deadline, TeamSize) SELECT p.PostID,(SELECT ContestID FROM Contest WHERE ContestName='Case Study Cup' LIMIT 1),DATE_ADD(CURDATE(), INTERVAL 30 DAY),3 FROM Post p WHERE p.Title='Research writer for Case Study Cup' AND NOT EXISTS (SELECT 1 FROM ContestPost x WHERE x.PostID=p.PostID);
INSERT INTO PostSkill (PostID, SkillID, RequiredLevel) SELECT p.PostID,(SELECT SkillID FROM Skill WHERE SkillName='Research Writing' LIMIT 1),'1' FROM Post p WHERE p.Title='Research writer for Case Study Cup' AND NOT EXISTS (SELECT 1 FROM PostSkill y WHERE y.PostID=p.PostID AND y.SkillID=(SELECT SkillID FROM Skill WHERE SkillName='Research Writing' LIMIT 1));
INSERT INTO PostSkill (PostID, SkillID, RequiredLevel) SELECT p.PostID,(SELECT SkillID FROM Skill WHERE SkillName='Business Plan' LIMIT 1),'1' FROM Post p WHERE p.Title='Research writer for Case Study Cup' AND NOT EXISTS (SELECT 1 FROM PostSkill y WHERE y.PostID=p.PostID AND y.SkillID=(SELECT SkillID FROM Skill WHERE SkillName='Business Plan' LIMIT 1));
