create database pizza_eda
use pizza_eda
select *from pizza
alter table pizza change ï»¿pizza_id pizza_id int
select sum(total_price) as total_revenue from pizza
select count(distinct order_id) as total_order from pizza
select sum(total_price)/count(distinct order_id) as avg_order_value from pizza
select cast(sum(quantity)/ count(distinct order_id) as decimal(10,2)) as avg_pizza_per_order from pizza

DESCRIBE pizza;

alter table pizza add column new_date date


update pizza set new_date = str_to_date (order_date, "%c/%e/%Y")
SELECT order_date, new_date
FROM pizza
LIMIT 10;

select dayname(new_date) as orderday, count(distinct order_id) from pizza group by dayname(new_date)


select monthname(new_date) as monthday, count(distinct order_id) as total_orders from pizza group by monthday , MONTH(new_date) ORDER BY MONTH(new_date)

SELECT 
    MONTHNAME(new_date) AS monthday,
    COUNT(DISTINCT order_id) AS total_orders
FROM pizza
GROUP BY MONTH(new_date), MONTHNAME(new_date)
ORDER BY MONTH(new_date);


select *from pizza

select pizza_category, cast(sum(total_price) as decimal (10,2)) as total_revenue_category, cast(sum(total_price)*100/
(select sum(total_price) from pizza)as decimal (10,2)) as percentage
from pizza 
group by pizza_category

select pizza_size, cast(sum(total_price) as decimal(10,2))as total_revernue_size, cast(sum(total_price)*100/
(select sum(total_price) from pizza)as decimal(10,2)) as percentage_size
from pizza
group by pizza_size
order by pizza_size

select *from pizza

select hour(order_time) ,count(distinct order_id) as orders_time from pizza
group by hour(order_time)
order by orders_time desc


select count(distinct(pizza_category)) from pizza

select distinct(pizza_category) from pizza

select pizza_category, sum(quantity) as total_pizzas_sold
from pizza
group by (pizza_category) 
order by total_pizzas_sold DESC

select pizza_name, sum(total_price) as best_selling_pizza
from pizza
group by pizza_name
order by best_selling_pizza desc
limit 5


select pizza_name, sum(total_price) as worst_selling_pizza
from pizza
group by pizza_name
order by worst_selling_pizza asc
limit 5