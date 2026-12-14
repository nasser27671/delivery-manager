
CREATE DATABASE delivery_services;

USE delivery_services;

CREATE TABLE couriers (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL UNIQUE,
    phone VARCHAR(20) NOT NULL,
    vehicle_type ENUM('motorcycle', 'car') NOT NULL,
    description TEXT
);

CREATE TABLE deliveries (
    id INT AUTO_INCREMENT PRIMARY KEY,
    order_reference VARCHAR(50) NOT NULL,
    description TEXT NOT NULL,
    amount DECIMAL(10,2) NOT NULL CHECK (amount > 0),
    status ENUM('pending', 'delivered') NOT NULL,
    delivery_date DATE NOT NULL,
    courier_id INT NOT NULL,

    CONSTRAINT fk_deliveries_courier
    FOREIGN KEY (courier_id) REFERENCES couriers(id)
);
