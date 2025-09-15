## Inventory Management with Stored Procedures

This project shows how to use SQL stored procedures to manage products in an inventory.  

## Tools
- PostgreSQL 

## What it does
1. Add new products  
2. Update stock  
3. View product details  

## How to use
1. Run `inventory_procedures.sql` in your database to create the table and procedures.  
2. Use commands like these:  
   ```sql
   CALL add_product('Laptop', 10, 55000.00);
   CALL update_stock(1, 5);
   CALL get_product_details(1, NULL, NULL, NULL);
   SELECT * FROM products;
   ```
3. Check results with `SELECT * FROM products;`


