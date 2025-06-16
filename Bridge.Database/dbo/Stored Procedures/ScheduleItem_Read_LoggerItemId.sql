

-- =============================================
-- Author:		<Author,,Name>
-- Create date: <Create Date,,>
-- Description:	<Description,,>
-- =============================================
CREATE PROCEDURE [dbo].[ScheduleItem_Read_LoggerItemId]
	-- Add the parameters for the stored procedure here
	@ScheduleItemId int
AS
BEGIN
	-- SET NOCOUNT ON added to prevent extra result sets from
	-- interfering with SELECT statements.
	SET NOCOUNT ON;

    -- Insert statements for procedure here
	SELECT [LoggerItemId] FROM [dbo].[Logger]
	WHERE [ScheduleItemId] = @ScheduleItemId;
END