<!DOCTYPE html>
<html>

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Categories - CampusCollab</title>
    <link rel="stylesheet" href="../style.css">
</head>

<body>

<?php require __DIR__ . "/topbar.php"; ?>

<div class="container wide">
    <h1 class="big">What are you looking for?</h1>
    <p class="sub">Welcome back, <?php if (isset($_COOKIE["student"])) echo h($_COOKIE["student"]); else echo h($me["Name"]); ?>. Pick a category.</p>

    <div class="choices">
        <a class="choice dark" href="category.php?c=thesis"><h2>Thesis</h2><p>Find a research partner for your thesis.</p></a>
        <a class="choice light sky" href="category.php?c=study"><h2>Study</h2><p>Team up for a course or exam prep.</p></a>
        <a class="choice light grey" href="category.php?c=group"><h2>Group project</h2><p>Build a group for a class or side project.</p></a>
        <a class="choice" href="category.php?c=contest"><h2>Contest</h2><p>Join a contest team or start your own.</p></a>
        <a class="choice light full" href="dashboard.php"><h2>My account</h2><p>View or edit your profile, change your password or delete your account.</p></a>
        <a class="choice alt full" href="partners.php?c=contest"><h2>Contest partners &amp; applications</h2><p>Your added partners, requests to your posts, and applications you sent.</p></a>
        <a class="choice alt full" href="partners.php?c=thesis"><h2>Thesis partners &amp; applications</h2><p>Your added research partners, requests to your thesis posts, and applications you sent.</p></a>
        <a class="choice alt full" href="partners.php?c=study"><h2>Study partners &amp; applications</h2><p>Your added study partners, requests to your study posts, and applications you sent.</p></a>
        <a class="choice alt full" href="partners.php?c=group"><h2>Group members &amp; applications</h2><p>Your group members, requests to your project posts, and applications you sent.</p></a>
    </div>
</div>

<hr>

<footer>
    Copyright &copy; <?php echo date("Y"); ?> CampusCollab
</footer>

<script src="../ajax.js"></script>
<script>
    loadBadge();
</script>

</body>

</html>
