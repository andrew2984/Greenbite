CREATE TYPE [dbo].[EmailAttachmentTable] AS TABLE (
    [EmailAttachmentId]    INT             NULL,
    [Filename]             NVARCHAR (500)  NOT NULL,
    [BinaryContent]        VARBINARY (MAX) NOT NULL,
    [EmailTemplateModelId] INT             NOT NULL);



