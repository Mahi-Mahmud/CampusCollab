<?php

session_start();

if (!isset($_SESSION["helpline_id"])) {
    exit();
}

require_once __DIR__ . "/../models/Complaint.php";

$complaint = new Complaint($conn);

$result = $complaint->getAll();

require __DIR__ . "/../views/support_list.php";

?>
