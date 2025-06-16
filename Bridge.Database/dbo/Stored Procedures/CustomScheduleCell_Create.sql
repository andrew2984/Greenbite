
-- =============================================
-- Author:		<Author,,Name>
-- Create date: <Create Date,,>
-- Description:	<Description,,>
-- =============================================
CREATE PROCEDURE [dbo].[CustomScheduleCell_Create]
	-- Add the parameters for the stored procedure here
	@CustomScheduleCellName nvarchar(50),
	@DefaultDuration float,
	@CellRGB nvarchar(50)
AS
BEGIN
	-- SET NOCOUNT ON added to prevent extra result sets from
	-- interfering with SELECT statements.
	SET NOCOUNT ON;

    -- Insert statements for procedure here
	INSERT INTO [dbo].[CustomScheduleCell] (CustomScheduleCellName, DefaultDuration, CellRGB)
	VALUES (@CustomScheduleCellName, @DefaultDuration, @CellRGB);

	SELECT TOP 1 * FROM [dbo].[CustomScheduleCell] ORDER BY CustomScheduleCellId DESC
END