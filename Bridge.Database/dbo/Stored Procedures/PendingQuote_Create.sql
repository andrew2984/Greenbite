
-- =============================================
-- Author:		<Author,,Name>
-- Create date: <Create Date,,>
-- Description:	<Description,,>
-- =============================================
CREATE PROCEDURE [dbo].[PendingQuote_Create]
	-- Add the parameters for the stored procedure here
	@TestHouseId int,
	@QuotePrice money,
	@QuoteEmail varbinary(MAX),
	@QuoteFileName nvarchar(MAX),
	@DateSent datetime,
	@ScheduleItemIds ScheduleItemIdList READONLY
AS
BEGIN
	-- SET NOCOUNT ON added to prevent extra result sets from
	-- interfering with SELECT statements.
	SET NOCOUNT ON;

    -- Insert statements for procedure here
	DECLARE @inserted_id int

	INSERT INTO [dbo].[PendingQuote] ([TestHouseId], [QuotePrice], [QuoteEmail], [QuoteFileName], [DateSent])
	VALUES (@TestHouseId, @QuotePrice, @QuoteEmail, @QuoteFileName, @DateSent)

	SET @inserted_id = SCOPE_IDENTITY()

	INSERT INTO [dbo].[ScheduleItemPendingQuote] ([PendingQuoteId], [ScheduleItemId])
	SELECT @inserted_id, [ScheduleItemId] FROM @ScheduleItemIds

	SELECT TOP 1 * FROM [dbo].[PendingQuote]
END