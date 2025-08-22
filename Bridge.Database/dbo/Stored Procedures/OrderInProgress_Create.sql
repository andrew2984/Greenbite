
-- =============================================
-- Author:		<Author,,Name>
-- Create date: <Create Date,,>
-- Description:	<Description,,>
-- =============================================
CREATE PROCEDURE [dbo].[OrderInProgress_Create]
	-- Add the parameters for the stored procedure here
	@TestHouseId int,
	@QuotePrice money,
	@QuoteFile varbinary(MAX),
	@QuoteFileName nvarchar(MAX),
	@PurchaseOrderFile varbinary(MAX),
	@PurchaseOrderFileName nvarchar(MAX),
	@DateStarted datetime,
	@DateSent datetime,
	@ProgressStatus int,
	@ScheduleItemIds ScheduleItemIdList READONLY
AS
BEGIN
	-- SET NOCOUNT ON added to prevent extra result sets from
	-- interfering with SELECT statements.
	SET NOCOUNT ON;

    -- Insert statements for procedure here
	DECLARE @inserted_id int

	INSERT INTO [dbo].[OrderInProgress] ([TestHouseId], [QuotePrice], [QuoteFile], [QuoteFileName], [PurchaseOrderFile], [PurchaseOrderFileName], [DateStarted], [DateSent], [ProgressStatus])
	VALUES (@TestHouseId, @QuotePrice, @QuoteFile, @QuoteFileName, @PurchaseOrderFile, @PurchaseOrderFileName, @DateStarted, @DateSent, @ProgressStatus)

	SET @inserted_id = SCOPE_IDENTITY()

	INSERT INTO [dbo].[ScheduleItemOrderInProgress] ([OrderInProgressId], [ScheduleItemId])
	SELECT @inserted_id, [ScheduleItemId] FROM @ScheduleItemIds

	SELECT TOP 1 * FROM [dbo].[OrderInProgress]
END