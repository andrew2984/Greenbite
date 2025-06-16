CREATE TABLE [dbo].[PackingNote] (
    [PackingNoteId]     INT            IDENTITY (1, 1) NOT NULL,
    [SendDate]          DATETIME       NOT NULL,
    [Recipient]         NVARCHAR (200) NOT NULL,
    [PackingNoteNumber] NVARCHAR (50)  NOT NULL,
    [IsBearley]         BIT            NOT NULL,
    CONSTRAINT [PK_PackingNote] PRIMARY KEY CLUSTERED ([PackingNoteId] ASC)
);



