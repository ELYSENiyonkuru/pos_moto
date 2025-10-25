-- POS MOTO Database Schema
-- This file is for reference only. Tables are automatically created by the backend.

CREATE DATABASE IF NOT EXISTS pos_moto;
USE pos_moto;

-- Users Table
CREATE TABLE IF NOT EXISTS users (
  id INT PRIMARY KEY AUTO_INCREMENT,
  username VARCHAR(50) UNIQUE NOT NULL,
  email VARCHAR(100) UNIQUE NOT NULL,
  password VARCHAR(255) NOT NULL,
  full_name VARCHAR(100) NOT NULL,
  role ENUM('admin', 'manager', 'cashier') DEFAULT 'cashier',
  is_active BOOLEAN DEFAULT true,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);

-- Categories Table
CREATE TABLE IF NOT EXISTS categories (
  id INT PRIMARY KEY AUTO_INCREMENT,
  name VARCHAR(100) NOT NULL,
  description TEXT,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);

-- Suppliers Table
CREATE TABLE IF NOT EXISTS suppliers (
  id INT PRIMARY KEY AUTO_INCREMENT,
  name VARCHAR(100) NOT NULL,
  contact_person VARCHAR(100),
  email VARCHAR(100),
  phone VARCHAR(20),
  address TEXT,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);

-- Products Table
CREATE TABLE IF NOT EXISTS products (
  id INT PRIMARY KEY AUTO_INCREMENT,
  sku VARCHAR(50) UNIQUE NOT NULL,
  barcode VARCHAR(100) UNIQUE,
  name VARCHAR(200) NOT NULL,
  description TEXT,
  category_id INT,
  unit VARCHAR(20) DEFAULT 'piece',
  cost_price DECIMAL(10, 2) NOT NULL,
  selling_price DECIMAL(10, 2) NOT NULL,
  min_stock_level INT DEFAULT 10,
  image_url VARCHAR(255),
  is_active BOOLEAN DEFAULT true,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  FOREIGN KEY (category_id) REFERENCES categories(id) ON DELETE SET NULL
);

-- Inventory Table
CREATE TABLE IF NOT EXISTS inventory (
  id INT PRIMARY KEY AUTO_INCREMENT,
  product_id INT NOT NULL,
  quantity INT NOT NULL DEFAULT 0,
  last_updated TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  FOREIGN KEY (product_id) REFERENCES products(id) ON DELETE CASCADE,
  UNIQUE KEY unique_product (product_id)
);

-- Purchases Table
CREATE TABLE IF NOT EXISTS purchases (
  id INT PRIMARY KEY AUTO_INCREMENT,
  purchase_number VARCHAR(50) UNIQUE NOT NULL,
  supplier_id INT,
  user_id INT NOT NULL,
  total_amount DECIMAL(10, 2) NOT NULL,
  payment_status ENUM('pending', 'partial', 'paid') DEFAULT 'pending',
  notes TEXT,
  purchase_date DATE NOT NULL,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  FOREIGN KEY (supplier_id) REFERENCES suppliers(id) ON DELETE SET NULL,
  FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE RESTRICT
);

-- Purchase Items Table
CREATE TABLE IF NOT EXISTS purchase_items (
  id INT PRIMARY KEY AUTO_INCREMENT,
  purchase_id INT NOT NULL,
  product_id INT NOT NULL,
  quantity INT NOT NULL,
  cost_price DECIMAL(10, 2) NOT NULL,
  subtotal DECIMAL(10, 2) NOT NULL,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (purchase_id) REFERENCES purchases(id) ON DELETE CASCADE,
  FOREIGN KEY (product_id) REFERENCES products(id) ON DELETE RESTRICT
);

-- Sales Table
CREATE TABLE IF NOT EXISTS sales (
  id INT PRIMARY KEY AUTO_INCREMENT,
  sale_number VARCHAR(50) UNIQUE NOT NULL,
  user_id INT NOT NULL,
  customer_name VARCHAR(100),
  customer_phone VARCHAR(20),
  subtotal DECIMAL(10, 2) NOT NULL,
  discount DECIMAL(10, 2) DEFAULT 0,
  tax DECIMAL(10, 2) DEFAULT 0,
  total_amount DECIMAL(10, 2) NOT NULL,
  payment_method ENUM('cash', 'card', 'transfer') DEFAULT 'cash',
  payment_status ENUM('pending', 'paid') DEFAULT 'paid',
  notes TEXT,
  sale_date DATE NOT NULL,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE RESTRICT
);

-- Sale Items Table
CREATE TABLE IF NOT EXISTS sale_items (
  id INT PRIMARY KEY AUTO_INCREMENT,
  sale_id INT NOT NULL,
  product_id INT NOT NULL,
  quantity INT NOT NULL,
  unit_price DECIMAL(10, 2) NOT NULL,
  subtotal DECIMAL(10, 2) NOT NULL,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (sale_id) REFERENCES sales(id) ON DELETE CASCADE,
  FOREIGN KEY (product_id) REFERENCES products(id) ON DELETE RESTRICT
);

