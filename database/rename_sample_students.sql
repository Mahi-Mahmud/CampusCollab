-- Run this ONCE in phpMyAdmin (campuscollab -> SQL) if you already imported the old sample students.
-- It only renames the 3 sample accounts. Their posts stay attached to them. Password stays: pass123
USE campuscollab;
UPDATE Student SET Name='Orchi Tanzeem',      Email='orchi.tanzeem@campus.edu'    WHERE Email='nabila@campus.edu';
UPDATE Student SET Name='Zahin Raiyan Oyon',  Email='zahin.oyon@campus.edu'       WHERE Email='tanvir@campus.edu';
UPDATE Student SET Name='Sahrin Mushfika',    Email='sahrin.mushfika@campus.edu'  WHERE Email='mim@campus.edu';
