CREATE TYPE [dbo].[LoggerDiaryLineItemTable] AS TABLE (
    [Date]              DATE           NOT NULL,
    [LineContent]       NVARCHAR (200) NOT NULL,
    [LoggerDiaryItemId] INT            NULL);

