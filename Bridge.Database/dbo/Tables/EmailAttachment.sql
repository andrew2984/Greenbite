CREATE TABLE [dbo].[EmailAttachment] (
    [EmailAttachmentId]    INT             IDENTITY (1, 1) NOT NULL,
    [Filename]             NVARCHAR (500)  NOT NULL,
    [BinaryContent]        VARBINARY (MAX) NOT NULL,
    [EmailTemplateModelId] INT             NOT NULL
);

