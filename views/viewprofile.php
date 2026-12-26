<!DOCTYPE html>
<html>
<head>
<title>View Profile - CampusCollab</title>
<link rel="stylesheet" href="../sms.css">
</head>
<body>

<h1 align="center">View Profile</h1>
<hr>

<table border="1" align="center" cellpadding="10">
<tr><td>ID</td><td><?php echo $row["StudentID"]; ?></td></tr>
<tr><td>Name</td><td><?php echo h($row["Name"]); ?></td></tr>
<tr><td>Email</td><td><?php echo h($row["Email"]); ?></td></tr>
<tr><td>Phone</td><td><?php echo h($row["Phone"]); ?></td></tr>
<tr><td>Department</td><td><?php echo h($row["DeptName"]); ?></td></tr>
</table>

<br>
<center>
<a href="dashboard.php"><input type="button" value="Back"></a>
</center>

<hr>

</body>
</html>
