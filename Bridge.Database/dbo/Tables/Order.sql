CREATE TABLE [dbo].[Order] (
    [OrderItemId]  INT      IDENTITY (1, 1) NOT NULL,
    [DateSent]     DATETIME NOT NULL,
    [DepartmentId] INT      NULL,
    [Price]        MONEY    NOT NULL,
    [TestHouseId]  INT      NOT NULL
);

