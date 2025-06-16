CREATE TABLE [dbo].[WorkPattern] (
    [WorkPatternId]  INT        IDENTITY (1, 1) NOT NULL,
    [MondayHours]    FLOAT (53) NOT NULL,
    [TuesdayHours]   FLOAT (53) NOT NULL,
    [WednesdayHours] FLOAT (53) NOT NULL,
    [ThursdayHours]  FLOAT (53) NOT NULL,
    [FridayHours]    FLOAT (53) NOT NULL,
    [SaturdayHours]  FLOAT (53) NOT NULL,
    [SundayHours]    FLOAT (53) NOT NULL,
    [StartDate]      DATE       NOT NULL,
    [EndDate]        DATE       NULL,
    [IsOvertime]     BIT        CONSTRAINT [DF_WorkPattern_IsOvertime] DEFAULT ((0)) NOT NULL,
    [UserId]         INT        NOT NULL,
    CONSTRAINT [PK_WorkPattern] PRIMARY KEY CLUSTERED ([WorkPatternId] ASC)
);



