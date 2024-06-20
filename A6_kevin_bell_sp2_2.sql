CREATE PROCEDURE ExpediteSpecificOrder @orderId int
AS
BEGIN
    DECLARE @shipDate datetime
    SELECT @shipDate = RequiredDate 
    FROM Orders 
    WHERE OrderID = @orderId AND DATEDIFF(day, OrderDate, RequiredDate) > 10

    IF @shipDate IS NOT NULL
    BEGIN
        UPDATE Orders
        SET RequiredDate = DATEADD(day, -7, RequiredDate), Freight = Freight * 2
        WHERE OrderID = @orderId
        SELECT RequiredDate AS NewExpediteDate
        FROM Orders
        WHERE OrderID = @orderId
    END
    ELSE
    BEGIN
        SELECT RequiredDate AS CurrentShippingDate
        FROM Orders
        WHERE OrderID = @orderId
    END
END
GO
EXEC ExpediteSpecificOrder 10248
