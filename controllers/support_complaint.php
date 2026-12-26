<?php

require_once __DIR__ . "/../models/Complaint.php";

$name = "";
$email = "";
$text = "";
$message = "";
$ok = false;

if ($_SERVER["REQUEST_METHOD"] == "POST") {

    $name = trim($_POST["name"]);
    $email = trim($_POST["email"]);
    $text = trim($_POST["message"]);

    if ($name == "") {
        $message = "Enter Name";
    } else if (!filter_var($email, FILTER_VALIDATE_EMAIL)) {
        $message = "Enter a valid Email";
    } else if ($text == "") {
        $message = "Write your problem in the message box";
    } else {

        $complaint = new Complaint($conn);

        if ($complaint->insert($name, $email, $text)) {
            $ok = true;
            $message = "Your message was sent. The helpline team will read it.";

            $name = "";
            $email = "";
            $text = "";
        } else {
            $message = "Could not send the message";
        }
    }
}

require __DIR__ . "/../views/support_complaint.php";

?>
