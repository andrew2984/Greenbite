CREATE TABLE [dbo].[LoggerDiaryItem] (
    [LoggerDiaryItemId] INT            IDENTITY (1, 1) NOT NULL,
    [ReportNumber]      NVARCHAR (50)  NULL,
    [ReportNumberFull]  NVARCHAR (50)  NULL,
    [Temperature]       FLOAT (53)     NOT NULL,
    [Humidity]          FLOAT (53)     NOT NULL,
    [Voltage]           FLOAT (53)     NOT NULL,
    [WarmUpTime]        FLOAT (53)     NOT NULL,
    [LoggerItemId]      INT            NOT NULL,
    [UserId]            INT            NOT NULL,
    [TENumber]          INT            CONSTRAINT [DF_LoggerDiaryItem_TENumber] DEFAULT ((1)) NOT NULL,
    [Description]       NVARCHAR (500) NULL,
    [Model]             NVARCHAR (500) NULL,
    [CMSNumber]         NVARCHAR (500) NULL,
    [SerialNumber]      NVARCHAR (500) NULL,
    [Customer]          NVARCHAR (500) NULL,
    CONSTRAINT [PK_LoggerDiaryItem] PRIMARY KEY CLUSTERED ([LoggerDiaryItemId] ASC)
);



