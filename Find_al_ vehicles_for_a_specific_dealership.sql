-- Find all vehicles for a specific dealership

SELECT*
FROM dealerships;

SELECT*
FROM vehicles;

SELECT*
FROM inventory;

SELECT d.Name, v.Year,v.Odometer,v.Make,v.Model,v.Color,v.Price
FROM vehicles v 
JOIN inventory i 
ON (v.VIN = i.VIN)
JOIN dealerships d 
ON (d.Dealership_id = i.Dealership_id)
GROUP BY d.Name, v.Year,v.Odometer,v.Make,v.Model,v.Color,v.Price;
