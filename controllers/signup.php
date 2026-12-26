<?php

session_start();

require_once __DIR__ . "/../models/Student.php";
require_once __DIR__ . "/../models/Department.php";

$name = "";
$email = "";
$phone = "";
$dept = 0;
$message = "";

$student = new Student($conn);
$department = new Department($conn);

if ($_SERVER["REQUEST_METHOD"] == "POST") {

    $name = trim($_POST["name"]);
    $email = trim($_POST["email"]);
    $phone = trim($_POST["phone"]);
    $dept = (int)$_POST["dept"];
    $password = $_POST["password"];

    if ($name == "") {
        $message = "Please enter your name.";
    } else if (!filter_var($email, FILTER_VALIDATE_EMAIL)) {
        $message = "Please enter a valid email.";
    } else if (strlen($password) < 6) {
        $message = "Password must be at least 6 characters.";
    } else if ($dept == 0) {
        $message = "Please select your department.";
    } else if (!preg_match("/^\+?\d{7,15}$/", $phone)) {
        $message = "Phone should be 7 to 15 digits.";
    } else if ($student->nameTaken($name)) {
        $message = "That name is already taken. Add your surname or initial.";
    } else if ($student->emailTaken($email)) {
        $message = "That email is already registered.";
    } else {

        $newId = $student->insert($name, $email, $password, $phone, $dept);

        if ($newId > 0) {

            session_regenerate_id(true);

            $_SESSION["id"] = $newId;
            $_SESSION["username"] = $name;

            setcookie("student", $name, time() + 60 * 60 * 24 * 30, "/");

            header("Location: categories.php");
            exit();

        } else {
            $message = "Could not create the account.";
        }
    }
}

$depts = $department->getAll();

if (mysqli_num_rows($depts) == 0) {
    $message = "No departments found in the database. Import database/campuscollab_full.sql in phpMyAdmin, then reload this page.";
}

require __DIR__ . "/../views/signup.php";

?>
