<?php

require_once __DIR__ . "/db.php";

class Notification
{
    private $conn;

    public function __construct($conn)
    {
        $this->conn = $conn;
    }

    public function add($studentId, $text)
    {
        $studentId = (int)$studentId;
        $text = mysqli_real_escape_string($this->conn, $text);

        return mysqli_query($this->conn, "INSERT INTO Notification (StudentID, Text) VALUES ('$studentId','$text')");
    }

    public function countUnread($studentId)
    {
        $studentId = (int)$studentId;

        $result = mysqli_query($this->conn, "SELECT COUNT(*) AS n FROM Notification WHERE StudentID='$studentId' AND IsRead=0");

        $row = mysqli_fetch_assoc($result);

        return (int)$row["n"];
    }

    // newest first
    public function getAll($studentId)
    {
        $studentId = (int)$studentId;

        return mysqli_query($this->conn, "SELECT Text, IsRead, CreatedAt FROM Notification WHERE StudentID='$studentId' ORDER BY NotificationID DESC");
    }

    public function markRead($studentId)
    {
        $studentId = (int)$studentId;

        return mysqli_query($this->conn, "UPDATE Notification SET IsRead=1 WHERE StudentID='$studentId'");
    }

    // remove the newest notification of the post owner that says "<name> applied to / wants to join <post>"
    public function removeApplied($ownerId, $name, $title)
    {
        $ownerId = (int)$ownerId;
        $t1 = clean($this->conn, $name . ' applied to "' . $title . '"');
        $t2 = clean($this->conn, $name . ' wants to join "' . $title . '"');

        return mysqli_query($this->conn, "DELETE FROM Notification WHERE StudentID='$ownerId' AND Text IN ('$t1','$t2') ORDER BY NotificationID DESC LIMIT 1");
    }

    // remove the notifications that mention a post (they end with "<title>")
    public function removeForPost($title)
    {
        $suffix = clean($this->conn, '"' . $title . '"');

        return mysqli_query($this->conn, "DELETE FROM Notification WHERE RIGHT(Text, CHAR_LENGTH('$suffix'))='$suffix'");
    }
}

?>
