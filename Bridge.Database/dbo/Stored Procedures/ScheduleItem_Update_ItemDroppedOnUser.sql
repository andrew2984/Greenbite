-- =============================================
-- Author:		<Author,,Name>
-- Create date: <Create Date,,>
-- Description:	<Description,,>
-- =============================================
CREATE PROCEDURE [dbo].[ScheduleItem_Update_ItemDroppedOnUser]
	-- Add the parameters for the stored procedure here
	@ScheduleItemId int,
	@UserId int,
	@StartHour float,
	@StartDate datetime,
	@ExpectedEndHour float,
	@ExpectedEndDate datetime
AS
BEGIN
	-- SET NOCOUNT ON added to prevent extra result sets from
	-- interfering with SELECT statements.
	SET NOCOUNT ON;

    -- Insert statements for procedure here
	UPDATE [dbo].ScheduleItem
		SET [UserId] = @UserId,
			[StartHour] = @StartHour,
			[StartDate] = @StartDate,
			[IsSubcontract] = 0,
			[ExpectedEndDate] = @ExpectedEndDate,
			[ExpectedEndHour] = @ExpectedEndHour
		WHERE [ScheduleItemId] = @ScheduleItemId;

	SELECT * FROM [dbo].[ScheduleItem]
	WHERE [ScheduleItemId] = @ScheduleItemId;
END