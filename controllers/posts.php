<?php

// The newest open posts of one category (the cards on the category home page)

session_start();

require_once __DIR__ . "/../models/Student.php";
require_once __DIR__ . "/../models/Category.php";
require_once __DIR__ . "/../models/Post.php";

$student = new Student($conn);
$me = $student->current();

if (!$me) {
    echo "<p class='msg'>Please log in first.</p>";
    exit();
}

$category = Category::fromRequest($conn, $_POST);

if (!$category) {
    exit();
}

$info = $category->info;
$myId = (int)$me["StudentID"];

$post = new Post($conn);
$list = $post->latestOpen($info, $myId, 4);

require __DIR__ . "/../views/posts.php";

?>
