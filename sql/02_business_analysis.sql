
-- 				============================================================
--					 Section-A     STUDENT ANALYSIS
--			    ============================================================


# Total Students
select count(*) as Total_Students from fact_student_training;

# Students by Course
select Course_Name , count(*) as Total_Students from 
fact_student_training group by Course_name;

# Students By States
select State , count(*) as Total_Students from 
fact_student_training group by State;

# Students by City
select city , count(*) as Total_Students from 
fact_student_training group by city;

# Age-group distribution
select Age_group , count(*) as Total_Students from 
fact_student_training group by Age_group;

# Gender distribution
select Gender , count(*) as Total_Students from 
fact_student_training group by Gender;

# Monthly_Admissions
select monthname(Admission_Date) as Month_Name, count(*) as Total_Students from 
fact_student_training group by Month_Name;




-- 				============================================================
--					 Section-B     COURSE ANALYSIS
--			    ============================================================


# Course_wise Admissions
select Course_Name , count(*) as Total_Students from 
fact_student_training group by Course_name;

# Course_wise Revenue
select Course_Name , sum(Final_Fees) as Total_Revenue from 
fact_student_training group by Course_name;

# Course_wise Average Score
select Course_Name , Round(avg(Overall_Score),2) as Avg_Score from 
fact_student_training group by Course_name;

# Course_wise Attendance
select Course_Name , Round(Avg(Attendance_Percentage),2) as Avg_Attd_pct from 
fact_student_training group by Course_name;

# Course Completion rate
select Course_Name , Round(sum(Completion_Flag*100)/count(*),2) as Course_Completion_rate from 
fact_student_training group by Course_name;

# Course_wise Placement rate
select Course_Name , Round(sum(Placement_Flag*100)/count(*),2) as Course_Placement_rate from 
fact_student_training group by Course_name;





-- 				============================================================
--					 Section-C     FACULTY ANALYSIS
--			    ============================================================



# Faculty wise Students
select faculty_name , count(*) as Total_Students from
fact_student_training group by Faculty_Name;

# Faculty wise Revenue
select faculty_name , Round(sum(Final_fees),2) as Total_Revenue from
fact_student_training group by Faculty_Name;

# Faculty wise Avg Score
select faculty_name , Round(Avg(Overall_Score),2) as Avg_Score from
fact_student_training group by Faculty_Name;

# Faculty wise Avg Rating
select faculty_name , Round(Avg(faculty_rating),2) as Avg_Faculty_Rating from
fact_student_training group by Faculty_Name;

# Faculty-wise completion rate
select faculty_name , Round(sum(completion_flag*100)/count(*),2) as Completion_rate from
fact_student_training group by Faculty_Name;





-- 				============================================================
--					 Section-D     MARKETING ANALYSIS
--			    ============================================================



# Leads by source
select lead_source , count(*) as Total_Leads from
fact_student_training group by Lead_Source;


# Conversion rate by source
select lead_source , sum(case when Lead_Status = "Converted" then 1
else 0 end) * 100.0 / count(*)  as Conversion_rate from
fact_student_training group by Lead_Source;

# campaign wise conversion
select Campaign_name , count(*) as conversion from
fact_student_training where Lead_Status ='converted' group by Campaign_Name;

# Counsellor wise conversion
select Counsellor_Name , count(*) as conversion from
fact_student_training where Lead_Status ='converted' group by Counsellor_Name;

# Average Conversion days
select round(avg(conversion_days),2) as Avg_Conversion_Days
from fact_student_training;

# Top performing lead sources
select lead_source , count(Student_ID) as Total_Students from
fact_student_training group by Lead_Source order by
Total_students desc limit 1;





-- 				============================================================
--					 Section-E     FINANCIAL ANALYSIS
--			    ============================================================




# Total Course fees
select sum(course_fees) as Total_Course_Fees 
from fact_student_training;

# Total Revenue
select sum(Final_fees) as Total_Revenue 
from fact_student_training;

# Total Amount Collected 
select sum(Amount_Paid) as Total_Amount_Collected 
from fact_student_training;

# Total pending Amount
select sum(Pending_Amount) as Total_Pending_Amount
from fact_student_training;

# Amount Collection Percentage
select Round(sum(Amount_Paid)*100/sum(Final_fees),2) as Amount_Collection_pct 
from fact_student_training;

# Revenue by month
select monthname(admission_date) as Month_Name ,sum(Final_fees) as Total_Revenue
from fact_student_training group by Month(admission_date),Month_Name
 order by Month(admission_date);
 
 # Revenue by Course
select Course_Name ,sum(Final_fees) as Total_Revenue
from fact_student_training group by Course_Name;

# Pending_fees by course
select Course_Name ,sum(Pending_Amount) as Pending_Fees
from fact_student_training group by Course_Name;

# Payment mode Distribution
select Payment_Mode ,sum(Final_fees) as Total_Revenue
from fact_student_training group by Payment_Mode;

