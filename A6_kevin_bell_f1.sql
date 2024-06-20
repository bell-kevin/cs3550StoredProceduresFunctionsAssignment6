CREATE FUNCTION EmployeeCountByRegion (@region nvarchar(15))
RETURNS INT
AS
BEGIN
    DECLARE @count INT
    SELECT @count = COUNT(*) 
    FROM Employees 
    WHERE Region = @region
    RETURN @count
END
GO
SELECT dbo.EmployeeCountByRegion('Eastern')

-- 0
