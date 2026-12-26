<!DOCTYPE html>
<html>
<head>
<title>Change Password - CampusCollab</title>
<link rel="stylesheet" href="../sms.css">
</head>
<body>

<h1 align="center">Change Password</h1>
<hr>

<form method="post">

Current Password
<br>
<input type="password" name="old">

<br><br>

New Password
<br>
<input type="password" name="new">

<br><br>

Confirm New Password
<br>
<input type="password" name="again">

<br><br>

<input type="submit" value="Change">
<a href="dashboard.php"><input type="button" value="Back"></a>

<br><br>
<span style="color:<?php if ($ok) { echo "green"; } else { echo "red"; } ?>;"><?php echo h($message); ?></span>

</form>

<hr>

</body>
</html>
