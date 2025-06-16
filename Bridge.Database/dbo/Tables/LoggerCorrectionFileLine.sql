CREATE TABLE [dbo].[LoggerCorrectionFileLine] (
    [LoggerCorrectionFileLineId] INT            IDENTITY (1, 1) NOT NULL,
    [CorrectionFile]             NVARCHAR (500) NOT NULL,
    [FileName]                   NVARCHAR (500) NOT NULL,
    [LoggerDiaryItemId]          INT            NOT NULL,
    CONSTRAINT [PK_LoggerCorrectionFileLine] PRIMARY KEY CLUSTERED ([LoggerCorrectionFileLineId] ASC)
);



