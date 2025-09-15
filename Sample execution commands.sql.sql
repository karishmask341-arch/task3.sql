
-- Add sample products
CALL add_product('Laptop', 10, 55000.00);
CALL add_product('Mobile Phone', 25, 15000.00);
CALL add_product('Headphones', 50, 2000.00);

-- Update stock
CALL update_stock(1, 5);   -- Add 5 units to product_id=1
CALL update_stock(2, -3);  -- Reduce 3 units from product_id=2

-- Get product details
CALL get_product_details(1, NULL, NULL, NULL);

-- To see updated products
SELECT * FROM products;
