
-- =============================================
-- Author:		<Author,,Name>
-- Create date: <Create Date,,>
-- Description:	<Description,,>
-- =============================================
CREATE PROCEDURE [dbo].[Order_Read_ByDate]
	-- Add the parameters for the stored procedure here
	@DateSent datetime
AS
BEGIN
	-- SET NOCOUNT ON added to prevent extra result sets from
	-- interfering with SELECT statements.
	SET NOCOUNT ON;

    -- Insert statements for procedure here
	SELECT * FROM [dbo].[Order] o
	LEFT JOIN [dbo].[Department] d
	ON o.[DepartmentId] = d.DepartmentId
	LEFT JOIN [TestHouse] t
	ON o.TestHouseId = t.TestHouseId
	WHERE o.DateSent > @DateSent

END