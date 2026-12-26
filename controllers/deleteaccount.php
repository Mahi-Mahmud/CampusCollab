<?php

session_start();

require_once __DIR__ . "/../models/Student.php";

$student = new Student($conn);
$me = $student->current();

if (!$me) {
    header("Location: login.php");
    exit();
}

$message = "";

if (isset($_POST["delete"])) {

    $password = isset($_POST["password"]) ? $_POST["password"] : "";

    if (!$student->checkPassword($me["StudentID"], $password)) {
        $message = "Wrong password. Your account was not deleted.";
    } else {

        $student->deleteAccount($me["StudentID"]);

        session_unset();

        session_destroy();

        header("Location: login.php?deleted=1");

        exit();
    }
}

require __DIR__ . "/../views/deleteaccount.php";

?>
