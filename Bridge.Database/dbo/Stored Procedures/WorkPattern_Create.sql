
-- =============================================
-- Author:		<Author,,Name>
-- Create date: <Create Date,,>
-- Description:	<Description,,>
-- =============================================
CREATE PROCEDURE [dbo].[WorkPattern_Create]
	-- Add the parameters for the stored procedure here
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
	INSERT INTO [dbo].[WorkPattern] (MondayHours, TuesdayHours, WednesdayHours, ThursdayHours, FridayHours, SaturdayHours, SundayHours, StartDate, EndDate, IsOvertime, UserId)
	VALUES (@MondayHours, @TuesdayHours, @WednesdayHours, @ThursdayHours, @FridayHours, @SaturdayHours, @SundayHours, @StartDate, @EndDate, @IsOvertime, @UserId);

	SELECT TOP 1 * FROM [dbo].[Department] ORDER BY DepartmentId DESC
END