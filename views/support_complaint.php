<!DOCTYPE html>
<html>

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Customer support - CampusCollab</title>
    <link rel="stylesheet" href="../style.css">
</head>

<body>

<header class="top">
    <b>CampusCollab</b>
    <nav>
        <button onclick="window.history.back()">&larr; Go back</button>
    </nav>
</header>

<div class="container">
    <h1>Customer support</h1>
    <p class="sub">Tell us about the technical problem you have.</p>

    <form method="post">
        <label for="name">Name</label><br>
        <input type="text" id="name" name="name" value="<?php echo h($name); ?>"><br><br>

        <label for="email">Email</label><br>
        <input type="text" id="email" name="email" value="<?php echo h($email); ?>" placeholder="you@campus.edu"><br><br>

        <label for="message">Message</label><br>
        <textarea id="message" name="message" rows="6"><?php echo h($text); ?></textarea><br><br>

        <?php if ($ok) { ?><div class="done"><?php echo h($message); ?></div><?php } else { ?><p class="msg"><?php echo h($message); ?></p><?php } ?>
        <button type="submit">Send message</button>
    </form>
</div>

<hr>

<footer>
    Copyright &copy; <?php echo date("Y"); ?> CampusCollab
</footer>

</body>

</html>
