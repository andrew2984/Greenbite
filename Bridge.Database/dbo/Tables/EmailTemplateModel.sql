CREATE TABLE [dbo].[EmailTemplateModel] (
    [EmailTemplateModelId] INT            IDENTITY (1, 1) NOT NULL,
    [TemplateName]         NVARCHAR (500) NOT NULL,
    [Subject]              NVARCHAR (500) NOT NULL,
    [Content]              NVARCHAR (MAX) NOT NULL,
    [Type]                 NVARCHAR (500) NOT NULL,
    CONSTRAINT [PK_EmailTemplateModel] PRIMARY KEY CLUSTERED ([EmailTemplateModelId] ASC)
);



