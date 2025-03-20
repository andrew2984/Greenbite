-- =============================================
-- Author:		<Author,,Name>
-- Create date: <Create Date,,>
-- Description:	<Description,,>
-- =============================================
CREATE PROCEDURE [dbo].[ScheduleItem_Update]
	-- Add the parameters for the stored procedure here
	@ScheduleItemId INT,
	@TENumber INT,
	@StartHour float,
	@EstimatedDuration float,
	@StartDate datetime,
	@CompletionDate datetime,
	@ExpectedEndDate datetime,
	@ExpectedEndHour float

AS
BEGIN
	-- SET NOCOUNT ON added to prevent extra result sets from
	-- interfering with SELECT statements.
	SET NOCOUNT ON;

    -- Insert statements for procedure here
	UPDATE [dbo].ScheduleItem
		SET [TENumber] = @TENumber,
			[StartHour] = @StartHour,
			[EstimatedDuration] = @EstimatedDuration,
			[StartDate] = @StartDate,
			[CompletionDate] = @CompletionDate,
			[ExpectedEndDate] = @ExpectedEndDate,
			[ExpectedEndHour] = @ExpectedEndHour
		WHERE [ScheduleItemId] = @ScheduleItemId;

	SELECT * FROM [dbo].[ScheduleItem]
	WHERE [ScheduleItemId] = @ScheduleItemId;
END