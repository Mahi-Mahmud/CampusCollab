<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>Delete My Account - CampusCollab</title>
<link rel="stylesheet" href="../sms.css">
</head>
<body>

<h1>Delete My Account</h1>

<form method="post" onsubmit="return confirm('Delete your account and all your posts? This cannot be undone.');">

<p>This removes your account and your posts from CampusCollab. A copy of your name, email and phone is kept in the <b>DeletedStudent</b> table.</p>

Confirm your password
<input type="password" name="password">

<input type="submit" name="delete" value="Delete my account" class="danger">
<a href="dashboard.php"><input type="button" value="Cancel"></a>

<p style="color:#b00020;"><?php echo h($message); ?></p>

</form>

</body>
</html>
