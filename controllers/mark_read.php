<?php

session_start();

require_once __DIR__ . "/../models/Student.php";
require_once __DIR__ . "/../models/Notification.php";

$student = new Student($conn);
$me = $student->current();

if (!$me) {
    echo "Please log in first.";
    exit();
}

$notification = new Notification($conn);
$notification->markRead($me["StudentID"]);

echo "OK";

?>
