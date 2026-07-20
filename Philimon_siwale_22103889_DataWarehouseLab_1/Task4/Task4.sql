use StudentDW
Task 4: Query the Data Warehouse 
1. Write SQL queries to answer the following questions: 



 
 
 

use StudentDW;
 /*a) Find the average quiz_score for each learning_style. */
SELECT E.learning_style, AVG(quizescore) AS Average_QuizeScore
FROM engagement E ,results
Where engagement_id=result_id
GROUP BY learning_style;





/*b) Count the number of students with participation_label = "High". */

SELECT COUNT(S.student_id) AS Number_of_Students
FROM student_inf S , engagement E
WHERE student_id=engagement_id
GROUP BY E.participation_label
HAVING E.participation_label='High';


/*c) Find the top 5 students with the highest engagement_score. */


SELECT TOP 5 student_id, engagement_score
FROM engagement, student_inf
where student_id=engagement_id
ORDER BY engagement_score DESC;


/*d) Calculate the average feedback_rating for each final_grade.*/

SELECT R.final_grade, AVG(E.feedback) as Average_FeedBack
FROM results R , engagement E
where E.engagement_id=R.result_id
GROUP BY final_grade



/*e) Group students by age (e.g., 18-20, 21-23, 24+) and calculate the total 
total_interactions for each group*/
select group1.Total, group2.Total, group3.Total from 
(
select  SUM(total_interactions) as Total 
FROM student_inf, interactions
where age between 18 and 20) as group1  ,
	
(select  SUM(total_interactions) as Total
FROM student_inf, interactions
where age between 21 and  23) as group2 ,

(select  SUM(total_interactions) as Total
FROM student_inf, interactions
where age=24) as group3 ;





/*. 
f) Find the percentage of students who completed all assignments 
(assignments_completed = 5). */


select  ((count(result_id)+0.0) /(select  COUNT( result_id ) 
From results)) * 100 as percentage_for_completed_assignments_Students
From results
where assignments_completed=5;



