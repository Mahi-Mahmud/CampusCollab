<?php

require_once __DIR__ . "/db.php";

// Contest / Thesis / Study / Group: the tables and the words on the page are different,
// everything else is the same, so the pages are written once and get ?c=contest|thesis|study|group
class Category
{
    private $conn;

    public $key;
    public $info;

    public function __construct($conn, $key)
    {
        $all = self::all();

        $this->conn = $conn;
        $this->key = $key;
        $this->info = $all[$key];
    }

    // a Category for ?c=... (null if the key is not one of the four)
    public static function fromRequest($conn, $source)
    {
        $key = isset($source["c"]) ? $source["c"] : "";

        $all = self::all();

        if (isset($all[$key])) {
            return new Category($conn, $key);
        }

        return null;
    }

    // the contests / topics / subjects / courses (for the drop-down list)
    public function items()
    {
        $i = $this->info;

        $sql = "SELECT " . $i["itemId"] . " AS ID, " . $i["itemName"] . " AS Name, " . $i["itemInfo"] . " AS Info
                FROM " . $i["itemTable"] . " ORDER BY " . $i["itemId"];

        return mysqli_query($this->conn, $sql);
    }

    // the skills of this category
    public function skills()
    {
        $i = $this->info;

        return mysqli_query($this->conn, "SELECT SkillID, SkillName FROM " . $i["skillTable"] . " ORDER BY SkillID");
    }

    // the name of one contest / topic / subject / course (empty if there is none)
    public function itemName($itemId)
    {
        $i = $this->info;
        $itemId = (int)$itemId;

        $result = mysqli_query($this->conn, "SELECT " . $i["itemName"] . " AS Name FROM " . $i["itemTable"] . " WHERE " . $i["itemId"] . "='$itemId'");

        $row = mysqli_fetch_assoc($result);

        if ($row) {
            return $row["Name"];
        }

        return "";
    }

