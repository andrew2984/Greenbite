



-- =============================================
-- Author:		<Author,,Name>
-- Create date: <Create Date,,>
-- Description:	<Description,,>
-- =============================================
CREATE PROCEDURE [dbo].[EmailTemplateModel_Create]
	-- Add the parameters for the stored procedure here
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
	DECLARE @inserted_id int

	INSERT INTO [dbo].[EmailTemplateModel] ([TemplateName], [Subject], [Content], [Type])
	VALUES (@TemplateName, @Subject, @Content, @Type)

	SET @inserted_id = SCOPE_IDENTITY()

	INSERT INTO [dbo].[EmailAttachment] ([Filename], [BinaryContent], [EmailTemplateModelId])
	SELECT a.[Filename], a.[BinaryContent], @inserted_id FROM @Attachments a

END