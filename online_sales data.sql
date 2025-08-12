use dc;
CREATE DATABASE onlinesales;

CREATE TABLE onlinesales.orders (
    order_date DATE,
    order_id INT,
    amount DECIMAL(10,2),
    product_id INT
);

INSERT INTO onlinesales.orders (order_date, order_id, amount, product_id) VALUES
('2023-01-15', 1001, 2500.50, 5),
('2023-02-03', 1002, 1800.00, 3),
('2023-03-12', 1003, 3200.75, 8),
('2023-04-25', 1004, 1500.00, 2),
('2023-05-18', 1005, 4500.90, 7),
('2024-01-10', 1006, 2750.40, 4),
('2024-02-15', 1007, 1980.30, 6),
('2024-03-28', 1008, 3600.60, 9),
('2024-04-14', 1009, 4100.00, 1),
('2024-05-30', 1010, 2900.25, 10);


SELECT 
    order_id,
    EXTRACT(MONTH FROM order_date) AS month
FROM onlinesales.orders;


SELECT 
    EXTRACT(YEAR FROM order_date) AS year,
    EXTRACT(MONTH FROM order_date) AS month,
    COUNT(*) AS total_records
FROM onlinesales.orders
GROUP BY year, month;


SELECT 
    SUM(amount) AS total_revenue
FROM onlinesales.orders;


SELECT 
    COUNT(DISTINCT order_id) AS total_orders
FROM onlinesales.orders;


SELECT 
    EXTRACT(YEAR FROM order_date) AS year,
    EXTRACT(MONTH FROM order_date) AS month,
    SUM(amount) AS total_revenue
FROM onlinesales.orders
GROUP BY year, month
ORDER BY year, month;


SELECT *
FROM onlinesales.orders
WHERE order_date BETWEEN '2023-01-01' AND '2023-12-31';



SELECT 
    EXTRACT(YEAR FROM order_date) AS year,
    EXTRACT(MONTH FROM order_date) AS month,
    SUM(amount) AS total_revenue,
    COUNT(DISTINCT order_id) AS total_orders
FROM onlinesales.orders
WHERE order_date BETWEEN '2023-01-01' AND '2023-12-31'  -- Limit to specific time period
GROUP BY year, month
ORDER BY year ASC, month ASC;

