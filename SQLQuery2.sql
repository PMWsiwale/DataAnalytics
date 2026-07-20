  insert into student_performance(interaction_id, result_id, engagement_id, student_id)
 select i.interaction_id 
 , r.result_id
  ,e.engagement_id
 , s.student_id
 
   from interactions i, results r, engagement e, student_inf s;

   use StudentDW;
     truncate table student_performance;

	   insert into student_performance(interaction_id, result_id, engagement_id, student_id)
 select i.interaction_id 
 , r.result_id
  ,e.engagement_id
 , s.student_id
 
   from interactions i, results r, engagement e, student_inf s;

    insert into student_performance(result_id)
	select 
      r.result_id
	 from  results r;

	 insert into student_performance(interaction_id)
	select 
     i.interaction_id
	 from interactions i, student_performance s
	 where i.interaction_id= s.result_id;

INSERT INTO student_performance (interaction_id, result_id, engagement_id, student_id)
SELECT i.interaction_id, r.result_id, e.engagement_id, s.student_id
FROM interactions i
INNER JOIN results r ON  result_id = r.result_id
INNER JOIN engagement e ON engagement_id = e.engagement_id
INNER JOIN student_inf s ON student_id = s.student_id;

