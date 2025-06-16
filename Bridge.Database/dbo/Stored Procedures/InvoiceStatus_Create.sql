-- =============================================
-- Author:		<Author,,Name>
-- Create date: <Create Date,,>
-- Description:	<Description,,>
-- =============================================
CREATE PROCEDURE [dbo].[InvoiceStatus_Create]
	-- Add the parameters for the stored procedure here
	@InvoiceStatusName nvarchar(50),
	@InvoiceStatusRGB nvarchar(50)
AS
BEGIN
	-- SET NOCOUNT ON added to prevent extra result sets from
	-- interfering with SELECT statements.
	SET NOCOUNT ON;

    -- Insert statements for procedure here
	INSERT INTO [dbo].[InvoiceStatus] ([InvoiceStatusName], [InvoiceStatusRGB])
	VALUES (@InvoiceStatusName, @InvoiceStatusRGB)

	SELECT TOP 1 * FROM [dbo].[InvoiceStatus] ORDER BY [InvoiceStatusId] DESC
END