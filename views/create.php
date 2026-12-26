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

<div class="container">
    <h1><?php echo h($info["createHeading"]); ?></h1>
    <p class="sub">Others will see this and can apply to join you.</p>

    <label for="item"><?php echo h($info["itemLabel"]); ?></label><br>
    <select id="item">
        <?php while ($row = mysqli_fetch_assoc($items)) { ?>
        <option value="<?php echo $row["ID"]; ?>"><?php echo h($row["Name"]); ?> (<?php echo h($row["Info"]); ?>)</option>
        <?php } ?>
    </select><br><br>

    <label for="text">Title and description</label><br>
    <textarea id="text" rows="5" placeholder="<?php echo h($info["placeholder"]); ?>"></textarea><br><br>

    <label for="deadline"><?php echo h($info["dateLabel"]); ?></label><br>
    <input type="date" id="deadline" min="<?php echo date("Y-m-d"); ?>"><br><br>

    <label for="size">Team size: <span id="sizeVal"><?php echo $info["sizeDefault"]; ?></span></label><br>
    <input type="range" id="size" min="<?php echo $info["sizeMin"]; ?>" max="<?php echo $info["sizeMax"]; ?>" value="<?php echo $info["sizeDefault"]; ?>" oninput="document.getElementById('sizeVal').textContent = this.value"><br><br>

    <label>Required skills</label><br>
    <div id="skills" class="skills">
        <?php while ($row = mysqli_fetch_assoc($skills)) { ?>
        <label class="chip"><input type="checkbox" value="<?php echo $row["SkillID"]; ?>"><span><?php echo h($row["SkillName"]); ?></span></label>
        <?php } ?>
    </div>

    <p id="msg" class="msg"></p>
    <button id="postBtn" onclick="publishPost()">Publish post</button>
    <div id="done" class="done" hidden>
        <b>Post published.</b> Others can now apply to it.
        <button onclick="window.location.href='find.php?c=<?php echo $c; ?>'"><?php echo h($info["goFind"]); ?></button>
        <button class="back2" onclick="window.location.href='category.php?c=<?php echo $c; ?>'">Back to home</button>
    </div>
</div>

<hr>

<footer>
    Copyright &copy; <?php echo date("Y"); ?> CampusCollab
</footer>

<script src="../ajax.js"></script>
<script>

var c = "<?php echo $c; ?>";

function publishPost()
{
    // one box: first line = title, the rest = description
    var lines = document.getElementById("text").value.trim().split("\n");
    var title = lines[0].trim();
    var description = lines.slice(1).join("\n").trim();
    var deadline = document.getElementById("deadline").value;

    var boxes = document.querySelectorAll("#skills input:checked");
    var picked = "";

    for(var i = 0; i < boxes.length; i++)
    {
        if(picked != "")
        {
            picked = picked + ",";
        }

        picked = picked + boxes[i].value;
    }

    if(title == "" || deadline == "" || picked == "")
    {
        document.getElementById("msg").textContent = "Please add a title (first line), a date and at least one skill.";
        return;
    }

    // the server saves Post + the category post + the skills together
    var data = "c=" + c +
        "&title=" + encodeURIComponent(title) +
        "&description=" + encodeURIComponent(description) +
        "&deadline=" + encodeURIComponent(deadline) +
        "&itemId=" + document.getElementById("item").value +
        "&teamSize=" + document.getElementById("size").value +
        "&skills=" + picked;

    ajax("create_post.php", data, function(text)
    {
        if(text != "OK")
        {
            document.getElementById("msg").textContent = text;
            return;
        }

        document.getElementById("msg").textContent = "";
        document.getElementById("postBtn").hidden = true;
        document.getElementById("done").hidden = false;
    });
}

loadBadge();

</script>

</body>

</html>
