use StudentDW;

--Task 5: Visualize the Data 
 --1. Use a visualization tool (e.g., Excel, Tableau, or Python) to create charts:







--a) Create a bar chart showing the distribution of final_grade (A, B, C). 
select final_grade,count(final_grade) as grades
from results
group by final_grade

--b) Create a pie chart showing the percentage of students by learning_style (Visual, 
--Auditory, Kinesthetic). 

select ( (count(engagement_id)+0.0) /(select count(engagement_id) from engagement)  * 100) as percentage,  learning_style
from engagement
group by learning_style

--c) Create a scatter plot showing the relationship between engagement_score 
--and quiz_score. 

select engagement_score , quizescore
from engagement, results
where engagement_id=result_id
order by  engagement_score,quizescore 


--d) Create a bar chart showing the average quiz_score for each 
--participation_label (Low, Medium, High, Very High). 

select participation_label,AVG(quizescore) as average_quizeScore
from  engagement E, results R
where E.engagement_id=R.result_id
group by participation_label


--e) Create a histogram showing the distribution of feedback_rating (1-5). 
select feedback 
from engagement

--f) Create a line chart showing the total total_interactions for each age group (18
--20, 21-23, 24+). 
select age ,SUM( total_interactions) as Total_interactions
from student_inf, interactions
group by age;