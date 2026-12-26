<?php

// Delete a post (only its owner can)

session_start();

require_once __DIR__ . "/../models/Student.php";
require_once __DIR__ . "/../models/Post.php";
require_once __DIR__ . "/../models/Notification.php";

$student = new Student($conn);
$me = $student->current();

if (!$me) {
    echo "Please log in first.";
    exit();
}

$postId = isset($_POST["postId"]) ? (int)$_POST["postId"] : 0;

$post = new Post($conn);
$notification = new Notification($conn);

$row = $post->findOwned($postId, $me["StudentID"]);

if (!$row) {
    echo "Only the owner can delete this post.";
    exit();
}

$notification->removeForPost($row["Title"]);
$post->delete($postId);

echo "OK";

?>
