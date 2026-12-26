-- Run once in phpMyAdmin (SQL tab) on database campuscollab.
-- Hashed passwords cannot be reversed, so set the known plain-text values here.
UPDATE Student SET Password='111111' WHERE Name IN ('a','b');
UPDATE Student SET Password='pass123' WHERE Password LIKE '$2y$%';
-- Check the result:
SELECT StudentID, Name, Password FROM Student;
