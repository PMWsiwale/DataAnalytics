/*Loading data into dimensional tables. From  Temploral database (StudentDb_Staging)
which only has one table(studentStaging)
*/

insert into StudentDW.dbo.interactions(interaction_id, total_interactions,interaction_duration)  
select top 200 student_id , total_interactions ,interaction_duration from StudentDB_Staging.dbo.studentStaging t;

insert into StudentDW.dbo.results(result_id, final_grade,quizescore, assignments_completed)  
select top 200 student_id, final_grade,quiz_score, assignments_completed from StudentDB_Staging.dbo.studentStaging t;


insert into StudentDW.dbo.engagement(engagement_id, participation_label,engagement_score,feedback,learning_style)  
select top 200 student_id, participation_label,engagement_score,feedback_rating,learning_style from StudentDB_Staging.dbo.studentStaging t;

insert into StudentDW.dbo.student_inf(student_id, age)  
select top 200 student_id, age from StudentDB_Staging.dbo.studentStaging t;
 










