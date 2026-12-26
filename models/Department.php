<?php

require_once __DIR__ . "/db.php";

class Department
{
    private $conn;

    public function __construct($conn)
    {
        $this->conn = $conn;
    }

    public function getAll()
    {
        return mysqli_query($this->conn, "SELECT DeptID, DeptName FROM Department ORDER BY DeptName");
    }
}

?>
