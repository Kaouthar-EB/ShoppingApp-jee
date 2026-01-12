CREATE DATABASE IF NOT EXISTS shopping_db;
USE shopping_db;

CREATE TABLE IF NOT EXISTS articles (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    price DECIMAL(10, 2) NOT NULL,
    category VARCHAR(50),
    imageUrl VARCHAR(255)
);

CREATE TABLE IF NOT EXISTS users (
    id INT AUTO_INCREMENT PRIMARY KEY,
    username VARCHAR(50) NOT NULL UNIQUE,
    password VARCHAR(255) NOT NULL, -- In production, hash this!
    email VARCHAR(100)
);

CREATE TABLE IF NOT EXISTS favorites (
    user_id INT,
    article_id INT,
    PRIMARY KEY (user_id, article_id),
    FOREIGN KEY (user_id) REFERENCES users(id),
    FOREIGN KEY (article_id) REFERENCES articles(id)
);

INSERT INTO articles (name, description, price, category, imageUrl) VALUES
-- Electronics
('Premium Wireless Headphones', 'High-quality noise-cancelling headphones for immersive listening.', 199.99, 'Electronics', 'https://images.unsplash.com/photo-1505740420928-5e560c06d30e?w=500&q=80'),
('Mechanical Gaming Keyboard', 'RGB backlit mechanical keyboard with blue switches.', 89.99, 'Electronics', 'https://images.unsplash.com/photo-1511467687858-23d96c32e4ae?w=500&q=80'),
('Bluetooth Speaker', 'Portable speaker with 360-degree sound and waterproof design.', 59.99, 'Electronics', 'https://images.unsplash.com/photo-1608043152269-423dbba4e7e1?w=500&q=80'),
('4K Monitor 27-inch', 'Crystal clear 4K resolution monitor for professional work.', 350.00, 'Electronics', 'https://images.unsplash.com/photo-1527443224154-c4a3942d3acf?w=500&q=80'),
('Gaming Mouse', 'High precision wireless gaming mouse with programmable buttons.', 49.99, 'Electronics', 'https://images.unsplash.com/photo-1527864550417-7fd91fc51a46?w=500&q=80'),
('External SSD 1TB', 'Fast and portable external solid state drive.', 110.00, 'Electronics', 'https://images.unsplash.com/photo-1597872252121-25ea860cad5b?w=500&q=80'),
('Smartphone Gimbal', '3-axis handheld stabilizer for smooth video recording.', 129.00, 'Electronics', 'https://images.unsplash.com/photo-1599557434571-0814917631da?w=500&q=80'),
('Wireless Charger Pad', 'Fast wireless charging pad compatible with most devices.', 25.00, 'Electronics', 'https://images.unsplash.com/photo-1586771393661-8f4f6e624c9c?w=500&q=80'),
('USB-C Hub', 'Multi-port adapter for laptops with HDMI and USB 3.0.', 35.00, 'Electronics', 'https://images.unsplash.com/photo-1616423664037-77b51bc04786?w=500&q=80'),
('Tablet Pro 11"', 'Powerful tablet for creativity and productivity.', 799.00, 'Electronics', 'https://images.unsplash.com/photo-1544244015-0df4b3ffc6b0?w=500&q=80'),

-- Wearables
('Smart Fitness Watch', 'Track your health and fitness goals with this advanced smartwatch.', 129.50, 'Wearables', 'https://images.unsplash.com/photo-1523275335684-37898b6baf30?w=500&q=80'),
('Classic Leather Watch', 'Elegant analog watch with a genuine leather strap.', 150.00, 'Wearables', 'https://images.unsplash.com/photo-1524592094714-0f0654e20314?w=500&q=80'),
('VR Headset', 'Immersive virtual reality headset with controllers.', 299.99, 'Wearables', 'https://images.unsplash.com/photo-1622979135225-d2ba269fb1bd?w=500&q=80'),
('Fitness Band', 'Simple fitness tracker with heart rate monitor.', 45.00, 'Wearables', 'https://images.unsplash.com/photo-1575311373937-040b8e1fd5b6?w=500&q=80'),
('Wireless Earbuds', 'True wireless earbuds with charging case.', 79.99, 'Wearables', 'https://images.unsplash.com/photo-1590658268037-6bf12165a8df?w=500&q=80'),

