-- CampusCollab : GROUP PROJECT FINDER database (import in phpMyAdmin)
-- Safe to run again. Nothing is deleted. Same database (campuscollab) as the other finders.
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

-- courses a group post can be about (replaces Contest / ResearchTopic); CourseArea = the field of the course
CREATE TABLE IF NOT EXISTS GroupCourse (
  CourseID INT AUTO_INCREMENT PRIMARY KEY,
  CourseName VARCHAR(150) NOT NULL,
  CourseArea VARCHAR(60) NOT NULL
) ENGINE=InnoDB;

-- skills that matter for grouping together (separate from the contest/thesis Skill table)
CREATE TABLE IF NOT EXISTS GroupSkill (
  SkillID INT AUTO_INCREMENT PRIMARY KEY,
  SkillName VARCHAR(100) NOT NULL
) ENGINE=InnoDB;

-- extra columns of a Study post (replaces ContestPost / ThesisPost); Deadline = exam or submission date
CREATE TABLE IF NOT EXISTS GroupPost (
  PostID INT PRIMARY KEY,
  CourseID INT NOT NULL,
  Deadline DATE,
  TeamSize INT,
  FOREIGN KEY (PostID) REFERENCES Post(PostID) ON DELETE CASCADE,
  FOREIGN KEY (CourseID) REFERENCES GroupCourse(CourseID) ON DELETE CASCADE
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS GroupPostSkill (
  PostID INT NOT NULL,
  SkillID INT NOT NULL,
  RequiredLevel VARCHAR(5) NOT NULL DEFAULT '1',
  PRIMARY KEY (PostID, SkillID),
  FOREIGN KEY (PostID) REFERENCES Post(PostID) ON DELETE CASCADE,
  FOREIGN KEY (SkillID) REFERENCES GroupSkill(SkillID) ON DELETE CASCADE
) ENGINE=InnoDB;

-- ---------------- sample data ----------------
INSERT INTO Department (DeptName, DeptHead) SELECT 'CSE','Dr. Rahman' FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM Department WHERE DeptName='CSE');
INSERT INTO Department (DeptName, DeptHead) SELECT 'EEE','Dr. Karim' FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM Department WHERE DeptName='EEE');
INSERT INTO Department (DeptName, DeptHead) SELECT 'BBA','Dr. Sultana' FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM Department WHERE DeptName='BBA');
INSERT INTO GroupCourse (CourseName, CourseArea) SELECT 'Web Technology','Web Development' FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM GroupCourse WHERE CourseName='Web Technology');
INSERT INTO GroupCourse (CourseName, CourseArea) SELECT 'Database Management System','Database' FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM GroupCourse WHERE CourseName='Database Management System');
INSERT INTO GroupCourse (CourseName, CourseArea) SELECT 'Software Engineering','Software' FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM GroupCourse WHERE CourseName='Software Engineering');
INSERT INTO GroupCourse (CourseName, CourseArea) SELECT 'Research Methodology','Research' FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM GroupCourse WHERE CourseName='Research Methodology');
INSERT INTO GroupCourse (CourseName, CourseArea) SELECT 'Data Science','Artificial Intelligence' FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM GroupCourse WHERE CourseName='Data Science');
INSERT INTO GroupCourse (CourseName, CourseArea) SELECT 'Operating Systems','Systems' FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM GroupCourse WHERE CourseName='Operating Systems');
INSERT INTO GroupSkill (SkillName) SELECT 'Frontend Development' FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM GroupSkill WHERE SkillName='Frontend Development');
INSERT INTO GroupSkill (SkillName) SELECT 'Backend Development' FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM GroupSkill WHERE SkillName='Backend Development');
INSERT INTO GroupSkill (SkillName) SELECT 'Database Design' FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM GroupSkill WHERE SkillName='Database Design');
INSERT INTO GroupSkill (SkillName) SELECT 'UI/UX Design' FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM GroupSkill WHERE SkillName='UI/UX Design');
INSERT INTO GroupSkill (SkillName) SELECT 'Report Writing' FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM GroupSkill WHERE SkillName='Report Writing');
INSERT INTO GroupSkill (SkillName) SELECT 'Presentation' FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM GroupSkill WHERE SkillName='Presentation');
INSERT INTO GroupSkill (SkillName) SELECT 'Research' FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM GroupSkill WHERE SkillName='Research');
INSERT INTO GroupSkill (SkillName) SELECT 'Testing' FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM GroupSkill WHERE SkillName='Testing');
INSERT INTO GroupSkill (SkillName) SELECT 'Data Analysis' FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM GroupSkill WHERE SkillName='Data Analysis');
INSERT INTO GroupSkill (SkillName) SELECT 'Team Coordination' FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM GroupSkill WHERE SkillName='Team Coordination');
INSERT INTO Student (Name, Email, Password, Phone, DeptID) SELECT 'Orchi Tanzeem','orchi.tanzeem@campus.edu','pass123','01711000001',(SELECT DeptID FROM Department WHERE DeptName='CSE' LIMIT 1) FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM Student WHERE Email='orchi.tanzeem@campus.edu');
INSERT INTO Student (Name, Email, Password, Phone, DeptID) SELECT 'Zahin Raiyan Oyon','zahin.oyon@campus.edu','pass123','01711000002',(SELECT DeptID FROM Department WHERE DeptName='EEE' LIMIT 1) FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM Student WHERE Email='zahin.oyon@campus.edu');
INSERT INTO Student (Name, Email, Password, Phone, DeptID) SELECT 'Sahrin Mushfika','sahrin.mushfika@campus.edu','pass123','01711000003',(SELECT DeptID FROM Department WHERE DeptName='BBA' LIMIT 1) FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM Student WHERE Email='sahrin.mushfika@campus.edu');

