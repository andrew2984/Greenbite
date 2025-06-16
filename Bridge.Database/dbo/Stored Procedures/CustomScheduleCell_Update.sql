
-- =============================================
-- Author:		<Author,,Name>
-- Create date: <Create Date,,>
-- Description:	<Description,,>
-- =============================================
CREATE PROCEDURE [dbo].[CustomScheduleCell_Update]
	-- Add the parameters for the stored procedure here
	@CustomScheduleCellId int,
	@CustomScheduleCellName nvarchar(50),
	@DefaultDuration float,
	@CellRGB nvarchar(50)
AS
BEGIN
	-- SET NOCOUNT ON added to prevent extra result sets from
	-- interfering with SELECT statements.
	SET NOCOUNT ON;

    -- Insert statements for procedure here
	UPDATE [dbo].[CustomScheduleCell]
		SET [CustomScheduleCellName] = @CustomScheduleCellName,
			[DefaultDuration] = @DefaultDuration,
			[CellRGB] = @CellRGB
		WHERE [CustomScheduleCellId] = @CustomScheduleCellId;
END