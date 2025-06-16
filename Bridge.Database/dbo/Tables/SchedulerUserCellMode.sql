CREATE TABLE [dbo].[SchedulerUserCellMode] (
    [SchedulerUserCellModeId] INT            IDENTITY (1, 1) NOT NULL,
    [UserId]                  INT            NOT NULL,
    [CellDisplayMode]         NVARCHAR (100) NOT NULL,
    CONSTRAINT [PK_SchedulerUserCellMode] PRIMARY KEY CLUSTERED ([SchedulerUserCellModeId] ASC)
);

