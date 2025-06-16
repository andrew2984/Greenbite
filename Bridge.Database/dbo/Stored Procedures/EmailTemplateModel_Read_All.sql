
-- =============================================
-- Author:		<Author,,Name>
-- Create date: <Create Date,,>
-- Description:	<Description,,>
-- =============================================
CREATE PROCEDURE [dbo].[EmailTemplateModel_Read_All]
	-- Add the parameters for the stored procedure here
	
AS
BEGIN
	-- SET NOCOUNT ON added to prevent extra result sets from
	-- interfering with SELECT statements.
	SET NOCOUNT ON;

    -- Insert statements for procedure here
	SELECT * FROM [dbo].[EmailTemplateModel]

	SELECT att.* FROM [dbo].[EmailTemplateModel] tem
	LEFT OUTER JOIN [dbo].[EmailAttachment] att
	ON tem.[EmailTemplateModelId] = att.[EmailTemplateModelId]
END