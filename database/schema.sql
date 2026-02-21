

-- =========================
-- 1. Roles Table
-- =========================
CREATE TABLE roles (
  id INT AUTO_INCREMENT PRIMARY KEY,
  role_name VARCHAR(50) UNIQUE NOT NULL
);

INSERT INTO roles (role_name) VALUES
('Fleet Manager'),
('Dispatcher'),
('Safety Officer'),
('Financial Analyst');

-- =========================
-- 2. Users Table (Login)
-- =========================
CREATE TABLE users (
  id INT AUTO_INCREMENT PRIMARY KEY,
  name VARCHAR(100),
  email VARCHAR(100) UNIQUE NOT NULL,
  password VARCHAR(255) NOT NULL,
  role_id INT NOT NULL,
  status ENUM('active','inactive') DEFAULT 'active',
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (role_id) REFERENCES roles(id)
);

-- =========================
-- 3. Vehicles Table
-- =========================
CREATE TABLE vehicles (
  id INT AUTO_INCREMENT PRIMARY KEY,
  model VARCHAR(100),
  license_plate VARCHAR(50) UNIQUE NOT NULL,
  vehicle_type ENUM('Truck','Van','Bike') NOT NULL,
  max_capacity_kg INT NOT NULL,
  odometer INT DEFAULT 0,
  status ENUM('Available','On Trip','In Shop','Out of Service') DEFAULT 'Available',
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- =========================
-- 4. Drivers Table
-- =========================
CREATE TABLE drivers (
  id INT AUTO_INCREMENT PRIMARY KEY,
  name VARCHAR(100),
  license_number VARCHAR(100) UNIQUE NOT NULL,
  license_expiry DATE NOT NULL,
  status ENUM('On Duty','Off Duty','Suspended') DEFAULT 'Off Duty',
  safety_score INT DEFAULT 100
);

-- =========================
-- 5. Trips Table
-- =========================
CREATE TABLE trips (
  id INT AUTO_INCREMENT PRIMARY KEY,
  vehicle_id INT,
  driver_id INT,
  cargo_weight_kg INT NOT NULL,
  start_location VARCHAR(100),
  end_location VARCHAR(100),
  status ENUM('Draft','Dispatched','Completed','Cancelled') DEFAULT 'Draft',
  start_odometer INT,
  end_odometer INT,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (vehicle_id) REFERENCES vehicles(id),
  FOREIGN KEY (driver_id) REFERENCES drivers(id)
);

-- =========================
-- 6. Maintenance Logs
-- =========================
CREATE TABLE maintenance_logs (
  id INT AUTO_INCREMENT PRIMARY KEY,
  vehicle_id INT,
  description TEXT,
  cost DECIMAL(10,2),
  service_date DATE,
  FOREIGN KEY (vehicle_id) REFERENCES vehicles(id)
);

-- =========================
-- 7. Fuel Logs
-- =========================
CREATE TABLE fuel_logs (
  id INT AUTO_INCREMENT PRIMARY KEY,
  vehicle_id INT,
  liters DECIMAL(10,2),
  cost DECIMAL(10,2),
  log_date DATE,
  FOREIGN KEY (vehicle_id) REFERENCES vehicles(id)
);