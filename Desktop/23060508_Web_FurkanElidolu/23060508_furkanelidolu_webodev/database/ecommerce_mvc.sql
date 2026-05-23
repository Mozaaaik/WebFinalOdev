CREATE DATABASE IF NOT EXISTS ecommerce_mvc CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE ecommerce_mvc;

CREATE TABLE users (
    id INT AUTO_INCREMENT PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    password VARCHAR(255) NOT NULL,
    phone VARCHAR(20),
    address TEXT,
    role VARCHAR(20) DEFAULT 'USER',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE categories (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    description TEXT,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE products (
    id INT AUTO_INCREMENT PRIMARY KEY,
    category_id INT NOT NULL,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    price DECIMAL(10,2) NOT NULL,
    stock INT NOT NULL DEFAULT 0,
    image_url VARCHAR(255),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (category_id) REFERENCES categories(id) ON DELETE RESTRICT
);

CREATE TABLE orders (
    id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT NOT NULL,
    order_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    total_amount DECIMAL(10,2) NOT NULL,
    status VARCHAR(50) DEFAULT 'PENDING',
    FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE RESTRICT
);

CREATE TABLE order_items (
    id INT AUTO_INCREMENT PRIMARY KEY,
    order_id INT NOT NULL,
    product_id INT NOT NULL,
    quantity INT NOT NULL,
    unit_price DECIMAL(10,2) NOT NULL,
    subtotal DECIMAL(10,2) NOT NULL,
    FOREIGN KEY (order_id) REFERENCES orders(id) ON DELETE CASCADE,
    FOREIGN KEY (product_id) REFERENCES products(id) ON DELETE RESTRICT
);

-- Seed Data: Users
-- Şifrelerin tümü '123456' metninin SHA-256 hash karşılığıdır.
INSERT INTO users (full_name, email, password, role) VALUES 
('Admin Yöneticisi', 'admin@turuncusepet.com', '8d969eef6ecad3c29a3a629280e686cf0c3f5d5a86aff3ca12020c923adc6c92', 'admin'),
('Normal Kullanıcı', 'kullanici@turuncusepet.com', '8d969eef6ecad3c29a3a629280e686cf0c3f5d5a86aff3ca12020c923adc6c92', 'customer');

-- Seed Data: Categories
INSERT INTO categories (name, description) VALUES
('Telefon', 'Akıllı Telefonlar'),
('Bilgisayar', 'Dizüstü ve Masaüstü Bilgisayarlar'),
('Aksesuar', 'Kılıf, şarj aleti, kulaklık vb.'),
('Giyim', 'Erkek, Kadın, Çocuk Giyim'),
('Kitap', 'Roman, Eğitim, Bilim Kitapları');

-- Seed Data: Products
INSERT INTO products (category_id, name, description, price, stock, image_url) VALUES
(1, 'Apple iPhone 15 Pro', '256GB Titanyum Siyah', 65000.00, 50, 'iphone15.jpg'),
(1, 'Samsung Galaxy S24 Ultra', '512GB Gri', 68000.00, 30, 's24ultra.jpg'),
(2, 'MacBook Pro M3', '16GB RAM 512GB SSD 14 inç', 75000.00, 20, 'macbookm3.jpg'),
(2, 'Lenovo Legion 5', 'RTX 4060, 16GB RAM, 1TB SSD', 45000.00, 15, 'legion5.jpg'),
(3, 'AirPods Pro 2', 'Aktif gürültü engelleme özellikli kablosuz kulaklık', 8500.00, 100, 'airpods.jpg'),
(4, 'Mavi Erkek Tişört', 'Yüzde yüz pamuklu, slim fit, beyaz', 450.00, 200, 'mavi_tisort.jpg'),
(4, 'Levi''s Kadın Kot Pantolon', 'Yüksek bel, mavi renk', 1200.00, 80, 'levis_kot.jpg'),
(5, 'Atomik Alışkanlıklar', 'James Clear tarafından yazılmış kişisel gelişim kitabı', 150.00, 300, 'atomik.jpg');
