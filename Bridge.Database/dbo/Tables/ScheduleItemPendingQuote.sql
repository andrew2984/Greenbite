CREATE TABLE [dbo].[ScheduleItemPendingQuote] (
    [ScheduleItemPendingQuoteId] INT IDENTITY (1, 1) NOT NULL,
    [ScheduleItemId]             INT NOT NULL,
    [PendingQuoteId]             INT NOT NULL,
    CONSTRAINT [PK_ScheduleItemPendingQuote] PRIMARY KEY CLUSTERED ([ScheduleItemPendingQuoteId] ASC)
);

