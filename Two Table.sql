CREATE TABLE CUSTOMERS (
    id BIGSERIAL PRIMARY KEY,
    name VARCHAR(50) NOT NULL,
    surname VARCHAR(50) NOT NULL,
    age INT NOT NULL,
    phone_number VARCHAR(15)
);

CREATE TABLE ORDERS (
    id BIGSERIAL PRIMARY KEY,
    date DATE NOT NULL,
    customer_id BIGINT NOT NULL,
    product_name VARCHAR(100) NOT NULL,
    amount DECIMAL(10, 2) NOT NULL,
    FOREIGN KEY (customer_id) REFERENCES CUSTOMERS(id)
);

INSERT INTO CUSTOMERS (name, surname, age, phone_number) VALUES
('Alexey', 'Ivanov', 30, '+79001111111'),
('ALEXEY', 'Petrov', 25, '+79002222222'),
('alexey', 'Sidorov', 35, '+79003333333'),
('Anna', 'Smirnova', 28, '+79004444444');

INSERT INTO ORDERS (date, customer_id, product_name, amount) VALUES
('2025-04-20', 1, 'Laptop', 999.99),
('2025-04-19', 2, 'Mouse', 25.50),
('2025-04-18', 3, 'Keyboard', 75.00),
('2025-04-17', 4, 'Monitor', 299.99);


SELECT o.product_name
FROM ORDERS o
JOIN CUSTOMERS c ON o.customer_id = c.id
WHERE LOWER(c.name) = 'alexey';

