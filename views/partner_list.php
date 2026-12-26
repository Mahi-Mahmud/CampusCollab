<?php // 1. pending requests on my posts ?>

<h2 class="sec"><?php echo h($info["receivedTitle"]); ?></h2>

<div class="people">

<?php

$count = 0;

foreach ($rows as $x) {
    if ((int)$x["OwnerID"] == $myId && $x["Status"] == "Pending") {
        $count++;
?>

<div class="person">

<small><?php echo h($x["ItemName"]); ?></small>

<h3><?php echo h($x["ReqName"]); ?></h3>

<p class="meta"><?php echo h($x["ReqDept"]); ?> · wants to join</p>

<p class="ptitle"><?php echo h($x["Title"]); ?></p>

<button onclick="answer(<?php echo (int)$x["RequestID"]; ?>, 'Accepted')">Accept</button>
<button class="undo" onclick="answer(<?php echo (int)$x["RequestID"]; ?>, 'Declined')">Decline</button>

</div>

<?php
    }
}

if ($count == 0) {
    echo '<p class="empty">No pending requests on your posts.</p>';
}

?>

</div>

<?php // 2. accepted requests, from either side -> the other student is an added partner ?>

<h2 class="sec"><?php echo h($info["addedTitle"]); ?></h2>

<div class="people">

<?php

$count = 0;

foreach ($rows as $x) {
    if ($x["Status"] == "Accepted") {
        $count++;

        if ((int)$x["OwnerID"] == $myId) {
            $pName = $x["ReqName"];
            $pDept = $x["ReqDept"];
            $pEmail = $x["ReqEmail"];
            $pPhone = $x["ReqPhone"];
        } else {
            $pName = $x["OwnerName"];
            $pDept = $x["OwnerDept"];
            $pEmail = $x["OwnerEmail"];
            $pPhone = $x["OwnerPhone"];
        }

        $contact = $pEmail;

        if ($pEmail != "" && $pPhone != "") {
            $contact = $contact . " · ";
        }

        $contact = $contact . $pPhone;
?>

<div class="person">

<small><?php echo h($x["ItemName"]); ?></small>

<h3><?php echo h($pName); ?></h3>

<p class="meta"><?php echo h($pDept); ?></p>

<p class="ptitle"><?php echo h($x["Title"]); ?></p>

<p class="meta"><?php echo h($contact); ?></p>

<button class="danger" onclick="removePartner(<?php echo (int)$x["RequestID"]; ?>)">Remove</button>

</div>

<?php
    }
}

if ($count == 0) {
    echo '<p class="empty">' . h($info["noPartners"]) . '</p>';
}

?>

</div>

<?php // 3. applications I sent ?>

<h2 class="sec">Applications I sent</h2>

<div class="people">

<?php

$count = 0;

foreach ($rows as $x) {
    if ((int)$x["RequesterID"] == $myId) {
        $count++;

        $css = "";

        if ($x["Status"] == "Accepted") {
            $css = "ok";
        }
?>

<div class="person">

<small><?php echo h($x["ItemName"]); ?></small>

<h3><?php echo h($x["Title"]); ?></h3>

<p class="meta">Posted by <?php echo h($x["OwnerName"]); ?> · sent <?php echo h($x["RequestDate"]); ?></p>

<span class="tag <?php echo $css; ?>"><?php echo h($x["Status"]); ?></span>

<?php if ($x["Status"] == "Pending") { ?>

<button class="undo" onclick="undoRequest(<?php echo (int)$x["PostID"]; ?>)">Undo</button>

<?php } ?>

</div>

<?php
    }
}

if ($count == 0) {
    echo '<p class="empty">You have not sent any applications yet.</p>';
}

?>

</div>
