

-- =============================================
-- Author:		<Author,,Name>
-- Create date: <Create Date,,>
-- Description:	<Description,,>
-- =============================================
CREATE PROCEDURE [dbo].[PendingQuote_Delete]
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
	UPDATE pq
	SET pq.[IsDeleted] = 1
	FROM [dbo].[PendingQuote] pq
	INNER JOIN [ScheduleItemPendingQuote] sipq
	ON pq.[PendingQuoteId] = sipq.[PendingQuoteId]
	WHERE sipq.[ScheduleItemId] IN (
		SELECT [ScheduleItemId] FROM @ScheduleItemIds
	)
END