-- Inventory Logs Table
CREATE TABLE IF NOT EXISTS inventory_logs (
  id INT PRIMARY KEY AUTO_INCREMENT,
  product_id INT NOT NULL,
  transaction_type ENUM('purchase', 'sale', 'adjustment', 'return') NOT NULL,
  quantity INT NOT NULL,
  reference_id INT,
  reference_type VARCHAR(50),
  notes TEXT,
  created_by INT NOT NULL,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (product_id) REFERENCES products(id) ON DELETE CASCADE,
  FOREIGN KEY (created_by) REFERENCES users(id) ON DELETE RESTRICT
);

-- ============================================
-- SAMPLE DATA - Ready to Use
-- ============================================
-- Run this file to create database with sample data
-- Note: Password for all users is 'admin123' (hashed with bcrypt)

-- 1. Insert Users (password: admin123 for all)
INSERT INTO users (username, email, password, full_name, role) VALUES 
('admin', 'admin@posmoto.com', '$2a$10$YzH0JxZNxJrjVJ9kKW9WXO5j.I7dO8KyXZvzJzFZXG7KpQqYZNKFO', 'System Administrator', 'admin'),
('manager1', 'manager@posmoto.com', '$2a$10$YzH0JxZNxJrjVJ9kKW9WXO5j.I7dO8KyXZvzJzFZXG7KpQqYZNKFO', 'Store Manager', 'manager'),
('cashier1', 'cashier@posmoto.com', '$2a$10$YzH0JxZNxJrjVJ9kKW9WXO5j.I7dO8KyXZvzJzFZXG7KpQqYZNKFO', 'John Cashier', 'cashier');

-- 2. Insert Categories
INSERT INTO categories (name, description) VALUES
('Engine Parts', 'Engine components and accessories'),
('Brake System', 'Brake pads, discs, and related parts'),
('Electrical', 'Lights, batteries, and electrical components'),
('Body Parts', 'Fairings, mirrors, and body panels'),
('Tires & Wheels', 'Tires, rims, and wheel accessories');

-- 3. Insert Suppliers
INSERT INTO suppliers (name, contact_person, email, phone, address) VALUES
('Yamaha Parts Supply', 'John Doe', 'john@yamaha.com', '+1-555-0101', '123 Parts Street, City'),
('Honda Accessories', 'Jane Smith', 'jane@honda.com', '+1-555-0102', '456 Supplier Ave, City'),
('Universal Motors', 'Bob Johnson', 'bob@universal.com', '+1-555-0103', '789 Trade Blvd, City');

-- 4. Insert Products
INSERT INTO products (sku, barcode, name, description, category_id, unit, cost_price, selling_price, min_stock_level, is_active) VALUES
-- Engine Parts
('ENG-001', 'BAR-ENG-001', 'Piston Kit 150cc', 'High-performance piston kit for 150cc engines', 1, 'piece', 45.00, 75.00, 5, true),
('ENG-002', 'BAR-ENG-002', 'Air Filter', 'Premium air filter for optimal performance', 1, 'piece', 12.00, 20.00, 10, true),
('ENG-003', 'BAR-ENG-003', 'Spark Plug', 'NGK Iridium spark plug', 1, 'piece', 8.00, 15.00, 20, true),
-- Brake System
('BRK-001', 'BAR-BRK-001', 'Brake Pads Front', 'Ceramic brake pads for front wheel', 2, 'set', 18.00, 30.00, 8, true),
('BRK-002', 'BAR-BRK-002', 'Brake Disc', 'Stainless steel brake disc 220mm', 2, 'piece', 35.00, 60.00, 5, true),
('BRK-003', 'BAR-BRK-003', 'Brake Fluid DOT4', '500ml brake fluid', 2, 'bottle', 6.00, 12.00, 15, true),
-- Electrical
('ELC-001', 'BAR-ELC-001', 'LED Headlight', 'Ultra-bright LED headlight 35W', 3, 'piece', 28.00, 48.00, 8, true),
('ELC-002', 'BAR-ELC-002', '12V Battery', 'Maintenance-free 12V 7Ah battery', 3, 'piece', 45.00, 75.00, 5, true),
('ELC-003', 'BAR-ELC-003', 'Turn Signal Light', 'LED turn signal lamp', 3, 'pair', 10.00, 18.00, 12, true),
-- Body Parts
('BDY-001', 'BAR-BDY-001', 'Side Mirror Left', 'OEM replacement side mirror', 4, 'piece', 15.00, 28.00, 10, true),
('BDY-002', 'BAR-BDY-002', 'Front Fender', 'Durable plastic front fender', 4, 'piece', 22.00, 40.00, 5, true),
('BDY-003', 'BAR-BDY-003', 'Seat Cover', 'Waterproof seat cover', 4, 'piece', 18.00, 32.00, 8, true),
-- Tires & Wheels
('TIR-001', 'BAR-TIR-001', 'Tire 80/90-17', 'Premium motorcycle tire for front', 5, 'piece', 32.00, 55.00, 6, true),
('TIR-002', 'BAR-TIR-002', 'Tire 100/80-17', 'Rear tire for sport bikes', 5, 'piece', 38.00, 65.00, 6, true),
('TIR-003', 'BAR-TIR-003', 'Inner Tube 17"', 'Heavy-duty inner tube', 5, 'piece', 8.00, 15.00, 15, true);

