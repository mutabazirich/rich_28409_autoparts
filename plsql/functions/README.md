# plsql/functions
CREATE OR REPLACE FUNCTION fn_get_stock_level (
  p_part_id IN parts.part_id%TYPE
) RETURN NUMBER
IS
  v_qty inventory.quantity_on_hand%TYPE;
BEGIN
  SELECT quantity_on_hand INTO v_qty
  FROM   inventory
  WHERE  part_id = p_part_id;
  RETURN v_qty;
EXCEPTION
  WHEN NO_DATA_FOUND THEN
    RAISE_APPLICATION_ERROR(-20001, 'Part ' || p_part_id || ' has no inventory record.');
END fn_get_stock_level;
/
