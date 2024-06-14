-- Kelvin Rajbhandari & Jackson Kettel
-- E-Commerce Implementation, AD350 w/ Eric Lloyd

-- Creating a ECOMMERCE Database and using it.
CREATE DATABASE ECOMMERCE;
USE ECOMMERCE;

-- Creating needed tables with their respective data fields and relationships.
CREATE TABLE PERSON (
    PersonID INT	UNIQUE	PRIMARY KEY,
    Name VARCHAR(255),
    Address VARCHAR(255)
);
CREATE TABLE USER (
    UserID INT	UNIQUE	PRIMARY KEY,
    SignedUp DATE,
    Email VARCHAR(255)	NULL,
    PersonID INT	NOT NULL,
    LastPurchased DATE NULL,
    FOREIGN KEY (PersonID) REFERENCES Person(PersonID)
		ON DELETE CASCADE
        ON UPDATE CASCADE
);
CREATE TABLE REVIEW (
    ReviewID INT	UNIQUE	PRIMARY KEY,
    UserID	INT	NOT NULL,
    Message VARCHAR(500)	NOT NULL,
    Date DATE,
    FOREIGN KEY (UserID) REFERENCES User(UserID)
		ON UPDATE CASCADE
		ON DELETE CASCADE
);
CREATE TABLE MANAGER (
    ManagerID INT	UNIQUE	PRIMARY KEY,
    ManagerOf VARCHAR(255)	NOT NULL,
    HireDate DATE	NOT NULL,
    PersonID INT	NOT NULL,
    FOREIGN KEY (PersonID) REFERENCES PERSON(PersonID)
		ON DELETE CASCADE
        ON UPDATE CASCADE
);
CREATE TABLE WAREHOUSE (
    WarehouseID INT	UNIQUE	PRIMARY KEY,
    WarehouseName VARCHAR(255) UNIQUE	NOT NULL,
    ManagerID INT,
    Address VARCHAR(255) UNIQUE	NOT NULL,
    City VARCHAR(255)	UNIQUE	NOT NULL,
    State VARCHAR(255)	UNIQUE	NOT NULL,
    FOREIGN KEY (ManagerID) REFERENCES Manager(ManagerID)
		ON DELETE SET NULL
        ON UPDATE CASCADE
);
CREATE TABLE PRODUCT (
    ProductID INT	UNIQUE	PRIMARY KEY,
    ProductName VARCHAR(255) UNIQUE	NOT NULL,
    BuyingPrice DECIMAL(10, 2),
    SellingPrice DECIMAL(10, 2)
);
CREATE TABLE INVENTORY (
    ProductID INT	NOT NULL,
    WarehouseID INT	NOT NULL,
    CurrentQty INT DEFAULT 0,
    UNIQUE (ProductID, WarehouseID),
    PRIMARY KEY (ProductID, WarehouseID),
    FOREIGN KEY (ProductID) REFERENCES Product(ProductID)
		ON DELETE NO ACTION
        ON UPDATE CASCADE,
    FOREIGN KEY (WarehouseID) REFERENCES Warehouse(WarehouseID)
		ON DELETE NO ACTION
        ON UPDATE CASCADE
);
CREATE TABLE TRANSACTION (
    TransactionID INT	UNIQUE	PRIMARY KEY,
    ProductID INT	NOT NULL,
    UserID INT	NOT NULL,
    Total DECIMAL(10, 2)	NOT NULL,
    Date DATE	NOT NULL,
    UNIQUE (TransactionID, ProductID),
    FOREIGN KEY (ProductID) REFERENCES Product(ProductID)
		ON DELETE NO ACTION
        ON UPDATE CASCADE,
    FOREIGN KEY (UserID) REFERENCES User(UserID)
		ON DELETE NO ACTION
        ON UPDATE CASCADE
);

