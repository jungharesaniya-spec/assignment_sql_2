CREATE TABLE Products (
    product_id serial PRIMARY KEY,
    product_name VARCHAR NOT NULL,
    price DECIMAL NOT NULL,
    stock_quantity INT NOT NULL
);

select * from products ;

INSERT INTO Products (product_id, product_name, price, stock_quantity) VALUES
(1, 'Laptop', 1200.00, 50),
(2, 'Mouse', 25.50, 200),
(3, 'Keyboard', 75.00, 150),
(4, 'Monitor', 300.00, 75),
(5, 'Webcam', 50.00, 100),
(6, 'Microphone', 80.00, 90),
(7, 'External Hard Drive', 120.00, 60),
(8, 'USB-C Hub', 35.00, 180),
(9, 'Headphones', 150.00, 110),
(10, 'Smartphone', 800.00, 40);

select * from products ;

CREATE TABLE Customers (
    customer_id serial PRIMARY KEY,
    first_name VARCHAR NOT NULL,
    last_name VARCHAR NOT NULL,
    email VARCHAR UNIQUE NOT NULL
);

select * from customers ;

INSERT INTO Customers (customer_id, first_name, last_name, email) VALUES
(1, 'Alex', 'Chen', 'alex.c@email.com'),
(2, 'Maria', 'Garcia', 'maria.g@email.com'),
(3, 'David', 'Lee', 'david.l@email.com'),
(4, 'Sophia', 'Nguyen', 'sophia.n@email.com'),
(5, 'Ryan', 'Kim', 'ryan.k@email.com'),
(6, 'Olivia', 'Davis', 'olivia.d@email.com'),
(7, 'Daniel', 'Rodriguez', 'daniel.r@email.com'),
(8, 'Chloe', 'Wilson', 'chloe.w@email.com'),
(9, 'Liam', 'Miller', 'liam.m@email.com'),
(10, 'Isabella', 'Brown', 'isabella.b@email.com');

select * from customers ;

CREATE TABLE Orders (
    order_id serial PRIMARY KEY,
    customer_id INT,
    product_id INT,
    order_date DATE NOT NULL,
    FOREIGN KEY (customer_id) REFERENCES Customers(customer_id),
    FOREIGN KEY (product_id) REFERENCES Products(product_id)
);

select * from orders ;

INSERT INTO Orders (order_id, customer_id, product_id, order_date) VALUES
(1, 1, 1, '2023-10-01'),
(2, 2, 3, '2023-10-02'),
(3, 3, 5, '2023-10-03'),
(4, 4, 2, '2023-10-04'),
(5, 5, 8, '2023-10-05'),
(6, 6, 10, '2023-10-06'),
(7, 7, 7, '2023-10-07'),
(8, 8, 4, '2023-10-08'),
(9, 9, 6, '2023-10-09'),
(10, 10, 9, '2023-10-10');

select * from orders ;