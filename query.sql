-- MySQL Table Creation:
CREATE TABLE users (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(200) NOT NULL,
    status ENUM('active', 'banned') NOT NULL DEFAULT 'active'
);

-- PostgreSQL Table Creation:
CREATE TYPE user_status AS ENUM('active', 'banned');
CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    name VARCHAR(200) NOT NULL,
    status user_status NOT NULL DEFAULT 'active'
);

-- Insert Sample Data (Both)
INSERT INTO users (name, status) VALUES
    ('Alice Johnson', 'active'),
    ('Bob Smith', 'banned'),
    ('Charlie Davis', 'active'),
    ('Diana Reyes', 'active'),
    ('Ethan Cruz', 'banned'),
    ('Fiona Garcia', 'active'),
    ('George Lim', 'active'),
    ('Hannah Torres', 'banned'),
    ('Ivan Santos', 'active'),
    ('Julia Mendoza', 'active');

-- Count active users
SELECT COUNT(name) FROM users
    WHERE status = 'active';