-- 5. Insert Initial Inventory
INSERT INTO inventory (product_id, quantity) VALUES
(1, 25),  -- Piston Kit 150cc
(2, 50),  -- Air Filter
(3, 45),  -- Spark Plug
(4, 40),  -- Brake Pads Front
(5, 15),  -- Brake Disc
(6, 30),  -- Brake Fluid
(7, 30),  -- LED Headlight
(8, 20),  -- 12V Battery
(9, 28),  -- Turn Signal Light
(10, 35), -- Side Mirror Left
(11, 18), -- Front Fender
(12, 22), -- Seat Cover
(13, 24), -- Tire 80/90-17
(14, 20), -- Tire 100/80-17
(15, 35); -- Inner Tube

-- 6. Insert Inventory Logs for Initial Stock
INSERT INTO inventory_logs (product_id, transaction_type, quantity, reference_type, notes, created_by) VALUES
(1, 'adjustment', 25, 'initial_stock', 'Initial stock entry', 1),
(2, 'adjustment', 50, 'initial_stock', 'Initial stock entry', 1),
(3, 'adjustment', 45, 'initial_stock', 'Initial stock entry', 1),
(4, 'adjustment', 40, 'initial_stock', 'Initial stock entry', 1),
(5, 'adjustment', 15, 'initial_stock', 'Initial stock entry', 1),
(6, 'adjustment', 30, 'initial_stock', 'Initial stock entry', 1),
(7, 'adjustment', 30, 'initial_stock', 'Initial stock entry', 1),
(8, 'adjustment', 20, 'initial_stock', 'Initial stock entry', 1),
(9, 'adjustment', 28, 'initial_stock', 'Initial stock entry', 1),
(10, 'adjustment', 35, 'initial_stock', 'Initial stock entry', 1),
(11, 'adjustment', 18, 'initial_stock', 'Initial stock entry', 1),
(12, 'adjustment', 22, 'initial_stock', 'Initial stock entry', 1),
(13, 'adjustment', 24, 'initial_stock', 'Initial stock entry', 1),
(14, 'adjustment', 20, 'initial_stock', 'Initial stock entry', 1),
(15, 'adjustment', 35, 'initial_stock', 'Initial stock entry', 1);

-- 7. Insert Sample Purchases
INSERT INTO purchases (purchase_number, supplier_id, user_id, total_amount, payment_status, notes, purchase_date) VALUES
('PUR-2024001', 1, 1, 1250.00, 'paid', 'Initial stock purchase from Yamaha', '2024-10-01'),
('PUR-2024002', 2, 1, 850.00, 'paid', 'Honda parts order', '2024-10-05');

-- 8. Insert Purchase Items
INSERT INTO purchase_items (purchase_id, product_id, quantity, cost_price, subtotal) VALUES
-- Purchase 1
(1, 1, 20, 45.00, 900.00),
(1, 2, 30, 12.00, 360.00),
-- Purchase 2
(2, 4, 25, 18.00, 450.00),
(2, 7, 15, 28.00, 420.00);

-- 9. Insert Sample Sales
INSERT INTO sales (sale_number, user_id, customer_name, customer_phone, subtotal, discount, tax, total_amount, payment_method, payment_status, sale_date) VALUES
('SAL-2024001', 3, 'John Customer', '+1-555-1234', 70.00, 5.00, 0.00, 65.00, 'cash', 'paid', '2024-10-20'),
('SAL-2024002', 3, 'Maria Garcia', '+1-555-5678', 150.00, 0.00, 7.50, 157.50, 'card', 'paid', '2024-10-21'),
('SAL-2024003', 3, 'Walk-in Customer', NULL, 48.00, 0.00, 0.00, 48.00, 'cash', 'paid', '2024-10-22');

-- 10. Insert Sale Items
INSERT INTO sale_items (sale_id, product_id, quantity, unit_price, subtotal) VALUES
-- Sale 1
(1, 2, 2, 20.00, 40.00),
(1, 4, 1, 30.00, 30.00),
-- Sale 2
(2, 5, 1, 60.00, 60.00),
(2, 13, 1, 55.00, 55.00),
(2, 9, 2, 18.00, 36.00),
-- Sale 3
(3, 7, 1, 48.00, 48.00);

-- ============================================
-- DATA SUMMARY
-- ============================================
-- Users:        3 (1 admin, 1 manager, 1 cashier)
-- Categories:   5 (Engine, Brake, Electrical, Body, Tires)
-- Suppliers:    3 (Yamaha, Honda, Universal)
-- Products:     15 (with stock and prices)
-- Purchases:    2 (total value: $2,100)
-- Sales:        3 (total value: $270.50)
-- ============================================
-- Login Credentials (All users):
-- Password: admin123
-- ============================================
-- Users:
--   admin / admin123 (Full access)
--   manager1 / admin123 (Manager access)
--   cashier1 / admin123 (Cashier access)
-- ============================================
