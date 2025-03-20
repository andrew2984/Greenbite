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
	@RoleId int
AS
BEGIN
	-- SET NOCOUNT ON added to prevent extra result sets from
	-- interfering with SELECT statements.
	SET NOCOUNT ON;

    -- Insert statements for procedure here
	UPDATE [dbo].[User]
	SET [RoleId] = @RoleId,
		[Username] = @Username,
		[FirstName] = @FirstName,
		[LastName] = @LastName
	WHERE [UserId] = @UserId

	SELECT * FROM [dbo].[User]
	WHERE [UserId] = @UserId;
END