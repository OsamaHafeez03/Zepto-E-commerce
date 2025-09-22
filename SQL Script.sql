create database zepto;

-- Data Exploration --

-- Row Count --
select count(*)  from zepto_inventory;

-- Sample data --
select * from zepto_inventory
limit 10;

-- For null value --
select * from zepto_inventory
WHERE name IS NULL
OR
category IS NULL
OR
mrp IS NULL
OR
discountPercent IS NULL
OR
discountedSellingPrice IS NULL
OR
weightInGms IS NULL
OR
availableQuantity IS NULL
OR
outOfStock IS NULL
OR
quantity IS NULL;

-- different product categories --
select distinct Category
from zepto_inventory
order by Category;

-- products in stock vs out of stock--
-- details method --
SELECT 
case
when outOfStock = 'False' then 'In Stock'
when outOfStock = 'True' then 'Out of stock'
else 'unknown'
end as stock_status,
count(*) as Item_count
from zepto_inventory
group by outOfStock;

-- Easy way --
select outOfStock, count(*)
from zepto_inventory
group by outOfStock;

-- product names present multiple times --
select name,
count(name) as count
from zepto_inventory
group by name
having count(*) >1
order by count desc;

-- data cleaning --

-- products with price = 0 --
select * 
from zepto_inventory
where mrp = 0;

delete from zepto_inventory
where mrp = 0;

-- convert paise to rupees --
update zepto_inventory
set mrp = mrp/ 100,
  discountedSellingPrice = discountedSellingPrice / 100;  
  
select mrp,
  discountedSellingPrice
   from zepto_inventory;
   
   -- data analysis --

-- Q1. Find the top 10 best-value products based on the discount percentage --
select name, mrp, discountPercent
from zepto_inventory
order by  discountPercent desc
limit 10;

-- Q2.What are the Products with High MRP but Out of Stock --
select name, mrp, discountedSellingPrice
from zepto_inventory
where outOfStock = 'True'
order by mrp desc
limit 10;

-- Q3.Calculate Estimated Revenue for each category --
Select category,
sum(discountedSellingPrice * availableQuantity) as total_revenue
from zepto_inventory
group by Category
order by total_revenue;

-- Q4. Find all products where MRP is greater than ₹500 and discount is less than 10%. --
select name, mrp,discountPercent
from zepto_inventory
where mrp > 500 and discountPercent <10
order by mrp desc, discountPercent desc;
   
-- Q5. Identify the top 5 categories offering the highest average discount percentage. --
select category,
round(Avg(discountPercent),2) as avg_discount
from zepto_inventory
group by Category
order by avg_discount 
limit 5;

-- Q6. Find the price per gram for products above 100g and sort by best value.
select distinct name, discountedSellingPrice, weightInGms,
round(discountedSellingPrice/weightInGms,2) as price_per_gram
from zepto_inventory
where weightInGms >= 100
order by price_per_gram;

-- Q7.Group the products into categories like Low, Medium, Bulk. --
select name, weightInGms,
case
when weightInGms < 1000 then 'low'
when weightInGms < 5000 then 'medium'
else 'bulk'
end as weight_category
from zepto_inventory;

-- Q8.What is the Total Inventory Weight Per Category --
select category,
sum(weightInGms*availableQuantity) as total_weight 
from zepto_inventory
group by Category
order by total_weight;
   