# Payment mode Distribution percentage
select Payment_Mode ,round(sum(Final_fees)*100/
(select sum(final_fees) from fact_student_training)
,2) as Revenue_Dstb_pct
from fact_student_training group by Payment_Mode;






-- 				============================================================
--					 Section-F     PERFORMANCE ANALYSIS
--			    ============================================================



# Average Attendance
select Round(avg(attendance_percentage),2) as Avg_pct 
from fact_student_training;

# Average Assignment Score
select Round(avg(Assignment_score),2) as Avg_Assignment_Scoe 
from fact_student_training;

# Average Project Score
select Round(avg(Project_score),2) as Avg_project_score
from fact_student_training;

# Average Final_test_score 
select Round(avg(Final_test_score),2) as Avg_Final_test_score
from fact_student_training;

# Average Overall score
select Round(avg(Overall_score),2) as Avg_Overall_score
from fact_student_training;

# Grade Distribution
select Performance_Grade , count(*) as Total_Students
from fact_student_training
group by Performance_Grade;

# High Performers
select student_id , student_name , overall_score
from fact_student_training 
order by Overall_Score Desc limit 10;

# Low Attendance Students
select student_id , student_name , Attendance_Percentage 
from fact_student_training  
order by Attendance_Percentage asc limit 10;


# Performance by Course
select course_name ,Round(avg(overall_Score),2) as Performance
from fact_student_training
group by Course_name;


# Performance by Faculty
select faculty_name , Round(avg(overall_Score),2) as Performance
from fact_student_training
group by faculty_name;

 




-- 				============================================================
--					 Section-G     FEEDBACK ANALYSIS
--			    ============================================================




# Average Faculty Rating
select avg(faculty_rating) as Avg_Faculty_Rating
from fact_student_training;

# Average Course rating
select avg(Course_Rating) as Avg_Course_rating 
from fact_student_training;


# Average Institute rating
Select Avg(Institute_rating) as Avg_Institute_rating 
from fact_student_training;


# Rating By Course
select course_name , Round(avg(Course_rating),2) Rating
from fact_student_training
group by Course_name;


# Rating by Faculty
select Faculty_Name , Round(avg(Faculty_Rating),2) Rating
from fact_student_training
group by Faculty_Name;


# Recommendation Percentage

select Round(sum(case
     when Recommendation_Status = "Yes" then 1
	else 0 end) *100.0 / count(*),2) as Recommendation_pct 
from fact_student_training;





-- 				============================================================
--					 Section-H     PLACEMENT ANALYSIS
--			    ============================================================




# Total Placed Students
Select count(*) as Total_Placed_Students
from fact_student_training 
where Placement_Status = 'Placed';


# Placement rate
select sum(case when Placement_Status = 'Placed' Then 1 else 0 end)*100/count(*)
as Placement_rate from fact_student_training ;


# Placement rate by Course
select Course_Name ,sum(case when Placement_Status = 'Placed' Then 1 else 0 end)*100/count(*)
as Placement_rate from fact_student_training 
group by Course_Name;


# placement rate by faculty 
select faculty_name , Round(sum(case when placement_Status='Placed' Then 1 else 0 end)*100/count(*),2)
as Faculty_Placement_rate from fact_student_training
group by Faculty_name;


# Average Expected Salary
select Round(avg(Expected_Salary),2) as Avg_Expected_Salary
from fact_student_training;


# Average Placed Salary
select Round(avg(placed_Salary),2) as Avg_PLaced_Salary
from fact_student_training;

# Highest Placed Salary
select Round(max(placed_Salary),2) as Highest_PLaced_Salary
from fact_student_training
where Placement_Status = "Placed";


# Job Role Distribution
select Job_Role , round(count(*)*100/
	(select count(*) from fact_student_training where job_role is not null),2)
		as Distribution 
from fact_student_training 
where job_role is not null
group by Job_Role
order by Distribution Desc;


# Career Status Distribution
select Career_Status , round(count(*)*100/(select count(*) from fact_student_training),2) 
as Distribution  from fact_student_training 
group by Career_Status;


# Placement by performance grade
select Performance_Grade , round(sum(Placement_flag)*100/count(*),2)
as Performance_Grade_rate from fact_student_training
group by Performance_Grade;



# Create View Attendance_Band

create view Attendance_Band as
select Student_Id , Attendance_percentage , Placement_status,
case when Attendance_Percentage < 33 Then 'Very_low'
when Attendance_Percentage < 45  Then 'low' 
when Attendance_Percentage < 60  Then 'Medium'
when Attendance_Percentage < 80  Then 'High' 
 else 'Very_High' end as Att_Band
 from fact_student_training;


# Placement rate by attendance band

select Att_Band ,
	count(*) as Total_Students ,
    sum(case when placement_Status='Placed' Then 1 else 0 end) as Total_Placed ,
	Round(sum(case when placement_Status='Placed' Then 1 else 0 end)*100/count(*),2)
    as Placement_rate
from attendance_band 
group by Att_Band;






