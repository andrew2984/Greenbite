

-- =============================================
-- Author:		<Author,,Name>
-- Create date: <Create Date,,>
-- Description:	<Description,,>
-- =============================================
CREATE PROCEDURE [dbo].[Logger_Create]
	-- Add the parameters for the stored procedure here
	@TENumber int,
	@ScheduleItemId int,
	@UserId int
AS
BEGIN
	-- SET NOCOUNT ON added to prevent extra result sets from
	-- interfering with SELECT statements.
	SET NOCOUNT ON;

    -- Insert statements for procedure here
	INSERT INTO [dbo].[Logger] ([TENumber], [ScheduleItemId], [UserId])
	VALUES (@TENumber, @ScheduleItemId, @UserId)

	SELECT TOP 1 * FROM [dbo].[Order] ORDER BY OrderItemId DESC
END