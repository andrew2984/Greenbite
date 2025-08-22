CREATE TABLE [dbo].[OrderInProgress] (
    [OrderInProgressId]     INT             IDENTITY (1, 1) NOT NULL,
    [QuotePrice]            MONEY           NULL,
    [QuoteFile]             VARBINARY (MAX) NULL,
    [QuoteFileName]         NVARCHAR (250)  NULL,
    [PurchaseOrderFile]     VARBINARY (MAX) NULL,
    [PurchaseOrderFileName] NVARCHAR (250)  NULL,
    [DateStarted]           DATETIME        CONSTRAINT [DF_PendingQuote_DateStarted] DEFAULT ('2001-01-01 00:00:00.000') NOT NULL,
    [DateSent]              DATETIME        NULL,
    [TestHouseId]           INT             NULL,
    [ProgressStatus]        INT             CONSTRAINT [DF_PendingQuote_ProgressStatus] DEFAULT ((1)) NOT NULL,
    [IsDeleted]             BIT             CONSTRAINT [DF_PendingQuote_IsDeleted] DEFAULT ((0)) NOT NULL,
    CONSTRAINT [PK_PendingQuote] PRIMARY KEY CLUSTERED ([OrderInProgressId] ASC)
);

