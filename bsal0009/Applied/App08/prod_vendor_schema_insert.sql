/*
AI Tool Used: Git Lab Duo
Prompt:
"Generate SQL insert statements for a PRODUCT and VENDOR table with:
- 5 vendors
- 10 products
- 2 vendors with no products
- at least 2 products with stock below 10
Ensure valid foreign key relationships"
*/

-- =========================
-- INSERT VENDORS (5 TOTAL)
-- =========================
INSERT INTO vendor VALUES (1, 'TechSource', '0412345678');
INSERT INTO vendor VALUES (2, 'Global Storage', '0423456789');
INSERT INTO vendor VALUES (3, 'NextGen Electronics', '0434567890');
INSERT INTO vendor VALUES (4, 'NoStock Supplies', '0445678901'); -- no products
INSERT INTO vendor VALUES (5, 'Future Devices', '0456789012');   -- no products


-- =========================
-- INSERT PRODUCTS (10 TOTAL)
-- =========================
-- Vendor 1 products
INSERT INTO product VALUES (101, '1TB SSD', 120.00, 15, 1);
INSERT INTO product VALUES (102, '512GB SSD', 80.00, 8, 1);  -- stock < 10
INSERT INTO product VALUES (103, 'External HDD 2TB', 95.00, 20, 1);

-- Vendor 2 products
INSERT INTO product VALUES (104, '4TB NAS Drive', 200.00, 5, 2); -- stock < 10
INSERT INTO product VALUES (105, 'USB Flash Drive 128GB', 25.00, 30, 2);

-- Vendor 3 products
INSERT INTO product VALUES (106, 'Wireless Mouse', 40.00, 12, 3);
INSERT INTO product VALUES (107, 'Mechanical Keyboard', 150.00, 9, 3); -- stock < 10
INSERT INTO product VALUES (108, 'Gaming Headset', 85.00, 18, 3);
INSERT INTO product VALUES (109, 'Webcam HD', 70.00, 22, 3);
INSERT INTO product VALUES (110, 'Laptop Cooling Pad', 35.00, 14, 3);


-- =========================
-- COMMIT TRANSACTION
-- =========================
COMMIT;