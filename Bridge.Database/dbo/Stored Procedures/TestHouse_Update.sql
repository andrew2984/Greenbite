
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
	@Email nvarchar(50),
	@RequiresJobNumbers bit,
	@JobNumberName nvarchar(50),
	@TestHouseContacts TestHouseContactTable READONLY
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
		[Email] = @Email,
		[RequiresJobNumbers] = @RequiresJobNumbers,
		[JobNumberName] = @JobNumberName
	WHERE [TestHouseId] = @TestHouseId

	DELETE FROM [dbo].TestHouseContact
	WHERE [TestHouseId] = @TestHouseId

	INSERT INTO [dbo].[TestHouseContact] ([TestHouseId], [EmailAddress], [FirstName], [LastName])
	SELECT * FROM @TestHouseContacts

	SELECT * FROM [dbo].[TestHouse]
	WHERE [TestHouseId] = @TestHouseId;
END