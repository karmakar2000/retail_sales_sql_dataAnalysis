--  Data Analysis & Findings
-- Write a SQL query to retrieve all columns for sales made on '2022-11-05:
select * from retail_sales where sale_date = '2022-11-05';

-- Write a SQL query to retrieve all transactions where the category is 'Clothing' and the quantity sold is more than 4 in the month of Nov-2022:
SELECT *
FROM retail_sales
WHERE 
    category = 'Clothing'
    AND 
    DATE_FORMAT(sale_date, '%Y-%m') = '2022-11'
    AND
    quantity >= 4;
    
-- Write a SQL query to calculate the total sales (total_sale) for each category.:

select
category,
    SUM(total_sale) as net_sale,
    COUNT(*) as total_orders
from retail_sales
	group by category;
    
-- Write a SQL query to find the average age of customers who purchased items from the 'Beauty' category.:

select round(avg(age), 2) as avg_age from retail_sales where category = 'Beauty';

-- Write a SQL query to find all transactions where the total_sale is greater than 1000.:
select * from retail_sales
where total_sale > 1000;

-- Write a SQL query to find the total number of transactions (transaction_id) made by each gender in each category.:
 select category,
		gender,
        count(*) as total_transaction
from retail_sales
group by category, gender
order by total_transaction asc;

-- Write a SQL query to calculate the average sale for each month. Find out best selling month in each year:
SELECT 
year,
month,
avg_sale
FROM (
    SELECT 
        EXTRACT(YEAR FROM sale_date) AS year,
        EXTRACT(MONTH FROM sale_date) AS month,
        AVG(total_sale) AS avg_sale,
        RANK() OVER (
            PARTITION BY EXTRACT(YEAR FROM sale_date) 
            ORDER BY AVG(total_sale) DESC
        ) AS Ranking
    FROM retail_sales
    GROUP BY year, month
) AS t1
WHERE Ranking = 1;

-- Write a SQL query to find the top 5 customers based on the highest total sales

select 
customer_id,
sum(total_sale) as total_sales
 from retail_sales
group by customer_id
order by total_sales desc
limit 5; 

-- Write a SQL query to find the number of unique customers who purchased items from each category.:
select 
category,
count(distinct(customer_id)) as total_customer
 from retail_sales
group by category;

-- Write a SQL query to create each shift and number of orders (Example Morning <12, Afternoon Between 12 & 17, Evening >17):
with Hourly_sales
as
(
select *,
	case
		when extract(hour from sale_time)  <= 12 then 'Morning'
        when extract(hour from sale_time) between 12 and 17 then 'Afternoon'
        else 'Evening'
	end as Shifts
from retail_sales
)
select 
Shifts,
count(*) as total_orders from Hourly_sales
group by Shifts;