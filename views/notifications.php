<?php if (mysqli_num_rows($result) == 0) { ?>

<p class="meta">No notifications yet. You get one when someone applies to your post.</p>

<?php } else { ?>

<?php while ($row = mysqli_fetch_assoc($result)) { ?>

<p class="<?php if ($row["IsRead"] == 0) { echo "unread"; } ?>">

<?php echo h($row["Text"]); ?>

<br>

<small><?php echo h(substr($row["CreatedAt"], 0, 10)); ?></small>

</p>

<?php } ?>

<?php } ?>
