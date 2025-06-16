-- =============================================
-- Author:		<Author,,Name>
-- Create date: <Create Date,,>
-- Description:	<Description,,>
-- =============================================
CREATE PROCEDURE [dbo].[UserRole_Read_All]
	-- Add the parameters for the stored procedure here

AS
BEGIN
	-- SET NOCOUNT ON added to prevent extra result sets from
	-- interfering with SELECT statements.
	SET NOCOUNT ON;

    -- Insert statements for procedure here

	SELECT * FROM [dbo].[User] u
	LEFT JOIN [dbo].[Role] r
	ON (u.[IsDeleted] = 0 AND u.[RoleId] = r.[RoleId])
	WHERE u.IsDeleted = 0

	SELECT * FROM [dbo].[User] u
	JOIN [dbo].[UserPrivilege] up
	ON u.UserId = up.UserId
	JOIN [dbo].[Privilege] p
	ON up.PrivilegeId = p.PrivilegeId
	WHERE u.IsDeleted = 0
END