<!DOCTYPE html>
<html>

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title><?php echo h($info["title"]); ?></title>
    <link rel="stylesheet" href="../style.css">
</head>

<body>

<?php require __DIR__ . "/topbar.php"; ?>

<div class="container wide">
    <h1 class="big"><?php echo h($info["heading"]); ?></h1>
    <p class="sub"><?php echo h($info["intro"]); ?></p>

    <div class="choices">
        <a class="choice" href="find.php?c=<?php echo $c; ?>"><h2><?php echo h($info["findCard"]); ?></h2><p><?php echo h($info["findText"]); ?></p></a>
        <a class="choice alt" href="create.php?c=<?php echo $c; ?>"><h2><?php echo h($info["createCard"]); ?></h2><p><?php echo h($info["createText"]); ?></p></a>
    </div>

    <h2 class="sec"><?php echo h($info["section"]); ?></h2>

    <p id="msg" class="msg"></p>

    <div id="people" class="people"></div>
</div>

<hr>

<footer>
    Copyright &copy; <?php echo date("Y"); ?> CampusCollab
</footer>

<script src="../ajax.js"></script>
<script>

var c = "<?php echo $c; ?>";

// the newest open posts come from posts.php (HTML cards)
function loadPosts()
{
    ajax("posts.php", "c=" + c, function(text)
    {
        document.getElementById("people").innerHTML = text;
    });
}

// "OK" means it worked, anything else is the error to show
function showMessage(text)
{
    if(text == "OK")
    {
        text = "";
    }

    document.getElementById("msg").textContent = text;
}

function apply(postId)
{
    ajax("apply.php", "postId=" + postId + "&verb=applied", function(text)
    {
        showMessage(text);
        loadPosts();
    });
}

// Undo: take the application back, and the notification it sent to the post owner
function undoApply(postId)
{
    ajax("undo_apply.php", "postId=" + postId, function(text)
    {
        showMessage(text);
        loadPosts();
    });
}

// Delete: only the owner can; the post, its applications and its notifications go away
function deletePost(postId, btn)
{
    var title = btn.getAttribute("data-title");

    if(!confirm('Delete "' + title + '"?'))
    {
        return;
    }

    ajax("delete_post.php", "postId=" + postId, function(text)
    {
        showMessage(text);
        loadPosts();
    });
}

loadPosts();
loadBadge();

</script>

</body>

</html>
