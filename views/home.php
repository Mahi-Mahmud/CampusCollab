<!DOCTYPE html>
<html>

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Welcome to CampusCollab</title>
    <link rel="stylesheet" href="../style.css">
</head>

<body>

<header class="top">
    <b>CampusCollab</b>
    <nav>
        <button onclick="window.location.href='support_complaint.php'">Complain about an issue</button>
    </nav>
</header>

<div class="container wide">
    <h1 class="welcome">Welcome to CampusCollab</h1>
    <p class="sub">Select user type</p>

    <div class="choices list">
        <a class="choice dark" href="login.php"><h2>Student</h2><p>Log in or sign up and find a partner.</p></a>
        <a class="choice alt" href="admin_login.php"><h2>Admin</h2><p>See all profiles and manage any account.</p></a>
        <a class="choice light skyblue" href="support_login.php"><h2>Customer support</h2><p>Helpline members read the complaints.</p></a>
    </div>
</div>

<hr>

<footer>
    Copyright &copy; <?php echo date("Y"); ?> CampusCollab
</footer>

</body>

</html>
