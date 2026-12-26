<?php

require_once __DIR__ . "/db.php";

class JoinRequest
{
    private $conn;

    public function __construct($conn)
    {
        $this->conn = $conn;
    }

    // true if this student already sent a join request for this post
    public function hasApplied($postId, $studentId)
    {
        $postId = (int)$postId;
        $studentId = (int)$studentId;

        $result = mysqli_query($this->conn, "SELECT RequestID FROM JoinRequest WHERE PostID='$postId' AND RequesterID='$studentId'");

        return mysqli_num_rows($result) > 0;
    }

    // a new request, Status = Pending
    public function add($postId, $studentId)
    {
        $postId = (int)$postId;
        $studentId = (int)$studentId;

        $sql = "INSERT INTO JoinRequest(PostID,RequesterID,Status)
                VALUES('$postId','$studentId','Pending')";

        return mysqli_query($this->conn, $sql);
    }

    // take an application back
    public function removeApplication($postId, $studentId)
    {
        $postId = (int)$postId;
        $studentId = (int)$studentId;

        return mysqli_query($this->conn, "DELETE FROM JoinRequest WHERE PostID='$postId' AND RequesterID='$studentId'");
    }

    // a request to one of MY posts: RequesterID and the post Title (null if it is not mine)
    public function findForOwner($requestId, $ownerId)
    {
        $requestId = (int)$requestId;
        $ownerId = (int)$ownerId;

        $sql = "SELECT j.RequesterID, p.Title FROM JoinRequest j
                JOIN Post p ON p.PostID=j.PostID
                WHERE j.RequestID='$requestId' AND p.StudentID='$ownerId'";

        $result = mysqli_query($this->conn, $sql);

        return mysqli_fetch_assoc($result);
    }

    public function setStatus($requestId, $status)
    {
        $requestId = (int)$requestId;
        $status = clean($this->conn, $status);

        return mysqli_query($this->conn, "UPDATE JoinRequest SET Status='$status' WHERE RequestID='$requestId'");
    }

    // an accepted request where I am the owner or the student who applied (null if there is none)
    public function findAccepted($requestId, $studentId)
    {
        $requestId = (int)$requestId;
        $studentId = (int)$studentId;

        $sql = "SELECT j.RequesterID, p.StudentID, p.Title FROM JoinRequest j
                JOIN Post p ON p.PostID=j.PostID
                WHERE j.RequestID='$requestId' AND j.Status='Accepted'
                AND (p.StudentID='$studentId' OR j.RequesterID='$studentId')";

        $result = mysqli_query($this->conn, $sql);

        return mysqli_fetch_assoc($result);
    }

    public function delete($requestId)
    {
        $requestId = (int)$requestId;

        return mysqli_query($this->conn, "DELETE FROM JoinRequest WHERE RequestID='$requestId'");
    }

    // every request on a post of mine or sent by me, for one category:
    // JoinRequest + Post + category post + item, plus the student on each side
    public function listFor($info, $studentId)
    {
        $studentId = (int)$studentId;

        $sql = "SELECT j.RequestID, j.PostID, j.Status, DATE(j.RequestDate) AS RequestDate,
                p.Title, p.StudentID AS OwnerID, j.RequesterID,
                i." . $info["itemName"] . " AS ItemName,
                o.Name AS OwnerName, o.Email AS OwnerEmail, o.Phone AS OwnerPhone, od.DeptName AS OwnerDept,
                r.Name AS ReqName, r.Email AS ReqEmail, r.Phone AS ReqPhone, rd.DeptName AS ReqDept
                FROM JoinRequest j
                JOIN Post p ON p.PostID=j.PostID
                JOIN " . $info["postTable"] . " cp ON cp.PostID=p.PostID
                JOIN " . $info["itemTable"] . " i ON i." . $info["itemId"] . "=cp." . $info["itemId"] . "
                JOIN Student o ON o.StudentID=p.StudentID
                JOIN Student r ON r.StudentID=j.RequesterID
                LEFT JOIN Department od ON od.DeptID=o.DeptID
                LEFT JOIN Department rd ON rd.DeptID=r.DeptID
                WHERE p.Category='" . $info["name"] . "' AND (p.StudentID='$studentId' OR j.RequesterID='$studentId')
                ORDER BY j.RequestID";

        $result = mysqli_query($this->conn, $sql);

        $list = array();

        while ($row = mysqli_fetch_assoc($result)) {
            $list[] = $row;
        }

        return $list;
    }
}

?>
