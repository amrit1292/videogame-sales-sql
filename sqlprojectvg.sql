CREATE DATABASE videogame_sales;

USE videogame_sales;


/*Video Game Sales Analysis Using MySQL

Business Question:

Which platforms, genres, and publishers drive the highest video game sales globally and regionally?

Objectives:

Identify top-performing platforms

Identify top-performing genres

Analyze publisher performance

Analyze sales trends over time

Identify best-selling games

Rank games by platform

Identify above-average performers*/

select *
from vgsales;

SELECT Name, Platform, Genre
FROM vgsales;

SELECT Platform,
       SUM(Global_Sales) AS Total_Sales
FROM vgsales
GROUP BY Platform
ORDER BY Total_Sales DESC;

select * from vgsales
limit 10;

Select name, year, global_sales
from vgsales
where year > 2015;

select name, global_sales
from vgsales
order by global_sales desc
limit 10;

select round(sum(global_sales),2)
from vgsales;

SELECT round(AVG(Global_Sales),2)
FROM vgsales;

SELECT COUNT(*)
FROM vgsales;

/*which platform sells the most*/

select platform, round(sum(global_sales),2) as Total_Sales
from vgsales
group by platform 
order by total_sales desc
limit 10;

/*which genre sells the most*/

select genre, round(sum(global_sales), 2) as Total_Sales
from vgsales
group by genre 
order by total_sales desc;

/*sales by year*/

select year, round(sum(global_sales), 2) as Total_Sales
from vgsales
group by year
order by year ;

/*sales by publisher*/
SELECT Publisher,
       round(SUM(Global_Sales), 2) AS Total_Sales
FROM vgsales
GROUP BY Publisher
ORDER BY Total_Sales DESC;

/*platforms with more than 100M sales*/

SELECT Platform,
       SUM(Global_Sales) AS Total_Sales
FROM vgsales
GROUP BY Platform
HAVING Total_Sales > 100
ORDER BY Total_Sales DESC;

/*top games per platform*/

select platform, name, global_sales,
rank() over (partition by platform order by global_sales desc) as rank_num
from vgsales;


/*top 10 games by sales*/

SELECT    Name, Platform,Global_Sales,
    RANK() OVER (ORDER BY Global_Sales DESC) AS Sales_Rank
 FROM vgsales
 limit 10;  
 
 /* best performing regions*/
 
    SELECT 
    'North America' AS region,
    ROUND(SUM(na_sales), 2) AS total_sales
FROM vgsales

UNION ALL

SELECT 
    'Europe' AS region,
    ROUND(SUM(eu_sales), 2) AS total_sales
FROM vgsales

UNION ALL

SELECT 
    'Japan' AS region,
    ROUND(SUM(jp_sales), 2) AS total_sales
FROM vgsales

UNION ALL

SELECT 
    'Other Regions' AS region,
    ROUND(SUM(other_sales), 2) AS total_sales
FROM vgsales

ORDER BY total_sales DESC;
