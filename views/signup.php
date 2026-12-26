<!DOCTYPE html>
<html>

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Sign up - CampusCollab</title>
    <link rel="stylesheet" href="../style.css">
</head>

<body>

<header class="top">
    <b>CampusCollab</b>
    <nav>
        <button onclick="window.location.href='home.php'">&larr; Go back</button>
        <button onclick="window.location.href='support_complaint.php'">Complain</button>
    </nav>
</header>

<div class="container">
    <h1>Create your account</h1>
    <p class="sub">These are the details stored in the Student table.</p>

    <form method="post">
        <label for="name">Name</label><br>
        <input type="text" id="name" name="name" value="<?php echo h($name); ?>"><br><br>

        <label for="email">Email</label><br>
        <input type="text" id="email" name="email" value="<?php echo h($email); ?>" placeholder="you@campus.edu"><br><br>

        <label for="password">Password</label><br>
        <input type="password" id="password" name="password" placeholder="At least 6 characters"><br><br>

        <label for="phone">Phone</label><br>
        <input type="text" id="phone" name="phone" value="<?php echo h($phone); ?>" placeholder="01711000000"><br><br>

        <label for="dept">Department</label><br>
        <select id="dept" name="dept">
            <option value="0">Select your department</option>
            <?php while ($d = mysqli_fetch_assoc($depts)) { ?>
            <option value="<?php echo $d["DeptID"]; ?>" <?php if ($dept == $d["DeptID"]) echo "selected"; ?>><?php echo h($d["DeptName"]); ?></option>
            <?php } ?>
        </select><br><br>

        <p class="msg"><?php echo h($message); ?></p>
        <button type="submit">Sign up</button>
    </form>
    <p class="sub below">Already have an account? <a href="login.php">Log in</a>.</p>
</div>

<hr>

<footer>
    Copyright &copy; <?php echo date("Y"); ?> CampusCollab
</footer>

</body>

</html>
