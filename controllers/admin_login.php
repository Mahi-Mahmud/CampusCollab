<?php

session_start();

require_once __DIR__ . "/../models/Admin.php";

$username = "";
$error = "";

if ($_SERVER["REQUEST_METHOD"] == "POST") {

    $username = trim($_POST["username"]);
    $password = $_POST["password"];

    if (empty($username)) {
        $error = "Enter Username";
    } else if (empty($password)) {
        $error = "Enter Password";
    } else {

        $admin = new Admin($conn);
        $row = $admin->login($username, $password);

        if ($row) {

            $_SESSION["admin_id"] = $row["AdminID"];
            $_SESSION["admin_name"] = $row["Name"];

            setcookie("admin", $row["Name"], time() + 60 * 60 * 24 * 30, "/");

            header("Location: admin_dashboard.php");
            exit();

        } else {
            $error = "Invalid Username or Password";
        }
    }
}

require __DIR__ . "/../views/admin_login.php";

?>