-- Populating the tables
INSERT INTO PERSON (PersonID, Name, Address) VALUES
(1, 'Kelvin Rajbhandari', '123 Main St'),
(2, 'Jackson Kettel', '456 Oak St'),
(3, 'Tamara Slone', '789 Pine St'),
(4, 'Ken Cage', '101 Maple St'),
(5, 'Joe Wigdor', '202 Elm St'),
(6, 'Rojee Koju', '303 Cedar St'),
(7, 'Rory Hackney', '404 Birch St'),
(8, 'Edale Miguel', '505 Walnut St'),
(9, 'Robin Bantingan', '606 Chestnut St'),
(10, 'Nguyen Giang', '707 Spruce St'),
(11, 'Daniel Cormier', '808 Sycamore St'),
(12, 'Islam Machakhev', '909 Cypress St'),
(13, 'Khabib Nurmagomedov', '1010 Redwood St'),
(14, 'Dana White', '1111 Sequoia St'),
(15, 'Dustin Poirier', '1212 Hickory St'),
(16, 'Justin Gaethje', '1313 Ash St'),
(17, 'Jon Jones', '1414 Magnolia St'),
(18, 'Kelvin Gastelum', '1515 Beech St'),
(19, 'Mark Hunt', '1616 Aspen St'),
(20, 'Stone Cold Steve Austin', '1717 Willow St');

INSERT INTO USER (UserID, SignedUp, Email, PersonID) VALUES
(1, '2023-01-01', 'Kelvin.Rajbhandari@seattlecolleges.edu', 1),
(2, '2023-01-02', 'Jackson.Kettel@seattlecolleges.edu', 2),
(3, '2023-01-03', 'Tamara.Slone@seattlecolleges.edu', 3),
(4, '2023-01-04', 'Ken.Cage@seattlecolleges.edu', 4),
(5, '2023-01-05', 'Joe.Wigdor@seattlecolleges.edu', 5),
(6, '2023-01-06', 'Rojee.Koju@seattlecolleges.edu', 6),
(7, '2023-01-07', 'Rory.Hackney@seattlecolleges.edu', 7),
(8, '2023-01-08', 'Edale.Miguel@seattlecolleges.edu', 8),
(9, '2023-01-09', 'Robin.Bantigan@seattlecolleges.edu', 9),
(10, '2023-01-10', 'Nguyen.Giang@seattlecolleges.edu', 10);

INSERT INTO REVIEW (ReviewID, UserID, Message, Date) VALUES
(1, 1, 'Great service!', '2023-02-01'),
(2, 2, 'Very satisfied', '2023-02-02'),
(3, 3, 'Will buy again', '2023-02-03'),
(4, 4, 'Not bad', '2023-02-04'),
(5, 5, 'Could be better', '2023-02-05'),
(6, 6, 'Excellent quality', '2023-02-06'),
(7, 7, 'Fast shipping', '2023-02-07'),
(8, 8, 'Highly recommend', '2023-02-08'),
(9, 9, 'Good value for money', '2023-02-09'),
(10, 10, 'Average experience', '2023-02-10');

INSERT INTO MANAGER (ManagerID, ManagerOf, HireDate, PersonID) VALUES
(1, 'Central Warehouse', '2023-01-15', 1),
(2, 'North Warehouse', '2023-01-16', 2),
(3, 'South Warehouse', '2023-01-17', 3),
(4, 'East Warehouse', '2023-01-20', 6),
(5, 'West Warehouse', '2023-01-21', 7);

INSERT INTO WAREHOUSE (WarehouseID, WarehouseName, ManagerID, Address, City, State) VALUES
(1, 'Central Warehouse', 1, '123 Warehouse Rd', 'Metropolis', 'NY'),
(2, 'East Warehouse', 4, '456 Distribution St', 'Gotham', 'NJ'),
(3, 'West Warehouse', 5, '789 Storage Ave', 'Star City', 'CA'),
(4, 'North Warehouse', 2, '101 Logistics Ln', 'Central City', 'OH'),
(5, 'South Warehouse', 3, '202 Supply Blvd', 'Coast City', 'FL');

