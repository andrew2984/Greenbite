-- =============================================
-- Author:		<Author,,Name>
-- Create date: <Create Date,,>
-- Description:	<Description,,>
-- =============================================
CREATE PROCEDURE [dbo].[Logger_Approve]
	-- Add the parameters for the stored procedure here
	@LoggerItemId int,
	@Date datetime
AS
BEGIN
	-- SET NOCOUNT ON added to prevent extra result sets from
	-- interfering with SELECT statements.
	SET NOCOUNT ON;

    -- Insert statements for procedure here
	UPDATE [dbo].[Logger]
	SET [DateApproved] = @Date
	WHERE [LoggerItemId] = @LoggerItemId

	SELECT * FROM [dbo].[Logger]
	WHERE [LoggerItemId] = @LoggerItemId;
END