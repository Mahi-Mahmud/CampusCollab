<?php

session_start();

if (!isset($_SESSION["admin_id"])) {
    header("Location: admin_login.php");
    exit();
}

require_once __DIR__ . "/../models/Student.php";
require_once __DIR__ . "/../models/Department.php";

$student = new Student($conn);

$id = isset($_GET["id"]) ? (int)$_GET["id"] : 0;

if ($id == 0 && isset($_POST["id"])) {
    $id = (int)$_POST["id"];
}

$row = $student->findById($id);

if (!$row) {
    header("Location: admin_dashboard.php");
    exit();
}

$username = $row["Name"];
$email = $row["Email"];
$phone = $row["Phone"];
$dept = (int)$row["DeptID"];

$message = "";

if ($_SERVER["REQUEST_METHOD"] == "POST") {

    $username = trim($_POST["username"]);
    $email = trim($_POST["email"]);
    $phone = trim($_POST["phone"]);
    $dept = (int)$_POST["dept"];
    $password = $_POST["password"];

    if ($username == "") {
        $message = "Enter Name";
    } else if (!filter_var($email, FILTER_VALIDATE_EMAIL)) {
        $message = "Enter a valid Email";
    } else if ($password != "" && strlen($password) < 6) {
        $message = "New password must be at least 6 characters";
    } else if ($student->usedByOther($username, $email, $id)) {
        $message = "That name or email is already used";
    } else if ($student->updateProfile($id, $username, $email, $phone, $dept)) {

        // the password changes only when a new one is typed
        if ($password != "") {
            $student->changePassword($id, $password);
        }

        header("Location: admin_dashboard.php?updated=1");
        exit();

    } else {
        $message = "Update Failed";
    }
}

$department = new Department($conn);
$depts = $department->getAll();

require __DIR__ . "/../views/admin_edit.php";

?>
