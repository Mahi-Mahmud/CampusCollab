<?php

session_start();

if (!isset($_SESSION["helpline_id"])) {
    exit();
}

require_once __DIR__ . "/../models/Complaint.php";

$id = isset($_POST["id"]) ? (int)$_POST["id"] : 0;
$status = isset($_POST["status"]) ? $_POST["status"] : "";

$complaint = new Complaint($conn);
$complaint->setStatus($id, $status);

echo "OK";

?>
