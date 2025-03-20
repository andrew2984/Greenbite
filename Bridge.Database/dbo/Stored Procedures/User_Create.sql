-- =============================================
-- Author:		<Author,,Name>
-- Create date: <Create Date,,>
-- Description:	<Description,,>
-- =============================================
CREATE PROCEDURE [dbo].[User_Create]
	-- Add the parameters for the stored procedure here
	@Username nvarchar(50),
	@FirstName nvarchar(50),
	@LastName nvarchar(50),
	@RoleId int
AS
BEGIN
	-- SET NOCOUNT ON added to prevent extra result sets from
	-- interfering with SELECT statements.
	SET NOCOUNT ON;

    -- Insert statements for procedure here
	INSERT INTO [dbo].[User] ([Username], [FirstName], [LastName], [RoleId])
	VALUES (@Username, @FirstName, @LastName, @RoleId)

	SELECT TOP 1 * FROM [dbo].[ScheduleItem] ORDER BY ScheduleItemId DESC
END