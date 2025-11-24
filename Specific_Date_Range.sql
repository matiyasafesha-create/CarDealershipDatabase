
-- 6 Get all sales information for a specific dealer for a specific date range

SELECT*
FROM inventory;

SELECT*
FROM dealerships;

SELECT*
FROM sales_contracts;

SELECT*
FROM vehicles;


SELECT d.Name, 
s.Sale_Date,
s.Sale_Price,
v.Year,
v.Make,
v.Model,
s.Sale_Date
FROM vehicles v 
JOIN inventory i 
ON (v.VIN = i.VIN)
JOIN dealerships d 
ON (d.Dealership_id = i.Dealership_id) 
JOIN sales_contracts s 
ON (i.VIN = s.VIN)
WHERE Sale_Date BETWEEN '2024-01-01' AND '2024-12-31';
