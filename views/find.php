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
    <h1><?php echo h($info["findHeading"]); ?></h1>
    <p class="sub"><?php echo h($info["findIntro"]); ?></p>

    <label for="item"><?php echo h($info["itemLabel"]); ?></label><br>
    <select id="item" onchange="findPartners()">
        <option value="0"><?php echo h($info["anyItem"]); ?></option>
        <?php while ($row = mysqli_fetch_assoc($items)) { ?>
        <option value="<?php echo $row["ID"]; ?>"><?php echo h($row["Name"]); ?> (<?php echo h($row["Info"]); ?>)</option>
        <?php } ?>
    </select><br><br>

    <label>Skills I have</label><br>
    <div id="skills" class="skills">
        <?php while ($row = mysqli_fetch_assoc($skills)) { ?>
        <label class="chip"><input type="checkbox" value="<?php echo $row["SkillID"]; ?>" onclick="findPartners()"><span><?php echo h($row["SkillName"]); ?></span></label>
        <?php } ?>
    </div>

    <p id="msg" class="msg"></p>
    <button onclick="findPartners()"><?php echo h($info["findButton"]); ?></button>

    <h2 class="sec"><?php echo h($info["resultsHeading"]); ?></h2>

    <div id="results"></div>
</div>

<hr>

<footer>
    Copyright &copy; <?php echo date("Y"); ?> CampusCollab
</footer>

<script src="../ajax.js"></script>
<script>

var c = "<?php echo $c; ?>";

// Live search: every time the list or a skill changes, the matching posts are loaded into the page
function findPartners()
{
    var item = document.getElementById("item").value;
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

    ajax("search.php", "c=" + c + "&itemId=" + item + "&skills=" + picked, function(text)
    {
        document.getElementById("results").innerHTML = text;
    });
}

// Creates a JoinRequest (Pending) and a notification for the post owner
function sendRequest(postId, btn)
{
    ajax("apply.php", "postId=" + postId + "&verb=wants", function(text)
    {
        if(text == "OK")
        {
            document.getElementById("msg").textContent = "";
            btn.disabled = true;
            btn.textContent = "Request sent";
        }
        else
        {
            document.getElementById("msg").textContent = text;
        }
    });
}

findPartners();
loadBadge();

</script>

</body>

</html>
