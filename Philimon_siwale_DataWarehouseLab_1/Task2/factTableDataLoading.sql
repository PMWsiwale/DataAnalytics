/* populating data into fact table
using column by column loadind of data*/

use StudentDW;
 
  INSERT INTO student_performance (interaction_id)
SELECT interaction_id FROM interactions;

UPDATE student_performance
SET result_id = r.result_id
FROM student_performance sp
INNER JOIN results r ON sp.interaction_id = r.result_id;

UPDATE student_performance
SET engagement_id = e.engagement_id
FROM student_performance sp
INNER JOIN engagement e ON sp.interaction_id = e.engagement_id;


UPDATE student_performance
SET student_id = s.student_id
FROM student_performance sp
INNER JOIN student_inf s ON sp.interaction_id = s.student_id;
select 
