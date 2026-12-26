<?php

session_start();

require_once __DIR__ . "/../models/Student.php";
require_once __DIR__ . "/../models/Notification.php";

$student = new Student($conn);
$me = $student->current();

if (!$me) {
    echo "<p class='meta'>Log in to see your notifications.</p>";
    exit();
}

$notification = new Notification($conn);
$result = $notification->getAll($me["StudentID"]);

require __DIR__ . "/../views/notifications.php";

?>
