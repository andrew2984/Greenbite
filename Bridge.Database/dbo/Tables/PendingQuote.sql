CREATE TABLE [dbo].[PendingQuote] (
    [PendingQuoteId] INT             IDENTITY (1, 1) NOT NULL,
    [QuotePrice]     MONEY           NULL,
    [QuoteEmail]     VARBINARY (MAX) NULL,
    [QuoteFileName]  NVARCHAR (MAX)  NULL,
    [DateSent]       DATETIME        NOT NULL,
    [TestHouseId]    INT             NOT NULL,
    [IsDeleted]      BIT             CONSTRAINT [DF_PendingQuote_IsDeleted] DEFAULT ((0)) NOT NULL,
    CONSTRAINT [PK_PendingQuote] PRIMARY KEY CLUSTERED ([PendingQuoteId] ASC)
);



