-- Airline Management System Database Schema
-- Create database and tables for the airline booking system.

CREATE DATABASE IF NOT EXISTS AMS_Airline;
USE AMS_Airline;

CREATE TABLE Admin (
    admin_id INT AUTO_INCREMENT PRIMARY KEY,
    username VARCHAR(50) NOT NULL UNIQUE,
    password VARCHAR(255) NOT NULL,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE Airport (
    airport_id INT AUTO_INCREMENT PRIMARY KEY,
    code VARCHAR(5) NOT NULL UNIQUE,
    city VARCHAR(100) NOT NULL,
    country VARCHAR(100) NOT NULL,
    name VARCHAR(150) NOT NULL
);

CREATE TABLE Aircraft (
    aircraft_id INT AUTO_INCREMENT PRIMARY KEY,
    model VARCHAR(100) NOT NULL,
    capacity INT NOT NULL,
    manufacturer VARCHAR(100) NOT NULL,
    registration VARCHAR(20) NOT NULL UNIQUE
);

CREATE TABLE Crew (
    crew_id INT AUTO_INCREMENT PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    role VARCHAR(50) NOT NULL,
    experience_years INT DEFAULT 0
);

CREATE TABLE Passenger (
    passenger_id INT AUTO_INCREMENT PRIMARY KEY,
    username VARCHAR(50) NOT NULL UNIQUE,
    password VARCHAR(255) NOT NULL,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL,
    phone VARCHAR(20),
    date_of_birth DATE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE Flight (
    flight_id INT AUTO_INCREMENT PRIMARY KEY,
    flight_number VARCHAR(10) NOT NULL UNIQUE,
    aircraft_id INT NOT NULL,
    origin_airport_id INT NOT NULL,
    destination_airport_id INT NOT NULL,
    departure_time DATETIME NOT NULL,
    arrival_time DATETIME NOT NULL,
    duration_minutes INT NOT NULL,
    base_price DECIMAL(10,2) NOT NULL,
    seats_total INT NOT NULL,
    seats_available INT NOT NULL,
    status VARCHAR(30) DEFAULT 'Scheduled',
    FOREIGN KEY (aircraft_id) REFERENCES Aircraft(aircraft_id) ON DELETE RESTRICT,
    FOREIGN KEY (origin_airport_id) REFERENCES Airport(airport_id) ON DELETE RESTRICT,
    FOREIGN KEY (destination_airport_id) REFERENCES Airport(airport_id) ON DELETE RESTRICT
);

CREATE TABLE Booking (
    booking_id INT AUTO_INCREMENT PRIMARY KEY,
    booking_reference VARCHAR(20) NOT NULL UNIQUE,
    passenger_id INT NOT NULL,
    flight_id INT NOT NULL,
    seat_number VARCHAR(10) NOT NULL,
    travel_class VARCHAR(30) NOT NULL,
    booking_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    status VARCHAR(30) DEFAULT 'Confirmed',
    FOREIGN KEY (passenger_id) REFERENCES Passenger(passenger_id) ON DELETE CASCADE,
    FOREIGN KEY (flight_id) REFERENCES Flight(flight_id) ON DELETE RESTRICT
);

CREATE TABLE Payment (
    payment_id INT AUTO_INCREMENT PRIMARY KEY,
    booking_id INT NOT NULL,
    amount DECIMAL(10,2) NOT NULL,
    payment_method VARCHAR(50) NOT NULL,
    payment_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    payment_status VARCHAR(30) NOT NULL,
    FOREIGN KEY (booking_id) REFERENCES Booking(booking_id) ON DELETE CASCADE
);

-- Sample admin account (password stored as plain text for academic demo only)
INSERT INTO Admin (username, password, full_name, email)
VALUES ('admin', 'admin123', 'System Administrator', 'admin@airline.com');

INSERT INTO Airport (code, city, country, name) VALUES
('BOM', 'Mumbai', 'India', 'Chhatrapati Shivaji Maharaj International Airport'),
('DEL', 'Delhi', 'India', 'Indira Gandhi International Airport'),
('BLR', 'Bangalore', 'India', 'Kempegowda International Airport'),
('HYD', 'Hyderabad', 'India', 'Rajiv Gandhi International Airport');

INSERT INTO Aircraft (model, capacity, manufacturer, registration) VALUES
('Airbus A320', 180, 'Airbus', 'VT-ABC'),
('Boeing 737', 160, 'Boeing', 'VT-DEF'),
('Embraer E190', 100, 'Embraer', 'VT-GHI');

INSERT INTO Crew (full_name, role, experience_years) VALUES
('Ravi Shah', 'Pilot', 12),
('Sneha Desai', 'Co-Pilot', 8),
('Anjali Mehta', 'Cabin Crew', 5),
('Arjun Kumar', 'Cabin Crew', 7);

INSERT INTO Passenger (username, password, full_name, email, phone, date_of_birth) VALUES
('john_doe', 'password123', 'John Doe', 'john@example.com', '9876543210', '1990-06-15'),
('meera_patil', 'securepass', 'Meera Patil', 'meera@example.com', '9123456780', '1995-02-08');

INSERT INTO Flight (flight_number, aircraft_id, origin_airport_id, destination_airport_id, departure_time, arrival_time, duration_minutes, base_price, seats_total, seats_available) VALUES
('AI101', 1, 1, 2, '2026-05-08 08:30:00', '2026-05-08 10:50:00', 140, 12500.00, 180, 60),
('AI202', 2, 2, 3, '2026-05-09 13:00:00', '2026-05-09 15:10:00', 130, 11200.00, 160, 95),
('AI303', 3, 3, 4, '2026-05-10 18:20:00', '2026-05-10 20:45:00', 145, 9800.00, 100, 35);

INSERT INTO Booking (booking_reference, passenger_id, flight_id, seat_number, travel_class, status) VALUES
('BOOK1001', 1, 1, '12A', 'Economy', 'Confirmed');

INSERT INTO Payment (booking_id, amount, payment_method, payment_status) VALUES
(1, 12500.00, 'Card', 'Success');
