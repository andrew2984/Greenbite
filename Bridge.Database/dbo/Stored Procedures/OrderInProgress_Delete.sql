

-- =============================================
-- Author:		<Author,,Name>
-- Create date: <Create Date,,>
-- Description:	<Description,,>
-- =============================================
CREATE PROCEDURE [dbo].[OrderInProgress_Delete]
	-- Add the parameters for the stored procedure here
	@TestHouseId int NULL,
	@QuotePrice money NULL,
	@QuoteFileName nvarchar(MAX) NULL,
	@DateSent datetime NULL,
	@ScheduleItemIds ScheduleItemIdList READONLY
AS
BEGIN
	-- SET NOCOUNT ON added to prevent extra result sets from
	-- interfering with SELECT statements.
	SET NOCOUNT ON;

    -- Insert statements for procedure here
	UPDATE oip
	SET oip.[IsDeleted] = 1
	FROM [dbo].[OrderInProgress] oip
	INNER JOIN [ScheduleItemOrderInProgress] si
	ON oip.[OrderInProgressId] = si.[OrderInProgressId]
	WHERE si.[ScheduleItemId] IN (
		SELECT [ScheduleItemId] FROM @ScheduleItemIds
	)
END