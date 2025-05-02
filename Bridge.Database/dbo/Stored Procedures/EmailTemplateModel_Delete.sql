
-- =============================================
-- Author:		<Author,,Name>
-- Create date: <Create Date,,>
-- Description:	<Description,,>
-- =============================================
CREATE PROCEDURE [dbo].[EmailTemplateModel_Delete]
	-- Add the parameters for the stored procedure here
	@EmailTemplateModelId int
AS
BEGIN
	-- SET NOCOUNT ON added to prevent extra result sets from
	-- interfering with SELECT statements.
	SET NOCOUNT ON;

    -- Insert statements for procedure here
	DELETE FROM [dbo].[EmailTemplateModel]
	WHERE [EmailTemplateModelId] = @EmailTemplateModelId;

	DELETE FROM [dbo].[EmailAttachment]
	WHERE [EmailTemplateModelId] = @EmailTemplateModelId;
END