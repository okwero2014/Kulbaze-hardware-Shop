-- Hardware Shop Database Schema
-- PostgreSQL/MySQL compatible

-- Users table (for customers and admins)
CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    email VARCHAR(255) UNIQUE NOT NULL,
    password_hash VARCHAR(255) NOT NULL,
    full_name VARCHAR(255) NOT NULL,
    phone VARCHAR(20),
    role VARCHAR(20) DEFAULT 'customer', -- 'customer', 'admin'
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Categories table
CREATE TABLE categories (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    parent_id INTEGER REFERENCES categories(id),
    image_url VARCHAR(500),
    is_active BOOLEAN DEFAULT true,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Products table
CREATE TABLE products (
    id SERIAL PRIMARY KEY,
    sku VARCHAR(100) UNIQUE NOT NULL,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    category_id INTEGER REFERENCES categories(id),
    price DECIMAL(10, 2) NOT NULL,
    cost_price DECIMAL(10, 2),
    stock_quantity INTEGER DEFAULT 0,
    min_stock_level INTEGER DEFAULT 10,
    unit VARCHAR(50) DEFAULT 'piece', -- piece, bag, box, meter, kg, etc.
    brand VARCHAR(100),
    supplier VARCHAR(255),
    image_urls TEXT[], -- Array of image URLs
    is_active BOOLEAN DEFAULT true,
    is_featured BOOLEAN DEFAULT false,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Customers table (additional customer info)
CREATE TABLE customers (
    id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES users(id),
    company_name VARCHAR(255),
    tax_id VARCHAR(50),
    address_line1 VARCHAR(255),
    address_line2 VARCHAR(255),
    city VARCHAR(100),
    state VARCHAR(100),
    postal_code VARCHAR(20),
    country VARCHAR(100) DEFAULT 'Kenya',
    loyalty_points INTEGER DEFAULT 0,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Orders table
CREATE TABLE orders (
    id SERIAL PRIMARY KEY,
    order_number VARCHAR(50) UNIQUE NOT NULL,
    user_id INTEGER REFERENCES users(id),
    customer_id INTEGER REFERENCES customers(id),
    total_amount DECIMAL(10, 2) NOT NULL,
    discount_amount DECIMAL(10, 2) DEFAULT 0,
    tax_amount DECIMAL(10, 2) DEFAULT 0,
    final_amount DECIMAL(10, 2) NOT NULL,
    status VARCHAR(50) DEFAULT 'pending', -- pending, confirmed, processing, shipped, delivered, cancelled
    payment_status VARCHAR(50) DEFAULT 'pending', -- pending, paid, failed, refunded
    payment_method VARCHAR(50), -- cash, mpesa, card, bank_transfer
    mpesa_transaction_id VARCHAR(100),
    delivery_address TEXT,
    notes TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Order items table
CREATE TABLE order_items (
    id SERIAL PRIMARY KEY,
    order_id INTEGER REFERENCES orders(id),
    product_id INTEGER REFERENCES products(id),
    quantity INTEGER NOT NULL,
    unit_price DECIMAL(10, 2) NOT NULL,
    subtotal DECIMAL(10, 2) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Cart table
CREATE TABLE cart (
    id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES users(id),
    product_id INTEGER REFERENCES products(id),
    quantity INTEGER NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UNIQUE(user_id, product_id)
);

-- Wishlist table
CREATE TABLE wishlist (
    id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES users(id),
    product_id INTEGER REFERENCES products(id),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UNIQUE(user_id, product_id)
);

-- Reviews table
CREATE TABLE reviews (
    id SERIAL PRIMARY KEY,
    product_id INTEGER REFERENCES products(id),
    user_id INTEGER REFERENCES users(id),
    rating INTEGER CHECK (rating >= 1 AND rating <= 5),
    comment TEXT,
    is_approved BOOLEAN DEFAULT false,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Inventory transactions table
CREATE TABLE inventory_transactions (
    id SERIAL PRIMARY KEY,
    product_id INTEGER REFERENCES products(id),
    transaction_type VARCHAR(50), -- 'purchase', 'sale', 'adjustment', 'return'
    quantity INTEGER NOT NULL,
    reference_id INTEGER, -- order_id or purchase_order_id
    notes TEXT,
    created_by INTEGER REFERENCES users(id),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Notifications table
CREATE TABLE notifications (
    id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES users(id),
    title VARCHAR(255) NOT NULL,
    message TEXT NOT NULL,
    type VARCHAR(50), -- 'order', 'promotion', 'system', 'stock_alert'
    is_read BOOLEAN DEFAULT false,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Promotions table
CREATE TABLE promotions (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    discount_type VARCHAR(50), -- 'percentage', 'fixed_amount'
    discount_value DECIMAL(10, 2) NOT NULL,
    start_date TIMESTAMP,
    end_date TIMESTAMP,
    is_active BOOLEAN DEFAULT true,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Product promotions junction table
CREATE TABLE product_promotions (
    id SERIAL PRIMARY KEY,
    product_id INTEGER REFERENCES products(id),
    promotion_id INTEGER REFERENCES promotions(id),
    UNIQUE(product_id, promotion_id)
);

-- Create indexes for better performance
CREATE INDEX idx_products_category ON products(category_id);
CREATE INDEX idx_products_sku ON products(sku);
CREATE INDEX idx_orders_user ON orders(user_id);
CREATE INDEX idx_orders_status ON orders(status);
CREATE INDEX idx_order_items_order ON order_items(order_id);
CREATE INDEX idx_cart_user ON cart(user_id);
CREATE INDEX idx_reviews_product ON reviews(product_id);
CREATE INDEX idx_inventory_product ON inventory_transactions(product_id);

-- Sample data for testing
INSERT INTO categories (name, description) VALUES
('Cement & Concrete', 'Cement, concrete mix, and related products'),
('Timber & Wood', 'Timber, plywood, and wood products'),
('Roofing Materials', 'Iron sheets, tiles, and roofing accessories'),
('Plumbing', 'Pipes, fittings, and plumbing supplies'),
('Electrical', 'Cables, switches, and electrical supplies'),
('Paint & Finishing', 'Paint, varnish, and finishing materials'),
('Tools & Hardware', 'Hand tools, power tools, and hardware'),
('Building Blocks', 'Bricks, blocks, and masonry materials');

INSERT INTO users (email, password_hash, full_name, phone, role) VALUES
('admin@hardwareshop.com', '$2b$10$example_hash', 'Admin User', '+254700000000', 'admin'),
('customer@example.com', '$2b$10$example_hash', 'John Kamau', '+254712345678', 'customer');

INSERT INTO products (sku, name, description, category_id, price, cost_price, stock_quantity, unit, brand) VALUES
('CEM-001', 'Bamburi Cement 50kg', 'High quality portland cement', 1, 850.00, 700.00, 500, 'bag', 'Bamburi'),
('TMB-001', '4x2 Timber 12ft', 'Treated timber for construction', 2, 450.00, 350.00, 200, 'piece', 'Generic'),
('ROF-001', 'Iron Sheet Gauge 30', 'Corrugated iron roofing sheet', 3, 1200.00, 950.00, 150, 'piece', 'Safal'),
('PLB-001', 'PVC Pipe 1/2 inch', 'PVC water pipe', 4, 180.00, 140.00, 300, 'piece', 'Pipelife'),
('ELC-001', 'Electrical Cable 2.5mm', 'Single core cable', 5, 45.00, 35.00, 1000, 'meter', 'Kabeltec'),
('PNT-001', 'Crown Paint 20L White', 'Interior/exterior emulsion paint', 6, 4500.00, 3500.00, 80, 'bucket', 'Crown Paints');
