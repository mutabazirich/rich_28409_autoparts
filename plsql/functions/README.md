# plsql/functions
1. stock lookup 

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

2. Compatibility check (a validation)

CREATE OR REPLACE FUNCTION fn_is_part_compatible (
  p_part_id    IN parts.part_id%TYPE,
  p_vehicle_id IN vehicles.vehicle_id%TYPE,
  p_year       IN NUMBER
) RETURN VARCHAR2
IS
  v_count NUMBER;
BEGIN
  IF p_year IS NULL THEN
    RAISE_APPLICATION_ERROR(-20002, 'A vehicle year is required.');
  END IF;

  SELECT COUNT(*) INTO v_count
  FROM   compatibility
  WHERE  part_id = p_part_id
  AND    vehicle_id = p_vehicle_id
  AND    p_year BETWEEN bottom_year AND top_year;

  RETURN CASE WHEN v_count > 0 THEN 'Y' ELSE 'N' END;
END fn_is_part_compatible;
3. Reorder check (a calculation based on a rule)

CREATE OR REPLACE FUNCTION fn_needs_reorder (
  p_part_id IN parts.part_id%TYPE
) RETURN VARCHAR2
IS
  v_qty     inventory.quantity_on_hand%TYPE;
  v_reorder parts.reorder_level%TYPE;
BEGIN
  SELECT i.quantity_on_hand, p.reorder_level
  INTO   v_qty, v_reorder
  FROM   parts p
  JOIN   inventory i ON i.part_id = p.part_id
  WHERE  p.part_id = p_part_id;

  RETURN CASE WHEN v_qty <= v_reorder THEN 'Y' ELSE 'N' END;
EXCEPTION
  WHEN NO_DATA_FOUND THEN
    RAISE_APPLICATION_ERROR(-20003, 'Part ' || p_part_id || ' not found.');
END fn_needs_reorder;
/
/

