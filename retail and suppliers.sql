use retail_and_suppliers;
select*from customers;
select*from employees;
select*from order_items;
select*from orders;
select*from products;
select*from returns;
select*from stores;

-- analysis 
select count (*) as tota_customers from customers ;
select count (*) as tota_employees from employees ;
select count (*) as tota_customers from customers ;
select count (*) as total_order_items from order_items ;
select count (*) as tota_orders from orders ;
select count (*) as tota_products from products ;
select count (*) as tota_customers from customers ;

select distinct brand from products where category='Toys';
select distinct sales_channel from orders ;

--all customers from the city “Mumbai”.
select city ,
count (*) as total_customers
from customers
where city = 'mumbai'
group by city ;

--products belong to the category “Electronics”
select category ,
count(*) as total_product 
from products 
where category ='Electronics'
group by category ;

--top 10 most expensive products (by list_price).
select  top 10
product_name , list_price
from products
order by list_price desc ;
--same query with additional 
select  top 10
product_name , sum(list_price) as total_price
from products
group by product_name
order by total_price desc ;

--number of employees in each department.
select department ,
count(*) as number_of_employees
from employees
group by department 
order by number_of_employees asc;

--orders placed in 2025 that have status “Delivered”.
select order_status , 
count (*) as number_of_order 
from orders
where order_date like '%2025%' and order_status = 'delivered'
group by order_status ;

--For each sales channel, show the total number of orders and the number of cancelled orders.
select sales_channel , 
count (*) as total_orders 
from orders
group by sales_channel;

select sales_channel ,
count (*) as total_orders
from orders
where order_status='cancelled'
group by sales_channel;

--top 5 customers by number of orders placed.
select top 5
employee_id , 
count (*) as total_orders 
from orders
group by employee_id;

--each store’s name, city, and the total number of orders handled by that store.
select 
s.store_id ,
s.store_name ,
s.city,
count(o.order_id)as total_order 
from stores as s 
left join orders as o
on s.store_id=o.store_id
group by
s.store_id,
s.store_name,
s.city
order by total_order desc; 

select*from customers;
select*from employees;
select*from order_items;
select*from orders;
select*from products;
select*from returns;
select*from stores;
-- revenue callcualtion(quantity × unit_price × (1 – discount_pct))
-- as per sales channel
select 
o.sales_channel ,
sum(oi.quantity) as total_quantity  ,
sum (oi.unit_price)as total_price ,
sum(oi.quantity*oi.unit_price *(1-oi.discount_pct)) as revenue 
from order_items as oi
right join orders as o
on o.order_id=oi.order_id
group by sales_channel 
order by revenue ;

--as per customer_segment
select
c.customer_segment,
sum(oi.quantity )as total_qty,
sum(oi.unit_price)as total_price,
sum(oi.quantity*oi.unit_price *(1-oi.discount_pct)) as revenue 
from customers as c 
inner join orders as o
on o.customer_id=o.customer_id
right join order_items as oi
on o.order_id=oi.order_id
group by c.customer_segment
order by revenue;

--return rate (returned quantity / total quantity sold) for each product category.
select 
p.category ,
sum (oi.quantity )as total_qty_sold ,
sum(r.return_quantity)as total_returns,
(sum (oi.quantity )-sum(r.return_quantity)) as actual_sold 
from products as p 
inner join order_items as oi
on oi.product_id=p.product_id
right join returns as r
on r.order_item_id=oi.order_item_id
group by p.category
order by total_returns desc;

--the top 3 return reasons and the total quantity returned for each reason in 2025
select top 3 
return_reason,
sum (return_quantity)as total_qty_return 
from returns 
where (return_date like '%2025%')
group by return_reason
order by total_qty_return desc;
--ans: should improve the delivery time 

-- products that have never been returned.

select 
p.product_name
from products as p
where not exists 
(select 1
from order_items as oi
inner join returns as r
on r.order_item_id = oi.order_item_id
where oi.product_id = p.product_id);

--row number by order date 
select  
order_id,
customer_id,
order_date,
row_number () over (order by  order_date) as row_num
from orders;

--Rank products by price within category
select
product_name,
category,
list_price,
rank()  over (partition by category order by  list_price desc) as  price_rank,
dense_rank() over (partition by category order by  list_price desc) as dense_price_rank
from products;


