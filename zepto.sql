use zepto_analysis;

select * from zepto_products;

-- How many total products are available in our Zepto catalog?

SELECT COUNT(*) AS total_products_in_zepto
FROM zepto_products;

-- How many unique product categories do we have?

SELECT  COUNT(DISTINCT Category) AS unique_category_count
FROM zepto_products;

-- Give me the total number of products in each category. Which categories have the largest catalog?

select category,
count(*)  as total_product_in_category
from zepto_products
group by category;

-- What is the average MRP of products in each category?

select Category,avg(mrp) as avg_product_mrp
from zepto_products
group by Category;

-- “Which 10 products have the highest MRP?”

select ProductName,mrp as highest_mrp_products
from zepto_products
order by mrp desc
limit 10;

-- “Which 10 products are offering the highest discount percentage?”

select ProductName,mrp,discountPercent as HighestDiscountproducts
from zepto_products
order by discountPercent desc
limit 10;


-- “What is the average discount percentage for each product category?”

select Category,avg(discountPercent) as avg_discount_in_each_category
from zepto_products
group by Category;

-- “How much money does a customer save compared with the MRP for each product?”

select ProductName,(mrp - discountedSellingPrice) as customer_save_money
from zepto_products;

-- “Which products have a selling price below ₹100?”

select ProductName,discountedSellingPrice 
from zepto_products
where discountedSellingPrice <100;

-- “Which products have a discount greater than 30%?”

select ProductName,discountPercent
from zepto_products
where discountPercent > 30;

-- “How many products are currently out of stock?”
SELECT COUNT(ProductName) AS total_out_of_stock
FROM zepto_products
WHERE outOfStock = 'TRUE';

-- “What percentage of our products are out of stock?”

select ProductName,(availableQuantity / quantity) * 100 as out_of_stock_percent
from zepto_products;

-- “Which categories have the highest number of out-of-stock products?”

SELECT Category,
       SUM(CASE
               WHEN outOfStock = "TRUE" THEN 1
               ELSE 0
           END) AS total_out_of_stock
FROM zepto_products
GROUP BY Category
ORDER BY total_out_of_stock DESC;

-- “Which products have very low inventory, where the available quantity is 2 or less?”
select * from zepto_products;
select ProductName,availableQuantity as low_quantity
from zepto_products
where availableQuantity <=2;

-- “Which categories have an average available quantity below 3?”
SELECT Category,
       AVG(availableQuantity) AS avg_available_quantity
FROM zepto_products
GROUP BY Category
HAVING AVG(availableQuantity) < 3;

-- “Which 10 products give customers the highest absolute discount amount?”

select ProductName,
 (mrp - discountedSellingPrice) as highest_discount_products
from zepto_products
order by highest_discount_products desc
limit 10;

-- “For each category, show me the average discount percentage and average selling price.
 -- I want to understand whether categories with higher discounts also have lower selling prices.”

select Category,
avg(discountPercent) as category_avg_discount_percent,
avg(discountedSellingPrice) as category_avg_selling_price
from zepto_products
group by Category
order by category_avg_discount_percent desc;

-- Which category has the highest average selling price?”

select Category,
avg(discountedSellingPrice) as highest_selling_price
from zepto_products
 group by Category
 order by highest_selling_price desc
 limit 1;
 
 -- “Give me a category-wise inventory report showing total products,
 -- out-of-stock products, average discount percentage, and average selling price.”
select * from zepto_products;
select Category,
count(productName) as total_products,
sum(
case when outOfStock = "TRUE" then 1 else 0
end) as out_of_stocks_products,
avg(discountPercent) as avg_discount_percent,
avg(discountedSellingPrice) as avg_selling_price
from zepto_products
group by Category;

-- “Identify products that need immediate inventory attention.
-- Show products that are either out of stock OR have available quantity ≤ 2.
-- Give me the product name, category, available quantity, and selling price.”

select Category,ProductName,availableQuantity,discountedSellingPrice
from zepto_products
where outOfStock = 'TRUE'
and availableQuantity <= 2;

select Category,ProductName,mrp, outOfStock from zepto_products
where outOfStock = "TRUE";

-- “Which products have a selling price higher than the overall average selling price?
-- Show the product name, category, and selling price.”

select Category,ProductName,
discountedSellingPrice
from zepto_products
where discountedSellingPrice > 
( select avg(discountedSellingPrice)
from zepto_products);

-- Which products have a discount percentage higher than 
-- the average discount percentage across all products?
select * from zepto_products;
select ProductName,discountPercent
from zepto_products
where discountPercent >
 (select avg(discountPercent)
 from zepto_products);
 
 -- Which categories have an average selling price greater than ₹500?
 select Category,avg(discountedSellingPrice) as avg_selling_price
 from zepto_products
group by Category
having avg(discountedSellingPrice) > 100
order by avg_selling_price desc;

-- Show the top 10 products with the highest selling price after discount.
-- Include ProductName, Category, MRP, and selling price.

select Category,ProductName,mrp,
discountedSellingPrice as highest_selling_price_after_discount
from zepto_products
order by highest_selling_price_after_discount desc
limit 10;

-- Which categories have more than 10 out-of-stock products?

select Category,
sum( case when 
OutOfStock = "TRUE" THEN 1 ELSE 0
END) as out_of_stock_products
from zepto_products
group by Category
having sum( case when 
OutOfStock = "TRUE" THEN 1 ELSE 0
END) > 10;


























