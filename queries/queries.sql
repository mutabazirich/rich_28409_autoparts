--low_stock.sql
SELECT
    part_id,
    part_name,
    quantity_on_hand,
    reorder_level,
    CASE
        WHEN quantity_on_hand <= reorder_level
        THEN 'REORDER'
        ELSE 'IN STOCK'
    END AS stock_status
FROM PARTS
ORDER BY quantity_on_hand ASC;
/
--q_vehicle_compatibility.sql
SELECT
    p.part_name,
    v.manufacturer_name,
    v.model_name,
    pc.bottom_year,
    pc.top_year
FROM PART_COMPATIBILITY pc
JOIN PARTS p
    ON pc.part_id = p.part_id
JOIN VEHICLES v
    ON pc.vehicle_id = v.vehicle_id
ORDER BY v.manufacturer_name, v.model_name;
/
--q_purchase_sales_total
--display purchase and sales totals

SELECT
    'PURCHASES' AS transaction_type,
    NVL(SUM(pd.quantity * pd.unit_cost), 0) AS total_amount
FROM PURCHASE_DETAILS pd
JOIN PURCHASES p
    ON pd.purchase_id = p.purchase_id
WHERE p.purchase_status = 'RECEIVED'

UNION ALL

SELECT
    'SALES',
    NVL(SUM(sd.quantity * sd.unit_price), 0)
FROM SALE_DETAILS sd
JOIN SALES s
    ON sd.sale_id = s.sale_id
WHERE s.sale_status = 'COMPLETED';
