<?php

require_once __DIR__ . "/db.php";

// $info = the settings of one category (see Category.php): table names and words
class Post
{
    private $conn;

    public function __construct($conn)
    {
        $this->conn = $conn;
    }

    // the skills one post needs: SkillID, SkillName
    public function skillsOf($info, $postId)
    {
        $postId = (int)$postId;

        $sql = "SELECT k.SkillID, k.SkillName FROM " . $info["postSkillTable"] . " ps
                JOIN " . $info["skillTable"] . " k ON k.SkillID=ps.SkillID
                WHERE ps.PostID='$postId' ORDER BY ps.SkillID";

        $result = mysqli_query($this->conn, $sql);

        $list = array();

        while ($row = mysqli_fetch_assoc($result)) {
            $list[] = $row;
        }

        return $list;
    }

    // the newest open posts of a category, with the skills they need
    // "Applied" is 1 if $meId already applied to the post
    public function latestOpen($info, $meId, $limit)
    {
        $meId = (int)$meId;
        $limit = (int)$limit;

        $sql = "SELECT p.PostID, p.StudentID, p.Title, p.Description, cp.Deadline,
                i." . $info["itemName"] . " AS ItemName, i." . $info["itemInfo"] . " AS ItemInfo,
                s.Name AS OwnerName, d.DeptName,
                (SELECT COUNT(*) FROM JoinRequest j WHERE j.PostID=p.PostID AND j.RequesterID='$meId') AS Applied
                FROM Post p
                JOIN " . $info["postTable"] . " cp ON cp.PostID=p.PostID
                JOIN " . $info["itemTable"] . " i ON i." . $info["itemId"] . "=cp." . $info["itemId"] . "
                JOIN Student s ON s.StudentID=p.StudentID
                LEFT JOIN Department d ON d.DeptID=s.DeptID
                WHERE p.Category='" . $info["name"] . "' AND p.Status='Open'
                ORDER BY p.PostID DESC
                LIMIT $limit";

        $result = mysqli_query($this->conn, $sql);

        $list = array();

        while ($row = mysqli_fetch_assoc($result)) {
            $row["Skills"] = $this->skillsOf($info, $row["PostID"]);
            $list[] = $row;
        }

        return $list;
    }

    // the open posts of other students that need at least one of the skills in $picked (an array of SkillIDs)
    // $itemId = 0 means any contest / topic / subject / course. Best match first.
    public function search($info, $meId, $itemId, $picked)
    {
        $meId = (int)$meId;
        $itemId = (int)$itemId;

        $sql = "SELECT p.PostID, p.Title, p.Description, DATE(p.PostDate) AS PostDate, cp.Deadline, cp.TeamSize,
                i." . $info["itemName"] . " AS ItemName, s.Name AS OwnerName, d.DeptName,
                (SELECT COUNT(*) FROM JoinRequest j WHERE j.PostID=p.PostID AND j.RequesterID='$meId') AS Applied
                FROM Post p
                JOIN " . $info["postTable"] . " cp ON cp.PostID=p.PostID
                JOIN " . $info["itemTable"] . " i ON i." . $info["itemId"] . "=cp." . $info["itemId"] . "
                JOIN Student s ON s.StudentID=p.StudentID
                LEFT JOIN Department d ON d.DeptID=s.DeptID
                WHERE p.Category='" . $info["name"] . "' AND p.Status='Open' AND p.StudentID<>'$meId'";

        if ($itemId > 0) {
            $sql = $sql . " AND cp." . $info["itemId"] . "='$itemId'";
        }

        $result = mysqli_query($this->conn, $sql);

        $list = array();

        while ($row = mysqli_fetch_assoc($result)) {

            // the skills this post needs, and how many of them I ticked
            $skills = $this->skillsOf($info, $row["PostID"]);

            $covered = 0;

            foreach ($skills as $i => $k) {
                $skills[$i]["Mine"] = in_array((int)$k["SkillID"], $picked);

                if ($skills[$i]["Mine"]) {
                    $covered++;
                }
            }

            if (count($skills) == 0 || $covered == 0) {
                continue;   // no match
            }

            $row["Skills"] = $skills;
            $row["Match"] = round($covered / count($skills) * 100);

            $list[] = $row;
        }

        usort($list, array("Post", "byMatch"));

        return $list;
    }

    public static function byMatch($a, $b)
    {
        return $b["Match"] - $a["Match"];
    }

    // one post (StudentID of the owner and Title), null if there is none
    public function find($postId)
    {
        $postId = (int)$postId;

        $result = mysqli_query($this->conn, "SELECT PostID, StudentID, Title FROM Post WHERE PostID='$postId'");

        return mysqli_fetch_assoc($result);
    }

    // the same, but only if $ownerId owns the post
    public function findOwned($postId, $ownerId)
    {
        $postId = (int)$postId;
        $ownerId = (int)$ownerId;

        $result = mysqli_query($this->conn, "SELECT PostID, StudentID, Title FROM Post WHERE PostID='$postId' AND StudentID='$ownerId'");

        return mysqli_fetch_assoc($result);
    }

    // saves Post + the category post + the skills. Returns true / false.
    public function create($info, $ownerId, $title, $description, $itemId, $deadline, $teamSize, $skills)
    {
        $ownerId = (int)$ownerId;
        $itemId = (int)$itemId;
        $teamSize = (int)$teamSize;
        $t = clean($this->conn, $title);
        $ds = clean($this->conn, $description);
        $dl = clean($this->conn, $deadline);
        $name = $info["name"];

        // 1. the post
        $ok = mysqli_query($this->conn, "INSERT INTO Post(StudentID,Category,Title,Description)
                                         VALUES('$ownerId','$name','$t','$ds')");

        if (!$ok) {
            return false;
        }

        $postId = mysqli_insert_id($this->conn);

        // 2. the details of this category (contest / topic / subject / course)
        $ok = mysqli_query($this->conn, "INSERT INTO " . $info["postTable"] . "(PostID," . $info["itemId"] . ",Deadline,TeamSize)
                                         VALUES('$postId','$itemId','$dl','$teamSize')");

        // 3. the skills needed
        if ($ok) {
            foreach ($skills as $k) {
                $k = (int)$k;

                if (!mysqli_query($this->conn, "INSERT INTO " . $info["postSkillTable"] . "(PostID,SkillID,RequiredLevel) VALUES('$postId','$k','1')")) {
                    $ok = false;
                }
            }
        }

        // if something failed, remove the half-saved post
        if (!$ok) {
            mysqli_query($this->conn, "DELETE FROM Post WHERE PostID='$postId'");
            return false;
        }

        return true;
    }

    // JoinRequest and the skills are deleted with the post
    public function delete($postId)
    {
        $postId = (int)$postId;

        return mysqli_query($this->conn, "DELETE FROM Post WHERE PostID='$postId'");
    }
}

?>
