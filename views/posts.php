<?php

if (count($list) == 0) {
    echo "<p class='empty'>No open posts yet.</p>";
}

foreach ($list as $row) {

    // the skills this post needs
    $tags = "";

    foreach ($row["Skills"] as $k) {
        $tags = $tags . '<span class="tag">' . h($k["SkillName"]) . '</span>';
    }
?>

<div class="person">

<small><?php echo h($row["ItemInfo"]); ?></small>

<h3><?php echo h($row["OwnerName"]); ?></h3>

<p class="ptitle"><?php echo h($row["Title"]); ?></p>

<p class="desc"><?php echo h($row["Description"]); ?></p>

<p class="meta"><?php echo h($row["DeptName"]); ?> · <?php echo h($row["ItemName"]); ?></p>

<p class="meta"><b><?php echo h($info["homeDate"]); ?></b> <?php echo h($row["Deadline"]); ?></p>

<div><?php echo $tags; ?></div>

<?php if ((int)$row["StudentID"] == $myId) { ?>

<button disabled>Your post</button>
<button class="danger" data-title="<?php echo h($row["Title"]); ?>" onclick="deletePost(<?php echo (int)$row["PostID"]; ?>, this)">Delete post</button>

<?php } else if ((int)$row["Applied"] > 0) { ?>

<button disabled>Applied</button>
<button class="undo" onclick="undoApply(<?php echo (int)$row["PostID"]; ?>)">Undo</button>

<?php } else { ?>

<button onclick="apply(<?php echo (int)$row["PostID"]; ?>)">Apply</button>

<?php } ?>

</div>

<?php
}

?>
