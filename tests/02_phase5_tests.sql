-- Phase V tests. Run as RICH_ADMIN in the project PDB.
SET SERVEROUTPUT ON;
SELECT autoparts_pkg.sale_total(1) AS sale_total FROM dual;
SELECT autoparts_pkg.low_stock_count AS low_stock_parts FROM dual;
BEGIN autoparts_pkg.show_low_stock; END;
/

DECLARE v_sale_id NUMBER;
BEGIN
  autoparts_pkg.create_sale('Demo Customer - Phase V', 'CASH', v_sale_id);
  DBMS_OUTPUT.PUT_LINE('Created sale ID: ' || v_sale_id);
  -- Add one sale line only if the selected part has enough stock.
  -- Replace 1 with a valid PART_ID and quantity with a safe amount.
  -- autoparts_pkg.add_sale_line(v_sale_id, 1, 1);
END;
/
