USE ECOMMERCE;

DELIMITER //

CREATE PROCEDURE ListProducts()
BEGIN
    SELECT
        p.*,
        SUM(i.CurrentQty) AS TotalQty
    FROM
        PRODUCT p
    JOIN
        INVENTORY i
    ON
        p.ProductID = i.ProductID
    GROUP BY
        p.ProductID;
END //

DELIMITER //