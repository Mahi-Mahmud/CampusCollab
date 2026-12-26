<!DOCTYPE html>
<html>

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Log in - CampusCollab</title>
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
    <h1>Welcome to CampusCollab</h1>
    <p class="sub">Log in with your name and password, or create an account.</p>

    <form method="post">
        <label for="username">Name</label><br>
        <input type="text" id="username" name="username" value="<?php echo h($username ?? ""); ?>"><br><br>

        <label for="password">Password</label><br>
        <input type="password" id="password" name="password"><br><br>

        <p class="msg"><?php echo h($error ?? ""); ?></p>
        <?php if (isset($_GET["deleted"])) { ?><div class="done">Your account was deleted.</div><?php } ?>
        <button type="submit">Log in</button>
    </form>
    <p class="sub below">No account yet? <a href="signup.php"><b>Sign up</b></a></p>
</div>

<hr>

<footer>
    Copyright &copy; <?php echo date("Y"); ?> CampusCollab
</footer>

</body>

</html>