INSERT INTO PRODUCT (ProductID, ProductName, BuyingPrice, SellingPrice) VALUES
(1, 'IPhone Z', 565.00, 1500.00),
(2, 'Galaxy S Turbo', 700.00, 2000.00),
(3, 'Bowflex Elliptical', 438.00, 999.00),
(4, 'MacBook', 222.00, 799.00),
(5, 'Gucci Handbag', 10.00, 555.00),
(6, 'Gucci Earrings', 6.00, 659.00),
(7, 'Nike Cleats', 15.00, 125.00),
(8, 'Adidas Jumper', 8.00, 85.00),
(9, 'Smoothest pen in the world', 9.00, 999.00),
(10, 'Pineapple Juice', 1.00, 10.00),
(11, 'Ancient Mug', 0.05, 555),
(12, 'Dinosaur Bone', 0.55, 1000),
(13, 'Cat Femur', 5.00, 40.00),
(14, 'Gaming Chair', 100.00, 250.00),
(15, '4K Monitor', 150.00, 400.00),
(16, 'Wireless Mouse', 20.00, 50.00),
(17, 'Mechanical Keyboard', 30.00, 100.00),
(18, 'Bluetooth Speaker', 25.00, 75.00),
(19, 'Smart Watch', 60.00, 150.00),
(20, 'Drone', 120.00, 300.00),
(21, 'VR Headset', 200.00, 500.00),
(22, 'Electric Scooter', 250.00, 600.00),
(23, 'Fitness Tracker', 40.00, 100.00),
(24, 'Portable Projector', 80.00, 200.00),
(25, 'Noise Cancelling Headphones', 90.00, 250.00),
(26, 'Smart Thermostat', 70.00, 180.00),
(27, 'Smart Doorbell', 60.00, 150.00),
(28, 'Robot Vacuum', 150.00, 400.00),
(29, 'Instant Pot', 50.00, 120.00),
(30, 'Air Fryer', 60.00, 150.00);

INSERT INTO INVENTORY (ProductID, WarehouseID, CurrentQty) VALUES
(1, 1, 3),
(2, 1, 4),
(3, 2, 5),
(4, 2, 10),
(5, 3, 11),
(6, 3, 20),
(7, 4, 300),
(8, 4, 400),
(9, 5, 1),
(10, 5, 5),
(11, 1, 7),
(12, 1, 8),
(13, 1, 15),
(14, 2, 20),
(15, 4, 30),
(16, 5, 35),
(17, 4, 50),
(18, 4, 60),
(19, 3, 70),
(20, 3, 80),
(21, 1, 25),
(22, 2, 10),
(23, 3, 15),
(24, 4, 20),
(25, 5, 25),
(26, 4, 30),
(27, 4, 35),
(28, 5, 40),
(29, 3, 45),
(30, 1, 50);

INSERT INTO TRANSACTION (TransactionID, ProductID, UserID, Total, Date) VALUES
(1, 1, 1, 1500.00, '2024-01-01'),
(2, 2, 2, 6000.00, '2024-01-02'),
(3, 3, 3, 2997.00, '2024-01-03'),
(4, 4, 4, 5593.00, '2024-01-04'),
(5, 5, 5, 3885.00, '2024-01-05'),
(6, 6, 6, 7249.00, '2024-01-06'),
(7, 7, 7, 12625.00, '2024-01-07'),
(8, 8, 8, 17085.00, '2024-01-08'),
(9, 9, 9, 999.00, '2024-01-09'),
(10, 21, 10, 6500.00, '2024-01-10'),
(11, 27, 1, 3300.00, '2024-01-11'),
(12, 16, 1, 350.00, '2024-01-11'),
(13, 25, 1, 500.00, '2024-01-11'),
(14, 25, 6, 750.00, '2024-01-12'),
(15, 25, 10, 250.00, '2024-01-12'),
(16, 11, 7, 2220.00, '2024-01-12'),
(17, 5, 2, 555.00, '2024-01-12'),
(18, 1, 2, 1500.00, '2024-01-12'),
(19, 15, 1, 2000.00, '2024-01-16'),
(20, 20, 1, 3000.00, '2024-01-16');