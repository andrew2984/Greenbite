
-- =============================================
-- Author:		<Author,,Name>
-- Create date: <Create Date,,>
-- Description:	<Description,,>
-- =============================================
CREATE PROCEDURE [dbo].[ScheduleItem_Update_ItemsShuffled]
	-- Add the parameters for the stored procedure here
	@ShuffleResults ShuffleResultsTable READONLY
AS
BEGIN
	-- SET NOCOUNT ON added to prevent extra result sets from
	-- interfering with SELECT statements.
	SET NOCOUNT ON;

    -- Insert statements for procedure here
	UPDATE i
		SET [UserId] = r.UserId,
			[StartHour] = r.StartHour,
			[StartDate] = r.StartDate,
			[ExpectedEndDate] = r.ExpectedEndDate,
			[ExpectedEndHour] = r.ExpectedEndHour,
			[EstimatedDuration] = r.Duration,
			[IsSubcontract] = 0
	FROM [dbo].[ScheduleItem] i
	INNER JOIN @ShuffleResults r
	ON r.[ScheduleItemId] = i.ScheduleItemId

	SELECT * FROM [dbo].[ScheduleItem]
	WHERE [ScheduleItemId] IN (SELECT [ScheduleItemId] FROM @ShuffleResults)
END