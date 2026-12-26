<?php

session_start();

require_once __DIR__ . "/../models/Student.php";

$student = new Student($conn);
$me = $student->current();

if (!$me) {
    header("Location: login.php");
    exit();
}

$row = $student->getProfile($me["StudentID"]);

require __DIR__ . "/../views/viewprofile.php";

?>
