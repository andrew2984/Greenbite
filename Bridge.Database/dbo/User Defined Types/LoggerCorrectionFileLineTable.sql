CREATE TYPE [dbo].[LoggerCorrectionFileLineTable] AS TABLE (
    [CorrectionFile]    NVARCHAR (500) NOT NULL,
    [FileName]          NVARCHAR (500) NOT NULL,
    [LoggerDiaryItemId] INT            NOT NULL);

