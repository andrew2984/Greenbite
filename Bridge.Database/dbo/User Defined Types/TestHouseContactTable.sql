CREATE TYPE [dbo].[TestHouseContactTable] AS TABLE (
    [TestHouseId]  INT            NOT NULL,
    [EmailAddress] NVARCHAR (250) NOT NULL,
    [FirstName]    NVARCHAR (50)  NULL,
    [LastName]     NVARCHAR (50)  NULL);

