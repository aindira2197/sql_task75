CREATE TABLE customers (
  id INT PRIMARY KEY,
  name VARCHAR(255),
  email VARCHAR(255),
  purchase_history INT,
  average_spend DECIMAL(10,2)
);

CREATE TABLE orders (
  id INT PRIMARY KEY,
  customer_id INT,
  order_date DATE,
  total_spend DECIMAL(10,2),
  FOREIGN KEY (customer_id) REFERENCES customers(id)
);

CREATE TABLE products (
  id INT PRIMARY KEY,
  name VARCHAR(255),
  price DECIMAL(10,2)
);

CREATE TABLE order_items (
  id INT PRIMARY KEY,
  order_id INT,
  product_id INT,
  quantity INT,
  FOREIGN KEY (order_id) REFERENCES orders(id),
  FOREIGN KEY (product_id) REFERENCES products(id)
);

INSERT INTO customers (id, name, email, purchase_history, average_spend)
VALUES
(1, 'John Doe', 'john@example.com', 5, 100.00),
(2, 'Jane Doe', 'jane@example.com', 3, 50.00),
(3, 'Bob Smith', 'bob@example.com', 2, 200.00),
(4, 'Alice Johnson', 'alice@example.com', 1, 150.00),
(5, 'Mike Brown', 'mike@example.com', 4, 80.00);

INSERT INTO orders (id, customer_id, order_date, total_spend)
VALUES
(1, 1, '2022-01-01', 100.00),
(2, 1, '2022-01-15', 120.00),
(3, 2, '2022-02-01', 50.00),
(4, 3, '2022-03-01', 200.00),
(5, 4, '2022-04-01', 150.00),
(6, 5, '2022-05-01', 80.00),
(7, 1, '2022-06-01', 110.00),
(8, 2, '2022-07-01', 60.00),
(9, 3, '2022-08-01', 220.00),
(10, 4, '2022-09-01', 160.00);

INSERT INTO products (id, name, price)
VALUES
(1, 'Product A', 20.00),
(2, 'Product B', 30.00),
(3, 'Product C', 40.00),
(4, 'Product D', 50.00),
(5, 'Product E', 60.00);

INSERT INTO order_items (id, order_id, product_id, quantity)
VALUES
(1, 1, 1, 2),
(2, 1, 2, 1),
(3, 2, 3, 2),
(4, 3, 1, 1),
(5, 4, 4, 1),
(6, 5, 2, 1),
(7, 6, 5, 1),
(8, 7, 1, 2),
(9, 8, 3, 1),
(10, 9, 4, 2),
(11, 10, 5, 1);

SELECT 
  c.name, 
  o.order_date, 
  oi.product_id, 
  p.name AS product_name, 
  oi.quantity, 
  p.price, 
  oi.quantity * p.price AS total_spend
FROM 
  customers c
JOIN 
  orders o ON c.id = o.customer_id
JOIN 
  order_items oi ON o.id = oi.order_id
JOIN 
  products p ON oi.product_id = p.id
WHERE 
  c.purchase_history > 3 AND o.total_spend > 100.00
ORDER BY 
  o.order_date DESC;

SELECT 
  c.name, 
  o.order_date, 
  SUM(oi.quantity * p.price) AS total_spend
FROM 
  customers c
JOIN 
  orders o ON c.id = o.customer_id
JOIN 
  order_items oi ON o.id = oi.order_id
JOIN 
  products p ON oi.product_id = p.id
GROUP BY 
  c.name, o.order_date
HAVING 
  SUM(oi.quantity * p.price) > 150.00
ORDER BY 
  o.order_date DESC;

SELECT 
  c.name, 
  AVG(o.total_spend) AS average_spend
FROM 
  customers c
JOIN 
  orders o ON c.id = o.customer_id
GROUP BY 
  c.name
HAVING 
  AVG(o.total_spend) > 100.00
ORDER BY 
  AVG(o.total_spend) DESC;

SELECT 
  p.name, 
  SUM(oi.quantity) AS total_quantity
FROM 
  products p
JOIN 
  order_items oi ON p.id = oi.product_id
GROUP BY 
  p.name
HAVING 
  SUM(oi.quantity) > 5
ORDER BY 
  SUM(oi.quantity) DESC;