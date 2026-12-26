<p class="sub"><?php echo h($text); ?>.</p>

<?php

if (count($list) == 0) {
    echo "<p class='empty'>No open posts match. Try another " . h($info["itemWord"]) . " or more skills.</p>";
}

foreach ($list as $x) {

    $tags = "";

    foreach ($x["Skills"] as $k) {
        $css = "";

        if ($k["Mine"]) {
            $css = "ok";
        }

        $tags = $tags . '<span class="tag ' . $css . '">' . h($k["SkillName"]) . '</span>';
    }
?>

<div class="card">

<div class="match"><b><?php echo $x["Match"]; ?>%</b><small>match</small></div>

<div class="body">

<h3><?php echo h($x["Title"]); ?></h3>

<p class="meta"><?php echo h($x["ItemName"]); ?> · <?php echo h($info["team"]); ?> <?php echo h($x["TeamSize"]); ?> · <?php echo h($info["resultDate"]); ?> <?php echo h($x["Deadline"]); ?></p>

<p><?php echo h($x["Description"]); ?></p>

<div><?php echo $tags; ?></div>

<p class="meta">Posted by <?php echo h($x["OwnerName"]); ?> (<?php echo h($x["DeptName"]); ?>) on <?php echo h($x["PostDate"]); ?></p>

<?php if ((int)$x["Applied"] > 0) { ?>

<button disabled>Request sent</button>

<?php } else { ?>

<button onclick="sendRequest(<?php echo (int)$x["PostID"]; ?>, this)">Send join request</button>

<?php } ?>

</div>

</div>

<?php
}

?>
