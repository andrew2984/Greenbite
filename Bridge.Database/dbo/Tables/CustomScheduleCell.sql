CREATE TABLE [dbo].[CustomScheduleCell] (
    [CustomScheduleCellId]   INT           IDENTITY (1, 1) NOT NULL,
    [CustomScheduleCellName] NVARCHAR (50) NULL,
    [DefaultDuration]        FLOAT (53)    NOT NULL,
    [CellRGB]                NVARCHAR (50) NOT NULL,
    CONSTRAINT [PK_CustomScheduleCell] PRIMARY KEY CLUSTERED ([CustomScheduleCellId] ASC)
);

