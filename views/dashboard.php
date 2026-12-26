<!DOCTYPE html>

<html>

<head>

<title>Dashboard</title>

<link rel="stylesheet" href="../sms.css">

</head>

<body>

<h1 align="center">

CampusCollab

</h1>

<hr>

<h3 align="right">

Logged in as

<?php echo h($me["Name"]); ?>

|

<a href="logout.php">

Logout

</a>

</h3>

<fieldset>

<legend>

<b>Dashboard</b>

</legend>

<ul>

<li>

<a href="categories.php">

Go to CampusCollab

</a>

</li>

<br>

<li>

<a href="viewprofile.php">

View Profile

</a>

</li>

<br>

<li>

<a href="editprofile.php">

Edit Profile

</a>

</li>

<br>

<li>

<a href="changepass.php">

Change Password

</a>

</li>

<br>

<li>

<a href="support_complaint.php">

Complain about an issue

</a>

</li>

<br>

<li>

<a class="out" href="deleteaccount.php">

Delete My Account

</a>

</li>

<br>

<li>

<a href="logout.php">

Logout

</a>

</li>

</ul>

</fieldset>

<hr>

<p align="center">

Copyright &copy;

<?php echo date("Y"); ?>

</p>

</body>

</html>
