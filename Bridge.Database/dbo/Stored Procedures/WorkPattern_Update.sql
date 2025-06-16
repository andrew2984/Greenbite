

-- =============================================
-- Author:		<Author,,Name>
-- Create date: <Create Date,,>
-- Description:	<Description,,>
-- =============================================
CREATE PROCEDURE [dbo].[WorkPattern_Update]
	-- Add the parameters for the stored procedure here
	@WorkPatternId int,
	@MondayHours float,
	@TuesdayHours float,
	@WednesdayHours float,
	@ThursdayHours float,
	@FridayHours float,
	@SaturdayHours float,
	@SundayHours float,
	@StartDate date,
	@EndDate date,
	@IsOvertime bit,
	@UserId int
AS
BEGIN
	-- SET NOCOUNT ON added to prevent extra result sets from
	-- interfering with SELECT statements.
	SET NOCOUNT ON;

    -- Insert statements for procedure here
	UPDATE [dbo].[WorkPattern]
	SET [MondayHours] = @MondayHours,
		[TuesdayHours] = @TuesdayHours,
		[WednesdayHours] = @WednesdayHours,
		[ThursdayHours] = @ThursdayHours,
		[FridayHours] = @FridayHours,
		[SaturdayHours] = @SaturdayHours,
		[SundayHours] = @SundayHours,
		[StartDate] = @StartDate,
		[EndDate] = @EndDate,
		[IsOvertime] = @IsOvertime,
		[UserId] = @UserId
	WHERE [WorkPatternId] = @WorkPatternId

	SELECT TOP 1 * FROM [dbo].[Department] ORDER BY DepartmentId DESC
END