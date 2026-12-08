create database training_institute_analytics;
use training_institute_analytics;


# Check the whole records
select * from fact_student_training;
 
# Count Total Students
select count(student_id) as Total_Students
from fact_student_training;
 
# Check Null values 
SET SESSION group_concat_max_len = 1000000;

SELECT GROUP_CONCAT(
    CONCAT(
        'SELECT ''', COLUMN_NAME,
        ''' AS Column_Name, COUNT(*) - COUNT(`',
        REPLACE(COLUMN_NAME, '`', '``'),
        '`) AS Null_Count FROM `fact_student_training`'
    )
    SEPARATOR ' UNION ALL '
)
INTO @sql
FROM information_schema.columns
WHERE table_schema = DATABASE()
AND table_name = 'fact_student_training';

PREPARE stmt FROM @sql;
EXECUTE stmt;
DEALLOCATE PREPARE stmt;



# Check Duplicate Values in student id 

select student_id , count(*) as count from fact_student_training
group by student_id having count > 1;

# Check Duplicate emails
select count(*) as Duplicate_Email from fact_student_training
group by email having Duplicate_Email > 1;

# Course wise Distribution
select course_name , count(*) as Total_Students 
from fact_student_training group by Course_name;


# Faculty wise Distribution
select Faculty_name , count(*) as Total_faculties 
from fact_student_training group by faculty_name;

# Payment Status wise Distribution
select Payment_Status , count(*) as Total_Students 
from fact_student_training group by Payment_Status;

# Completion Status wise Distribution
select Completion_Status , count(*) as Total_Students 
from fact_student_training group by Completion_Status;

# Placement Status wise Distribution
select Placement_Status , count(*) as Total_Students 
from fact_student_training group by Placement_Status;


# Age group Distribution
select Age_group , count(*) as Total_Students 
From fact_student_training group by Age_group;

# Performance grade wise Distribution
select Performance_Grade , count(*) as Total_Students
from fact_student_training group by performance_grade;

# Batch Timing wise Distribution
select Batch_Timing , count(*) as Total_Students
from fact_student_training group by Batch_Timing;


# Course wise Total Students with Batch timing distribution

select course_name , Batch_Timing,Total_Students from  (
select Course_name , Batch_Timing , count(*) as Total_Students,
row_number() over (partition by Course_name order by count(*) desc)
as ranking 
from fact_student_training group by Course_name,Batch_Timing)
as x; 


# Invalid Age Check

select * from fact_student_training
where age < 0 or age >100 ;

# Phone Number Format check 

select Student_id from fact_student_training 
where Phone_Number is null;

select Student_id , Phone_Number from fact_student_training 
where Phone_number NOT REGEXP "^[6-9][0-9]{9}$";


# Email validation check 

select count(*) from fact_student_training
where email is null ;

select * from fact_student_training
where email not regexp "^[A-Za-z0-9._%+-]+@gmail\.com$";

# Check email format(lower case)
select count(*) from fact_student_training 
where email <> lower(email);


# Check extra spaces in Name column
select * from fact_student_training 
where student_name <> trim(Student_name);

# Remove Extra Spaces in Students Name column

set sql_safe_updates = 0;
update fact_student_training set Student_name = trim(student_name);

# Check table Data types
Describe fact_student_training;


           # Change Data type bigint to int

alter table fact_student_training modify Age int, 
modify Follow_up_count int,
modify Conversion_Days int,
modify Course_Duration_Days int,
modify Course_Duration_Months int,
modify Course_rating int,
modify institute_rating int,
modify Placement_Flag int,
modify Completion_Flag int,
modify High_Performer_Flag int;

		  # Chnage Data type Double to Decimal

alter table fact_student_training modify discount Decimal(10,2),
modify Final_fees Decimal(10,2),
modify Amount_Paid Decimal(10,2),
modify Pending_Amount Decimal(10,2),
modify  Attendance_Percentage Decimal(10,2),
modify Assignment_Score Decimal(10,2),
modify Project_Score Decimal(10,2),
modify Final_Test_Score Decimal(10,2),
modify Overall_Score Decimal(10,2),
modify Faculty_Rating Decimal(10,2),
modify Placed_salary Decimal(10,2);



# Date Validation check 

select * from fact_student_training
where First_Contact_date > Admission_date;

select * from fact_student_training
where lead_date > Admission_date;


select * from fact_student_training
where Course_start_date > Course_End_date;

select * from fact_student_training
where  Admission_date > Course_End_date;

select * from fact_student_training
where Course_End_date > Placement_date;



# Numeric Validation

select * From fact_student_training
where final_fees > course_fees;

select * From fact_student_training
where Amount_paid > final_fees;

select * From fact_student_training
where (Course_fees - discount) <> final_fees;

select * From fact_student_training
where final_fees < 0;




# Score Validation

select * From fact_student_training
where Project_score not between 0 and 100 or
Assignment_score not between 0 and 100 or 
Final_test_Score not between 0 and 100 or 
Overall_score not between 0 and 100 ;


# Rating Validation

select * From fact_student_training
where 
Faculty_Rating not between 0 and 5 or 
Course_Rating not between 0 and 5 or 
institute_Rating not between 0 and 5;




