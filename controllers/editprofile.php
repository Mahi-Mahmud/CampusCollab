<?php

session_start();

require_once __DIR__ . "/../models/Student.php";
require_once __DIR__ . "/../models/Department.php";

$student = new Student($conn);
$me = $student->current();

if (!$me) {
    header("Location: login.php");
    exit();
}

$id = (int)$me["StudentID"];

$username = $me["Name"];
$email = $me["Email"];
$phone = $me["Phone"];
$dept = (int)$me["DeptID"];

$message = "";
$ok = false;

if ($_SERVER["REQUEST_METHOD"] == "POST") {

    $username = trim($_POST["username"]);
    $email = trim($_POST["email"]);
    $phone = trim($_POST["phone"]);
    $dept = (int)$_POST["dept"];

    if ($username == "") {
        $message = "Enter Name";
    } else if (!filter_var($email, FILTER_VALIDATE_EMAIL)) {
        $message = "Enter a valid Email";
    } else if ($student->usedByOther($username, $email, $id)) {
        $message = "That name or email is already used";
    } else if ($student->updateProfile($id, $username, $email, $phone, $dept)) {
        $_SESSION["username"] = $username;
        $ok = true;
        $message = "Profile Updated Successfully";
    } else {
        $message = "Update Failed";
    }
}

$department = new Department($conn);
$depts = $department->getAll();

require __DIR__ . "/../views/editprofile.php";

?>
