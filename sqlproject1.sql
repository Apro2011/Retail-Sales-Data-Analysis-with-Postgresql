drop table if exists retail_sales;
create table retail_sales
(
    transactions_id int primary key,
    sale_date date,
    sale_time time,
    customer_id int,
    gender varchar(15),
    age int,
    category varchar(50),
    quantity int,
    price_per_unit float,
    cogs float,
    total_sale float
);


select * from retail_sales;

\copy retail_sales FROM 'retail_sales.csv' WITH (FORMAT csv, HEADER true, DELIMITER ',');


select * from retail_sales limit 10;
select count(*) from retail_sales;

-- Data Cleaning
select * from retail_sales
where
transactions_id is null
or
sale_date is null
or
sale_time is null
or 
customer_id is null
or
gender is null
or
age is null
or
category is null
or
quantity is null
or
price_per_unit is null
or
cogs is null
or 
total_sale is null;

update retail_sales
set age = (select avg(age) from retail_sales)
where age is null;

delete from retail_sales
where
transactions_id is null
or
sale_date is null
or
sale_time is null
or 
customer_id is null
or
gender is null
or
age is null
or
category is null
or
quantity is null
or
price_per_unit is null
or
cogs is null
or 
total_sale is null;

-- Data Exploration

-- How many sales we have?
select count(retail_sales.transactions_id) as total_sale from retail_sales;

--How many customers we have?
select count(distinct customer_id) as total_customers from retail_sales;

-- How many categories we have?
select distinct category from retail_sales;

select * from retail_sales;

--Data Analysis % Business Problems & Answers
-- Q.1 Write a SQL query to retrieve all columns for sales made on '2022-11-05'
-- Q.2 Write a SQL query to retrieve all transactions where the category is 'Clothing' and the quantity sold is more than 4 in the month of Nov-2022
-- Q.3 Write a SQL query to calculate the total sales (total_sale) for each category.
-- Q.4 Write a SQL query to find the average age of customers who purchased items from the 'Beauty' category.
-- Q.5 Write a SQL query to find all transactions where the total_sale is greater than 1000.
-- Q.6 Write a SQL query to find the total number of transactions (transaction_id) made by each gender in each category.
-- Q.7 Write a SQL query to calculate the average sale for each month. Find out best selling month in each year
-- Q.8 Write a SQL query to find the top 5 customers based on the highest total sales 
-- Q.9 Write a SQL query to find the number of unique customers who purchased items from each category.
-- Q.10 Write a SQL query to create each shift and number of orders (Example Morning <=12, Afternoon Between 12 & 17, Evening >17)

-- Q.1 Write a SQL query to retrieve all columns for sales made on '2022-11-05'
select * from retail_sales where sale_date = '2022-11-05';

-- Q.2 Write a SQL query to retrieve all transactions where the category is 'Clothing' and the quantity sold is more than 4 in the month of Nov-2022
select * from retail_sales where category = 'Clothing' and quantity >= 4 and to_char(sale_date, 'YYYY-MM') = '2022-11';

-- Q.3 Write a SQL query to calculate the total sales (total_sale) for each category.
select category, sum(total_sale) as total_sales, count(*) as total_orders from retail_sales group by category;

-- Q.4 Write a SQL query to find the average age of customers who purchased items from the 'Beauty' category.
select category, round(avg(age), 2) as avg_sale from retail_sales 
where category = 'Beauty' 
group by category;

-- Q.5 Write a SQL query to find all transactions where the total_sale is greater than 1000.
select transactions_id, total_sale from retail_sales where total_sale > 1000; 

-- Q.6 Write a SQL query to find the total number of transactions (transaction_id) made by each gender in each category.
select category, gender, count(transactions_id) 
from retail_sales 
group by category, gender order by category;

-- Q.7 Write a SQL query to calculate the average sale for each month. Find out best selling month in each year
select year, month, average_sale from (
    select 
    extract(year from sale_date) as year, 
    extract(month from sale_date) as month, 
    avg(total_sale) as average_sale,
    rank() over(partition by extract(year from sale_date) order by avg(total_sale) desc) as rank
    from retail_sales
    group by year, month
    order by year, average_sale desc
) as t1 where rank = 1;

-- Q.8 Write a SQL query to find the top 5 customers based on the highest total sales 
select customer_id, sum(total_sale) as sale_sum from retail_sales group by customer_id order by sale_sum desc limit 5;

-- Q.9 Write a SQL query to find the number of unique customers who purchased items from each category.
select category, count(distinct customer_id) from retail_sales group by category;

-- Q.10 Write a SQL query to create each shift and number of orders (Example Morning <=12, Afternoon Between 12 & 17, Evening >17)
with hourly_sale as (
    select
    case
    when extract(hour from sale_time) < 12 then 'Morning'
    when extract(hour from sale_time) between 12 and 17 then 'Afternoon' 
    else 'Evening'
    end as time_of_day
    from retail_sales
)
select time_of_day, count(*) as total_orders from hourly_sale
group by time_of_day;

-- End of Project
