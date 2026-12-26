<?php

session_start();

require_once __DIR__ . "/../models/Helpline.php";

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

        $helpline = new Helpline($conn);
        $row = $helpline->login($username, $password);

        if ($row) {

            $_SESSION["helpline_id"] = $row["MemberID"];
            $_SESSION["helpline_name"] = $row["Name"];

            setcookie("helpline", $row["Name"], time() + 60 * 60 * 24 * 30, "/");

            header("Location: support_inbox.php");
            exit();

        } else {
            $error = "Invalid Username or Password";
        }
    }
}

require __DIR__ . "/../views/support_login.php";

?>