INSERT INTO Post (StudentID, Category, Title, Description) SELECT StudentID,'Group','Web Tech project needs a backend member','Building a campus web app. Need someone for PHP and MySQL.' FROM Student WHERE Email='orchi.tanzeem@campus.edu' AND NOT EXISTS (SELECT 1 FROM Post WHERE Title='Web Tech project needs a backend member');
INSERT INTO GroupPost (PostID, CourseID, Deadline, TeamSize) SELECT p.PostID,(SELECT CourseID FROM GroupCourse WHERE CourseName='Web Technology' LIMIT 1),DATE_ADD(CURDATE(), INTERVAL 30 DAY),4 FROM Post p WHERE p.Title='Web Tech project needs a backend member' AND p.Category='Group' AND NOT EXISTS (SELECT 1 FROM GroupPost x WHERE x.PostID=p.PostID);
INSERT IGNORE INTO GroupPostSkill (PostID, SkillID, RequiredLevel) SELECT p.PostID,g.SkillID,'1' FROM Post p, GroupSkill g WHERE p.Title='Web Tech project needs a backend member' AND p.Category='Group' AND g.SkillName='Backend Development';
INSERT IGNORE INTO GroupPostSkill (PostID, SkillID, RequiredLevel) SELECT p.PostID,g.SkillID,'1' FROM Post p, GroupSkill g WHERE p.Title='Web Tech project needs a backend member' AND p.Category='Group' AND g.SkillName='Database Design';

INSERT INTO Post (StudentID, Category, Title, Description) SELECT StudentID,'Group','DBMS group looking for report writer','Schema is planned. Need help with the report and presentation.' FROM Student WHERE Email='zahin.oyon@campus.edu' AND NOT EXISTS (SELECT 1 FROM Post WHERE Title='DBMS group looking for report writer');
INSERT INTO GroupPost (PostID, CourseID, Deadline, TeamSize) SELECT p.PostID,(SELECT CourseID FROM GroupCourse WHERE CourseName='Database Management System' LIMIT 1),DATE_ADD(CURDATE(), INTERVAL 25 DAY),4 FROM Post p WHERE p.Title='DBMS group looking for report writer' AND p.Category='Group' AND NOT EXISTS (SELECT 1 FROM GroupPost x WHERE x.PostID=p.PostID);
INSERT IGNORE INTO GroupPostSkill (PostID, SkillID, RequiredLevel) SELECT p.PostID,g.SkillID,'1' FROM Post p, GroupSkill g WHERE p.Title='DBMS group looking for report writer' AND p.Category='Group' AND g.SkillName='Report Writing';
INSERT IGNORE INTO GroupPostSkill (PostID, SkillID, RequiredLevel) SELECT p.PostID,g.SkillID,'1' FROM Post p, GroupSkill g WHERE p.Title='DBMS group looking for report writer' AND p.Category='Group' AND g.SkillName='Presentation';

INSERT INTO Post (StudentID, Category, Title, Description) SELECT StudentID,'Group','Research Methodology survey group','We need members to collect sources and analyse survey results.' FROM Student WHERE Email='sahrin.mushfika@campus.edu' AND NOT EXISTS (SELECT 1 FROM Post WHERE Title='Research Methodology survey group');
INSERT INTO GroupPost (PostID, CourseID, Deadline, TeamSize) SELECT p.PostID,(SELECT CourseID FROM GroupCourse WHERE CourseName='Research Methodology' LIMIT 1),DATE_ADD(CURDATE(), INTERVAL 40 DAY),4 FROM Post p WHERE p.Title='Research Methodology survey group' AND p.Category='Group' AND NOT EXISTS (SELECT 1 FROM GroupPost x WHERE x.PostID=p.PostID);
INSERT IGNORE INTO GroupPostSkill (PostID, SkillID, RequiredLevel) SELECT p.PostID,g.SkillID,'1' FROM Post p, GroupSkill g WHERE p.Title='Research Methodology survey group' AND p.Category='Group' AND g.SkillName='Research';
INSERT IGNORE INTO GroupPostSkill (PostID, SkillID, RequiredLevel) SELECT p.PostID,g.SkillID,'1' FROM Post p, GroupSkill g WHERE p.Title='Research Methodology survey group' AND p.Category='Group' AND g.SkillName='Data Analysis';