-- Furniture
('Ergonomic Office Chair', 'Comfortable chair designed for long hours of work.', 250.00, 'Furniture', 'https://images.unsplash.com/photo-1505843490538-5133c6c7d0e1?w=500&q=80'),
('Minimalist Desk Lamp', 'Adjustable LED desk lamp with wireless charging base.', 45.00, 'Furniture', 'https://images.unsplash.com/photo-1507473885765-e6ed057f782c?w=500&q=80'),
('Standing Desk', 'Electric height adjustable standing desk.', 450.00, 'Furniture', 'https://images.unsplash.com/photo-1595515106967-14389201d9f4?w=500&q=80'),
('Velvet Sofa', 'Luxurious velvet sofa suitable for modern living rooms.', 799.00, 'Furniture', 'https://images.unsplash.com/photo-1555041469-a586c61ea9bc?w=500&q=80'),
('Coffee Table', 'Mid-century modern wooden coffee table.', 150.00, 'Furniture', 'https://images.unsplash.com/photo-1532372320572-cda25653a26d?w=500&q=80'),
('Bookshelf', '5-tier industrial style bookshelf.', 120.00, 'Furniture', 'https://images.unsplash.com/photo-1594620302200-9a762244a156?w=500&q=80'),
('Bedside Table', 'Compact wooden bedside table with drawer.', 85.00, 'Furniture', 'https://images.unsplash.com/photo-1532372320572-cda25653a26d?w=500&q=80'),

-- Cameras
('4K Action Camera', 'Capture your adventures in stunning 4K resolution.', 150.00, 'Cameras', 'https://images.unsplash.com/photo-1526170375885-4d8ecf77b99f?w=500&q=80'),
('Digital SLR Camera', 'Professional DSLR camera with 24MP sensor and lens kit.', 550.00, 'Cameras', 'https://images.unsplash.com/photo-1516035069371-29a1b244cc32?w=500&q=80'),
('Instant Film Camera', 'Retro style instant camera with built-in flash.', 75.00, 'Cameras', 'https://images.unsplash.com/photo-1526170375885-4d8ecf77b99f?w=500&q=80'),
('Drone with Camera', 'Foldable drone with 4K camera and 30min flight time.', 399.00, 'Cameras', 'https://images.unsplash.com/photo-1473968512647-3e447244af8f?w=500&q=80'),
('Camera Lens 50mm', 'Prime lens perfect for portrait photography.', 199.00, 'Cameras', 'https://images.unsplash.com/photo-1617005082133-548c4dd27f35?w=500&q=80'),
('Tripod Stand', 'Lightweight aluminum tripod for cameras.', 45.00, 'Cameras', 'https://images.unsplash.com/photo-1517260739817-646358c2b740?w=500&q=80'),

-- Fashion & Accessories
('Running Shoes', 'Lightweight running shoes with superior cushioning.', 85.00, 'Fashion', 'https://images.unsplash.com/photo-1542291026-7eec264c27ff?w=500&q=80'),
('Leather Backpack', 'Genuine leather backpack, perfect for daily commute.', 120.00, 'Fashion', 'https://images.unsplash.com/photo-1553062407-98eeb64c6a62?w=500&q=80'),
('Denim Jacket', 'Classic vintage wash denim jacket.', 65.00, 'Fashion', 'https://images.unsplash.com/photo-1576871337632-b9aef4c17ab5?w=500&q=80'),
('Sunglasses', 'Polarized aviator sunglasses.', 55.00, 'Fashion', 'https://images.unsplash.com/photo-1511499767150-a48a237f0083?w=500&q=80'),
('Silk Scarf', 'Elegant silk scarf with floral pattern.', 35.00, 'Fashion', 'https://images.unsplash.com/photo-1601342630313-275d2907d571?w=500&q=80'),
('Winter Coat', 'Warm wool blend coat for winter.', 180.00, 'Fashion', 'https://images.unsplash.com/photo-1539533018447-63fcce2678e3?w=500&q=80'),
('Leather Wallet', 'Minimalist bifold leather wallet.', 40.00, 'Fashion', 'https://images.unsplash.com/photo-1627123424574-181ce90b94c0?w=500&q=80'),
('Casual Sneakers', 'White casual sneakers for everyday wear.', 70.00, 'Fashion', 'https://images.unsplash.com/photo-1549298916-b41d501d3772?w=500&q=80'),

