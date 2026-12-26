<?php

// Apply to a post: a JoinRequest (Pending) and a notification for the post owner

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

$verb = "applied to";

if (isset($_POST["verb"]) && $_POST["verb"] == "wants") {
    $verb = "wants to join";
}

$post = new Post($conn);
$join = new JoinRequest($conn);
$notification = new Notification($conn);

$row = $post->find($postId);

if (!$row) {
    echo "Post not found.";
    exit();
}

if ((int)$row["StudentID"] == (int)$me["StudentID"]) {
    echo "You cannot apply to your own post.";
    exit();
}

if ($join->hasApplied($postId, $me["StudentID"])) {   // already applied
    echo "OK";
    exit();
}

if (!$join->add($postId, $me["StudentID"])) {
    echo "Could not send the request.";
    exit();
}

$notification->add($row["StudentID"], $me["Name"] . " " . $verb . ' "' . $row["Title"] . '"');

echo "OK";

?>
