<!DOCTYPE html>
<html>

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Admin - CampusCollab</title>
    <link rel="stylesheet" href="../style.css">
</head>

<body>

<header class="top">
    <b>CampusCollab</b>
    <nav>
        <button onclick="window.location.href='admin_complaints.php'">Complaints</button>
        <button onclick="window.location.href='admin_logout.php'">Logout</button>
    </nav>
</header>

<div class="container wide">
    <h1 class="big">All profiles</h1>
    <p class="sub">Welcome back, <b><?php if (isset($_COOKIE["admin"])) echo h($_COOKIE["admin"]); else echo h($_SESSION["admin_name"]); ?></b>. Logged in as <b><?php echo h($_SESSION["admin_name"]); ?></b>. Total accounts: <b><?php echo $total; ?></b></p>

    <?php if ($message != "") { ?><div class="done"><?php echo h($message); ?></div><?php } ?>

    <label for="search">Search</label><br>
    <input type="text" id="search" onkeyup="searchStudent()" placeholder="Enter ID, name, email, phone or department"><br><br>

    <div id="result"></div>
</div>

<hr>

<footer>
    Copyright &copy; <?php echo date("Y"); ?> CampusCollab
</footer>

<script>

// same as the student search: every key press asks admin_search.php, the cards come back as HTML
function searchStudent()
{
    var value = document.getElementById("search").value;

    var xhr = new XMLHttpRequest();

    xhr.onreadystatechange = function()
    {
        if(xhr.readyState == 4 && xhr.status == 200)
        {
            document.getElementById("result").innerHTML = xhr.responseText;
        }
    };

    xhr.open("POST", "admin_search.php", true);

    xhr.setRequestHeader(
        "Content-type",
        "application/x-www-form-urlencoded"
    );

    xhr.send("value=" + encodeURIComponent(value));
}

searchStudent();

</script>

</body>

</html>
