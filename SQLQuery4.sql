USE StudentDB_Staging;
USE StudentDB_Staging;
use StudentDW;

INSERT INTO StudentDW.studen_inf ( student_id)
SELECT student_id
From StudentDB_Staging.studentStaging ss
INNER JOIN studentDW.studen_inf t ON ss.student_id = t.student_id;

use StudentDB_Staging;
select student_id from studentStaging;