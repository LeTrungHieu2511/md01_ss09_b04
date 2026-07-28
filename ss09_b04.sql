CREATE TABLE Sales (
    sale_id SERIAL PRIMARY KEY,
    customer_id INT,
    product_id INT,
    sale_date DATE,
    amount NUMERIC(10,2)
);
INSERT INTO Sales (customer_id, product_id, sale_date, amount)
VALUES
(1, 101, '2025-01-10', 500),
(1, 102, '2025-01-15', 700),
(2, 103, '2025-01-12', 300),
(2, 104, '2025-01-18', 400),
(3, 105, '2025-01-20', 1500),
(4, 106, '2025-01-25', 900);
--1
CREATE VIEW CustomerSales AS
SELECT
    customer_id,
    SUM(amount) AS total_amount
FROM Sales
GROUP BY customer_id;
--2
SELECT *
FROM CustomerSales
WHERE total_amount > 1000;
--3
UPDATE CustomerSales
SET total_amount = 2000
WHERE customer_id = 1;
/*
Kết quả:
ERROR:  cannot update view "customersales"
Views containing GROUP BY are not automatically updatable. 

SQL state: 55000
Detail: Views containing GROUP BY are not automatically updatable.
Hint: To enable updating the view, provide an INSTEAD OF UPDATE trigger or an unconditional ON UPDATE DO INSTEAD rule.
 */