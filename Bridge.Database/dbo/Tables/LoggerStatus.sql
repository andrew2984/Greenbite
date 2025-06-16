CREATE TABLE [dbo].[LoggerStatus] (
    [LoggerStatusId]   INT            IDENTITY (1, 1) NOT NULL,
    [LoggerStatusName] NVARCHAR (200) NOT NULL,
    [LoggerStatusRGB]  NVARCHAR (50)  NOT NULL,
    CONSTRAINT [PK_LoggerStatus] PRIMARY KEY CLUSTERED ([LoggerStatusId] ASC)
);

