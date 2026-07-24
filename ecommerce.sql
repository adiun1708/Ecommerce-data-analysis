use ecommerce;

select *  from ecommerce1 ; 

select count(*) customer
FROM ecommerce1; 

select DISTINCT Customer_Name, Ship_Mode
from ecommerce1
where Postal_Code > 48911;

select * from ecommerce1
where Postal_code = 48911 OR Ship_Date  = '04-04-2015' ;

select * from ecommerce1 
where Customer_Name like '____a%';

select * from ecommerce1 
where Segment like 'H%';

select * from ecommerce1;

select count(Order_ID) as total_number_Orders
from ecommerce1;

select count(DISTINCT [Customer_ ID])as unique_customer
from ecommerce1;

select sum(sales)as total_sales
from ecommerce1;

select avg(sales) as average_per_order
from ecommerce1;

select max(sales) as highest_sales
from ecommerce1;

select min(sales) as lowest_sales
from ecommerce1;

select sum(profit) as Total_profit
from ecommerce1;

select avg(profit) as average_profit
from ecommerce1;

select category, sum(sales) as total_sales
from ecommerce1 
group by category;

select category, sum(profit) as total_profit
from ecommerce1 
group by category;

EXEC sp_rename 'ecommerce1.sub-category', 'sub_category', 'COLUMN';

select sub_category, sum(sales) as total_sales
from ecommerce1
group by sub_category;

select top 10 * from ecommerce1
order by sales Desc;

select top 10 customer_Name,
sum(sales) as total_sales
from ecommerce1
group by Customer_Name
order by total_sales Desc;

select top 10 [Product_ Name],
sum(quantity) as total_quantity
from ecommerce1
group by [Product_ Name]
order by total_quantity Desc;

select top 10 customer_Name, sum(profit) as total_10profit
from ecommerce1
group by customer_Name
order by total_10profit Desc;

select region, sum(sales) as total_region_sales
from ecommerce1
group by region 
order by total_region_sales;

select region, sum(profit)total_region_profit
from ecommerce1
group by region 
order by total_region_profit;

select category, avg(Discount) as average_discount
from ecommerce1
group by category;

select * from ecommerce1;

SELECT * from ecommerce1
WHERE Profit < 0;

select [Product_ Name] , profit from ecommerce1
where profit<0;

select month(sales) as monthly_sales
from ecommerce1;

 
 select
    MONTH(Order_Date) AS Month,
    SUM(Sales) AS Total_Monthly_Sales
FROM ecommerce1
GROUP BY  MONTH(Order_Date)
ORDER BY  Total_Monthly_Sales;

select
   Year(Order_Date) AS Year,
    SUM(Sales) AS Total_Yearly_Sales
FROM ecommerce1
GROUP BY  Year(Order_Date)
ORDER BY  Total_Yearly_Sales;

SELECT Customer_Name,
       SUM(Sales) AS Total_Sales,
       RANK() OVER (ORDER BY SUM(Sales) DESC) AS Customer_Rank
FROM ecommerce1
GROUP BY Customer_Name;
 
 SELECT [Product Name],
       SUM(Quantity) AS Total_Quantity_Sold,
       RANK() OVER (ORDER BY SUM(Quantity) DESC) AS Product_Rank
FROM ecommerce
GROUP BY [Product Name];
select * from ecommerce1;

SELECT Customer_Name,
       COUNT(Order_ID) AS Total_Orders
FROM ecommerce1
GROUP BY Customer_Name
HAVING COUNT(Order_ID) > 1;

SELECT Customer_Name,
       SUM(Sales) AS Customer_Lifetime_Value
FROM ecommerce1
GROUP BY Customer_Name
ORDER BY Customer_Lifetime_Value DESC;

SELECT Category,
       SUM(Sales) AS Total_Sales,
       SUM(Profit) AS Total_Profit,
       ROUND((SUM(Profit) / SUM(Sales)) * 100, 2) AS Profit_Margin_Percentage
FROM ecommerce1
GROUP BY Category;

SELECT Category,
       SUM(Sales) AS Total_Sales,
       ROUND((SUM(Sales) * 100.0 / (SELECT SUM(Sales) FROM ecommerce)), 2) AS Sales_Contribution_Percentage
FROM ecommerce1
GROUP BY Category;

select  ecommerce1.Customer_Name from ecommerce1

select Order_Id,Customer_Name, sales,
ROW_NUMBER() OVER (PARTITION BY Order_ID ORDER BY Customer_Name) As Row_Num
from ecommerce1;

select *, RANK () OVER(PARTITION BY City ORDER BY sales DESC) AS rank
from ecommerce1;

select *, FLOOR(AVG(sales) OVER(PARTITION BY Country)) AS avg_sales
from ecommerce1;

select *, Sum(Profit) OVER(PARTITION BY Region) AS total_Profit
from ecommerce1;

select * from ecommerce1 where Order_ID
IN
(select Order_ID from ecommerce1 where Discount = 0);

select COUNT(Customer_Name)Total_Customer 
from ecommerce1 
where Region = 'Central';

select * from ecommerce1;

select sum(Row_ID) from ecommerce1
where Region = 'South';

select sum(Profit)total_profit
from ecommerce1 
where country = 'United States';

select Max(Sales) AS Total_Sales from ecommerce1
where Country = 'Unitited States';

select * from ecommerce1 where [Customer_ ID]
IN
(select  [Customer_ ID] from ecommerce where Profit>50);

select * from ecommerce
where [Order Date] is null

select * from ecommerce1;