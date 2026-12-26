<!DOCTYPE html>
<html>

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Complaints - CampusCollab</title>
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

<div class="container wide">
    <h1 class="big">Complaints</h1>
    <p class="sub">Logged in as <b><?php echo h($_SESSION["admin_name"]); ?></b>. Total complaints: <b><?php echo $total; ?></b></p>

    <?php if ($total == 0) { ?><p class="empty">No complaints yet.</p><?php } ?>

    <?php while ($row = mysqli_fetch_assoc($result)) { ?>
    <div class="card <?php if ($row["Status"] == "Solved") echo "solved"; ?>">
        <div class="body">
            <h3><?php echo h($row["Name"]); ?></h3>
            <p class="meta"><?php echo h($row["Email"]); ?> | <?php echo h(substr($row["CreatedAt"], 0, 16)); ?> | <b><?php echo h($row["Status"]); ?></b></p>
            <p><?php echo nl2br(h($row["Message"])); ?></p>
        </div>
    </div>
    <?php } ?>
</div>

<hr>

<footer>
    Copyright &copy; <?php echo date("Y"); ?> CampusCollab
</footer>

</body>

</html>
