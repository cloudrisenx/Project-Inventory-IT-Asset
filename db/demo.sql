-- Optional made-up data for trying the app: a fictional property, Grand Pines.
-- Load it into an empty database.
INSERT INTO departments (name, code) VALUES
('IT', 'IT'), ('Front Office', 'FO'), ('Housekeeping', 'HK'), ('Food & Beverage', 'FB');
INSERT INTO categories (name, department_id, code) VALUES
('Laptop', 1, 'LAP'), ('Network', 1, 'NET'), ('Printer', 2, 'PRN'), ('Server', 1, 'SVR'),
('Desktop PC', 2, 'PC'), ('Tablet', 3, 'TAB'), ('POS terminal', 4, 'POS'), ('Receipt printer', 4, 'RCP');
INSERT INTO locations (name, code) VALUES
('Server Room', 'SRV'), ('Lobby', 'LBY'), ('Main Storage', 'STG'), ('Back Office', 'BOF'), ('Restaurant', 'RST'), ('Linen Room', 'LIN');
INSERT INTO suppliers (company_name, contact_person, phone) VALUES
('Example Supplier', 'Demo Contact', NULL), ('Sample Networks', 'Demo Contact', NULL), ('Demo Office Supply', 'Demo Contact', NULL);
INSERT INTO assets (barcode, product_name, model, manufacturer, category_id, location_id, status_id, supplier_id,
                    serial_number, purchase_date, purchase_cost, warranty_info, department_id, qty, age_asset, keterangan, created_at) VALUES
('IT/LAP-T14/STG/2026-01/ORG-001', 'ThinkPad T14', 'T14 Gen 4', 'Lenovo', 1, 3, 1, 1, 'DEMO-0001', '2026-01-15', 18000000, '3 years', 1, 1, 48, 'Spare unit with charger and bag', '2026-01-16 09:10'),
('IT/LAP-T14/STG/2026-01/ORG-002', 'ThinkPad T14', 'T14 Gen 4', 'Lenovo', 1, 3, 2, 1, 'DEMO-0002', '2026-01-15', 18000000, '3 years', 1, 1, 48, 'Used by the IT manager', '2026-01-16 09:10'),
('IT/NET-RB500/SRV/2025-06/ORG-001', 'Core router', 'RB5009', 'MikroTik', 2, 1, 2, 2, 'DEMO-0003', '2025-06-10', 4200000, '1 year', 1, 1, 60, 'Main internet gateway', '2025-06-11 10:25'),
('FO/PRN-L3250/LBY/2025-09/ORG-001', 'Front desk printer', 'L3250', 'Epson', 3, 2, 3, 3, 'DEMO-0004', '2025-09-02', 2600000, '2 years', 2, 1, 36, 'Paper feed jams', '2025-09-02 14:05'),
('IT/SVR-T350/SRV/2025-03/ORG-001', 'File server', 'T350', 'Dell', 4, 1, 2, 1, 'DEMO-0005', '2025-03-18', 42000000, '3 years', 1, 1, 60, 'Backups run every night', '2025-03-19 08:40'),
('IT/NET-CRS32/SRV/2025-06/ORG-001', 'Access switch, 24 ports', 'CRS326', 'MikroTik', 2, 1, 2, 2, 'DEMO-0006', '2025-06-10', 3900000, '1 year', 1, 1, 60, NULL, '2025-06-11 10:32'),
('IT/NET-U6/LBY/2025-08/ORG-001', 'Lobby access point', 'U6 Pro', 'Ubiquiti', 2, 2, 2, 2, 'DEMO-0007', '2025-08-21', 3100000, '1 year', 1, 1, 48, 'Ceiling, next to the entrance', '2025-08-22 11:15'),
('IT/NET-U6/RST/2025-08/ORG-001', 'Restaurant access point', 'U6 Pro', 'Ubiquiti', 2, 5, 4, 2, 'DEMO-0008', '2025-08-21', 3100000, '1 year', 1, 1, 48, 'Sent for a firmware recovery', '2025-08-22 11:18'),
('FO/PC-M70Q/LBY/2025-11/ORG-001', 'Front desk PC', 'M70q Gen 4', 'Lenovo', 5, 2, 2, 1, 'DEMO-0009', '2025-11-05', 9500000, '3 years', 2, 1, 48, NULL, '2025-11-06 13:20'),
('FO/PC-M70Q/LBY/2025-11/ORG-002', 'Front desk PC', 'M70q Gen 4', 'Lenovo', 5, 2, 2, 1, 'DEMO-0010', '2025-11-05', 9500000, '3 years', 2, 1, 48, NULL, '2025-11-06 13:20'),
('FO/PC-M70Q/LBY/2025-11/ORG-003', 'Front desk PC', 'M70q Gen 4', 'Lenovo', 5, 2, 2, 1, 'DEMO-0011', '2025-11-05', 9500000, '3 years', 2, 1, 48, NULL, '2025-11-06 13:20'),
('HK/TAB-A9/LIN/2026-04/ORG-001', 'Room status tablet', 'A9', 'Samsung', 6, 6, 2, 3, 'DEMO-0012', '2026-04-08', 3400000, '1 year', 3, 1, 36, NULL, '2026-04-09 09:45'),
('HK/TAB-A9/LIN/2026-04/ORG-002', 'Room status tablet', 'A9', 'Samsung', 6, 6, 3, 3, 'DEMO-0013', '2026-04-08', 3400000, '1 year', 3, 1, 36, 'Cracked screen', '2026-04-09 09:45'),
('FB/POS-ELO15/RST/2026-07/ORG-001', 'Restaurant POS terminal', 'ELO15 i5', 'Elo', 7, 5, 2, 3, 'DEMO-0014', '2026-07-14', 14500000, '2 years', 4, 1, 60, NULL, '2026-07-15 10:05'),
('FB/RCP-TM/RST/2026-07/ORG-001', 'Kitchen receipt printer', 'TM T82X', 'Epson', 8, 5, 2, 3, 'DEMO-0015', '2026-07-14', 2200000, '2 years', 4, 1, 48, '80 mm paper', '2026-07-15 10:12'),
('FO/PRN-L6270/BOF/2026-10/ORG-001', 'Back office printer', 'L6270', 'Epson', 3, 4, 1, 3, 'DEMO-0016', '2026-10-20', 5400000, '2 years', 2, 1, 48, NULL, '2026-10-21 08:30');
