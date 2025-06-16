-- =============================================
-- Author:		<Author,,Name>
-- Create date: <Create Date,,>
-- Description:	<Description,,>
-- =============================================
CREATE PROCEDURE [dbo].[User_Update]
	-- Add the parameters for the stored procedure here
	@UserId int,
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
	UPDATE [dbo].[User]
	SET [Username] = @Username,
		[FirstName] = @FirstName,
		[LastName] = @LastName
	WHERE [UserId] = @UserId

	DELETE FROM [dbo].[UserPrivilege]
	WHERE [UserId] = @UserId

	INSERT INTO [dbo].[UserPrivilege] (UserId, PrivilegeId)
	SELECT @UserId, p.PrivilegeId FROM @Privileges p

	SELECT * FROM [dbo].[User]
	WHERE [UserId] = @UserId;
END