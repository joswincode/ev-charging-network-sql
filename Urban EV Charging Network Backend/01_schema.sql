CREATE DATABASE IF NOT EXISTS ev_charging_network;
USE ev_charging_network;

-- 1. Charging Stations (Parent Table)

CREATE TABLE stations (
    station_id INT PRIMARY KEY AUTO_INCREMENT,
    station_name VARCHAR(100) NOT NULL,
    area VARCHAR(60) NOT NULL,
    city VARCHAR(50) DEFAULT 'Mumbai',
    total_bays INT NOT NULL CHECK (total_bays > 0)
);

-- 2. Individual Chargers at Each Station

CREATE TABLE chargers (
    charger_id INT PRIMARY KEY AUTO_INCREMENT,
    station_id INT NOT NULL,
    connector_type ENUM('CCS2', 'Type 2', 'CHAdeMO') NOT NULL,
    power_kw DECIMAL(5,2) NOT NULL CHECK (power_kw > 0),
    rate_per_kwh DECIMAL(6,2) NOT NULL CHECK (rate_per_kwh > 0),
    status ENUM('Available', 'In_Use', 'Offline', 'Maintenance') DEFAULT 'Available',
    FOREIGN KEY (station_id) 
		REFERENCES stations(station_id)
);

-- 3. Registered Electric Vehicles

CREATE TABLE vehicles (
    vehicle_id INT PRIMARY KEY AUTO_INCREMENT,
    owner_name VARCHAR(80) NOT NULL,
    model_name VARCHAR(60) NOT NULL,
    battery_kwh DECIMAL(5,2) NOT NULL CHECK (battery_kwh > 0),
    registration_no VARCHAR(20) UNIQUE NOT NULL
);

-- 4. Charging Sessions (Transactional Fact Table)

CREATE TABLE charging_sessions (
    session_id INT PRIMARY KEY AUTO_INCREMENT,
    charger_id INT NOT NULL,
    vehicle_id INT NOT NULL,
    start_time DATETIME NOT NULL,
    end_time DATETIME NOT NULL,
    energy_kwh DECIMAL(6,2) NOT NULL CHECK (energy_kwh > 0),
    total_cost DECIMAL(8,2) NOT NULL CHECK (total_cost >= 0),
    CHECK (end_time > start_time),
    FOREIGN KEY (charger_id) REFERENCES chargers(charger_id),
    FOREIGN KEY (vehicle_id) REFERENCES vehicles(vehicle_id)
);

-- 5. Hardware Maintenance Tickets
CREATE TABLE maintenance_tickets (
    ticket_id INT PRIMARY KEY AUTO_INCREMENT,
    charger_id INT NOT NULL,
    issue_description VARCHAR(200) NOT NULL,
    reported_at DATETIME NOT NULL,
    ticket_status ENUM('Open', 'In_Progress', 'Resolved') DEFAULT 'Open',
    FOREIGN KEY (charger_id) REFERENCES chargers(charger_id)
);