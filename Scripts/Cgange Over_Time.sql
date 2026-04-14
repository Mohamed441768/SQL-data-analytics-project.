
-- Quick Date Functions
SELECT 
YEAR(order_date) AS order_year ,
MONTH(order_date) AS order_month ,
SUM(sales_amount) AS total_sales,
COUNT(DISTINCT customer_key ) AS total_customers ,
SUM(quantity) AS tatal_quantity 
FROM [gold].[fact_sales] 
WHERE order_date IS NOT NULL 
GROUP BY YEAR(order_date) ,MONTH(order_date)
ORDER BY  YEAR(order_date) ,MONTH(order_date)
------------------------------------------------
-- DATETRUNC() 
SELECT 
DATETRUNC(MONTH , order_date) AS order_date_month ,
DATETRUNC(YEAR, order_date) AS order_date_year ,
SUM(sales_amount) AS total_sales,
COUNT(DISTINCT customer_key ) AS total_customers ,
SUM(quantity) AS tatal_quantity 
FROM [gold].[fact_sales] 
WHERE order_date IS NOT NULL 
GROUP BY DATETRUNC(MONTH,order_date) , DATETRUNC(YEAR, order_date)
ORDER BY DATETRUNC(MONTH,order_date) , DATETRUNC(YEAR, order_date)
-----------------------------------------------------------------------------------
-- FORMAT()
SELECT 
FORMAT(order_date ,'yyyy-mmm') AS order_date ,
SUM(sales_amount) AS total_sales,
COUNT(DISTINCT customer_key ) AS total_customers ,
SUM(quantity) AS tatal_quantity 
FROM [gold].[fact_sales] 
WHERE order_date IS NOT NULL 
GROUP BY FORMAT(order_date ,'yyyy-mmm')
ORDER BY  FORMAT(order_date ,'yyyy-mmm')

