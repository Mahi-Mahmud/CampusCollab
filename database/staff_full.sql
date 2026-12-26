-- =====================================================================
--  CampusCollab : WELCOME PAGE (Student / Admin / Customer support) database
--  phpMyAdmin -> Import (no database selected) -> choose this file -> Go
--  * Safe to run again: tables use IF NOT EXISTS, sample rows are only added when missing.
--  * Uses the SAME database name as the other versions (campuscollab), so everything can live together.
--  * Existing tables and data are NEVER dropped or deleted.
--  * Adds: Admin, HelplineMember and Complaint  (Department, Student and DeletedStudent are only created if missing)
--  * Admin login:     admin      / admin123
--  * Helpline login:  helpline   / help123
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

-- copies of accounts removed with "Delete My Account" or by the admin (no password kept)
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

-- admin accounts (admin/login.php)
CREATE TABLE IF NOT EXISTS Admin (
  AdminID INT AUTO_INCREMENT PRIMARY KEY,
  Name VARCHAR(100) NOT NULL UNIQUE,
  Password VARCHAR(255) NOT NULL
) ENGINE=InnoDB;

-- customer support helpline members (support/login.php)
CREATE TABLE IF NOT EXISTS HelplineMember (
  MemberID INT AUTO_INCREMENT PRIMARY KEY,
  Name VARCHAR(100) NOT NULL UNIQUE,
  Password VARCHAR(255) NOT NULL
) ENGINE=InnoDB;

-- technical problem messages sent from support/complaint.php (anyone can send one, so no link to Student)
CREATE TABLE IF NOT EXISTS Complaint (
  ComplaintID INT AUTO_INCREMENT PRIMARY KEY,
  Name VARCHAR(100) NOT NULL,
  Email VARCHAR(100) NOT NULL,
  Message TEXT NOT NULL,
  Status VARCHAR(20) NOT NULL DEFAULT 'Open',
  CreatedAt DATETIME DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB;

-- ---------------- sample data ----------------

INSERT INTO Admin (Name, Password) SELECT 'admin','admin123' FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM Admin WHERE Name='admin');
INSERT INTO HelplineMember (Name, Password) SELECT 'helpline','help123' FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM HelplineMember WHERE Name='helpline');

INSERT INTO Department (DeptName, DeptHead) SELECT 'CSE','Dr. Rahman' FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM Department WHERE DeptName='CSE');
INSERT INTO Department (DeptName, DeptHead) SELECT 'EEE','Dr. Karim' FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM Department WHERE DeptName='EEE');
INSERT INTO Department (DeptName, DeptHead) SELECT 'BBA','Dr. Sultana' FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM Department WHERE DeptName='BBA');
INSERT INTO Student (Name, Email, Password, Phone, DeptID) SELECT 'Orchi Tanzeem','orchi.tanzeem@campus.edu','pass123','01711000001',(SELECT DeptID FROM Department WHERE DeptName='CSE' LIMIT 1) FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM Student WHERE Email='orchi.tanzeem@campus.edu');
INSERT INTO Student (Name, Email, Password, Phone, DeptID) SELECT 'Zahin Raiyan Oyon','zahin.oyon@campus.edu','pass123','01711000002',(SELECT DeptID FROM Department WHERE DeptName='EEE' LIMIT 1) FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM Student WHERE Email='zahin.oyon@campus.edu');
INSERT INTO Student (Name, Email, Password, Phone, DeptID) SELECT 'Sahrin Mushfika','sahrin.mushfika@campus.edu','pass123','01711000003',(SELECT DeptID FROM Department WHERE DeptName='BBA' LIMIT 1) FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM Student WHERE Email='sahrin.mushfika@campus.edu');

INSERT INTO Complaint (Name, Email, Message) SELECT 'Orchi Tanzeem','orchi.tanzeem@campus.edu','I cannot log in. The page says my password is wrong but I am sure it is correct.' FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM Complaint WHERE Email='orchi.tanzeem@campus.edu' AND Message LIKE 'I cannot log in.%');
INSERT INTO Complaint (Name, Email, Message) SELECT 'Sahrin Mushfika','sahrin.mushfika@campus.edu','The Apply button on a study post does nothing when I click it.' FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM Complaint WHERE Email='sahrin.mushfika@campus.edu' AND Message LIKE 'The Apply button%');
