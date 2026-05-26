create database ecommerce;
use ecommerce;
SELECT COUNT(*) AS total_orders
FROM orders;
SELECT COUNT(*) AS total_customers
FROM customers;
SELECT order_status,
       COUNT(*) AS total_orders
FROM orders
GROUP BY order_status
ORDER BY total_orders DESC;
SELECT payment_type,
       COUNT(*) AS total_transactions
FROM order_payments
GROUP BY payment_type
ORDER BY total_transactions DESC;
SELECT p.product_category_name,
       COUNT(oi.order_id) AS total_orders
FROM order_items oi
JOIN products p
ON oi.product_id = p.product_id
GROUP BY p.product_category_name
ORDER BY total_orders DESC
LIMIT 10;
ALTER TABLE customers
ADD PRIMARY KEY (customer_id(50));
ALTER TABLE orders
ADD PRIMARY KEY (order_id(50));
ALTER TABLE products
ADD PRIMARY KEY (product_id(50));
ALTER TABLE orders
ADD CONSTRAINT fk_customer
FOREIGN KEY (customer_id)
REFERENCES customers(customer_id);
ALTER TABLE order_items
ADD CONSTRAINT fk_order
FOREIGN KEY (order_id)
REFERENCES orders(order_id);
ALTER TABLE order_items
ADD CONSTRAINT fk_product
FOREIGN KEY (product_id)
REFERENCES products(product_id);
ALTER TABLE order_items
ADD CONSTRAINT fk_seller
FOREIGN KEY (seller_id)
REFERENCES sellers(seller_id);
ALTER TABLE customers
MODIFY customer_id VARCHAR(50);
ALTER TABLE orders
MODIFY order_id VARCHAR(50),
MODIFY customer_id VARCHAR(50);
ALTER TABLE products
MODIFY product_id VARCHAR(50);
ALTER TABLE sellers
MODIFY seller_id VARCHAR(50);
ALTER TABLE order_items
MODIFY order_id VARCHAR(50),
MODIFY product_id VARCHAR(50),
MODIFY seller_id VARCHAR(50);
SELECT 
    p.product_category_name,
    ROUND(SUM(oi.price + oi.freight_value),2) AS total_revenue
FROM order_items oi
JOIN products p
ON oi.product_id = p.product_id
GROUP BY p.product_category_name
ORDER BY total_revenue DESC
LIMIT 10;
SELECT 
    YEAR(order_purchase_timestamp) AS year,
    MONTH(order_purchase_timestamp) AS month,
    COUNT(order_id) AS total_orders
FROM orders
GROUP BY year, month
ORDER BY year, month;
SELECT 
    c.customer_city,
    COUNT(o.order_id) AS total_orders
FROM customers c
JOIN orders o
ON c.customer_id = o.customer_id
GROUP BY c.customer_city
ORDER BY total_orders DESC
LIMIT 10;