-- Home & Kitchen
('Espresso Machine', 'Compact espresso machine for home baristas.', 299.00, 'Home', 'https://images.unsplash.com/photo-1520970014086-2208d157842e?w=500&q=80'),
('Ceramic Plant Pot', 'Modern white ceramic plant pot with stand.', 28.00, 'Home', 'https://images.unsplash.com/photo-1485955900006-10f4d324d411?w=500&q=80'),
('Blender', 'High-speed blender for smoothies and soups.', 89.00, 'Home', 'https://images.unsplash.com/photo-1570222094114-28a9d8894b74?w=500&q=80'),
('Chef Knife', 'Professional stainless steel chef knife.', 65.00, 'Home', 'https://images.unsplash.com/photo-1593642532400-2682810df593?w=500&q=80'),
('Scented Candle', 'Lavender and vanilla scented soy candle.', 22.00, 'Home', 'https://images.unsplash.com/photo-1570823344645-53df18182937?w=500&q=80'),
('Cotton Bed Sheets', 'Soft organic cotton bed sheet set.', 90.00, 'Home', 'https://images.unsplash.com/photo-1629948618343-0d33f97a3091?w=500&q=80'),
('Tableware Set', '16-piece stoneware dinner set.', 110.00, 'Home', 'https://images.unsplash.com/photo-1610701596007-11502861dcfa?w=500&q=80'),

-- Sports & Outdoors
('Yoga Mat', 'Non-slip eco-friendly yoga mat.', 35.00, 'Sports', 'https://images.unsplash.com/photo-1601925260368-ae2f83cf8b7f?w=500&q=80'),
('Dumbbell Set', 'Adjustable dumbbell set for home workouts.', 150.00, 'Sports', 'https://images.unsplash.com/photo-1584735935682-2f2b69dff9d2?w=500&q=80'),
('Camping Tent', '2-person waterproof camping tent.', 120.00, 'Sports', 'https://images.unsplash.com/photo-1523987355523-c7b5b0dd90a7?w=500&q=80'),
('Hiking Backpack', 'Durable hiking backpack with hydration bladder.', 140.00, 'Sports', 'https://images.unsplash.com/photo-1551632811-561732d1e306?w=500&q=80'),
('Tennis Racket', 'Lightweight graphite tennis racket.', 110.00, 'Sports', 'https://images.unsplash.com/photo-1622279457486-62dcc4a431d6?w=500&q=80'),
('Sleeping Bag', 'Warm sleeping bag for 3-season camping.', 60.00, 'Sports', 'https://images.unsplash.com/photo-1595183424103-6056da6c76db?w=500&q=80'),

-- Gaming
('Game Controller', 'Wireless game controller compatible with PC and Console.', 59.99, 'Gaming', 'https://images.unsplash.com/photo-1600080972464-8cb3128c1b46?w=500&q=80'),
('Gaming Headset', 'Surround sound gaming headset with microphone.', 79.00, 'Gaming', 'https://images.unsplash.com/photo-1612287232817-bc9fd8624132?w=500&q=80'),
('Gaming Chair', 'Ergonomic racing style gaming chair.', 199.00, 'Gaming', 'https://images.unsplash.com/photo-1598550476439-6847785fcea6?w=500&q=80'),
('Console Dock', 'Charging dock for handheld gaming console.', 30.00, 'Gaming', 'https://images.unsplash.com/photo-1593118247619-e7ddd263db56?w=500&q=80'),
('Video Game', 'Latest action-adventure video game.', 59.99, 'Gaming', 'https://images.unsplash.com/photo-1550745165-9bc0b252726f?w=500&q=80');

