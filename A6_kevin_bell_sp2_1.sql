CREATE PROCEDURE ExpediteDelivery @customerId nvarchar(5)
AS
BEGIN
    -- Refuse expedite delivery for orders within 10 days of delivery
    SELECT OrderID, CustomerID, OrderDate, RequiredDate
    FROM Orders
    WHERE CustomerID = @customerId AND DATEDIFF(day, OrderDate, RequiredDate) < 10

    -- Expedite delivery for orders more than 10 days to deliver
    UPDATE Orders
    SET RequiredDate = DATEADD(day, -7, RequiredDate), Freight = Freight * 2
    WHERE CustomerID = @customerId AND DATEDIFF(day, OrderDate, RequiredDate) > 10
END
GO
EXEC ExpediteDelivery 'ALFKI'
