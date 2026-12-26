<?php

session_start();

if (!isset($_SESSION["admin_id"])) {
    header("Location: admin_login.php");
    exit();
}

require_once __DIR__ . "/../models/Student.php";

$id = isset($_POST["id"]) ? (int)$_POST["id"] : 0;

$student = new Student($conn);
$student->deleteAccount($id);

header("Location: admin_dashboard.php?deleted=1");

exit();

?>
