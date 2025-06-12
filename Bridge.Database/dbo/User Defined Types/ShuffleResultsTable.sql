CREATE TYPE [dbo].[ShuffleResultsTable] AS TABLE (
    [ScheduleItemId]  INT        NOT NULL,
    [UserId]          INT        NOT NULL,
    [StartDate]       DATE       NOT NULL,
    [ExpectedEndDate] DATE       NOT NULL,
    [StartHour]       FLOAT (53) NOT NULL,
    [ExpectedEndHour] FLOAT (53) NOT NULL,
    [Duration]        FLOAT (53) NOT NULL);

