
-- =============================================
-- Author:		<Author,,Name>
-- Create date: <Create Date,,>
-- Description:	<Description,,>
-- =============================================
CREATE PROCEDURE [dbo].[Order_Create]
	-- Add the parameters for the stored procedure here
	@DateSent datetime,
	@DepartmentId int,
	@Price money,
	@TestHouseId int,
	@ScheduleItemId int
AS
BEGIN
	-- SET NOCOUNT ON added to prevent extra result sets from
	-- interfering with SELECT statements.
	SET NOCOUNT ON;

    -- Insert statements for procedure here
	INSERT INTO [dbo].[Order] ([DateSent], [DepartmentId], [Price], [TestHouseId], [ScheduleItemId])
	VALUES (@DateSent, @DepartmentId, @Price, @TestHouseId, @ScheduleItemId)

	SELECT TOP 1 * FROM [dbo].[Order] ORDER BY OrderItemId DESC
END