CREATE DATABASE CarDealership;
-- DROP DATABASE cardealership;
USE CarDealership;

CREATE TABLE dealerships (
    Dealership_id INT AUTO_INCREMENT PRIMARY KEY,
    Name VARCHAR(50) NOT NULL,
    Address VARCHAR(100),
    Phone VARCHAR(20)
);

CREATE TABLE vehicles (
    VIN VARCHAR(20) PRIMARY KEY,
    Year YEAR,
    Odometer INT,
    Make VARCHAR(30),
    Model VARCHAR(30),
    Vehicle_Type VARCHAR(30),
    Color VARCHAR(30),
    Price DECIMAL(10,2),
    Sold BOOLEAN DEFAULT 0
);

CREATE TABLE inventory (
    Dealership_id INT,
    VIN VARCHAR(20),
    FOREIGN KEY (Dealership_id) REFERENCES dealerships(Dealership_id),
    FOREIGN KEY (VIN) REFERENCES vehicles(VIN)
);

CREATE TABLE sales_contracts (
    id INT AUTO_INCREMENT PRIMARY KEY,
    VIN VARCHAR(20),
    Sale_Price DECIMAL(10,2),
    Sale_Date DATE,
    Customer_name VARCHAR(50),
    FOREIGN KEY (VIN) REFERENCES vehicles(VIN)
);



INSERT INTO dealerships (Name,Address,Phone)
VALUES
('Sunshine Motors', '2201 E Fowler Ave, Tampa, FL 33612', '813-555-1212'),
('Cityline Auto Mall', '5300 N Dale Mabry Hwy, Tampa, FL 33614', '813-444-9988'),
('Prime Choice Auto', '8901 W Linebaugh Ave, Tampa, FL 33626', '813-222-7777'),
('Highway Auto Center', '3500 US Hwy 19, Clearwater, FL 33761', '727-555-9090');


-- ('Five Star Auto Sales','109 N Florida Ave','813-444-3344'),
-- ('Matty Auto Sales','10409 N Florida Ave','813-333-3333');




 INSERT INTO vehicles(VIN,Year,Odometer,Make,Model,Vehicle_Type,Color,Price,Sold)
 VALUES
('USA789',2015,'98000','Toyota','Camry','Sedan','Silver','11999',False),
('USA123',2018,'45000','Honda','Accord','Sedan','White','15999',False),
('USA999',2020,'22000','Ford','Mustang','Coupe','Red','28999',False),
('USA555',2017,'60000','BMW','328i','Sedan','Blue','20999',True),
('USA888',2014,'145000','Nissan','Altima','Sedan','Gray','7999',True),
('USA222',2021,'12000','Tesla','Model 3','Electric','White','33999',False),
('USA333',2016,'89000','Chevrolet','Malibu','Sedan','Black','10999',False),
('USA444',2019,'35000','Jeep','Wrangler','SUV','Green','27999',False),
('USA777',2013,'155000','Hyundai','Elantra','Sedan','Red','6999',True);
 
 
 
 
-- ('USA456',2012,'128000','Acura','TL','Sedan','Black','8999',True);



INSERT INTO inventory (dealership_id, VIN)
VALUES
(2,'USA123'),
(2,'USA999'),
(3,'USA555'),
(3,'USA888'),
(4,'USA222'),
(4,'USA333'),
(5,'USA444'),
(5,'USA777');

-- (1, 'USA456');


INSERT INTO sales_contracts(VIN, Sale_Price,Sale_Date,Customer_name)
VALUES
('USA123',15999,'2024-01-15','John Doe'),
('USA999',28999,'2024-02-10','Sarah Miller'),
('USA555',20999,'2024-03-05','Anthony Brown'),
('USA888',7999,'2024-04-12','Jessica Taylor'),
('USA222',33999,'2024-05-20','Michael Johnson'),
('USA333',10999,'2024-06-30','Emily Davis'),
('USA444',27999,'2024-07-18','David Martinez'),
('USA777',6999,'2024-08-09','Laura Wilson');






 











