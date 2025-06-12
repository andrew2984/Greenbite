-- =============================================
-- Author:		<Author,,Name>
-- Create date: <Create Date,,>
-- Description:	<Description,,>
-- =============================================
CREATE PROCEDURE [dbo].[User_Read_ByUsername]
	-- Add the parameters for the stored procedure here
	@Username nvarchar(50)
AS
BEGIN
	-- SET NOCOUNT ON added to prevent extra result sets from
	-- interfering with SELECT statements.
	SET NOCOUNT ON;

    -- Insert statements for procedure here
	SELECT * FROM [dbo].[User] u
	WHERE [Username] = @Username;

	SELECT * FROM [dbo].[User] u
	INNER JOIN [dbo].[UserPrivilege] up
	ON u.UserId = up.UserId
	INNER JOIN [dbo].[Privilege] p
	ON up.PrivilegeId = p.PrivilegeId
	WHERE [Username] = @Username;
END