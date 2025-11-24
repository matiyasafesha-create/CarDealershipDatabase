-- Find the dealership where a certain car is located, by VIN

SELECT d.Name, v.Year,v.Odometer,v.Make,v.Model,v.Color,v.Price
FROM vehicles v 
JOIN inventory i 
ON (v.VIN = i.VIN)
JOIN dealerships d 
ON (d.Dealership_id = i.Dealership_id)
WHERE v.VIN = 'USA123';