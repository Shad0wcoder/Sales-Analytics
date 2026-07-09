-- -- Total revenue
-- SELECT sum(sales)
-- from supermarket_sales_final;

-- -- Revenue by Product Line
-- SELECT product_line, sum(sales) as revenue
-- from supermarket_sales_final
-- group by product_line
-- order by revenue DESC;

-- -- Revenue by Branch
-- SELECT branch, sum(sales) as revenue
-- from supermarket_sales_final
-- group by branch
-- order by revenue DESC;

-- -- Payment Method Analysis
-- SELECT payment, count(*) as transactions
-- from supermarket_sales_final
-- group by payment;

-- -- Sales By month
-- SELECT month, sum(sales) as total_sales
-- from supermarket_sales_final
-- group by month
-- order by min(month_no);

-- -- Sales by Hour
-- SELECT hour, sum(sales) as total_sales
-- from supermarket_sales_final
-- group by hour
-- order by hour;

-- -- Revenue by Gender
-- select gender, sum(sales) as Revenue
-- from supermarket_sales_final
-- group by gender;

-- -- Highest revenue by branch
-- select branch, sum(sales) as revenue
-- from supermarket_sales_final
-- group by branch
-- order by revenue DESC
-- limit 1;

-- -- Most used Payment Method
-- select payment, sum(sales) as Revenue
-- from supermarket_sales_final
-- group by payment
-- order by revenue DESC
-- limit 1;

-- -- Rank product lines within each branch.
-- select branch, product_line, sum(sales) as Revenue, rank() over (
-- 	partition by branch
--     order by sum(sales) DESC
-- ) as ranking
-- from supermarket_sales_final
-- group by branch ,product_line
-- order by branch;

-- -- Weekend vs Weekday
-- select case
-- 			when is_weekend = True then 'Weekend'
-- 			else 'Weekday'
-- 		end as Day_type, sum(sales) as Revenue
-- from supermarket_sales_final
-- group by is_weekend;

-- -- Peak Shopping hour
-- select hour, sum(sales) as Revenue
-- from supermarket_sales_final
-- group by hour
-- order by sum(sales) DESC
-- limit 1;

-- -- Top-selling product line in each branch
-- select * from
-- (select branch, product_line, sum(sales) as Revenue, rank() over (
-- 	partition by branch
--     order by sum(sales) DESC
-- ) as ranking
-- from supermarket_sales_final
-- group by branch, product_line) as ranked_products
-- where ranking = 1;

-- -- Average rating by Product Line
-- select round(avg(rating), 2) as Average_Rating, product_line
-- from supermarket_sales_final
-- group by product_line;

-- -- Branch Revenue Above Average
-- select branch, round(sum(sales),2) as Revenue
-- from supermarket_sales_final
-- group by branch
-- having sum(sales) > (
-- select avg(branch_revenue) from (select sum(sales) as branch_revenue
-- from supermarket_sales_final
-- group by branch) as avg_revenue);

-- -- Monthly Revenue Growth
-- select month, round(sum(sales), 2) as Revenue, (sum(sales) - lag(round(sum(sales), 2)) over (order by month))/
-- lag(round(sum(sales), 2)) over (order by month) *100 as 
-- Growth_Percentange
-- from supermarket_sales_final
-- group by month;

-- -- Revenue by Customer Type and Gender
-- select round(sum(sales),2) as Revenue, customer_type, gender
-- from supermarket_sales_final
-- group by customer_type, gender;