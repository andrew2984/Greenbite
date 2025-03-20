CREATE TABLE [dbo].[PackingNoteTestEquipment] (
    [PackingNoteTestEquipmentId] INT           IDENTITY (1, 1) NOT NULL,
    [PackingNoteId]              INT           NOT NULL,
    [TENumber]                   NVARCHAR (50) NOT NULL
);

