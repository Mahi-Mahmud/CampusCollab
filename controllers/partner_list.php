<?php

// The three lists of the partners page: requests to my posts, added partners, applications I sent

session_start();

require_once __DIR__ . "/../models/Student.php";
require_once __DIR__ . "/../models/Category.php";
require_once __DIR__ . "/../models/JoinRequest.php";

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

$join = new JoinRequest($conn);
$rows = $join->listFor($info, $myId);

require __DIR__ . "/../views/partner_list.php";

?>
