
--									EXECUTIVE KPI


create view vw_executive_kpi AS
select
	# Total Student
	count(*) as Total_Students,
    # Total Revenue
    sum(Final_fees) as Total_Revenue,
    # Total Pending Fees
    sum(Pending_Amount) as Total_Pending_Fees,
    # Amount Collected
    sum(Amount_Paid) as Total_Amount_Collected,
    # completion rate
    Round(sum(completion_flag*100)/count(*),2) as completion_rate,
    # Placement rate 
    round(sum(placement_flag*100)/count(*),2) as Placement_rate,
    # Average Overall Score
    round(avg(overall_Score),2) as Avg_Overall_Score ,
    # Average Attendance_Percentage
    ROUND(AVG(Attendance_Percentage), 2) AS Avg_Attendance
from fact_student_training;



# Course Performance

create view vw_course_performance as
select cast(admission_date as Date) as admission_Date,
	State , Faculty_Name , Course_Name,
		count(*) as Total_Students,
		sum(Overall_Score) as Overall_Score,
        sum(Course_rating) as Course_Rating,
        sum(Placement_flag) as Total_Placed,
        sum(completion_flag) as Total_Completed 
from fact_student_training
group by cast(admission_date as Date) ,
	State , Faculty_Name , Course_Name;
        
        
# Placement Analysis

create view vw_placement_analysis as 
select Course_Name, cast(admission_date as Date) as admission_Date,
	State , Faculty_Name , Performance_Grade,
		count(*) as Total_Students ,
        sum(placement_flag) as Total_Placed
from fact_student_training
group by Course_Name, cast(admission_date as Date), State , Faculty_Name, performance_grade ;
        
		

# Marketing Performance        
        
create view vw_marketing_performance as 
Select Lead_Source, cast(Admission_Date as Date) as Admission_Year, 
    cast(Lead_Date as Date) as Lead_Year,
	State, Course_Name, Faculty_Name, Campaign_name,
		count(*) as Total_Students,
        sum(Case when Lead_Status ='Converted' then 1 else 0 end) as Coverted_Leads,
		sum(Conversion_Days) as Total_Conversion_Days,
        sum(Final_fees) as Total_Revenue,
        sum(Amount_Paid) as Collected_Amount
from fact_student_training
group by Lead_Source, State, Course_Name, Faculty_Name, Campaign_name,
cast(Admission_Date as Date), cast(Lead_Date as Date) ;
 
        
   


# Faculty Performance

create view vw_faculty_performance as 
select Faculty_Name, cast(admission_date as Date) as admission_Date,
	State ,  Course_Name,
		count(*) as Total_Students,
        sum(faculty_rating) as Faculty_Rating,
        sum(overall_Score) as Overall_Score ,
		sum(attendance_Percentage) as Attendance_pct,
		sum(Placement_flag) as Total_Placed,
        sum(completion_flag) as Total_Completed
from fact_student_training
group by Faculty_Name, cast(admission_date as Date),
	State , Faculty_Name , Course_Name;
               



# Student Performance

create View vw_student_performance as 
select  cast(admission_date as Date) as admission_Date,
	State , Course_Name, Faculty_Name,
		count(*) as Total_Students,
		sum(overall_score) as Total_Score,
		sum(Attendance_Percentage) as Total_Att_pct
FROM fact_student_training
group by cast(admission_date as Date) , State , Course_Name, Faculty_Name ;




# Counsellor Performance

create view vw_counsellor_performance as
select Counsellor_Name , cast(Lead_Date as Date) as Lead_Date,
		count(*) as Total_Leads ,
		sum(Case when Lead_Status ='Converted' then 1 else 0 end) as Coverted_Leads,
		sum(conversion_days) as Conversion_Days,
		sum(Case when Lead_Status ='Converted' then Final_fees else 0 end) as Revenue
from fact_student_training
group by Counsellor_Name, cast(Lead_Date as Date);



# Course-wise financial performance 

create view vw_course_revenue as
select cast(admission_date as Date) as admission_Date,
		Course_Name, Faculty_Name, State ,
        sum(final_fees) as Total_Revenue ,
        sum(Amount_Paid) as Total_Amount_Collected,
        sum(Pending_Amount) as Total_Pending_Amount
from fact_Student_Training
group by cast(admission_date as Date), Course_Name, Faculty_Name, State;



# Payment Analysis

create view vw_payment_analysis as
select cast(admission_date as Date) as admission_Date, Payment_Mode , Payment_Status,
		count(*) as Total_Transaction,
        count(*) as Total_Students,
        sum(Final_fees) as Total_revenue,
        sum(Amount_Paid) as Total_Collected_Amount
FROM fact_student_training
group by cast(admission_date as Date), Payment_Mode , Payment_Status;
