<?php

require_once __DIR__ . "/db.php";

class Helpline
{
    private $conn;

    public function __construct($conn)
    {
        $this->conn = $conn;
    }

    public function login($name, $password)
    {
        $n = clean($this->conn, $name);

        $sql = "SELECT MemberID, Name, Password FROM HelplineMember
                WHERE LOWER(Name)=LOWER('$n')";

        $result = mysqli_query($this->conn, $sql);

        $row = mysqli_fetch_assoc($result);

        if ($row && ($row["Password"] === $password || password_verify($password, $row["Password"]))) {
            return $row;
        }

        return null;
    }
}

?>
