CREATE TABLE customers 
	(customer_id INT PRIMARY KEY,
    name VARCHAR(100),
    signup_date DATE); 

CREATE TABLE products 
	(product_id INT PRIMARY KEY,
    product_name VARCHAR(100),
    price DECIMAL(8,2));

CREATE TABLE orders 
	(order_id INT PRIMARY KEY,
    customer_id INT,
    order_date DATE,
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id));

CREATE TABLE order_items 
	(order_item_id INT PRIMARY KEY,
    order_id INT,
    product_id INT,
    quantity INT,
    FOREIGN KEY (order_id) REFERENCES orders(order_id),
    FOREIGN KEY (product_id) REFERENCES products(product_id));
    
CREATE TABLE returns
	(return_id INT PRIMARY KEY,
    order_item_id INT,
    return_date DATE,
    FOREIGN KEY (order_item_id) REFERENCES order_items(order_item_id));