    public static function all()
    {
        $all = array();

        $all["contest"] = array(
            "name" => "Contest",
            "itemTable" => "Contest", "itemId" => "ContestID", "itemName" => "ContestName", "itemInfo" => "ContestType",
            "postTable" => "ContestPost", "skillTable" => "Skill", "postSkillTable" => "PostSkill",
            "title" => "Contest Partner Finder",
            "heading" => "Contest partner finder",
            "intro" => "Join a team that is already forming, or start one of your own.",
            "findCard" => "Find a partner",
            "findText" => "Browse existing contest posts and apply to the ones that fit your skills.",
            "createCard" => "Create a post",
            "createText" => "Name the contest, list the skills you need, and let others apply.",
            "section" => "Looking for partners right now",
            "itemLabel" => "Contest name", "anyItem" => "Any contest", "itemWord" => "contest",
            "findHeading" => "Find your contest partner",
            "findIntro" => "Tell us who you are and what you can do. We match you with open contest posts.",
            "findButton" => "Find Partners",
            "goFind" => "Go find partners",
            "resultsHeading" => "Matching contest posts",
            "createHeading" => "Create a partner post",
            "placeholder" => "First line is the title, e.g. Need a designer for our team\nThen tell people what you need",
            "dateLabel" => "Deadline", "homeDate" => "Deadline:", "resultDate" => "deadline", "team" => "team of",
            "sizeMin" => 2, "sizeMax" => 6, "sizeDefault" => 4,
            "partnersHeading" => "Partners & applications",
            "partnersTitle" => "Partners and applications",
            "partnersIntro" => "Accept people who applied to you, see your added partners, and track the applications you sent.",
            "receivedTitle" => "Requests to join my posts",
            "addedTitle" => "Added partners",
            "noPartners" => "No partners added yet. Accepted requests show up here."
        );

        $all["thesis"] = array(
            "name" => "Thesis",
            "itemTable" => "ResearchTopic", "itemId" => "TopicID", "itemName" => "TopicName", "itemInfo" => "ResearchInterest",
            "postTable" => "ThesisPost", "skillTable" => "Skill", "postSkillTable" => "PostSkill",
            "title" => "Thesis Partner Finder",
            "heading" => "Thesis partner finder",
            "intro" => "Join a research team that is already forming, or start one of your own.",
            "findCard" => "Find a partner",
            "findText" => "Browse existing thesis posts and apply to the ones that fit your skills.",
            "createCard" => "Create a post",
            "createText" => "Pick your research topic, list the skills you need, and let others apply.",
            "section" => "Looking for research partners right now",
            "itemLabel" => "Research topic", "anyItem" => "Any topic", "itemWord" => "topic",
            "findHeading" => "Find your thesis partner",
            "findIntro" => "Tell us who you are and what you can do. We match you with open thesis posts.",
            "findButton" => "Find Partners",
            "goFind" => "Go find partners",
            "resultsHeading" => "Matching thesis posts",
            "createHeading" => "Create a thesis partner post",
            "placeholder" => "First line is the title, e.g. Need a co-researcher for my thesis\nThen tell people what your research is about and what you need",
            "dateLabel" => "Deadline", "homeDate" => "Deadline:", "resultDate" => "deadline", "team" => "team of",
            "sizeMin" => 2, "sizeMax" => 5, "sizeDefault" => 3,
            "partnersHeading" => "Thesis partners & applications",
            "partnersTitle" => "Thesis partners and applications",
            "partnersIntro" => "Accept people who applied to you, see your added partners, and track the applications you sent.",
            "receivedTitle" => "Requests to join my posts",
            "addedTitle" => "Added partners",
            "noPartners" => "No partners added yet. Accepted requests show up here."
        );

        $all["study"] = array(
            "name" => "Study",
            "itemTable" => "StudySubject", "itemId" => "SubjectID", "itemName" => "SubjectName", "itemInfo" => "SubjectArea",
            "postTable" => "StudyPost", "skillTable" => "StudySkill", "postSkillTable" => "StudyPostSkill",
            "title" => "Study Partner Finder",
            "heading" => "Study partner finder",
            "intro" => "Join a study group that is already forming, or start one of your own.",
            "findCard" => "Find a partner",
            "findText" => "Browse existing study posts and apply to the ones that fit your skills.",
            "createCard" => "Create a post",
            "createText" => "Pick your subject, list the skills you need, and let others apply.",
            "section" => "Looking for study partners right now",
            "itemLabel" => "Subject", "anyItem" => "Any subject", "itemWord" => "subject",
            "findHeading" => "Find your study partner",
            "findIntro" => "Tell us who you are and what you can do. We match you with open study posts.",
            "findButton" => "Find Partners",
            "goFind" => "Go find partners",
            "resultsHeading" => "Matching study posts",
            "createHeading" => "Create a study partner post",
            "placeholder" => "First line is the title, e.g. Need a partner for Java revision\nThen tell people what you want to study and what you need",
            "dateLabel" => "Exam or submission date", "homeDate" => "Exam / due:", "resultDate" => "date", "team" => "team of",
            "sizeMin" => 2, "sizeMax" => 6, "sizeDefault" => 4,
            "partnersHeading" => "Study partners & applications",
            "partnersTitle" => "Study partners and applications",
            "partnersIntro" => "Accept people who applied to you, see your added partners, and track the applications you sent.",
            "receivedTitle" => "Requests to join my posts",
            "addedTitle" => "Added partners",
            "noPartners" => "No partners added yet. Accepted requests show up here."
        );

        $all["group"] = array(
            "name" => "Group",
            "itemTable" => "GroupCourse", "itemId" => "CourseID", "itemName" => "CourseName", "itemInfo" => "CourseArea",
            "postTable" => "GroupPost", "skillTable" => "GroupSkill", "postSkillTable" => "GroupPostSkill",
            "title" => "Group Project Finder",
            "heading" => "Group project finder",
            "intro" => "Join a project group that is already forming, or start one of your own.",
            "findCard" => "Find a group",
            "findText" => "Browse existing project posts and apply to the ones that fit your skills.",
            "createCard" => "Create a post",
            "createText" => "Pick your course, list the skills you need, and let others apply.",
            "section" => "Groups looking for members right now",
            "itemLabel" => "Course", "anyItem" => "Any course", "itemWord" => "course",
            "findHeading" => "Find your project group",
            "findIntro" => "Tell us who you are and what you can do. We match you with open project posts.",
            "findButton" => "Find Groups",
            "goFind" => "Go find groups",
            "resultsHeading" => "Matching group posts",
            "createHeading" => "Create a group project post",
            "placeholder" => "First line is the title, e.g. Need 2 members for the Web Tech project\nThen tell people about the project and who you need",
            "dateLabel" => "Project submission date", "homeDate" => "Submission:", "resultDate" => "date", "team" => "group of",
            "sizeMin" => 2, "sizeMax" => 6, "sizeDefault" => 4,
            "partnersHeading" => "Group members & applications",
            "partnersTitle" => "Group members and applications",
            "partnersIntro" => "Accept people who applied to you, see your group members, and track the applications you sent.",
            "receivedTitle" => "Requests to join my groups",
            "addedTitle" => "Group members",
            "noPartners" => "No group members yet. Accepted requests show up here."
        );

        return $all;
    }
}

?>
