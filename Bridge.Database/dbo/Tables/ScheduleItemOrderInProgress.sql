CREATE TABLE [dbo].[ScheduleItemOrderInProgress] (
    [ScheduleItemPendingQuoteId] INT IDENTITY (1, 1) NOT NULL,
    [ScheduleItemId]             INT NOT NULL,
    [OrderInProgressId]          INT NOT NULL,
    CONSTRAINT [PK_ScheduleItemPendingQuote] PRIMARY KEY CLUSTERED ([ScheduleItemPendingQuoteId] ASC)
);

