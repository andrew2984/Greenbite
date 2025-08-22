
-- =============================================
-- Author:		<Author,,Name>
-- Create date: <Create Date,,>
-- Description:	<Description,,>
-- =============================================
CREATE PROCEDURE [dbo].[OrderInProgress_Read_All]
	-- Add the parameters for the stored procedure here
AS
BEGIN
	-- SET NOCOUNT ON added to prevent extra result sets from
	-- interfering with SELECT statements.
	SET NOCOUNT ON;

    -- Insert statements for procedure here
	SELECT * FROM [dbo].[OrderInProgress] p
	LEFT JOIN [TestHouse] t
	ON p.TestHouseId = t.TestHouseId
	WHERE p.[IsDeleted] = 0

	SELECT p.[OrderInProgressId], s.* FROM [dbo].[OrderInProgress] p
	LEFT JOIN [ScheduleItemOrderInProgress] sp
	ON p.OrderInProgressId = sp.OrderInProgressId
	LEFT JOIN [ScheduleItem] s
	ON s.ScheduleItemId = sp.ScheduleItemId
	WHERE p.[IsDeleted] = 0

END