-- =============================================
-- Author:		<Author,,Name>
-- Create date: <Create Date,,>
-- Description:	<Description,,>
-- =============================================
CREATE PROCEDURE [dbo].[OrderInProgress_Update]
	-- Add the parameters for the stored procedure here
	@OrderInProgressId int,
	@QuotePrice money,
	@QuoteFile varbinary(MAX),
	@QuoteFileName nvarchar(250),
	@PurchaseOrderFile varbinary(MAX),
	@PurchaseOrderFileName nvarchar(250),
	@DateSent datetime,
	@TestHouseId int,
	@ProgressStatus int
AS
BEGIN
	-- SET NOCOUNT ON added to prevent extra result sets from
	-- interfering with SELECT statements.
	SET NOCOUNT ON;

    -- Insert statements for procedure here

	-- Quote Confirmed
	IF @ProgressStatus = 2
	BEGIN
		UPDATE [OrderInProgress]
		SET [ProgressStatus] = @ProgressStatus,
			[QuotePrice] = @QuotePrice,
			[QuoteFile] = @QuoteFile,
			[QuoteFileName] = @QuoteFileName,
			[TestHouseId] = @TestHouseId
		WHERE [OrderInProgressId] = @OrderInProgressId
	END

	-- Purchase Order Required
	ELSE IF @ProgressStatus = 3
	BEGIN
		UPDATE [OrderInProgress]
		SET [ProgressStatus] = @ProgressStatus,
			[PurchaseOrderFile] = @QuoteFile,
			[PurchaseOrderFileName] = @QuoteFileName
		WHERE [OrderInProgressId] = @OrderInProgressId
	END

	-- Unit Shipped
	ELSE IF @ProgressStatus = 4
	BEGIN
		UPDATE [OrderInProgress]
		SET [ProgressStatus] = @ProgressStatus,
			[DateSent] = @DateSent
		WHERE [OrderInProgressId] = @OrderInProgressId
	END
	
	ELSE IF @ProgressStatus >= 5 OR @ProgressStatus = 1
	BEGIN
		UPDATE [OrderInProgress]
		SET [ProgressStatus] = @ProgressStatus
		WHERE [OrderInProgressId] = @OrderInProgressId
	END

	SELECT * FROM [OrderInProgress]
	WHERE [OrderInProgressId] = @OrderInProgressId
END