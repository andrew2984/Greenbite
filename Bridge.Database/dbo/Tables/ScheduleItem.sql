CREATE TABLE [dbo].[ScheduleItem] (
    [ScheduleItemId]    INT           IDENTITY (1, 1) NOT NULL,
    [TENumber]          INT           NULL,
    [UserId]            INT           NULL,
    [StartHour]         FLOAT (53)    NULL,
    [EstimatedDuration] FLOAT (53)    NOT NULL,
    [StartDate]         DATETIME      NULL,
    [CompletionDate]    DATETIME      NULL,
    [RunDate]           DATETIME      NULL,
    [IsSubcontract]     BIT           CONSTRAINT [D_SomeTable_SomeCol] DEFAULT ((0)) NOT NULL,
    [CustomName]        NVARCHAR (50) NULL,
    [CellRGB]           NVARCHAR (50) NULL,
    [ExpectedEndDate]   DATETIME      NULL,
    [ExpectedEndHour]   FLOAT (53)    NULL,
    [SubcontractQuote]  MONEY         NULL,
    [IsLocked]          BIT           CONSTRAINT [DF_ScheduleItem_IsLocked] DEFAULT ((0)) NOT NULL,
    [IsAnnualLeave]     BIT           CONSTRAINT [DF_ScheduleItem_IsAnnualLeave] DEFAULT ((0)) NOT NULL,
    CONSTRAINT [PK_ScheduleItem] PRIMARY KEY CLUSTERED ([ScheduleItemId] ASC)
);







