CREATE TABLE [dbo].[LoggerDiaryLineItem] (
    [LoggerDiaryLineItemId] INT            IDENTITY (1, 1) NOT NULL,
    [Date]                  DATE           NOT NULL,
    [LineContent]           NVARCHAR (200) NOT NULL,
    [LoggerDiaryItemId]     INT            NULL,
    CONSTRAINT [PK_LoggerDiaryLineItem] PRIMARY KEY CLUSTERED ([LoggerDiaryLineItemId] ASC)
);



