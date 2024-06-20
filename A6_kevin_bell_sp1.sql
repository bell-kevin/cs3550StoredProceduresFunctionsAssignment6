CREATE PROCEDURE UpdateDiscount @categoryName nvarchar(15)
AS
BEGIN
    UPDATE [Order Details]
    SET Discount = CASE 
        WHEN UnitPrice * Quantity < 50 THEN Discount + 0.05
        WHEN UnitPrice * Quantity >= 50 AND UnitPrice * Quantity < 100 THEN Discount + 0.10
        WHEN UnitPrice * Quantity > 100 THEN Discount + 0.15
        ELSE Discount
    END
    FROM [Order Details] od
    INNER JOIN Products p ON od.ProductID = p.ProductID
    INNER JOIN Categories c ON p.CategoryID = c.CategoryID
    WHERE c.CategoryName = @categoryName
END
GO
EXEC UpdateDiscount 'Beverages'
