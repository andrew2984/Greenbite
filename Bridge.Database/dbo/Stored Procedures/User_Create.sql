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
	@Privileges PrivilegeIdTable READONLY
AS
BEGIN
	-- SET NOCOUNT ON added to prevent extra result sets from
	-- interfering with SELECT statements.
	SET NOCOUNT ON;

    -- Insert statements for procedure here
	
	DECLARE @inserted_id int

	INSERT INTO [dbo].[User] ([Username], [FirstName], [LastName])
	VALUES (@Username, @FirstName, @LastName)

	SET @inserted_id = SCOPE_IDENTITY()

	INSERT INTO [dbo].[UserPrivilege] (UserId, PrivilegeId)
	SELECT @inserted_id, p.PrivilegeId FROM @Privileges p

	SELECT TOP 1 * FROM [dbo].[ScheduleItem] ORDER BY ScheduleItemId DESC
END