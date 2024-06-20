CREATE PROCEDURE UpdateDiscount @categoryName nvarchar(15)
AS
BEGIN
    UPDATE od
    SET Discount = CASE 
        WHEN od.UnitPrice * Quantity < 50 THEN Discount + 0.05
        WHEN od.UnitPrice * Quantity >= 50 AND od.UnitPrice * Quantity < 100 THEN Discount + 0.10
        WHEN od.UnitPrice * Quantity > 100 THEN Discount + 0.15
        ELSE Discount
    END
    FROM [Order Details] od
    INNER JOIN Products p ON od.ProductID = p.ProductID
    INNER JOIN Categories c ON p.CategoryID = c.CategoryID
    WHERE c.CategoryName = @categoryName
END
GO
EXEC UpdateDiscount 'Beverages'

--(404 rows affected)

--Completion time: 2024-06-20T11:24:37.9754653-06:00
