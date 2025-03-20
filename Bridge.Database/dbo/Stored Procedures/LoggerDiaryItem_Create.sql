


-- =============================================
-- Author:		<Author,,Name>
-- Create date: <Create Date,,>
-- Description:	<Description,,>
-- =============================================
CREATE PROCEDURE [dbo].[LoggerDiaryItem_Create]
	-- Add the parameters for the stored procedure here
	@ReportNumber nvarchar(50),
	@ReportNumberFull nvarchar(50),
	@Temperature float,
	@Humidity float,
	@Voltage float,
	@WarmUpTime float,
	@LineItems LoggerDiaryLineItemTable READONLY,
	@CorrectionFileLines LoggerCorrectionFileLineTable READONLY,
	@LoggerItemId int,
	@CMSNumber nvarchar(50),
	@Description nvarchar(50),
	@Model nvarchar(50),
	@SerialNumber nvarchar(50),
	@UserId int,
	@TENumber int
AS
BEGIN
	-- SET NOCOUNT ON added to prevent extra result sets from
	-- interfering with SELECT statements.
	SET NOCOUNT ON;

    -- Insert statements for procedure here
	DECLARE @inserted_id int

	INSERT INTO [dbo].[LoggerDiaryItem] ([ReportNumber], [ReportNumberFull], [Temperature], [Humidity], [Voltage], [WarmUpTime], [LoggerItemId], [UserId], [CMSNumber], [Description], [Model], [SerialNumber], [TENumber])
	VALUES (@ReportNumber, @ReportNumberFull, @Temperature, @Humidity, @Voltage, @WarmUpTime, @LoggerItemId, @UserId, @CMSNumber, @Description, @Model, @SerialNumber, @TENumber)

	SET @inserted_id = SCOPE_IDENTITY()

	INSERT INTO [dbo].[LoggerDiaryLineItem] ([Date], [LineContent], [LoggerDiaryItemId])
	SELECT l.[Date], l.[LineContent], @inserted_id FROM @LineItems l

	INSERT INTO [dbo].[LoggerCorrectionFileLine] ([CorrectionFile], [FileName], [LoggerDiaryItemId])
	SELECT c.[FileName], c.[CorrectionFile], @inserted_id FROM @CorrectionFileLines c

END