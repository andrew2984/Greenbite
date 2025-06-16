




-- =============================================
-- Author:		<Author,,Name>
-- Create date: <Create Date,,>
-- Description:	<Description,,>
-- =============================================
CREATE PROCEDURE [dbo].[EmailTemplateModel_Update]
	-- Add the parameters for the stored procedure here
	@EmailTemplateModelId int,
	@TemplateName nvarchar(500),
	@Subject nvarchar(500),
	@Content nvarchar(MAX),
	@Type nvarchar(500),
	@Attachments EmailAttachmentTable READONLY
AS
BEGIN
	-- SET NOCOUNT ON added to prevent extra result sets from
	-- interfering with SELECT statements.
	SET NOCOUNT ON;

    -- Insert statements for procedure here
	UPDATE [dbo].[EmailTemplateModel]
	SET [TemplateName] = @TemplateName,
		[Subject] = @Subject,
		[Content] = @Content,
		[Type] = @Type
	WHERE [EmailTemplateModelId] = @EmailTemplateModelId

	DELETE FROM [dbo].[EmailAttachment]
	WHERE [EmailTemplateModelId] = @EmailTemplateModelId AND [EmailAttachmentId] NOT IN (SELECT [EmailAttachmentId] FROM @Attachments)

	INSERT INTO [dbo].[EmailAttachment] ([Filename], [BinaryContent], [EmailTemplateModelId])
	SELECT a.[Filename], a.[BinaryContent], @EmailTemplateModelId FROM @Attachments a
	WHERE [EmailAttachmentId] NOT IN (SELECT [EmailAttachmentId] FROM [dbo].[EmailAttachment])

END