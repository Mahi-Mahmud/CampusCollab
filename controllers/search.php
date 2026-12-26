<?php

// The open posts that match the chosen skills, best match first (the live results of the find page)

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
$itemId = isset($_POST["itemId"]) ? (int)$_POST["itemId"] : 0;

// the skills I ticked, sent as 1,4,7
$picked = array();

$parts = explode(",", isset($_POST["skills"]) ? $_POST["skills"] : "");

foreach ($parts as $k) {
    if ((int)$k > 0) {
        $picked[] = (int)$k;
    }
}

if (count($picked) == 0) {
    echo "<p class='empty'>Tick at least one skill to see the matching posts.</p>";
    exit();
}

// a line that says what was searched
$text = "Searching with " . count($picked) . " skill(s)";

if ($itemId > 0 && $category->itemName($itemId) != "") {
    $text = $text . " for " . $category->itemName($itemId);
}

$post = new Post($conn);
$list = $post->search($info, $me["StudentID"], $itemId, $picked);

require __DIR__ . "/../views/search.php";

?>
