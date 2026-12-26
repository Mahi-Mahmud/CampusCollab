<?php

require_once __DIR__ . "/db.php";

class Student
{
    private $conn;

    public function __construct($conn)
    {
        $this->conn = $conn;
    }

    // the signed-in student = the PHP session (null if nobody is logged in or the account was deleted)
    public function current()
    {
        if (empty($_SESSION["id"])) {
            return null;
        }

        $row = $this->findById((int)$_SESSION["id"]);

        if (!$row) {
            session_unset();
            return null;
        }

        $_SESSION["username"] = $row["Name"];

        return $row;
    }

    public function login($name, $password)
    {
        $n = clean($this->conn, $name);

        $sql = "SELECT StudentID, Name, Password FROM Student
                WHERE LOWER(Name)=LOWER('$n')";

        $result = mysqli_query($this->conn, $sql);

        $row = mysqli_fetch_assoc($result);

        if ($row && ($row["Password"] === $password || password_verify($password, $row["Password"]))) {
            return $row;
        }

        return null;
    }

    public function findById($id)
    {
        $id = (int)$id;

        $sql = "SELECT StudentID, Name, Email, Phone, DeptID FROM Student WHERE StudentID='$id'";

        $result = mysqli_query($this->conn, $sql);

        return mysqli_fetch_assoc($result);
    }

    // the profile with the department name
    public function getProfile($id)
    {
        $id = (int)$id;

        $sql = "SELECT s.StudentID, s.Name, s.Email, s.Phone, s.DeptID, d.DeptName
                FROM Student s LEFT JOIN Department d ON d.DeptID=s.DeptID
                WHERE s.StudentID='$id'";

        $result = mysqli_query($this->conn, $sql);

        return mysqli_fetch_assoc($result);
    }

    // true if this is the password of the student (plain text or hashed)
    public function checkPassword($id, $password)
    {
        $id = (int)$id;

        $result = mysqli_query($this->conn, "SELECT Password FROM Student WHERE StudentID='$id'");

        $row = mysqli_fetch_assoc($result);

        return $row && ($row["Password"] === $password || password_verify($password, $row["Password"]));
    }

    public function nameTaken($name)
    {
        $n = clean($this->conn, $name);

        $result = mysqli_query($this->conn, "SELECT StudentID FROM Student WHERE LOWER(Name)=LOWER('$n')");

        return mysqli_num_rows($result) > 0;
    }

    public function emailTaken($email)
    {
        $e = clean($this->conn, $email);

        $result = mysqli_query($this->conn, "SELECT StudentID FROM Student WHERE LOWER(Email)=LOWER('$e')");

        return mysqli_num_rows($result) > 0;
    }

    // name and email must stay unique (other students)
    public function usedByOther($name, $email, $id)
    {
        $id = (int)$id;
        $n = clean($this->conn, $name);
        $e = clean($this->conn, $email);

        $sql = "SELECT StudentID FROM Student
                WHERE (LOWER(Name)=LOWER('$n') OR LOWER(Email)=LOWER('$e'))
                AND StudentID<>'$id'";

        $result = mysqli_query($this->conn, $sql);

        return mysqli_num_rows($result) > 0;
    }

    // returns the new StudentID (0 if it failed)
    public function insert($name, $email, $password, $phone, $deptId)
    {
        $n = clean($this->conn, $name);
        $e = clean($this->conn, $email);
        $p = clean($this->conn, $password);
        $ph = clean($this->conn, $phone);
        $deptId = (int)$deptId;

        $sql = "INSERT INTO Student(Name,Email,Password,Phone,DeptID)
                VALUES('$n','$e','$p','$ph','$deptId')";

        if (mysqli_query($this->conn, $sql)) {
            return (int)mysqli_insert_id($this->conn);
        }

        return 0;
    }

    public function updateProfile($id, $name, $email, $phone, $deptId)
    {
        $id = (int)$id;
        $n = clean($this->conn, $name);
        $e = clean($this->conn, $email);
        $ph = clean($this->conn, $phone);
        $deptId = (int)$deptId;

        $sql = "UPDATE Student
                SET Name='$n',
                Email='$e',
                Phone='$ph',
                DeptID='$deptId'
                WHERE StudentID='$id'";

        return mysqli_query($this->conn, $sql);
    }

    public function changePassword($id, $new)
    {
        $id = (int)$id;
        $p = clean($this->conn, $new);

        return mysqli_query($this->conn, "UPDATE Student SET Password='$p' WHERE StudentID='$id'");
    }

    public function count()
    {
        $result = mysqli_query($this->conn, "SELECT StudentID FROM Student");

        return mysqli_num_rows($result);
    }

    // every account (admin); $value filters by id, name, email, phone or department
    public function search($value)
    {
        $v = clean($this->conn, $value);

        $sql = "SELECT s.StudentID, s.Name, s.Email, s.Phone, d.DeptName
                FROM Student s LEFT JOIN Department d ON d.DeptID=s.DeptID
                WHERE s.StudentID LIKE '%$v%'
                OR s.Name LIKE '%$v%'
                OR s.Email LIKE '%$v%'
                OR s.Phone LIKE '%$v%'
                OR d.DeptName LIKE '%$v%'
                ORDER BY s.StudentID";

        return mysqli_query($this->conn, $sql);
    }

    // keeps a copy of the account details (no password) in DeletedStudent, then removes the account
    // (its posts and requests go with it)
    public function deleteAccount($id)
    {
        $row = $this->getProfile($id);

        if (!$row) {
            return false;
        }

        $id = (int)$row["StudentID"];
        $n = clean($this->conn, $row["Name"]);
        $e = clean($this->conn, $row["Email"]);
        $ph = clean($this->conn, $row["Phone"]);
        $dp = (int)$row["DeptID"];
        $dn = clean($this->conn, $row["DeptName"]);

        mysqli_query($this->conn, "INSERT INTO DeletedStudent(StudentID,Name,Email,Phone,DeptID,DeptName)
                                   VALUES('$id','$n','$e','$ph','$dp','$dn')");

        return mysqli_query($this->conn, "DELETE FROM Student WHERE StudentID='$id'");
    }
}

?>
