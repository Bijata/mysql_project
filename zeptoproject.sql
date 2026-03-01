drop table if exists zepto_inventory;

use piit;
show tables;

DESCRIBE zepto;

alter table zepto
add sku_id serial primary key;

#data exploration

#count of rows
select count(*) from zepto;

#sample data
select * from zepto
limit 5;

ALTER TABLE zepto
DROP COLUMN sku_id;

ALTER TABLE zepto
ADD COLUMN sku_id INT AUTO_INCREMENT PRIMARY KEY FIRST;

#null values
select * from zepto 
where category is null
or
name is null
or
mrp is null
or
discount_percent is null
or
discounted_selling_price is null
or
available_quantity is null
or
weight_in_gms is null
or
out_of_stock is null
or
quantity is null;

#different product categories
select distinct category
from zepto
order by category;

Alter table zepto
Modify column out_of_stock Boolean; 

#product instock vs outstock
select out_of_stock, count(sku_id)
from zepto
group by out_of_stock; 

#products name present multile times
select name, count(sku_id) as "number_of_skus" 
from zepto
group by name
having count(sku_id) > 1
order by count(sku_id) desc;

##Data Cleaning
select * from zepto limit 1;

#Products with price = 0
select *from zepto
where mrp = 0 or discounted_selling_price = 0;

SET SQL_SAFE_UPDATES = 0;

delete from zepto
where mrp = 0;

#Q1. Top 10 best value product based on discount percentage
select distinct name, mrp, discount_percent
from zepto
order by discount_percent desc
limit 10;

#Q2. Products with high mrp but out of stock
select name , mrp, out_of_stock
from zepto
where out_of_stock = 1 and mrp > 300
order by mrp desc;

#Q3. calculate estimate revenue for each category
select category,
sum(discounted_selling_price * available_quantity) as total_rev
from zepto
group by category
order by total_rev desc;


#Q4. find all products where mrp is greater than 500 and discount is less than 10%
select distinct name, mrp, discount_percent
from zepto
where mrp > 500 and  discount_percent < 10
order by mrp desc, discount_percent desc;

Select * from zepto limit 2;

#Q5. Identify the top 5 categories offering the highest average discount percentage
select distinct category,
round(avg(discount_percent),2)as avg_dispercentage
from zepto
group by category
order by avg_dispercentage desc 
limit 5;

#Q6. Find the price per gram for products above 100g and sort by best value
select distinct name , weight_in_gms, discounted_selling_price,
round((discounted_selling_price/weight_in_gms),2) as price_per_gm
from zepto
where weight_in_gms >= 100
order by price_per_gm;

#Q7. Group the product into categories like low, medium and bulk
select distinct name, weight_in_gms,
case when weight_in_gms < 1000 then 'low'
     when weight_in_gms < 5000 then 'medium'
     else 'bulk'
     end as weight_category
from zepto;

Select * from zepto limit 2;

#Q8. what is total inventory weight per category
select distinct category,
sum(available_quantity * weight_in_gms) as total_weight
from zepto
group by category
order by total_weight;