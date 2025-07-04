-- =============================================
-- Author:		<Author,,Name>
-- Create date: <Create Date,,>
-- Description:	<Description,,>
-- =============================================
CREATE PROCEDURE [dbo].[ScheduleItem_Update]
	-- Add the parameters for the stored procedure here
	@ScheduleItemId INT,
	@UserId int,
	@TENumber INT,
	@StartHour float,
	@EstimatedDuration float,
	@StartDate datetime,
	@CompletionDate datetime,
	@RunDate datetime,
	@IsSubcontract bit,
	@CustomName nvarchar(50),
	@CellRGB nvarchar(50),
	@ExpectedEndDate datetime,
	@ExpectedEndHour float,
	@SubcontractQuote money,
	@IsLocked bit,
	@IsAnnualLeave bit

AS
BEGIN
	-- SET NOCOUNT ON added to prevent extra result sets from
	-- interfering with SELECT statements.
	SET NOCOUNT ON;

    -- Insert statements for procedure here
	UPDATE [dbo].ScheduleItem
		SET [UserId] = @UserId,
			[TENumber] = @TENumber,
			[StartHour] = @StartHour,
			[EstimatedDuration] = @EstimatedDuration,
			[StartDate] = @StartDate,
			[CompletionDate] = @CompletionDate,
			[RunDate] = @RunDate,
			[IsSubcontract] = @IsSubcontract,
			[CustomName] = @CustomName,
			[CellRGB] = @CellRGB,
			[ExpectedEndDate] = @ExpectedEndDate,
			[ExpectedEndHour] = @ExpectedEndHour,
			[SubcontractQuote] = @SubcontractQuote,
			[IsLocked] = @IsLocked,
			[IsAnnualLeave] = @IsAnnualLeave
		WHERE [ScheduleItemId] = @ScheduleItemId;

	EXEC [dbo].[ScheduleItem_Read_ByScheduleItemId] @ScheduleItemId = @ScheduleItemId
END