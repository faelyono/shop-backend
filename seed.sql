-- Create tables for SBD Store

CREATE TABLE IF NOT EXISTS users (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(150) UNIQUE NOT NULL,
    phone VARCHAR(20),
    password VARCHAR(255) NOT NULL,
    balance INTEGER DEFAULT 0,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS items (
    id SERIAL PRIMARY KEY,
    name VARCHAR(200) NOT NULL,
    price INTEGER NOT NULL,
    stock INTEGER NOT NULL DEFAULT 0,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS transactions (
    id SERIAL PRIMARY KEY,
    user_id INTEGER NOT NULL REFERENCES users(id) ON DELETE CASCADE,
    item_id INTEGER NOT NULL REFERENCES items(id) ON DELETE CASCADE,
    quantity INTEGER NOT NULL,
    total INTEGER NOT NULL,
    status VARCHAR(20) DEFAULT 'pending',
    description TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Insert sample users (passwords are bcrypt hashed with salt round 10)
INSERT INTO users (name, username, email, phone, password, balance) VALUES
('Alice', 'alice', 'alice@example.com', '+1-555-0100', '$2b$10$9DtbGXv7rqf3IXw7LUCSU.3GdeBc6mnOSVqZFvajImIlWS/DW9vC.', 50000),
('Bob', 'bob', 'bob@example.com', '+1-555-0101', '$2b$10$ilibROd7gIHhlQSWQ32n0OdGzPuPYVxQzR3LMfR7WF2GglADcuUWK', 0),
('Charlie', 'charlie', 'charlie@example.com', '+1-555-0102', '$2b$10$Ep/lp/gzriH41bSOQKGCrujr6W5lUBpbdmGupAaMJzoYB2TxGTGYO', 100000);

-- Insert sample items (Indonesian food catalog)
INSERT INTO items (name, price, stock) VALUES
-- Main dishes
('Nasi Goreng', 15000, 50),
('Soto Ayam', 12000, 40),
('Gado-Gado', 13000, 35),
('Mie Goreng', 13000, 45),
('Bakso', 14000, 60),
('Ayam Bakar', 30000, 30),
('Rendang', 35000, 20),
-- Snacks
('Lumpia', 8000, 80),
('Martabak Manis', 25000, 25),
('Martabak Telur', 20000, 30),
('Pisang Goreng', 8000, 100),
-- Drinks
('Teh Tarik', 7000, 90),
('Kopi Tubruk', 6000, 85),
('Jus Jeruk', 10000, 70),
('Es Teh Manis', 5000, 100);

-- Insert sample transactions with descriptions
INSERT INTO transactions (user_id, item_id, quantity, total, status, description) VALUES
(1, 1, 2, 30000, 'paid', 'Pesan nasi goreng untuk makan siang'),
(1, 12, 2, 14000, 'paid', 'Teh tarik hangat dua gelas'),
(2, 6, 1, 30000, 'paid', 'Ayam bakar porsi spesial'),
(2, 5, 3, 42000, 'pending', 'Bakso kuah tiga mangkuk'),
(3, 7, 1, 35000, 'paid', 'Rendang daging sapi'),
(3, 15, 4, 20000, 'pending', 'Es teh manis empat gelas');