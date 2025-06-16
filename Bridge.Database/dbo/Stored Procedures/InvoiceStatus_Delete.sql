-- =============================================
-- Author:		<Author,,Name>
-- Create date: <Create Date,,>
-- Description:	<Description,,>
-- =============================================
CREATE PROCEDURE [dbo].[InvoiceStatus_Delete]
	-- Add the parameters for the stored procedure here
	@InvoiceStatusId int
AS
BEGIN
	-- SET NOCOUNT ON added to prevent extra result sets from
	-- interfering with SELECT statements.
	SET NOCOUNT ON;

    -- Insert statements for procedure here
	DELETE FROM [dbo].[InvoiceStatus]
	WHERE [InvoiceStatusId] = @InvoiceStatusId

	SELECT * FROM [dbo].[InvoiceStatus];
END