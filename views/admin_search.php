<?php

if (mysqli_num_rows($result) == 0) {
?>

<p class="empty">No account found.</p>

<?php
} else {
    while ($row = mysqli_fetch_assoc($result)) {
?>

<div class="card">
    <div class="body">
        <h3><?php echo h($row["Name"]); ?></h3>
        <p class="meta">ID <?php echo $row["StudentID"]; ?> | <?php echo h($row["DeptName"]); ?></p>
        <p class="meta">Email: <?php echo h($row["Email"]); ?></p>
        <p class="meta">Phone: <?php echo h($row["Phone"]); ?></p>

        <form method="post" action="admin_delete.php" onsubmit="return confirm('Delete this account and all its posts? This cannot be undone.');">
            <input type="hidden" name="id" value="<?php echo $row["StudentID"]; ?>">
            <button type="button" onclick="window.location.href='admin_edit.php?id=<?php echo $row["StudentID"]; ?>'">Edit</button>
            <button type="submit" class="danger">Delete</button>
        </form>
    </div>
</div>

<?php
    }
}

?>
