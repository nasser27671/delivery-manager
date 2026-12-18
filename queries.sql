SELECT * FROM deliveries;
SELECT * FROM deliveries
WHERE status='pending';

SELECT * FROM deliveries
WHERE amount > 500;

SELECT * FROM deliveries
WHERE delivery_date >= '2025-01-01' AND delivery_date <= '2026-12-31';

SELECT * FROM deliveries
WHERE courier_id = 1;

SELECT * FROM couriers
WHERE description='Professional Driver';

SELECT * FROM deliveries
ORDER BY amount ASC;

SELECT * FROM deliveries
ORDER BY amount DESC;

SELECT * FROM deliveries
ORDER BY amount DESC
LIMIT 5;


SELECT SUM(amount)
AS total_des_livraisons
FROM deliveries;

SELECT SUM(amount)
AS total_de_somme_livraison_filtrer
FROM deliveries
WHERE 
status='delivered';



SELECT SUM(amount) AS total_de_somme_livraison_filter_2
FROM deliveries
WHERE status='pending';

SELECT COUNT(order_reference) AS total_des_livraisons FROM deliveries;

SELECT AVG(amount) FROM deliveries;

SELECT MAX(amount) FROM deliveries;

SELECT MIN(amount) FROM deliveries;

SELECT SUM(amount)
FROM deliveries
WHERE MONTH(delivery_date) = 12
AND YEAR(delivery_date) = 2026;

SELECT * FROM deliveries
ORDER BY id DESC
LIMIT 10;