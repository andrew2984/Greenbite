-- =============================================
-- Author:		<Author,,Name>
-- Create date: <Create Date,,>
-- Description:	<Description,,>
-- =============================================
CREATE PROCEDURE [dbo].[ScheduleItem_Update_CompletionDate]
	-- Add the parameters for the stored procedure here
	@ScheduleItemId int,
	@CompletionDate datetime
AS
BEGIN
	-- SET NOCOUNT ON added to prevent extra result sets from
	-- interfering with SELECT statements.
	SET NOCOUNT ON;

    -- Insert statements for procedure here
	UPDATE [dbo].ScheduleItem
		SET [CompletionDate] = @CompletionDate
		WHERE [ScheduleItemId] = @ScheduleItemId;

	SELECT * FROM [dbo].[ScheduleItem]
	WHERE [ScheduleItemId] = @ScheduleItemId;
END