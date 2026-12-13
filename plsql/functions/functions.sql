-- Function: available stock
CREATE OR REPLACE FUNCTION fn_stock_available (
    p_part_id IN NUMBER
)
RETURN NUMBER
IS
    v_quantity PARTS.quantity_on_hand%TYPE;
BEGIN
    SELECT quantity_on_hand
    INTO v_quantity
    FROM PARTS
    WHERE part_id = p_part_id;

    RETURN v_quantity;

EXCEPTION
    WHEN NO_DATA_FOUND THEN
        RAISE_APPLICATION_ERROR(-20001, 'Part not found.');
END;
/

--function check low stock
CREATE OR REPLACE FUNCTION fn_is_low_stock (
    p_part_id IN NUMBER
)
RETURN VARCHAR2
IS
    v_quantity PARTS.quantity_on_hand%TYPE;
    v_reorder  PARTS.reorder_level%TYPE;
BEGIN
    SELECT quantity_on_hand, reorder_level
    INTO v_quantity, v_reorder
    FROM PARTS
    WHERE part_id = p_part_id;

    IF v_quantity <= v_reorder THEN
        RETURN 'REORDER';
    ELSE
        RETURN 'IN STOCK';
    END IF;

EXCEPTION
    WHEN NO_DATA_FOUND THEN
        RAISE_APPLICATION_ERROR(-20002, 'Part not found.');
END;
/

--function calculate total sales
CREATE OR REPLACE FUNCTION fn_total_sales
RETURN NUMBER
IS
    v_total NUMBER(14,2);
BEGIN
    SELECT NVL(SUM(sd.quantity * sd.unit_price), 0)
    INTO v_total
    FROM SALES s
    JOIN SALE_DETAILS sd
      ON s.sale_id = sd.sale_id
    WHERE s.sale_status = 'COMPLETED';

    RETURN v_total;
END;
/