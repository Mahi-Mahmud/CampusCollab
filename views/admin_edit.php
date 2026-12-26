<!DOCTYPE html>
<html>

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Edit account - CampusCollab</title>
    <link rel="stylesheet" href="../style.css">
</head>

<body>

<header class="top">
    <b>CampusCollab</b>
    <nav>
        <button onclick="window.location.href='admin_dashboard.php'">&larr; Go back</button>
        <button onclick="window.location.href='admin_logout.php'">Logout</button>
    </nav>
</header>

<div class="container">
    <h1>Edit account</h1>
    <p class="sub">Student ID <?php echo $id; ?></p>

    <form method="post">
        <input type="hidden" name="id" value="<?php echo $id; ?>">

        <label for="username">Name</label><br>
        <input type="text" id="username" name="username" value="<?php echo h($username); ?>"><br><br>

        <label for="email">Email</label><br>
        <input type="text" id="email" name="email" value="<?php echo h($email); ?>"><br><br>

        <label for="phone">Phone</label><br>
        <input type="text" id="phone" name="phone" value="<?php echo h($phone); ?>"><br><br>

        <label for="dept">Department</label><br>
        <select id="dept" name="dept">
            <?php while ($d = mysqli_fetch_assoc($depts)) { ?>
            <option value="<?php echo $d["DeptID"]; ?>" <?php if ($dept == $d["DeptID"]) echo "selected"; ?>><?php echo h($d["DeptName"]); ?></option>
            <?php } ?>
        </select><br><br>

        <label for="password">New password</label><br>
        <input type="password" id="password" name="password" placeholder="Leave empty to keep the old one"><br><br>

        <p class="msg"><?php echo h($message); ?></p>
        <button type="submit">Update</button>
    </form>
</div>

<hr>

<footer>
    Copyright &copy; <?php echo date("Y"); ?> CampusCollab
</footer>

</body>

</html>
