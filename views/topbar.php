<?php // the top bar of every student page. The controller sets $back (where "Go back" goes). ?>
<header class="top">
    <b>CampusCollab</b>
    <nav>
        <button onclick="showNotifications()">Notifications <span id="badge" class="badge" hidden>0</span></button>
        <?php if ($back != "") { ?><button onclick="window.location.href='<?php echo $back; ?>'">&larr; Go back</button><?php } ?>
        <button onclick="window.location.href='categories.php'">Home</button>
        <button onclick="window.location.href='dashboard.php'">My account</button>
        <button onclick="window.location.href='support_complaint.php'">Complain</button>
        <button onclick="window.location.href='logout.php'">Logout</button>
    </nav>
    <div id="panel" class="panel dropdown" hidden></div>
</header>
