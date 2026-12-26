<?php

session_start();

if (!isset($_SESSION["admin_id"])) {
    exit();
}

require_once __DIR__ . "/../models/Student.php";

$value = isset($_POST["value"]) ? $_POST["value"] : "";

$student = new Student($conn);
$result = $student->search($value);

require __DIR__ . "/../views/admin_search.php";

?>
