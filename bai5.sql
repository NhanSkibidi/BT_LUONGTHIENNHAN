
CREATE DATABASE CarRentalManagement;
USE CarRentalManagement;

-- Bảng khách hàng
CREATE TABLE Customer (
    customer_id INT PRIMARY KEY AUTO_INCREMENT,
    customer_name VARCHAR(100) NOT NULL,
    address VARCHAR(255),
    phone_number VARCHAR(20)
);

-- Bảng xe
CREATE TABLE Car (
    car_id INT PRIMARY KEY AUTO_INCREMENT,
    car_name VARCHAR(100) NOT NULL,
    car_type VARCHAR(50),
    price_per_day DECIMAL(10,2) NOT NULL,

    CHECK (price_per_day > 0)
);

-- Bảng thuê xe
CREATE TABLE Rental (
    rental_id INT PRIMARY KEY AUTO_INCREMENT,
    customer_id INT NOT NULL,
    car_id INT NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE NOT NULL,
    total_amount DECIMAL(12,2),

    FOREIGN KEY (customer_id)
        REFERENCES Customer(customer_id),

    FOREIGN KEY (car_id)
        REFERENCES Car(car_id),

    CHECK (end_date > start_date)
);

-- =========================
-- Dữ liệu mẫu
-- =========================

INSERT INTO Customer (customer_name, address, phone_number)
VALUES
('Nguyen Van A', 'Ha Noi', '0901234567'),
('Tran Thi B', 'Da Nang', '0912345678');

INSERT INTO Car (car_name, car_type, price_per_day)
VALUES
('Toyota Vios', 'Sedan', 700000),
('Ford Everest', 'SUV', 1500000);

INSERT INTO Rental (
    customer_id,
    car_id,
    start_date,
    end_date,
    total_amount
)
VALUES
(1, 1, '2026-05-01', '2026-05-05', 2800000),
(2, 2, '2026-05-03', '2026-05-06', 4500000);

-- =========================
-- Truy vấn dữ liệu
-- =========================

SELECT
    c.customer_name,
    ca.car_name,
    r.start_date,
    r.end_date,
    r.total_amount
FROM Rental r
JOIN Customer c
    ON r.customer_id = c.customer_id
JOIN Car ca
    ON r.car_id = ca.car_id;
