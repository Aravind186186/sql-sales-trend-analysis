create database online_sales;
use online_sales;


CREATE TABLE online_sales (
    order_id INT PRIMARY KEY,
    order_date DATE,
    product_id VARCHAR(10),
    amount DECIMAL(10,2)
);


INSERT INTO online_sales (order_id, order_date, product_id, amount) VALUES
(1001, '2022-01-05', 'P001', 2500),
(1002, '2022-01-15', 'P002', 1800),
(1003, '2022-02-02', 'P001', 3200),
(1004, '2022-02-10', 'P003', 1500),
(1005, '2022-03-08', 'P002', 4000),
(1006, '2022-03-21', 'P004', 2200),
(1007, '2022-04-02', 'P001', 2800),
(1008, '2022-04-17', 'P005', 3500),
(1009, '2022-05-11', 'P003', 2700),
(1010, '2022-05-29', 'P002', 3100);


select * from online_sales;

SELECT
YEAR(order_date) AS year
FROM online_sales
GROUP BY year ;
    
SELECT
MONTH(order_date) AS month
FROM online_sales
GROUP BY  month;

SELECT
SUM(amount) AS total_revenue
FROM online_sales;

SELECT
    COUNT(DISTINCT order_id) AS total_orders
FROM online_sales;

SELECT
    YEAR(order_date) AS year,
    MONTH(order_date) AS month,
    SUM(amount) AS total_revenue,
    COUNT(DISTINCT order_id) AS total_orders
FROM online_sales
GROUP BY year, month
ORDER BY year, month;

use online_sales;
SELECT
    YEAR(order_date) AS year,
    MONTH(order_date) AS month,
    SUM(amount) AS total_revenue
FROM online_sales
GROUP BY year, month
ORDER BY total_revenue DESC
LIMIT 3;


