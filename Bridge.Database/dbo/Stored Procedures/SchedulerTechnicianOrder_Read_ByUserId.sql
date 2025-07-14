


-- =============================================
-- Author:		<Author,,Name>
-- Create date: <Create Date,,>
-- Description:	<Description,,>
-- =============================================
CREATE PROCEDURE [dbo].[SchedulerTechnicianOrder_Read_ByUserId]
	-- Add the parameters for the stored procedure here
	@UserId int
AS
BEGIN
	-- SET NOCOUNT ON added to prevent extra result sets from
	-- interfering with SELECT statements.

	SET NOCOUNT ON;

	-- Insert statements for procedure here
	SELECT * FROM [dbo].[SchedulerTechnicianOrder] WHERE UserId = @UserId
END