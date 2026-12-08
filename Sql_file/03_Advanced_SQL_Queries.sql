
# Top 3 Courses by Revnue

Select Course_Name , sum(Final_Fees) As Total_Revenue
from fact_student_training
group by Course_Name 
order by Total_Revenue Desc
limit 3;



# Top 5 counsellors by conversion rate

select Counsellor_Name , Round(sum(Case 
when Lead_Status = 'Converted' Then 1
else 0 end)*100/count(*),2) as Conversion_rate
from fact_student_training 
group by Counsellor_Name
order by Conversion_rate Desc
limit 5;



# Top 3 faculties by average student score

select Faculty_name , Round(Avg(Overall_Score),2) as Avg_Student_Score
from fact_student_training
group by Faculty_Name
order by Avg_Student_Score Desc
limit 3;



# Monthly Revenue Growth

WITH Monthly_Revenue AS
(
    SELECT
        YEAR(admission_date) AS Revenue_Year,
        Month(admission_date) as Month_No ,
        monthname(admission_date) AS Revenue_Month,
        SUM(Final_Fees) AS Total_Revenue
    FROM fact_student_training
    GROUP BY Revenue_Year, Month_No , Revenue_Month
),
Revenue_Growth AS
(
    SELECT Revenue_Year, Month_No , Revenue_Month, Total_Revenue,
        LAG(Total_Revenue) OVER (
            ORDER BY Revenue_Year, Month_No
        ) AS Previous_Month_Revenue
    FROM Monthly_Revenue
)
SELECT Revenue_Year, Revenue_Month, Total_Revenue, Previous_Month_Revenue,
    ROUND(
        (Total_Revenue - Previous_Month_Revenue)
        * 100.0 / NULLIF(Previous_Month_Revenue, 0),
        2
    ) AS Revenue_Growth_Percentage
FROM Revenue_Growth
ORDER BY Revenue_Year, Month_No;



# Monthly Admission growth

WITH Monthly_Admission AS
(
    SELECT
        YEAR(admission_date) AS Admission_Year,
        month(admission_date) as Month_No ,
        monthname(admission_date) AS Admission_Month,
        count(*) AS Total_Admission
    FROM fact_student_training
    GROUP BY Admission_Year, Month_No ,Admission_Month 
),
Admission_Growth AS
(
    SELECT Admission_Year, Month_No , Admission_Month, Total_Admission,
        LAG(Total_Admission) OVER (
            ORDER BY Admission_Year, Month_No
        ) AS Previous_Month_Admission
    FROM Monthly_Admission
)
SELECT Admission_Year, Admission_Month, Total_Admission, Previous_Month_Admission,
    ROUND(
        (Total_Admission - Previous_Month_Admission)
        * 100.0 / NULLIF(Previous_Month_Admission, 0),
        2
    ) AS Admission_Growth_Percentage
FROM Admission_Growth
ORDER BY Admission_Year, Month_No;



# Rank Courses by Revenue
select Course_Name , sum(Final_fees) as Total_Revenue,
rank() over (order by Sum(Final_fees) Desc)
 as Ranking
 from fact_student_training
group by Course_Name;



# Rank Faculty by Performance

Select Faculty_Name ,Round(avg(Faculty_rating),2) 
as Faculty_Performance , 
rank() over (order by avg(Faculty_rating) Desc)
as Faculty_Rank
from fact_student_training
group by Faculty_Name;



# Find high-revenue but low-completion courses

select course_name ,sum(final_fees) as Total_Revenue , 
round(sum(completion_Flag)*100/count(*),2) as Completion_rate
from fact_student_training 
group by Course_Name 
having Total_Revenue > (
	select avg(Revenue) from
		( Select sum(Final_fees) as Revenue from fact_student_training
           group by Course_name ) as R
) and
    Completion_rate < (
		select avg(Completion_rate_pct) from 
          (select sum(completion_Flag)*100/count(*) as Completion_rate_pct from
          fact_student_training 
          group by Course_Name) as Comp
	)
order by Total_Revenue Desc;



# Find high-admission but low-placement courses

select course_name ,count(student_id) as Total_Students , 
round(sum(placement_Flag)*100/count(*),2) as placement_rate
from fact_student_training 
group by Course_Name 
having Total_Students > (
	select avg(Total_St) from
		( Select count(student_id) as Total_St from fact_student_training
           group by Course_name ) as Avg_std
) and
    placement_rate < (
		select avg(placement_rate_pct) from 
          (select sum(Placement_Flag)*100/count(*) as placement_rate_pct from
          fact_student_training 
          group by Course_Name) as avg_plt
	)
order by Total_students Desc;



# Find students with high scores but no placement
select Student_Id , Student_Name , Overall_Score,
Placement_Status 
from fact_student_training
where Overall_Score > (
select avg(Overall_Score) from fact_student_training
)
and Placement_Status = 'Not placed'
order by Overall_Score desc ;


# Find students with high attendance but low scores
select Student_ID , Student_Name , Attendance_Percentage , Overall_Score
from fact_student_training
where Attendance_Percentage > (
select avg(Attendance_Percentage) from fact_student_training
)
and Overall_Score < (
select Avg(Overall_Score) from fact_student_training
)
order by Attendance_Percentage desc , Overall_Score asc;


# Find courses with high pending fees
select Course_name , sum(Pending_Amount) as Total_Pending_Fees
from fact_student_training
group by Course_Name 
order by Total_Pending_Fees Desc;


# Find marketing sources with high leads but low conversion
select lead_Source , count(*) as Total_Leads , 
Round(
sum(Case when Lead_Status ='Converted' then 1 else 0 end),2)
as Converted_Leads,
Round(
sum(Case when Lead_Status ='Converted' then 1 else 0 end)*100/count(*),2
) as Conversion_rate
from fact_student_training
group by Lead_Source 
order by Total_Leads Desc , Conversion_rate asc ;




