
-- Create table for products
CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    product_name VARCHAR(100) NOT NULL,
    stock INT NOT NULL DEFAULT 0,
    price DECIMAL(10,2) NOT NULL
);

-- Procedure: Add a new product
CREATE OR REPLACE PROCEDURE add_product(
    IN p_name VARCHAR,
    IN p_stock INT,
    IN p_price DECIMAL
)
LANGUAGE plpgsql
AS $$
BEGIN
    INSERT INTO products (product_name, stock, price)
    VALUES (p_name, p_stock, p_price);
    RAISE NOTICE 'Product % added successfully!', p_name;
END;
$$;

-- Procedure: Update stock quantity for a product
CREATE OR REPLACE PROCEDURE update_stock(
    IN p_id INT,
    IN p_quantity INT
)
LANGUAGE plpgsql
AS $$
BEGIN
    UPDATE products
    SET stock = stock + p_quantity
    WHERE product_id = p_id;

    IF NOT FOUND THEN
        RAISE NOTICE 'Product ID % not found!', p_id;
    ELSE
        RAISE NOTICE 'Stock updated for Product ID %', p_id;
    END IF;
END;
$$;

-- Procedure: Get product details
CREATE OR REPLACE PROCEDURE get_product_details(
    IN p_id INT,
    OUT p_name VARCHAR,
    OUT p_stock INT,
    OUT p_price DECIMAL
)
LANGUAGE plpgsql
AS $$
BEGIN
    SELECT product_name, stock, price
    INTO p_name, p_stock, p_price
    FROM products
    WHERE product_id = p_id;

    IF NOT FOUND THEN
        RAISE NOTICE 'Product ID % not found!', p_id;
    END IF;
END;
$$;
