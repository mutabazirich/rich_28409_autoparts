
-- Project: Auto Parts Management System
-- Student: Mutabazi Rich
-- Student ID: 28409
-- Phase: IV - Physical Database Implementation
-- Platform: Oracle Database 21c


CREATE OR REPLACE VIEW VW_PART_STOCK AS
SELECT p.part_id, p.part_number, p.part_name, c.category_name,
       p.quantity_on_hand, p.reorder_level, p.unit_price,
       CASE WHEN p.quantity_on_hand <= p.reorder_level
            THEN 'REORDER' ELSE 'IN STOCK' END AS stock_status
FROM PARTS p
JOIN PART_CATEGORIES c ON c.category_id = p.category_id;

CREATE OR REPLACE VIEW VW_SALES_SUMMARY AS
SELECT s.sale_id, s.sale_date, s.customer_name, s.payment_method,
       SUM(sd.quantity * sd.unit_price) AS sale_total
FROM SALES s
JOIN SALE_DETAILS sd ON sd.sale_id = s.sale_id
WHERE s.sale_status = 'COMPLETED'
GROUP BY s.sale_id, s.sale_date, s.customer_name, s.payment_method;

CREATE OR REPLACE VIEW VW_PURCHASE_SUMMARY AS
SELECT pu.purchase_id, pu.purchase_date, su.supplier_name,
       SUM(pd.quantity * pd.unit_cost) AS purchase_total
FROM PURCHASES pu
JOIN SUPPLIERS su ON su.supplier_id = pu.supplier_id
JOIN PURCHASE_DETAILS pd ON pd.purchase_id = pu.purchase_id
GROUP BY pu.purchase_id, pu.purchase_date, su.supplier_name;
