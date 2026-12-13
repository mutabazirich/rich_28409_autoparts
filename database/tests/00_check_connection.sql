
-- Project: Auto Parts Management System
-- Student: Mutabazi rich
-- Student ID: 28409
-- Group: D
-- Phase: IV - Physical Database Implementation
-- Platform: Oracle Database 21c


SHOW USER;
SHOW CON_NAME;
SELECT table_name FROM user_tables ORDER BY table_name;
SELECT object_name, object_type, status
FROM user_objects
WHERE object_type IN ('TABLE','VIEW','INDEX')
ORDER BY object_type, object_name;
