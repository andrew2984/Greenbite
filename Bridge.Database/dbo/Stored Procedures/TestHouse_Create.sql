
-- =============================================
-- Author:		<Author,,Name>
-- Create date: <Create Date,,>
-- Description:	<Description,,>
-- =============================================
CREATE PROCEDURE [dbo].[TestHouse_Create]
	-- Add the parameters for the stored procedure here
	@TestHouseName nvarchar(100),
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
	INSERT INTO [dbo].[TestHouse] ([TestHouseName], [Address], [ContactNumber], [Email], [RequiresJobNumbers], [JobNumberName])
	VALUES (@TestHouseName, @Address, @ContactNumber, @Email, @RequiresJobNumbers, @JobNumberName)

	INSERT INTO [dbo].[TestHouseContact] ([TestHouseId], [EmailAddress], [FirstName], [LastName])
	SELECT * FROM @TestHouseContacts

	SELECT TOP 1 * FROM [dbo].[TestHouse] ORDER BY [TestHouseId] DESC
END