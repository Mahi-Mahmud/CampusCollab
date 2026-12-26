<?php

// The post owner accepts or declines a request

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
$status = isset($_POST["status"]) ? $_POST["status"] : "";

if ($status != "Accepted" && $status != "Declined") {
    echo "Bad status.";
    exit();
}

$join = new JoinRequest($conn);
$notification = new Notification($conn);

$row = $join->findForOwner($reqId, $me["StudentID"]);

if (!$row) {
    echo "Only the post owner can answer.";
    exit();
}

$join->setStatus($reqId, $status);

$notification->add($row["RequesterID"], $me["Name"] . " " . strtolower($status) . ' your application to "' . $row["Title"] . '"');

echo "OK";

?>
