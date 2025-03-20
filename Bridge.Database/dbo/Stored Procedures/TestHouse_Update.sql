
-- =============================================
-- Author:		<Author,,Name>
-- Create date: <Create Date,,>
-- Description:	<Description,,>
-- =============================================
CREATE PROCEDURE [dbo].[TestHouse_Update]
	-- Add the parameters for the stored procedure here
	@TestHouseId int,
	@TestHouseName nvarchar(50),
	@Address nvarchar(100),
	@ContactNumber nvarchar(50),
	@Email nvarchar(50)
AS
BEGIN
	-- SET NOCOUNT ON added to prevent extra result sets from
	-- interfering with SELECT statements.
	SET NOCOUNT ON;

    -- Insert statements for procedure here
	UPDATE [dbo].[TestHouse]
	SET [TestHouseName] = @TestHouseName,
		[Address] = @Address,
		[ContactNumber] = @ContactNumber,
		[Email] = @Email
	WHERE [TestHouseId] = @TestHouseId

	SELECT * FROM [dbo].[TestHouse]
	WHERE [TestHouseId] = @TestHouseId;
END