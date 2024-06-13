USE ECOMMERCE;

DELIMITER //

CREATE PROCEDURE CreateNewProduct(IN name VARCHAR(50), IN buyPrice DECIMAL(10,2), IN sellPrice DECIMAL(10,2))
BEGIN
	INSERT INTO PRODUCT(ProductName, BuyingPrice, SellingPrice)
    VALUES(name, buyPrice, sellPrice);
END	//

DELIMITER //