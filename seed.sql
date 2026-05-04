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
('Nasi Goreng', 15000, 50),
('Soto Ayam', 12000, 40),
('Gado-Gado', 13000, 35),
('Lumpia', 8000, 60),
('Martabak Manis', 25000, 20),
('Martabak Telur', 20000, 20),
('Teh Tarik', 7000, 80),
('Kopi Tubruk', 6000, 80),
('Jus Jeruk', 10000, 45),
('Es Teh Manis', 5000, 100),
('Ayam Bakar', 30000, 25),
('Rendang', 35000, 15),
('Mie Goreng', 13000, 50),
('Bakso', 14000, 40),
('Pisang Goreng', 8000, 60);

-- Insert sample transactions with descriptions
INSERT INTO transactions (user_id, item_id, quantity, total, status, description) VALUES
(1, 1, 2, 30000, 'paid', 'Beli nasi goreng untuk makan siang'),
(1, 7, 2, 14000, 'paid', 'Teh tarik hangat'),
(2, 3, 1, 13000, 'pending', 'Gado-gado untuk makan sore'),
(3, 5, 1, 25000, 'pending', 'Martabak manis coklat keju');