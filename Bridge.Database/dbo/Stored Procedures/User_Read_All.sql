-- =============================================
-- Author:		<Author,,Name>
-- Create date: <Create Date,,>
-- Description:	<Description,,>
-- =============================================
CREATE PROCEDURE [dbo].[User_Read_All]
	-- Add the parameters for the stored procedure here
AS
BEGIN
	-- SET NOCOUNT ON added to prevent extra result sets from
	-- interfering with SELECT statements.
	SET NOCOUNT ON;

    -- Insert statements for procedure here
	SELECT * FROM [dbo].[User] u
	LEFT JOIN [dbo].[UserPrivilege] up
	ON u.UserId = up.UserId
	LEFT JOIN [dbo].[Privilege] p
	ON up.PrivilegeId = p.PrivilegeId
	WHERE [IsDeleted] = 0;
END