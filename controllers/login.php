<?php

session_start();

require_once __DIR__ . "/../models/Student.php";

$username = "";
$error = "";

if ($_SERVER["REQUEST_METHOD"] == "POST") {

    $username = trim($_POST["username"]);
    $password = $_POST["password"];

    if (empty($username)) {
        $error = "Enter Name";
    } else if (empty($password)) {
        $error = "Enter Password";
    } else {

        $student = new Student($conn);
        $row = $student->login($username, $password);

        if ($row) {

            session_regenerate_id(true);

            $_SESSION["id"] = (int)$row["StudentID"];
            $_SESSION["username"] = $row["Name"];

            setcookie("student", $row["Name"], time() + 60 * 60 * 24 * 30, "/");

            header("Location: categories.php");
            exit();

        } else {
            $error = "Invalid Name or Password";
        }
    }
}

require __DIR__ . "/../views/login.php";

?>
