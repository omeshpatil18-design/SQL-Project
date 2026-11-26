use ecommerce;
select*from products;
select *from payments;
select*from orders;
select*from order_items;
select*from customers;

--number of data 
SELECT COUNT(*) FROM customers;
SELECT COUNT(*) FROM products;
SELECT COUNT(*) FROM orders;
SELECT COUNT(*) FROM order_items;
SELECT COUNT(*) FROM payments;

-- analysis
select count(customer_name) as customers_ragistered from customers   ;
select count(order_status)as total_order_placed from orders ;
select distinct order_status from orders;
--group by 
select order_status ,
count(*) as qty from orders
group by order_status ;
--group by and order by  
select sales_channel ,
count(*) as number_of_sales from orders
group by sales_channel 
order by number_of_sales desc ;

-- aggregate functions 
select quantity,unit_price , 
(quantity*unit_price)*1-discount_pct as revenue  
from order_items;
--
select sum((quantity*unit_price)*1- discount_pct) as revenue from order_items ;
--
select sum(quantity) as total_product_sold from order_items;
--
select avg(unit_price) as average_price from order_items;
--
select  max(unit_price) as highest_priced_product  from order_items;
--
select  min(unit_price) as lowest_priced_product  from order_items;
--
select*from products;
select *from payments;
select*from orders;
select*from order_items;
select*from customers;
-- joins
select
p.category,
oi.quantity,
oi.unit_price
from products as p
inner join order_items as oi
on p.product_id=oi.product_id ;
-- revenue by product catagory 
select
p.category,
sum(oi.quantity * oi.unit_price*(1 - oi.discount_pct)) as revenue 
from products as p
inner join order_items as oi
on p.product_id=oi.product_id 
group by p.category  
order by revenue desc;

--top 10 prducts by revenue 
select top 10
p.product_name,
sum(oi.quantity * oi.unit_price*(1- oi.discount_pct)) as revenue 
from products as p
inner join order_items as oi
on p.product_id=oi.product_id 
group by p.product_name
order by revenue desc;

--revenue for each sales channel
select 
o.sales_channel,
sum(oi.quantity * oi.unit_price*(1 - oi.discount_pct)) as revenue 
from orders as o
inner join order_items as oi
on o.order_id=oi.order_id 
group by o.sales_channel 
order by revenue desc;

--- for top 10 customers by revenue 
SELECT top 10
c.customer_id,
c.customer_name,
ROUND(SUM(oi.quantity * oi.unit_price * (1-oi.discount_pct)), 2) AS total_revenue
FROM customers c
INNER JOIN orders o
ON c.customer_id = o.customer_id
INNER JOIN order_items oi
ON o.order_id = oi.order_id
GROUP BY
c.customer_id,
c.customer_name
ORDER BY total_revenue DESC;

--total orders per customer
SELECT
c.customer_id,
c.customer_name,
COUNT(o.order_id) AS total_orders
FROM customers c
LEFT JOIN orders o
ON c.customer_id = o.customer_id
GROUP BY
c.customer_id,
c.customer_name;

-- joining 3 tables 
--- customers with more than three quantity 
select
oi.order_id ,c.customer_id, c.customer_name , oi.quantity
from orders AS O 
right join order_items as oi
on o.order_id = oi.order_id
inner join customers as c 
on c.customer_id = o.customer_id
where quantity >3;

--  customers with more than three orders
select 
c.customer_id ,c.customer_name,
count (o.order_id ) as total_orders 
from customers as c
inner join orders as o 
on c.customer_id=o.customer_id
group by c.customer_id ,
c.customer_name
having count (o.order_id )>3
order by total_orders asc ;

--- orders per customers 
select 
c. customer_name ,
count(o.order_id)as order_count 
from customers as c 
left join orders as o 
on c.customer_id=o.customer_id
where order_id not in (select c.customer_id from customers)
group by c.customer_name
order by order_count asc ;

--windows function
--each order a unique number based on order date.
SELECT
order_id,
customer_id,
order_date,
ROW_NUMBER() OVER (ORDER BY order_date) 
AS row_num FROM orders;

--Rank products based on their price
SELECT
product_name,
category,
unit_price,
DENSE_RANK() OVER (PARTITION BY category ORDER BY unit_price DESC)
AS price_rank FROM products;

