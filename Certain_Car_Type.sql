SELECT 
    d.Name AS dealership_name,
    v.Year,
    v.Odometer,
    v.Make,
    v.Model,
    v.Color,
    v.Price
FROM vehicles v 
JOIN inventory i 
    ON v.VIN = i.VIN
JOIN dealerships d 
    ON d.Dealership_id = i.Dealership_id
    WHERE v.VIN IN ('USA123', 'USA789');
    
   
    