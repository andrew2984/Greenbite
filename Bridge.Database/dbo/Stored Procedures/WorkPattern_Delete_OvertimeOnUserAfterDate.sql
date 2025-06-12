


-- =============================================
-- Author:		<Author,,Name>
-- Create date: <Create Date,,>
-- Description:	<Description,,>
-- =============================================
CREATE PROCEDURE [dbo].[WorkPattern_Delete_OvertimeOnUserAfterDate]
	-- Add the parameters for the stored procedure here
	@UserId int,
	@Date date
AS
BEGIN
	-- SET NOCOUNT ON added to prevent extra result sets from
	-- interfering with SELECT statements.
	SET NOCOUNT ON;

    -- Insert statements for procedure here
	DELETE FROM [dbo].[WorkPattern]
	WHERE [UserId] = @UserId AND 
		[StartDate] >= @Date AND 
		[EndDate] >= @Date AND
		[IsOvertime] = 1
END