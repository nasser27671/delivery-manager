USE delivery_services;

INSERT INTO couriers (name, phone, vehicle_type, description)
VALUES
('Ahmed Amrani', '0612345678', 'motorcycle', 'Experienced delivery courier'),
('Youssef Karim', '0623456789', 'car', 'Experienced driver'),
('Sara Benali', '0634567890', 'motorcycle', 'Fast delivery courier'),
('Omar Haddad', '0645678901', 'car', 'City delivery driver'),
('Salma Idrissi', '0656789012', 'motorcycle', 'Reliable courier'),
('Mehdi Alaoui', '0667890123', 'car', 'Professional driver');

INSERT INTO deliveries (order_reference, description, amount, status, delivery_date, courier_id)
VALUES
('ORD-001', 'clavier', 250.00, 'delivered', '2026-09-08', 1),
('ORD-002', 'souris', 150.00, 'pending', '2026-10-20', 1),
('ORD-003', 'mic', 350.00, 'pending', '2023-08-10', 2),
('ORD-004', 'monitor', 1800.00, 'delivered', '2025-07-10', 1),
('ORD-005', 'mousepad', 50.00, 'delivered', '2026-12-15', 1),
('ORD-006', 'gpu', 4500.00, 'pending', '2026-10-12', 3),
('ORD-008', 'cpu', 2500.00, 'pending', '2026-07-10', 3),
('ORD-009', 'RAM', 650.00, 'delivered', '2026-01-15', 4),
('ORD-010', 'SSD', 850.00, 'pending', '2026-02-20', 5),
('ORD-011', 'HDD', 450.00, 'delivered', '2025-08-10', 1),
('ORD-012', 'WEBCAM', 300.00, 'delivered', '2024-09-10', 3),
('ORD-013', 'PSU', 750.00, 'delivered', '2023-10-20', 1),
('ORD-014', 'PRINTER', 2200.00, 'delivered', '2024-04-02', 1),
('ORD-015', 'ROUTER', 400.00, 'delivered', '2026-09-10', 1),
('ORD-016', 'SPEAKER', 10.00, 'delivered', '2026-05-20', 1),
('ORD-017', 'GAMING CLAVIER', 650.00, 'delivered', '2026-01-10', 1),
('ORD-018', 'GAMING SOURIS', 350.00, 'pending', '2026-02-15', 2),
('ORD-019', 'GAMING MONITOR', 2800.00, 'delivered', '2026-03-20', 3),
('ORD-020', 'USB CABLE', 50.00, 'delivered', '2026-04-12', 4),
('ORD-021', 'LAPTOP', 6500.00, 'pending', '2026-05-18', 5),
('ORD-022', 'GAMING HEADSET', 450.00, 'delivered', '2026-06-22', 2),
('ORD-023', 'MOTHERBOARD', 1500.00, 'pending', '2026-07-08', 3),
('ORD-024', 'SSD 1TB', 950.00, 'delivered', '2026-08-14', 4),
('ORD-025', 'USB HUB', 120.00, 'delivered', '2026-09-05', 5),
('ORD-026', 'GAMING CHAIR', 1900.00, 'pending', '2026-10-10', 1),
('ORD-027', 'RAM 32GB', 1100.00, 'delivered', '2026-11-15', 2),
('ORD-028', 'HDMI CABLE', 80.00, 'pending', '2026-12-20', 4),
('ORD-029', 'GAMING PC', 8500.00, 'delivered', '2026-11-25', 3),
('ORD-030', 'WIRELESS SOURIS', 200.00, 'pending', '2026-12-22', 5),
('ORD-031', 'EXTERNAL HDD', 750.00, 'delivered', '2026-12-10', 2),
('ORD-032', 'GAMING MOUSEPAD', 150.00, 'pending', '2026-12-25', 4);

SELECT * FROM couriers;
SELECT * FROM deliveries;

UPDATE couriers
SET description = NULL
WHERE id IN (4, 5);

UPDATE deliveries SET description = 'CLAVIER' WHERE id = 1;
UPDATE deliveries SET description = 'SOURIS' WHERE id = 2;
UPDATE deliveries SET description = 'MIC' WHERE id = 3;
UPDATE deliveries SET description = 'MONITOR' WHERE id = 4;
UPDATE deliveries SET description = 'MOUSEPAD' WHERE id = 5;

SELECT * FROM deliveries WHERE id = 6;

UPDATE deliveries
SET description = 'GPU', status = 'delivered'
WHERE id = 6;

SELECT * FROM deliveries WHERE id = 6;

UPDATE deliveries
SET description = 'CPU', status = 'delivered'
WHERE id = 7;

SELECT * FROM deliveries WHERE id = 15;

DELETE FROM deliveries WHERE id = 15;

SELECT * FROM deliveries WHERE id = 15;

SELECT * FROM couriers;
SELECT * FROM deliveries;

SELECT COUNT(*) FROM couriers;
SELECT COUNT(*) FROM deliveries;