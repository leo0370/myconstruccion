-- Script de base de datos para MySQL/MariaDB
CREATE DATABASE IF NOT EXISTS myconstruccion CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE myconstruccion;

DROP TABLE IF EXISTS users;
CREATE TABLE users (
  id INT AUTO_INCREMENT PRIMARY KEY,
  name VARCHAR(100) NOT NULL,
  email VARCHAR(100) NOT NULL UNIQUE,
  password VARCHAR(100) NOT NULL
);

INSERT INTO users (name, email, password) VALUES
('Administrador', 'admin@myc.cl', '123456'),
('Usuario Demo', 'demo@myc.cl', 'demo123');
