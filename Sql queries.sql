use smart_expenses;

-- Q1 How much was spend each month ?
-- Solution -- 
select month(date) as Month, sum(amount) as Total_spent
from synthetic_expenses 
group by Month;


-- Q2 Top 3 categories by total spending
-- Solution -- 
select category, sum(amount) as Total_spending
from synthetic_expenses
group by category
order by Total_spending desc
limit 3;


-- Q3 Find the average spend per day 
-- soultion -- 
select day(date) as Day, avg(amount) as Average_spending
from synthetic_expenses
group by day
order by day;


-- Q4 Most frequent used payment mode -- 
-- soultion -- 
select payment_mode, count(*) as Usage_count
from synthetic_expenses
group by payment_mode
order by Usage_count desc
limit 1;


-- Q5 Day with the highest total_spending-- 
-- soultion -- 
select day(date) as day, sum(amount) as Total_spending
from synthetic_expenses
group by day
order by Total_spending desc
limit 1;


-- Q6 Category with the highest varience in expenses-- 
-- soultion -- 
select category, variance(amount) as Highest_varience
from synthetic_expenses
group by category 
order by Highest_varience desc
limit 1;


-- Q7 Total spending by category + payment mode-- 
-- soluion -- 
select category, payment_mode, sum(amount) as Total_spent
from synthetic_expenses
group by category, payment_mode
order by total_spent desc;


-- Q8 Most expensive spend in each category -- 
-- Solution --
select category, sum(amount) as Max_spent
from synthetic_expenses
group by category
order by Max_spent desc; 


-- Q9 Cumulative monthly spend trend-- 
-- Solution -- 
SELECT YEAR(date) AS year,
       MONTH(date) AS month,
       SUM(amount) AS monthly_total,
       SUM(SUM(amount)) OVER (ORDER BY YEAR(date), MONTH(date)) AS cumulative_total
FROM synthetic_expenses
GROUP BY YEAR(date), MONTH(date)
ORDER BY year, month;


-- Q10 Top 5 merchants / keywords from description-- 
-- Solution --
select description, sum(amount) as Total_spent
from synthetic_expenses
group by description
order by Total_spent desc
limit 5;