CREATE DATABASE IF NOT EXISTS autorent CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci;
USE autorent;

DROP TABLE IF EXISTS reservations;
DROP TABLE IF EXISTS users;
DROP TABLE IF EXISTS cars;

CREATE TABLE cars (
    id INT AUTO_INCREMENT PRIMARY KEY,
    brand VARCHAR(50) NOT NULL,
    model VARCHAR(50) NOT NULL,
    year INT NOT NULL,
    registration_number VARCHAR(20) NOT NULL,
    price_per_day DECIMAL(10,2) NOT NULL,
    fuel_type VARCHAR(20) NOT NULL,
    transmission VARCHAR(20) NOT NULL,
    seats INT NOT NULL,
    description TEXT,
    image VARCHAR(255) NOT NULL,
    status ENUM('vaba','renditud','hoolduses') DEFAULT 'vaba',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE users (
    id INT AUTO_INCREMENT PRIMARY KEY,
    role ENUM('admin','user') DEFAULT 'user',
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    phone VARCHAR(20),
    password_hash VARCHAR(255) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE reservations (
    id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT NOT NULL,
    car_id INT NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE NOT NULL,
    total_price DECIMAL(10,2) NOT NULL,
    status ENUM('active','cancelled') DEFAULT 'active',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE,
    FOREIGN KEY (car_id) REFERENCES cars(id) ON DELETE CASCADE
);

INSERT INTO users (role, first_name, last_name, email, phone, password_hash) VALUES
('admin', 'Admin', 'Kasutaja', 'admin@autorent.ee', '55550000', '$2y$12$VjbFI.9Z70VtFephVv0voeHy7u2GRMfaqqBwf/yRDsNtxGDfrgIX.');

INSERT INTO cars (brand, model, year, registration_number, price_per_day, fuel_type, transmission, seats, description, image, status) VALUES
('Toyota', 'Corolla', 2022, '123ABC', 45.00, 'Bensiin', 'Automaat', 5, 'Ökonoomne ja mugav igapäevasõitudeks.', 'https://loremflickr.com/800/500/toyota', 'vaba'),
('BMW', '320d', 2021, '456DEF', 65.00, 'Diisel', 'Automaat', 5, 'Mugav ja sportlik auto pikemateks sõitudeks.', 'https://loremflickr.com/800/500/bmw', 'vaba'),
('Volkswagen', 'Transporter', 2020, '789GHI', 80.00, 'Diisel', 'Manuaal', 9, 'Suurem buss perele või tööks.', 'https://loremflickr.com/800/500/volkswagen', 'hoolduses');

INSERT INTO users (role, first_name, last_name, email, phone, password_hash) VALUES
('user', 'Mari', 'Tamm', 'mari@example.com', '55512345', '$2y$12$VjbFI.9Z70VtFephVv0voeHy7u2GRMfaqqBwf/yRDsNtxGDfrgIX.');

INSERT INTO reservations (user_id, car_id, start_date, end_date, total_price, status) VALUES
(2, 1, '2026-03-28', '2026-03-30', 135.00, 'active');
