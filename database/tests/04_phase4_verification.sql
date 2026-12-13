
-- Project: Auto Parts Management System
-- Student: Mutabazi Rich
-- Student ID: 28409
-- Group: D
-- Phase: IV - Physical Database Implementation
-- Platform: Oracle Database 21c

SET SERVEROUTPUT ON;

PROMPT === TABLE ROW COUNTS ===
SELECT 'PART_CATEGORIES' table_name, COUNT(*) row_count FROM PART_CATEGORIES
UNION ALL SELECT 'PARTS', COUNT(*) FROM PARTS
UNION ALL SELECT 'VEHICLES', COUNT(*) FROM VEHICLES
UNION ALL SELECT 'SUPPLIERS', COUNT(*) FROM SUPPLIERS
UNION ALL SELECT 'PURCHASES', COUNT(*) FROM PURCHASES
UNION ALL SELECT 'SALES', COUNT(*) FROM SALES;

PROMPT === STOCK VIEW ===
SELECT * FROM VW_PART_STOCK ORDER BY part_id;

PROMPT === SALES SUMMARY ===
SELECT * FROM VW_SALES_SUMMARY ORDER BY sale_id;

PROMPT === PURCHASE SUMMARY ===
SELECT * FROM VW_PURCHASE_SUMMARY ORDER BY purchase_id;

PROMPT === FOREIGN KEY VALIDATION ===
SELECT COUNT(*) AS orphan_part_categories
FROM PARTS p LEFT JOIN PART_CATEGORIES c
ON c.category_id = p.category_id
WHERE c.category_id IS NULL;

PROMPT === INVALID INPUT TEST: EXPECT CHECK CONSTRAINT ERROR ===
-- Uncomment and run separately; expected to fail with a check-constraint error.
-- INSERT INTO PARTS (category_id, part_name, part_number, unit_price,
--                    quantity_on_hand, reorder_level)
-- VALUES (1, 'Invalid Negative Price', 'TEST-NEG-001', -1, 1, 1);

PROMPT === INVALID FOREIGN KEY TEST: EXPECT FOREIGN KEY ERROR ===
-- Uncomment and run separately; expected to fail with a foreign-key error.
-- INSERT INTO PARTS (category_id, part_name, part_number, unit_price,
--                    quantity_on_hand, reorder_level)
-- VALUES (99999, 'Invalid Category', 'TEST-FK-001', 100, 1, 1);
