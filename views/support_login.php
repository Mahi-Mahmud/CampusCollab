<!DOCTYPE html>
<html>

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Helpline login - CampusCollab</title>
    <link rel="stylesheet" href="../style.css">
</head>

<body>

<header class="top">
    <b>CampusCollab</b>
    <nav>
        <button onclick="window.location.href='home.php'">&larr; Go back</button>
    </nav>
</header>

<div class="container">
    <h1>Helpline login</h1>
    <p class="sub">Log in to read the messages people have sent.</p>

    <form method="post">
        <label for="username">Username</label><br>
        <input type="text" id="username" name="username" value="<?php echo h($username); ?>"><br><br>

        <label for="password">Password</label><br>
        <input type="password" id="password" name="password"><br><br>

        <p class="msg"><?php echo h($error); ?></p>
        <button type="submit">Log in</button>
    </form>
</div>

<hr>

<footer>
    Copyright &copy; <?php echo date("Y"); ?> CampusCollab
</footer>

</body>

</html>
