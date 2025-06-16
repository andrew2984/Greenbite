
-- =============================================
-- Author:		<Author,,Name>
-- Create date: <Create Date,,>
-- Description:	<Description,,>
-- =============================================
CREATE PROCEDURE [dbo].[SchedulerUserCellMode_Upsert]
	-- Add the parameters for the stored procedure here
	@UserId int,
	@CellDisplayMode nvarchar(100)
AS
BEGIN
	-- SET NOCOUNT ON added to prevent extra result sets from
	-- interfering with SELECT statements.

	SET NOCOUNT ON;

	-- Insert statements for procedure here
	IF EXISTS (SELECT SchedulerUserCellModeId FROM [dbo].[SchedulerUserCellMode] WHERE UserId = @UserId)
		BEGIN
			UPDATE [dbo].[SchedulerUserCellMode]
			SET UserId = @UserId,
				CellDisplayMode = @CellDisplayMode
			WHERE UserId = @UserId
		END
	ELSE
		BEGIN
			INSERT INTO [dbo].[SchedulerUserCellMode] (UserId, CellDisplayMode)
			VALUES (@UserId, @CellDisplayMode);
		END

	SELECT * FROM [dbo].[SchedulerUserCellMode] WHERE UserId = @UserId
END