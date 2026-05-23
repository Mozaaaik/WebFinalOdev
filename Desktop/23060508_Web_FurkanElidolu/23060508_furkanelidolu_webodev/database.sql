CREATE DATABASE IF NOT EXISTS ecommerce_mvc CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE ecommerce_mvc;

CREATE TABLE users (
    id INT AUTO_INCREMENT PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    password VARCHAR(255) NOT NULL,
    phone VARCHAR(20),
    address TEXT,
    role VARCHAR(20) DEFAULT 'customer',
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
    status VARCHAR(50) DEFAULT 'Beklemede',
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

-- Örnek Veriler
-- Şifrelerin tümü '123456' metninin SHA-256 hash karşılığıdır.
INSERT INTO users (full_name, email, password, role) VALUES 
('Admin Yöneticisi', 'admin@turuncusepet.com', '8d969eef6ecad3c29a3a629280e686cf0c3f5d5a86aff3ca12020c923adc6c92', 'admin'),
('Ahmet Müşteri', 'musteri@mail.com', '8d969eef6ecad3c29a3a629280e686cf0c3f5d5a86aff3ca12020c923adc6c92', 'customer');

INSERT INTO categories (name, description) VALUES
('Elektronik', 'Telefon, Bilgisayar ve TV ürünleri'),
('Giyim', 'Erkek ve Kadın tekstil ürünleri'),
('Ev & Yaşam', 'Mobilya, Dekorasyon ve Mutfak eşyaları');

INSERT INTO products (category_id, name, description, price, stock, image_url, is_active) VALUES 
(1, 'Apple iPhone 15 Pro', '256 GB, Titanyum Kasa, 5G Akıllı Telefon', 65000.00, 15, 'https://cdn.dsmcdn.com/ty1010/product/media/images/prod/SPM/PIM/20230920/14/bbf3a7f8-98e3-3801-b3b4-521b4dbedbb0/1_org_zoom.jpg', true),
(1, 'MacBook Air M2', '13.6 inç, 8GB RAM, 256GB SSD, Uzay Grisi', 35000.00, 8, 'https://cdn.dsmcdn.com/ty465/product/media/images/20220627/15/130761661/506307370/1/1_org_zoom.jpg', true),
(1, 'Samsung Galaxy S24 Ultra', '512 GB, Titanyum Gri, Yapay Zeka Destekli', 70000.00, 20, 'https://cdn.dsmcdn.com/ty1138/product/media/images/prod/SPM/PIM/20240117/16/8276f59b-2e9a-3f41-ba61-8fbe0d7500be/1_org_zoom.jpg', true),
(2, 'Erkek Oversize Siyah Tişört', '%100 Pamuk, Salaş Kesim Yazlık Tişört', 250.00, 50, 'https://cdn.dsmcdn.com/ty1113/product/media/images/prod/SPM/PIM/20231229/18/850d9ea5-f35c-3f26-9f89-c4ba5e1d4d3d/1_org_zoom.jpg', true),
(2, 'Kadın Yüksek Bel Kot Pantolon', 'Mavi renk, Likralı, Dar paça', 450.00, 30, 'https://cdn.dsmcdn.com/ty1050/product/media/images/prod/SPM/PIM/20231110/11/1d71d3c0-34d6-3e8e-8aeb-bafba6024eb3/1_org_zoom.jpg', true),
(2, 'Kışlık Şişme Mont', 'Su geçirmez, kapüşonlu, sıcak tutan mont', 1200.00, 0, 'https://cdn.dsmcdn.com/ty1100/product/media/images/prod/SPM/PIM/20231221/20/825fdb8b-fba1-3829-bbd1-581d6d23fb15/1_org_zoom.jpg', true),
(3, 'Filtre Kahve Makinesi', '1.2 Litre kapasiteli, sıcak tutma özellikli', 1850.00, 10, 'https://cdn.dsmcdn.com/ty986/product/media/images/prod/SPM/PIM/20230818/14/b42cf431-8e01-3837-9753-479eb1ceb0f0/1_org_zoom.jpg', true),
(3, 'Çalışma Masası', 'Beyaz renkli, çekmeceli, 120x60cm genişlik', 2100.00, 5, 'https://cdn.dsmcdn.com/ty823/product/media/images/20230414/14/323381669/89392233/1/1_org_zoom.jpg', true);
