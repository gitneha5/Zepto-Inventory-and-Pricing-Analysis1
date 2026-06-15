--Zepto Inventory and Pricing Analysis

-- I worked on a Zepto Product Analytics project in PostgreSQL. 
-- The objective was to analyze product pricing, discounts, stock availability, and 
-- category performance. I used advanced SQL concepts such as CTEs, subqueries, window functions, 
-- aggregations, and ranking functions to answer business questions like identifying top
-- discounted products, category-wise inventory value, and products priced above average. 
-- This project helped me gain hands-on experience in writing 
-- complex SQL queries and deriving business insights from real-world retail data."
 
-========================================================================================

--question--


-- ### Q1 -- Display all columns from the table.
select * from zepto
-----------------------------------------------------------------------------
-- ### Q2 -- Display only `name`, `mrp`, and `discountpercent`.

select name , mrp, discountpercent from zepto 

-------------------------------------------------------------------------

-- ### Q3 -- Find products where `mrp` is greater than 500.

select name , mrp from zepto 
where mrp > 500 ;
---------------------------------------------------------------------
-- ### Q4 -- Find products where `discountpercent` is greater than 20.

select discountpercent from zepto 
where discountpercent > 20 ;

select * from zepto  
-------------------------------------------------------------------------
-- Q5 Display products ordered by highest MRP first.

select name , mrp from zepto
order by mrp desc ;
-------------------------------------------------------------------------------
-- ### Q6  Display products ordered by product name alphabetically.

select name  from zepto 
order by name asc 
---------------------------------------------------------------------------
-- Q7 Show the top 5 most expensive products.

select discountedsellingprice from zepto 
order by discountedsellingprice desc 
limit 5 ;

--------------------------------------------------------------------------

-- ### Q8 - Show any 10 products from the table.

select name  from zepto 
 limit   5 ;
--------------------------------------------------------------------------
-- ### Q9 -- Find the maximum MRP.

select max(mrp)  from zepto 
----------------------------------------------------------------------------

-- ### Q10  Find the average discounted selling price.
select avg( discountedsellingprice )  from zepto 

--------------------------------------------------------------------------
--Q11  Count products by `outofstock` status.

select  outofstock , COUNT(*)  from zepto 
GROUP BY outofstock ;
---------------------------------------------------------------------------
-- Q12 Find average MRP for each `outofstock` status.
select  avg(mrp ) , outofstock from zepto 
group by outofstock;

---------------------------------------------------------------------------
-- ### Q13   Show `outofstock` groups having more than 10 products.

select  outofstock, count(*) from zepto 
group by outofstock 
having count(*)  > 10 ;
----------------------------------------------------------------------------
-- ### Q14 Show `outofstock` groups whose average MRP is greater than 500.

select outofstock , count(*) , avg(mrp)  from zepto 
group by outofstock
having avg(mrp) > 500 

------------------------------------------------------------
-- ### Q15 Create a column called `discount_category`:
-- * High (>30%)
-- * Medium (10–30%)
-- * Low (<10%)

select  name , discountpercent  , 
case 
   when discountpercent > 30 then 'high'	
   when discountpercent  between 10 and 30  then 'high'
  
   else 'low '
end  as discount_category 
from zepto 

--------------------------------------------------------------------
-- ### Q16 Create a column called `stock_status`:

-- * In Stock
-- * Out of Stock

SELECT name,
       CASE
           WHEN outofstock = 'FALSE' THEN 'In Stock'
           ELSE 'Out of Stock'
       END AS stock_status
FROM zepto;
--------------------------------------------------------------------------------


-- ### Q17Find products whose MRP is greater than the average MRP.

with cte as ( select avg(mrp) as vg_mrp from zepto )

select name , mrp from zepto 
where mrp > ( select vg_mrp from cte  )
order by mrp desc  

------------------------------------------------------------
select * from zepto 

-- ### Q18 Find products having the maximum MRP.

select name , mrp from zepto 
where mrp = ( select max(mrp) from zepto )

-------------------------------------------------------
-- ### Q19 Using a CTE, calculate average MRP and show products above that average.
with cte as (
select  avg(mrp) as avg_mrp from zepto )


select name ,  mrp from zepto 
where mrp > ( select  avg(mrp) as avg_mrp from zepto );

---------------------------------------------------------------

-- ### Q20-- Using a CTE, find the top 5 products by MRP.

with cte as (  select name ,  mrp from zepto 
)
select name , mrp from cte 
order by mrp desc 
limit 5 ;
----------------------------------------------------------------

-- ### Q21  Rank products by MRP using `RANK()`.

select name , mrp, rank() over ( order by mrp desc ) from zepto 

-- ### Q22  Assign row numbers based on highest discounted selling price.
select * from zepto 

select name , discountedsellingprice , row_number () over ( order by discountedsellingprice ) 
from zepto 
-------------------------------------------------------------------------------------------


