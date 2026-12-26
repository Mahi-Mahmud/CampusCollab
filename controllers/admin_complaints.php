<?php

session_start();

if (!isset($_SESSION["admin_id"])) {
    header("Location: admin_login.php");
    exit();
}

require_once __DIR__ . "/../models/Complaint.php";

$complaint = new Complaint($conn);

$result = $complaint->getAll();
$total = mysqli_num_rows($result);

require __DIR__ . "/../views/admin_complaints.php";

?>
