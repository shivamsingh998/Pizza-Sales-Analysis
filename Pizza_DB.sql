Select * From pizza_sales;

--- KPI's Requirement ---
-- Total Revenue --
Select Sum(total_price) As Total_Revenue from pizza_sales;

-- Average Order Value --
Select Sum(total_price) / Count(Distinct order_id) as Avg_Order_id From pizza_sales;

-- Total Pizzas Sold --
Select Sum(quantity) As Total_Pizza_Sold From pizza_sales;

-- Total Orders --
Select Count(Distinct order_id) As Total_orders From pizza_sales;

-- Average Pizzas Per Order --
Select Cast(Cast(Sum(quantity) As decimal(10,2)) / Cast(Count(Distinct order_id) As decimal(10,2)) As decimal(10,2)) As Avg_Pizzas_Per_Order From pizza_sales;

--- Charts Requirement ---
-- Daily Trend for Total Orders --
Select DateName(DW, order_date) as order_day, Count(Distinct order_id) as Total_orders From pizza_sales Group By DateName(DW, order_date);

-- Monthly Trend for Total Orders --
Select DateName(Month, order_date) as Month_Name, Count(Distinct order_id) as Total_orders From pizza_sales Group By DateName(Month, order_date) Order By Total_orders Desc;

-- Percentage of Sales by Pizza Category --
Select pizza_category, Sum(total_price) as Total_Sales, Sum(total_price) * 100 / 
(Select sum(total_price) From pizza_sales Where Month(order_date) = 1) as PCT From pizza_sales Where Month(order_date) = 1 Group By pizza_category;

-- Percentage of Sales by Pizza Size --
Select pizza_size, Cast(Sum(total_price) as decimal(10,2)) as Total_Sales, Cast(Sum(total_price) * 100 / 
(Select sum(total_price) From pizza_sales where Datepart(quarter, order_date) = 1) as decimal(10,2)) as PCT From pizza_sales where Datepart(quarter, order_date) = 1 
Group By pizza_size Order By PCT Desc;

-- Top 5 Best Sellers by Revenue --
Select Top 5 pizza_name, Sum(total_price) as Total_Revenue From pizza_sales Group By pizza_name Order By Total_Revenue Desc

-- Bottom 5 Best Sellers by Revenue --
Select Top 5 pizza_name, Sum(total_price) as Total_Revenue From pizza_sales Group By pizza_name Order By Total_Revenue Asc

-- Top 5 Pizzas by Quantity --
Select Top 5 pizza_name, Sum(quantity) as Total_Quantity From pizza_sales Group By pizza_name Order By Total_Quantity Desc

-- Bottom 5 Pizzas by Quantity --
Select Top 5 pizza_name, Sum(quantity) as Total_Quantity From pizza_sales Group By pizza_name Order By Total_Quantity Asc
