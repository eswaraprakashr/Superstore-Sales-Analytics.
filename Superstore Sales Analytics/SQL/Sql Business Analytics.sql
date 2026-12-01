create database superstore;
use superstore;
drop table Superstore;
select * from superstore;
select count(*) from superstore;

-- Queries
select count(distinct "Order ID") from superstore;
select count(distinct "Customer ID") from superstore;

select sum(Sales)  as totalsales ,
sum(Profit)as totalprofit from superstore ;

describe superstore;

select count(*) from superstore;

SELECT COUNT(DISTINCT `Customer ID`) AS Total_Customers
FROM superstore;

select round(sum(Sales),2) as totalsales, 
round(sum(Profit),2) as totalprofit , 
sum(Quantity) as totalquantity , 
round(avg(Discount),2) as avgdiscount from superstore;
-- analytics question
-- Question 1: Which product category generates the highest sales and profit?
select Category,round(sum(Sales)) as TotalSales ,
round(sum(Profit)) as TotalProfit
 from superstore group by Category;
 
 -- Which region generates the highest sales and profit?
 select Region ,round(sum(Sales)) as TotalSales ,
round(sum(Profit)) as TotalProfit
 from superstore group by Region ;
 
 -- Which 10 products generate the highest sales revenue?
  select  `Product ID`, round(sum(Sales)) as `Total Sales ` from superstore group by `Product ID` order by round(sum(Sales)) desc limit 10;
  -- Top 10 Customers by Sales
  select `Customer Name` , round(sum(Sales)) as Totalsales from superstore group by `Customer Name` order by  Totalsales desc limit 10;
  
  -- Calculate monthly Sales for each year.
  select year(`Order Date`) as Year,month(`Order Date`) as Month,sum(Sales) as Sales from superstore
  group by Year,Month;
  -- 	Calculate yearly Sales and Profit.
    select year(`Order Date`) as Year,round(sum(Sales)) as Sales from superstore group by Month,Year;
    
-- Find the best-performing month based on Sales.
select month(`Order Date`) as Month,sum(Sales) as Sales from superstore
  group by Month order by Sales desc;
 
 -- 	Find the average shipping days for each Ship Mode.
 select `Ship Mode`,avg(`Ship Days`) as avgdys from superstore group by `Ship Mode`;
 -- Find products that generate negative profit.
 select `Product ID`,Profit from superstore where Profit = "%-";
 
 -- Find categories with Profit Margin below 10%.
 select Category,Profit,
 case
  when Profit  < 10 then "low"
  when Profit > 10 then "high"
  end as margin
 from superstore;
 
 -- Find the average Discount and total Profit for each Category.
 select avg(Discount) as avgdis , sum(Profit) as totpro from superstore;
 
 -- Identify States with the highest total losses.
 select City,sum(Sales) as TotalSales from superstore  group by City  order by sum(Sales) asc;
 
 -- Find customers who placed more than 5 orders.
 select `Order ID`,`Customer Name`,Quantity from superstore where Quantity > 5;
 -- Calculate the Average Order Value (AOV).
 select count(distinct `Order ID`) as Orders  from  superstore ;
-- Find customers who generated the highest Profit.
select `Customer Name` , Profit from superstore  order by Profit desc limit 1;

-- Calculate total Sales for each Customer Segment.
select  Segment,sum(Sales) as Overall from superstore group by Segment;

-- Rank the Top 3 products by Sales within each Category.
select * from (select `Product Name`, Sales,dense_rank() over(order by Sales desc ) as rnk from superstore) t
where rnk <=3;
-- Compare each Region's Sales against overall Sales percentage.
with adv as (
SELECT
    Region,
    SUM(sales) AS region_sales,
    ROUND(SUM(sales) * 100.0 / SUM(SUM(sales)) OVER (),2) AS pct_of_total
FROM superstore
GROUP BY Region
ORDER BY pct_of_total DESC)
select * from adv ;
 select ROUND(SUM(sales) * 100.0 / SUM(SUM(sales)) OVER (),2) AS pct_of_total from superstore