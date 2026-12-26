<?php

session_start();

require_once __DIR__ . "/../models/Student.php";
require_once __DIR__ . "/../models/Category.php";

$student = new Student($conn);
$me = $student->current();

if (!$me) {
    header("Location: login.php");
    exit();
}

$category = Category::fromRequest($conn, $_GET);

if (!$category) {
    header("Location: categories.php");
    exit();
}

$c = $category->key;
$info = $category->info;

$items = $category->items();
$skills = $category->skills();

$back = "category.php?c=" . $c;

require __DIR__ . "/../views/create.php";

?>
