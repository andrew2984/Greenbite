

-- =============================================
-- Author:		<Author,,Name>
-- Create date: <Create Date,,>
-- Description:	<Description,,>
-- =============================================
CREATE PROCEDURE [dbo].[ActionLog_CheckLastActionOnObject]
	-- Add the parameters for the stored procedure here
	@ObjectName nvarchar(250),
	@InnerObjectId int,
	@UserId int
AS
BEGIN
	-- SET NOCOUNT ON added to prevent extra result sets from
	-- interfering with SELECT statements.
	SET NOCOUNT ON;

    -- Insert statements for procedure here
	WITH TopAction AS (
		SELECT TOP 1 *
		FROM [dbo].[ActionLog]
		WHERE 
			[ObjectName] = @ObjectName 
			AND [InnerObjectID] = @InnerObjectId 
			AND [IsUndo] = 0
		ORDER BY [ActionLogId] DESC
	)
	SELECT CASE 
		WHEN EXISTS (
			SELECT 1 FROM TopAction WHERE [UserId] = @UserId
		)
		THEN CAST(1 AS BIT)
		ELSE CAST(0 AS BIT)
	END
END