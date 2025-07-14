

-- =============================================
-- Author:		<Author,,Name>
-- Create date: <Create Date,,>
-- Description:	<Description,,>
-- =============================================
CREATE PROCEDURE [dbo].[SchedulerTechnicianOrder_Upsert]
	-- Add the parameters for the stored procedure here
	@SchedulerTechnicianOrderId int,
	@UserId int,
	@TechnicianOrderCSV nvarchar(MAX)
AS
BEGIN
	-- SET NOCOUNT ON added to prevent extra result sets from
	-- interfering with SELECT statements.

	SET NOCOUNT ON;

	-- Insert statements for procedure here
	IF EXISTS (SELECT UserId FROM [dbo].[SchedulerTechnicianOrder] WHERE UserId = @UserId)
		BEGIN
			UPDATE [dbo].[SchedulerTechnicianOrder]
			SET UserId = @UserId,
				TechnicianOrderCSV = @TechnicianOrderCSV
			WHERE UserId = @UserId
		END
	ELSE
		BEGIN
			INSERT INTO [dbo].[SchedulerTechnicianOrder] (UserId, TechnicianOrderCSV)
			VALUES (@UserId, @TechnicianOrderCSV);
		END

	SELECT * FROM [dbo].[SchedulerTechnicianOrder] WHERE UserId = @UserId
END