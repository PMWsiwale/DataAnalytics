use StudentDW;



CREATE TABLE engagement(engagement_id int primary key,
 partcipation_label varchar(5), engagement_score int , feedback int);

 CREATE TABLE studen_inf(student_id int primary key , age int );
 CREATE TABLE  results ( result_id int primary key, final_grade char(1) , quizescore int, 
 assignments_completed int);

 alter table engagement add learning_style varchar(10) ;

 CREATE TABLE interactions(interaction_id int primary key , total_interactions int , interaction_duration int);


 use StudentDB_Staging;
select * 
from studentStaging;

alter table studentStaging add learning_style varchar(20);
  CREATE TABLE  student_performance(student_id int null,interaction_id int null ,
 result_id int null, engagement_id int null ,  FOREIGN KEY (student_id)  REFERENCES studen_inf ( student_id )
 , FOREIGN KEY (engagement_id) REFERENCES engagement(engagement_id) 
 , FOREIGN KEY(result_id) REFERENCES results (result_id)
 , FOREIGN KEY (interaction_id) REFERENCES interactions(interaction_id) ); 

