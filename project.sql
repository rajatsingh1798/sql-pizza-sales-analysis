create database project;
use project;
select * from pizzas;
select * from pizza_types;

create table orders (
order_id int not null ,
order_date date not null ,
order_time time not null,
primary key (order_id));
select * from orders;
select * from order_details;

-- Find total nos of order placed ?
select count(order_id) as total_orders from orders ;

-- Calculate the total revenue generated from pizza sales.
select sum(order_details.quantity * pizzas.price) from pizzas 
join order_details on pizzas.pizza_id  = order_details.pizza_id;


-- Identify the highest-priced pizza.
select max(price) from pizzas ;
## if you want to fimd name of the pizza name along with the price 
select pizza_types.name , pizzas.price from pizza_types join pizzas on pizza_types.pizza_type_id = pizzas.pizza_type_id order by price desc limit 1 ;



-- Identify the most common pizza size ordered.
select pizzas.size , count(order_details.quantity) as number_of_pizzas from pizzas join order_details on pizzas.pizza_id = order_details.pizza_id 
group by size order by number_of_pizzas desc ;


-- List the top 5 most ordered pizza types along with their quantities.
select pizza_types.name , count(order_details.quantity) as quantities from pizza_types join pizzas on pizza_types.pizza_type_id = pizzas.pizza_type_id
join order_details on order_details.pizza_id = pizzas.pizza_id 
group by pizza_types.name
order by quantities desc limit 5;


-- Join the necessary tables to find the total quantity of each pizza category ordered.
select pizza_types.category , count(order_details.quantity) as quantities from pizza_types join pizzas on pizza_types.pizza_type_id = pizzas.pizza_type_id 
join order_details on order_details.pizza_id = pizzas.pizza_id
group by category ;


-- Determine the distribution of orders by hour of the day.
select hour(order_time), count(order_id) from orders group by hour(order_time) ;



-- Join relevant tables to find the category-wise distribution of pizzas.
select category , count(name) as number_of_pizzas  from pizza_types group by category ;


-- Group the orders by date and calculate the average number of pizzas ordered per day.
select round(avg(Q),0) from 
(select orders.order_date , count(order_details.quantity) as Q from orders join order_details on orders.order_id = order_details.order_id 
group by order_date) as data ;



-- Determine the top 3 most ordered pizza types based on revenue.
select pizza_types.name , sum(pizzas.price * order_details.quantity) as Revenue from pizza_types join pizzas on
pizza_types.pizza_type_id = pizzas.pizza_type_id 
join order_details on order_details.pizza_id = pizzas.pizza_id 
group by name order by Revenue desc limit 3 ;


-- Calculate the percentage contribution of each pizza type to total revenue.
select pizza_types.category , sum(pizzas.price * order_details.quantity) as Revenue from pizza_types join pizzas on
pizza_types.pizza_type_id = pizzas.pizza_type_id 
join order_details on order_details.pizza_id = pizzas.pizza_id 
group by category order by Revenue desc ;


-- Analyze the cumulative revenue generated over time.
select order_date , sum(revenue) over (order by order_date ) as cum_revenue from
(select orders.order_date , sum(pizzas.price * order_details.quantity) as revenue from orders join order_details
on orders.order_id = order_details.order_id 
join pizzas on pizzas.pizza_id = order_details.pizza_id 
group by orders.order_date ) as sales ;















