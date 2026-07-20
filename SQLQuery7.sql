 insert into student_performance(interaction_id, result_id, engagement_id, student_id)
 select i.interaction_id , r.result_id,s.student_id , e.engagement_id from StudentDW.dbo.interactions i ,
 StudentDW.dbo.results r ,StudentDW.dbo.engagement e, StudentDW.dbo.student_inf s;
