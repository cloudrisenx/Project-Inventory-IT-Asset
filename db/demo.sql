-- Optional made-up data for trying the app. Load it into an empty database.
INSERT INTO departments (name, code) VALUES ('IT', 'IT'), ('Front Office', 'FO'), ('Housekeeping', 'HK');
INSERT INTO categories (name, department_id, code) VALUES ('Laptop', 1, 'LAP'), ('Network', 1, 'NET'), ('Printer', 2, 'PRN');
INSERT INTO locations (name, code) VALUES ('Server Room', 'SRV'), ('Lobby', 'LBY'), ('Main Storage', 'STG');
INSERT INTO suppliers (company_name, contact_person, phone) VALUES ('Example Supplier', 'Demo Contact', NULL);
INSERT INTO assets (barcode, product_name, model, manufacturer, category_id, location_id, status_id, supplier_id,
                    serial_number, purchase_date, purchase_cost, warranty_info, department_id, qty, age_asset) VALUES
('IT/LAP-T14/STG/2026-01/GPB-001', 'ThinkPad T14', 'T14 Gen 4', 'Lenovo', 1, 3, 1, 1, 'DEMO-0001', '2026-01-15', 18000000, '3 years', 1, 1, 48),
('IT/LAP-T14/STG/2026-01/GPB-002', 'ThinkPad T14', 'T14 Gen 4', 'Lenovo', 1, 3, 2, 1, 'DEMO-0002', '2026-01-15', 18000000, '3 years', 1, 1, 48),
('IT/NET-RB500/SRV/2025-06/GPB-001', 'Core router', 'RB5009', 'MikroTik', 2, 1, 2, 1, 'DEMO-0003', '2025-06-10', 4200000, '1 year', 1, 1, 60),
('FO/PRN-L3250/LBY/2025-09/GPB-001', 'Front desk printer', 'L3250', 'Epson', 3, 2, 3, 1, 'DEMO-0004', '2025-09-02', 2600000, '2 years', 2, 1, 36);
