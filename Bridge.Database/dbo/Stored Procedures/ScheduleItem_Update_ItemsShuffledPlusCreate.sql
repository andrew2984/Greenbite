
-- =============================================
-- Author:		<Author,,Name>
-- Create date: <Create Date,,>
-- Description:	<Description,,>
-- =============================================
CREATE PROCEDURE [dbo].[ScheduleItem_Update_ItemsShuffledPlusCreate]
	-- Add the parameters for the stored procedure here
	@ShuffleResults ShuffleResultsTable READONLY,
	@TENumber INT,
	@UserId INT,
	@StartHour float,
	@EstimatedDuration float,
	@StartDate datetime,
	@CompletionDate datetime,
	@IsSubcontract bit,
	@CustomName nvarchar(50),
	@CellRGB nvarchar(50),
	@ExpectedEndDate datetime,
	@ExpectedEndHour float,
	@IsAnnualLeave bit
AS
BEGIN
	-- SET NOCOUNT ON added to prevent extra result sets from
	-- interfering with SELECT statements.
	SET NOCOUNT ON;

    -- Insert statements for procedure here
	INSERT INTO [dbo].[ScheduleItem] (TENumber, UserId, StartHour, EstimatedDuration, StartDate, CompletionDate, IsSubcontract, CustomName, CellRGB, ExpectedEndDate, ExpectedEndHour, IsAnnualLeave)
	VALUES (@TENumber, @UserId, @StartHour, @EstimatedDuration, @StartDate, @CompletionDate, @IsSubcontract, @CustomName, @CellRGB, @ExpectedEndDate, @ExpectedEndHour, @IsAnnualLeave);

	EXEC [dbo].[ScheduleItem_Update_ItemsShuffled] @ShuffleResults = @ShuffleResults;
END