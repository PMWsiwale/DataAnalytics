USE StudentDB_Staging;




CREATE TABLE studentStaging(student_id int NULL,
	interaction_duration int NULL,
	feedback_rating
        int NULL,
	assignments_completed int NULL,
	total_interactions int NULL,
	quiz_score int NULL,
	final_grade char(10) NULL,
	engagement_score int NULL,
	age int NULL,
	learning_style varchar(10) NULL,
	participation_label nchar(10) NULL
);

