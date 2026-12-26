<!DOCTYPE html>
<html>

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title><?php echo h($info["partnersTitle"]); ?> - CampusCollab</title>
    <link rel="stylesheet" href="../style.css">
</head>

<body>

<?php require __DIR__ . "/topbar.php"; ?>

<div class="container wide">
    <h1 class="big"><?php echo h($info["partnersHeading"]); ?></h1>
    <p class="sub"><?php echo h($info["partnersIntro"]); ?></p>

    <p id="msg" class="msg"></p>

    <div id="lists"></div>
</div>

<hr>

<footer>
    Copyright &copy; <?php echo date("Y"); ?> CampusCollab
</footer>

<script src="../ajax.js"></script>
<script>

var c = "<?php echo $c; ?>";

// the three lists come from partner_list.php (HTML)
function loadLists()
{
    ajax("partner_list.php", "c=" + c, function(text)
    {
        document.getElementById("lists").innerHTML = text;
    });
}

function done(text)
{
    if(text == "OK")
    {
        text = "";
    }

    document.getElementById("msg").textContent = text;
    loadLists();
    loadBadge();
}

// Owner accepts or declines: the server updates JoinRequest.Status and tells the requester
function answer(id, status)
{
    ajax("answer.php", "requestId=" + id + "&status=" + status, done);
}

// Remove an added partner (either student can do it); the other student gets a notification
function removePartner(id)
{
    if(!confirm("Remove this partner?"))
    {
        return;
    }

    ajax("remove_partner.php", "requestId=" + id, done);
}

// Undo a pending application (and the notification it sent)
function undoRequest(postId)
{
    ajax("undo_apply.php", "postId=" + postId, done);
}

loadLists();
loadBadge();

</script>

</body>

</html>
