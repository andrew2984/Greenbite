CREATE TABLE [dbo].[Order] (
    [OrderItemId]    INT      IDENTITY (1, 1) NOT NULL,
    [DateSent]       DATETIME NOT NULL,
    [DepartmentId]   INT      NULL,
    [Price]          MONEY    NOT NULL,
    [TestHouseId]    INT      NOT NULL,
    [ScheduleItemId] INT      CONSTRAINT [DF_Order_ScheduleItemId] DEFAULT ((0)) NOT NULL,
    CONSTRAINT [PK_Order] PRIMARY KEY CLUSTERED ([OrderItemId] ASC)
);



