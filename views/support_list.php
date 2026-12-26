<?php

if (mysqli_num_rows($result) == 0) {
?>

<p class="empty">No messages yet.</p>

<?php
} else {
    while ($row = mysqli_fetch_assoc($result)) {
?>

<div class="card <?php if ($row["Status"] == "Solved") echo "solved"; ?>">
    <div class="body">
        <h3><?php echo h($row["Name"]); ?></h3>
        <p class="meta"><?php echo h($row["Email"]); ?> | <?php echo h(substr($row["CreatedAt"], 0, 16)); ?> | <b><?php echo h($row["Status"]); ?></b></p>
        <p><?php echo nl2br(h($row["Message"])); ?></p>

        <?php if ($row["Status"] == "Solved") { ?>
        <button type="button" onclick="setStatus(<?php echo $row["ComplaintID"]; ?>, 'Open')">Reopen</button>
        <?php } else { ?>
        <button type="button" onclick="setStatus(<?php echo $row["ComplaintID"]; ?>, 'Solved')">Mark as solved</button>
        <?php } ?>
    </div>
</div>

<?php
    }
}

?>
