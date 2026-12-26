<!DOCTYPE html>
<html>

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Helpline - CampusCollab</title>
    <link rel="stylesheet" href="../style.css">
</head>

<body>

<header class="top">
    <b>CampusCollab</b>
    <nav>
        <button onclick="window.location.href='support_logout.php'">Logout</button>
    </nav>
</header>

<div class="container wide">
    <h1 class="big">Messages</h1>
    <p class="sub">Welcome back, <b><?php if (isset($_COOKIE["helpline"])) echo h($_COOKIE["helpline"]); else echo h($_SESSION["helpline_name"]); ?></b>. Logged in as <b><?php echo h($_SESSION["helpline_name"]); ?></b>. Total messages: <b><?php echo $total; ?></b></p>

    <div id="list"></div>
</div>

<hr>

<footer>
    Copyright &copy; <?php echo date("Y"); ?> CampusCollab
</footer>

<script>

// the cards come from support_list.php (HTML)
function loadMessages()
{
    var xhr = new XMLHttpRequest();

    xhr.onreadystatechange = function()
    {
        if(xhr.readyState == 4 && xhr.status == 200)
        {
            document.getElementById("list").innerHTML = xhr.responseText;
        }
    };

    xhr.open("POST", "support_list.php", true);

    xhr.setRequestHeader(
        "Content-type",
        "application/x-www-form-urlencoded"
    );

    xhr.send("");
}

// Mark as solved / Reopen: support_status.php saves it, then the list is loaded again
function setStatus(id, status)
{
    var xhr = new XMLHttpRequest();

    xhr.onreadystatechange = function()
    {
        if(xhr.readyState == 4 && xhr.status == 200)
        {
            loadMessages();
        }
    };

    xhr.open("POST", "support_status.php", true);

    xhr.setRequestHeader(
        "Content-type",
        "application/x-www-form-urlencoded"
    );

    xhr.send("id=" + id + "&status=" + status);
}

loadMessages();

</script>

</body>

</html>
