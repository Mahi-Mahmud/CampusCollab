<?php

mysqli_report(MYSQLI_REPORT_OFF);

//   Server     Username Password Database
$conn = mysqli_connect("localhost","root","","campuscollab");   // XAMPP default

if(!$conn)
{
    die("Connection Failed");
}

mysqli_set_charset($conn,"utf8mb4");

// print text safely inside HTML
function h($t)
{
    return htmlspecialchars((string)$t,ENT_QUOTES,"UTF-8");
}

// make text safe to put inside an SQL query
function clean($conn,$t)
{
    return mysqli_real_escape_string($conn,trim((string)$t));
}

// copies of deleted accounts are kept in this table (look at "deletedstudent" in phpMyAdmin)
mysqli_query($conn,"CREATE TABLE IF NOT EXISTS DeletedStudent (
DeletedID INT AUTO_INCREMENT PRIMARY KEY,
StudentID INT NOT NULL,
Name VARCHAR(100),
Email VARCHAR(100),
Phone VARCHAR(30),
DeptID INT NULL,
DeptName VARCHAR(100) NULL,
DeletedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP
)");

?>
