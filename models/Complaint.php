<?php

require_once __DIR__ . "/db.php";

class Complaint
{
    private $conn;

    public function __construct($conn)
    {
        $this->conn = $conn;
    }

    public function insert($name, $email, $message)
    {
        $n = clean($this->conn, $name);
        $e = clean($this->conn, $email);
        $t = clean($this->conn, $message);

        $sql = "INSERT INTO Complaint(Name,Email,Message)
                VALUES('$n','$e','$t')";

        return mysqli_query($this->conn, $sql);
    }

    // newest first
    public function getAll()
    {
        return mysqli_query($this->conn, "SELECT ComplaintID, Name, Email, Message, Status, CreatedAt FROM Complaint ORDER BY ComplaintID DESC");
    }

    public function count()
    {
        $result = mysqli_query($this->conn, "SELECT ComplaintID FROM Complaint");

        return mysqli_num_rows($result);
    }

    public function setStatus($id, $status)
    {
        $id = (int)$id;

        if ($status == "Solved" || $status == "Open") {
            return mysqli_query($this->conn, "UPDATE Complaint SET Status='$status' WHERE ComplaintID='$id'");
        }

        return false;
    }
}

?>
