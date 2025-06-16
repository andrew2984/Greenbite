
-- =============================================
-- Author:		<Author,,Name>
-- Create date: <Create Date,,>
-- Description:	<Description,,>
-- =============================================
CREATE PROCEDURE [dbo].[CustomScheduleCell_Delete]
	-- Add the parameters for the stored procedure here
	@CustomScheduleCellId int
AS
BEGIN
	-- SET NOCOUNT ON added to prevent extra result sets from
	-- interfering with SELECT statements.
	SET NOCOUNT ON;

    -- Insert statements for procedure here
	DELETE FROM [dbo].[CustomScheduleCell]
	WHERE [CustomScheduleCellId] = @CustomScheduleCellId;
END