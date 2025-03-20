CREATE TABLE [dbo].[Logger] (
    [LoggerItemId]   INT           IDENTITY (1, 1) NOT NULL,
    [CMSNumber]      NVARCHAR (50) NULL,
    [DateApproved]   DATETIME      NULL,
    [TENumber]       INT           NOT NULL,
    [ScheduleItemId] INT           NOT NULL,
    [UserId]         INT           NOT NULL
);

