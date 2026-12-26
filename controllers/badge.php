<?php

session_start();

require_once __DIR__ . "/../models/Student.php";
require_once __DIR__ . "/../models/Notification.php";

$student = new Student($conn);
$me = $student->current();

if (!$me) {
    echo 0;
    exit();
}

$notification = new Notification($conn);

echo $notification->countUnread($me["StudentID"]);

?>
