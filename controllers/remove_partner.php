<?php

// Remove an added partner (the post owner or the student who applied can do it)

session_start();

require_once __DIR__ . "/../models/Student.php";
require_once __DIR__ . "/../models/JoinRequest.php";
require_once __DIR__ . "/../models/Notification.php";

$student = new Student($conn);
$me = $student->current();

if (!$me) {
    echo "Please log in first.";
    exit();
}

$reqId = isset($_POST["requestId"]) ? (int)$_POST["requestId"] : 0;
$myId = (int)$me["StudentID"];

$join = new JoinRequest($conn);
$notification = new Notification($conn);

$row = $join->findAccepted($reqId, $myId);

if (!$row) {
    echo "Partner not found.";
    exit();
}

$join->delete($reqId);

// tell the other student
$other = (int)$row["StudentID"];

if ($other == $myId) {
    $other = (int)$row["RequesterID"];
}

$notification->add($other, $me["Name"] . ' removed you as a partner from "' . $row["Title"] . '"');

echo "OK";

?>
