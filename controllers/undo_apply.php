<?php

// Take an application back, and the notification it sent to the post owner

session_start();

require_once __DIR__ . "/../models/Student.php";
require_once __DIR__ . "/../models/Post.php";
require_once __DIR__ . "/../models/JoinRequest.php";
require_once __DIR__ . "/../models/Notification.php";

$student = new Student($conn);
$me = $student->current();

if (!$me) {
    echo "Please log in first.";
    exit();
}

$postId = isset($_POST["postId"]) ? (int)$_POST["postId"] : 0;

$post = new Post($conn);
$join = new JoinRequest($conn);
$notification = new Notification($conn);

$row = $post->find($postId);

if (!$row) {
    echo "Post not found.";
    exit();
}

$join->removeApplication($postId, $me["StudentID"]);
$notification->removeApplied($row["StudentID"], $me["Name"], $row["Title"]);

echo "OK";

?>
