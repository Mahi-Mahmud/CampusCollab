<?php

// Save a new post: Post + the category post + the skills it needs

session_start();

require_once __DIR__ . "/../models/Student.php";
require_once __DIR__ . "/../models/Category.php";
require_once __DIR__ . "/../models/Post.php";

$student = new Student($conn);
$me = $student->current();

if (!$me) {
    echo "Please log in first.";
    exit();
}

$category = Category::fromRequest($conn, $_POST);

if (!$category) {
    echo "Unknown category.";
    exit();
}

$info = $category->info;

$title = isset($_POST["title"]) ? trim($_POST["title"]) : "";
$desc = isset($_POST["description"]) ? trim($_POST["description"]) : "";
$itemId = isset($_POST["itemId"]) ? (int)$_POST["itemId"] : 0;
$deadline = isset($_POST["deadline"]) ? trim($_POST["deadline"]) : "";
$teamSize = isset($_POST["teamSize"]) ? (int)$_POST["teamSize"] : 0;

$skills = array();

$parts = explode(",", isset($_POST["skills"]) ? $_POST["skills"] : "");

foreach ($parts as $k) {
    if ((int)$k > 0) {
        $skills[] = (int)$k;
    }
}

if ($title == "" || $deadline == "" || !$itemId || count($skills) == 0) {
    echo "Missing fields.";
    exit();
}

if (!preg_match("/^\d{4}-\d{2}-\d{2}$/", $deadline)) {
    echo "Pick a valid date.";
    exit();
}

if ($teamSize < $info["sizeMin"] || $teamSize > $info["sizeMax"]) {
    $teamSize = $info["sizeDefault"];
}

if ($desc == "") {
    $desc = "No description.";
}

$post = new Post($conn);

if ($post->create($info, $me["StudentID"], $title, $desc, $itemId, $deadline, $teamSize, $skills)) {
    echo "OK";
} else {
    echo "Could not save the post.";
}

?>
