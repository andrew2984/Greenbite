-- =============================================
-- Author:		<Author,,Name>
-- Create date: <Create Date,,>
-- Description:	<Description,,>
-- =============================================
CREATE PROCEDURE [dbo].[ScheduleItem_Create] 
	-- Add the parameters for the stored procedure here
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
	@IsAnnualLeave bit,
	@IsLocked bit
AS
BEGIN
	-- SET NOCOUNT ON added to prevent extra result sets from
	-- interfering with SELECT statements.
	SET NOCOUNT ON;

    -- Insert statements for procedure here
	DECLARE @inserted_id int

	INSERT INTO [dbo].[ScheduleItem] (TENumber, UserId, StartHour, EstimatedDuration, StartDate, CompletionDate, IsSubcontract, CustomName, CellRGB, ExpectedEndDate, ExpectedEndHour, IsAnnualLeave, IsLocked)
	VALUES (@TENumber, @UserId, @StartHour, @EstimatedDuration, @StartDate, @CompletionDate, @IsSubcontract, @CustomName, @CellRGB, @ExpectedEndDate, @ExpectedEndHour, @IsAnnualLeave, @IsLocked);
	
	SET @inserted_id = SCOPE_IDENTITY()

	EXEC [dbo].[ScheduleItem_Read_ByScheduleItemId] @ScheduleItemId = @inserted_id
END