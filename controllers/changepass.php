<?php

session_start();

require_once __DIR__ . "/../models/Student.php";

$student = new Student($conn);
$me = $student->current();

if (!$me) {
    header("Location: login.php");
    exit();
}

$id = (int)$me["StudentID"];

$message = "";
$ok = false;

if ($_SERVER["REQUEST_METHOD"] == "POST") {

    $old = $_POST["old"];
    $new = $_POST["new"];
    $again = $_POST["again"];

    if (!$student->checkPassword($id, $old)) {
        $message = "Current password is wrong";
    } else if (strlen($new) < 6) {
        $message = "New password must be at least 6 characters";
    } else if ($new !== $again) {
        $message = "New passwords do not match";
    } else if ($student->changePassword($id, $new)) {
        $ok = true;
        $message = "Password Changed Successfully";
    } else {
        $message = "Update Failed";
    }
}

require __DIR__ . "/../views/changepass.php";

?>
