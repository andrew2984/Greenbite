

-- =============================================
-- Author:		<Author,,Name>
-- Create date: <Create Date,,>
-- Description:	<Description,,>
-- =============================================
CREATE PROCEDURE [dbo].[ActionLog_Create_Multiple]
	-- Add the parameters for the stored procedure here
	@ActionLogList ActionLogTable READONLY
AS
BEGIN
	-- SET NOCOUNT ON added to prevent extra result sets from
	-- interfering with SELECT statements.
	SET NOCOUNT ON;

    -- Insert statements for procedure here
	INSERT INTO [dbo].[ActionLog]
	OUTPUT INSERTED.*
	SELECT * FROM @ActionLogList
END