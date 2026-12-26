<?php

session_start();

if (!isset($_SESSION["admin_id"])) {
    header("Location: admin_login.php");
    exit();
}

require_once __DIR__ . "/../models/Student.php";

$student = new Student($conn);

$message = "";

if (isset($_GET["updated"])) {
    $message = "Account updated.";
}

if (isset($_GET["deleted"])) {
    $message = "Account deleted.";
}

$total = $student->count();

require __DIR__ . "/../views/admin_dashboard.php";

?>
