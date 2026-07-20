select student_id from studentStaging;

select * into StudentDW.dbo.studen_inf  from 
StudentDB_Staging.dbo.studentStaging ;

insert into StudentDW.dbo.studen_inf(student_id)
select student_id from StudentDB_Staging.dbo.studentStaging;

insert into StudentDW.dbo.interactions(interaction_id, total_interactions,interaction_duration)  
select top 200 student_id , total_interactions ,interaction_duration from StudentDB_Staging.dbo.studentStaging t;
 

truncate table  studen_inf;
delete from engagement where engagement_id=null

use StudentDW;

alter table student_performance add  student_id int , Foreign key(student_id) References studen_inf(student_id);

insert into StudentDW.dbo.interactions(interaction_id, total_interactions,interaction_duration)  
select top 200 student_id , total_interactions ,interaction_duration from StudentDB_Staging.dbo.studentStaging t;

truncate table  engagement;

alter table student_performance add   Foreign key(engagement_id) References engagement(engagement_id);


alter table student_performance drop constraint 

alter table engagement add partcipation varchar(10) null;