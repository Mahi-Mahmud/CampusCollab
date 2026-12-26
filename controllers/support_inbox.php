<?php

session_start();

if (!isset($_SESSION["helpline_id"])) {
    header("Location: support_login.php");
    exit();
}

require_once __DIR__ . "/../models/Complaint.php";

$complaint = new Complaint($conn);

$total = $complaint->count();

require __DIR__ . "/../views/support_inbox.php";

?>
