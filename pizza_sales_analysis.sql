USE pizzahut;
SELECT COUNT(order_id) AS total_orders
from orders;

-- Q2: Total revenue
SELECT ROUND(SUM(od.quantity * p.price), 2) AS total_revenue
FROM order_details od
JOIN pizzas p ON od.pizza_id = p.pizza_id;

-- Q3: Highest-priced pizza
SELECT pt.name, p.size, p.price
FROM pizza_types pt
JOIN pizzas p ON pt.pizza_type_id = p.pizza_type_id
ORDER BY p.price DESC
LIMIT 1;

-- Q4: Most ordered pizza size
SELECT p.size, SUM(od.quantity) AS pizzas_sold
FROM order_details od
JOIN pizzas p ON od.pizza_id = p.pizza_id
GROUP BY p.size
ORDER BY pizzas_sold DESC;

-- My question: How many pizza types offer each size?
SELECT size, COUNT(*) AS pizza_types_offering
FROM pizzas
GROUP BY size;

-- Q5: Top 5 most ordered pizzas
SELECT pt.name, SUM(od.quantity) AS pizzas_sold
FROM order_details od
JOIN pizzas p ON od.pizza_id = p.pizza_id
JOIN pizza_types pt ON p.pizza_type_id = pt.pizza_type_id
GROUP BY pt.name
ORDER BY pizzas_sold DESC
LIMIT 5;

-- Q6: Orders by hour of the day
SELECT HOUR(`time`) AS order_hour, COUNT(order_id) AS total_orders
FROM orders
GROUP BY order_hour
ORDER BY total_orders DESC;

-- Q7: Revenue by category
SELECT pt.category, ROUND(SUM(od.quantity * p.price), 2) AS revenue
FROM order_details od
JOIN pizzas p ON od.pizza_id = p.pizza_id
JOIN pizza_types pt ON p.pizza_type_id = pt.pizza_type_id
GROUP BY pt.category
ORDER BY revenue DESC;