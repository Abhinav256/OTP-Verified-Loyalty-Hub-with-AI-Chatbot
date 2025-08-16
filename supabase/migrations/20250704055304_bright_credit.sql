-- Medicine Rewards Management System Database Schema

-- Customers table
CREATE TABLE IF NOT EXISTS customers (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    mobile TEXT UNIQUE NOT NULL,
    name TEXT NOT NULL,
    email TEXT,
    points INTEGER DEFAULT 0,
    status TEXT DEFAULT 'active',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Transactions table
CREATE TABLE IF NOT EXISTS transactions (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    customer_id INTEGER,
    transaction_type TEXT NOT NULL,
    amount REAL NOT NULL,
    points_used INTEGER DEFAULT 0,
    points_earned INTEGER DEFAULT 0,
    payment_method TEXT NOT NULL,
    notes TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (customer_id) REFERENCES customers (id)
);

-- Settings table
CREATE TABLE IF NOT EXISTS settings (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    key TEXT UNIQUE NOT NULL,
    value TEXT NOT NULL,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Insert default settings
INSERT OR IGNORE INTO settings (key, value) VALUES
('points_per_rupee', '1'),
('rupees_per_point', '1'),
('store_name', 'Pharmacy Plus'),
('store_address', '123 Medical Street, Health City'),
('store_phone', '+91 98765 43210'),
('otp_expiry_minutes', '2');

-- Insert sample customers
INSERT OR IGNORE INTO customers (mobile, name, email, points) VALUES
('9876543210', 'John Doe', 'john@example.com', 150),
('9876543211', 'Jane Smith', 'jane@example.com', 200),
('9876543212', 'Mike Johnson', 'mike@example.com', 75);

-- Insert sample transactions
INSERT OR IGNORE INTO transactions (customer_id, transaction_type, amount, points_used, points_earned, payment_method, notes) VALUES
(1, 'purchase', 500.00, 0, 50, 'cash', 'Paracetamol and Cough Syrup'),
(2, 'purchase', 300.00, 0, 30, 'card', 'Vitamins'),
(3, 'purchase', 750.00, 0, 75, 'cash', 'Prescription medicines');