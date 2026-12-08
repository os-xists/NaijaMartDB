-- ============================================================
-- NaijaMart Inventory Management Database
-- ============================================================

-- 1. Database Creation
CREATE DATABASE IF NOT EXISTS naijamart_db;
USE naijamart_db;

-- 2. Table Creation
DROP TABLE IF EXISTS products;

CREATE TABLE products (
    id INT NOT NULL AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL,
    description TEXT NOT NULL,
    category VARCHAR(100) NOT NULL,
    price DECIMAL(10, 2) NOT NULL,
    quantity INT NOT NULL DEFAULT 0,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (id),
    UNIQUE KEY uq_products_name (name),
    CONSTRAINT chk_products_price CHECK (price >= 0),
    CONSTRAINT chk_products_quantity CHECK (quantity >= 0)
);

-- 3. Insert Records
INSERT INTO products (name, description, category, price, quantity) VALUES
    ('Mama Gold Rice', '50 kg bag of premium long-grain parboiled rice', 'Groceries', 68000.00, 35),
    ('Indomie Chicken Noodles', 'Carton of 40 packs of chicken-flavour noodles', 'Groceries', 16500.00, 48),
    ('Peak Milk 850g', 'Tin of powdered full cream milk', 'Beverages', 6200.00, 24),
    ('Golden Penny Vegetable Oil', '5 litre bottle of refined vegetable cooking oil', 'Cooking Oil', 12500.00, 18),
    ('TECNO Spark 20', '128 GB Android smartphone', 'Electronics', 185000.00, 8),
    ('LG 43-inch Smart TV', '43-inch full HD LED smart television', 'Electronics', 420000.00, 6),
    ('Omo Washing Powder', '10 kg pack of laundry detergent', 'Household', 14500.00, 15),
    ('Dudu Osun Soap', 'Pack of 6 traditional herbal bathing soaps', 'Household', 3500.00, 32),
    ('Parle-G Biscuits', 'Carton of 12 packs of butter biscuits', 'Snacks', 5400.00, 9),
    ('Chivita Active Juice', 'Pack of 10 one-litre fruit juice cartons', 'Beverages', 9800.00, 22),
    ('Dangote Sugar', '50 kg bag of granulated sugar', 'Groceries', 45000.00, 12),
    ('Itel Powerpod', 'Portable Bluetooth speaker with rechargeable battery', 'Electronics', 39000.00, 7);

-- 4. Retrieve Records

-- 4.1 Retrieve all products
SELECT *
FROM products;

-- 4.2 Retrieve only product names, prices and quantities
SELECT name, price, quantity
FROM products;

-- 4.3 Retrieve products belonging to a particular category
SELECT *
FROM products
WHERE category = 'Electronics';

-- 4.4 Retrieve products whose prices are above N5,000
SELECT *
FROM products
WHERE price > 5000;

-- 4.5 Retrieve products with quantities below 10
SELECT *
FROM products
WHERE quantity < 10;

-- 5. Sorting and Limiting Records

-- 5.1 Display products alphabetically by name
SELECT *
FROM products
ORDER BY name ASC;

-- 5.2 Display products from the most expensive to the cheapest
SELECT *
FROM products
ORDER BY price DESC;

-- 5.3 Retrieve the 5 cheapest products
SELECT *
FROM products
ORDER BY price ASC
LIMIT 5;

-- 5.4 Retrieve the 3 products with the highest stock quantities
SELECT *
FROM products
ORDER BY quantity DESC
LIMIT 3;

-- 6. Update Records

-- 6.1 Update the price of Mama Gold Rice
UPDATE products
SET price = 70000.00
WHERE id = 1;

-- 6.2 Update the quantity of Indomie Chicken Noodles
UPDATE products
SET quantity = 60
WHERE id = 2;

-- 6.3 Change the category of Itel Powerpod
UPDATE products
SET category = 'Accessories'
WHERE id = 12;

-- Verify the update operations
SELECT *
FROM products
WHERE id IN (1, 2, 12);

-- 7. Delete Records

-- 7.1 Delete a particular product using its ID
DELETE FROM products
WHERE id = 12;

-- 7.2 Retrieve all products to verify that the product has been deleted
SELECT *
FROM products;
