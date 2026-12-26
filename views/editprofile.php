<!DOCTYPE html>
<html>
<head>
<title>Edit Profile - CampusCollab</title>
<link rel="stylesheet" href="../sms.css">
</head>
<body>

<h1 align="center">Edit Profile</h1>
<hr>

<form method="post">

Name
<br>
<input type="text" name="username" value="<?php echo h($username); ?>">

<br><br>

Email
<br>
<input type="text" name="email" value="<?php echo h($email); ?>">

<br><br>

Phone
<br>
<input type="text" name="phone" value="<?php echo h($phone); ?>">

<br><br>

Department
<br>
<select name="dept">
<?php while ($d = mysqli_fetch_assoc($depts)) { ?>
<option value="<?php echo $d["DeptID"]; ?>" <?php if ($dept == $d["DeptID"]) echo "selected"; ?>><?php echo h($d["DeptName"]); ?></option>
<?php } ?>
</select>

<br><br>

<input type="submit" value="Update">
<a href="dashboard.php"><input type="button" value="Back"></a>

<br><br>
<span style="color:<?php if ($ok) { echo "green"; } else { echo "red"; } ?>;"><?php echo h($message); ?></span>

</form>

<hr>

</body>
</html>
