
-- Project: Auto Parts Management System
-- Student: Mutabazi Rich
-- Student ID: 28309
-- Group: D
-- Phase: IV - Physical Database Implementation
-- Platform: Oracle Database 21c



INSERT INTO PART_CATEGORIES (category_id, category_name, description)
VALUES (1, 'Engine', 'Engine-related spare parts');

INSERT INTO PART_CATEGORIES (category_id, category_name, description)
VALUES (2, 'Braking', 'Brake system components');

INSERT INTO PARTS (part_id, category_id, part_name, part_number, description,
                   unit_price, quantity_on_hand, reorder_level)
VALUES (1, 1, 'Oil Filter', 'ENG-OF-001', 'Demonstration oil filter',
        8500, 20, 5);

INSERT INTO PARTS (part_id, category_id, part_name, part_number, description,
                   unit_price, quantity_on_hand, reorder_level)
VALUES (2, 2, 'Front Brake Pad Set', 'BRK-FP-001', 'Demonstration brake pads',
        32000, 8, 4);

INSERT INTO VEHICLES (vehicle_id, manufacturer_name, model_name, vehicle_type)
VALUES (1, 'Toyota', 'Corolla', 'Car');

INSERT INTO VEHICLES (vehicle_id, manufacturer_name, model_name, vehicle_type)
VALUES (2, 'Toyota', 'Hilux', 'Pickup');

INSERT INTO PART_COMPATIBILITY (part_id, vehicle_id, bottom_year, top_year)
VALUES (1, 1, 1984, 2000);

INSERT INTO PART_COMPATIBILITY (part_id, vehicle_id, bottom_year, top_year)
VALUES (2, 1, 1984, 2000);

INSERT INTO SUPPLIERS (supplier_id, supplier_name, contact_name, phone, email, address)
VALUES (1, 'Demo Auto Supplier', 'Demo Contact', '+250700000001',
        'supplier@example.test', 'Kigali, Rwanda');

INSERT INTO PURCHASES (purchase_id, supplier_id, purchase_date, purchase_status, notes)
VALUES (1, 1, DATE '2026-12-01', 'RECEIVED', 'Synthetic demonstration purchase');

INSERT INTO PURCHASE_DETAILS (purchase_detail_id, purchase_id, part_id, quantity, unit_cost)
VALUES (1, 1, 1, 10, 6000);

INSERT INTO SALES (sale_id, sale_date, customer_name, payment_method, sale_status)
VALUES (1, DATE '2026-12-02', 'Demo Customer', 'CASH', 'COMPLETED');

INSERT INTO SALE_DETAILS (sale_detail_id, sale_id, part_id, quantity, unit_price)
VALUES (1, 1, 1, 2, 8500);

INSERT INTO INVENTORY_MOVEMENTS
    (movement_id, part_id, movement_type, quantity_change, reference_note)
VALUES (1, 1, 'OPENING', 20, 'Synthetic opening balance');

INSERT INTO INVENTORY_MOVEMENTS
    (movement_id, part_id, movement_type, quantity_change, reference_note)
VALUES (2, 1, 'PURCHASE', 10, 'Synthetic purchase receipt');

INSERT INTO INVENTORY_MOVEMENTS
    (movement_id, part_id, movement_type, quantity_change, reference_note)
VALUES (3, 1, 'SALE', -2, 'Synthetic demonstration sale');

COMMIT;
