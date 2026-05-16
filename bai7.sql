CREATE DATABASE HotelManagement;
USE HotelManagement;

-- Bảng khách hàng
CREATE TABLE Guest (
    guest_id INT PRIMARY KEY AUTO_INCREMENT,
    guest_name VARCHAR(100) NOT NULL,
    address VARCHAR(255),
    email VARCHAR(100) UNIQUE
);

-- Bảng phòng
CREATE TABLE Room (
    room_id INT PRIMARY KEY AUTO_INCREMENT,
    room_type VARCHAR(50) NOT NULL,
    price_per_night DECIMAL(10,2) NOT NULL
);

-- Bảng đặt phòng
CREATE TABLE Reservation (
    reservation_id INT PRIMARY KEY AUTO_INCREMENT,
    guest_id INT NOT NULL,
    room_id INT NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE NOT NULL,

    FOREIGN KEY (guest_id)
        REFERENCES Guest(guest_id),

    FOREIGN KEY (room_id)
        REFERENCES Room(room_id)
);

-- Bảng dịch vụ
CREATE TABLE Service (
    service_id INT PRIMARY KEY AUTO_INCREMENT,
    service_name VARCHAR(100) NOT NULL,
    service_price DECIMAL(10,2) NOT NULL
);

-- Bảng sử dụng dịch vụ
CREATE TABLE ServiceUsage (
    usage_id INT PRIMARY KEY AUTO_INCREMENT,
    reservation_id INT NOT NULL,
    service_id INT NOT NULL,
    usage_date DATE NOT NULL,

    FOREIGN KEY (reservation_id)
        REFERENCES Reservation(reservation_id),

    FOREIGN KEY (service_id)
        REFERENCES Service(service_id)
);