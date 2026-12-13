-- Phase VI tests. Run as RICH_ADMIN in the project PDB.
SET SERVEROUTPUT ON;
-- Add a sample holiday, then test the function.
INSERT INTO holidays(holiday_date, holiday_name)
VALUES (DATE '2026-12-25', 'Christmas Day');
COMMIT;
SELECT is_public_holiday(DATE '2026-12-25') AS should_return_1 FROM dual;
SELECT is_public_holiday(DATE '2026-12-26') AS should_return_0 FROM dual;

-- Test simple audit trigger (use a valid existing part ID).
UPDATE parts SET description = NVL(description, ' ') || ' audit-test' WHERE part_id = 1;
COMMIT;
SELECT * FROM audit_log ORDER BY audit_id;

-- Test compound trigger with a valid sale ID and a part with sufficient stock.
-- Uncomment and run separately after checking available stock:
-- INSERT INTO sale_details(sale_id, part_id, quantity, unit_price)
-- SELECT 1, part_id, 1, unit_price FROM parts WHERE part_id = 1 AND quantity_on_hand >= 1;
-- COMMIT;

-- Expected-denial test: request more than available stock; run separately.
-- INSERT INTO sale_details(sale_id, part_id, quantity, unit_price)
-- VALUES (1, 1, 999999, 1);
-- Expected: ORA-20010, Sale denied: insufficient stock.

SELECT event_time, table_name, operation_name, record_key, changed_by, details
FROM audit_log ORDER BY audit_id;
