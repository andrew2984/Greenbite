


-- =============================================
-- Author:		<Author,,Name>
-- Create date: <Create Date,,>
-- Description:	<Description,,>
-- =============================================
CREATE PROCEDURE [dbo].[ActionLog_CheckLastActionOnMultipleObjects]
	-- Add the parameters for the stored procedure here
	@ActionLogList ActionLogTable READONLY
AS
BEGIN
	-- SET NOCOUNT ON added to prevent extra result sets from
	-- interfering with SELECT statements.
	SET NOCOUNT ON;

    -- Insert statements for procedure here

	-- Checks if the last action made to the given objects was by the given user
	WITH RankedActions AS (
		SELECT al.*,
			help.[UserId] AS 'CheckUserId',
			ROW_NUMBER() OVER (PARTITION BY al.[InnerObjectId] ORDER BY al.[DateTime] DESC) AS rn
		FROM [dbo].[ActionLog] al
		INNER JOIN @ActionLogList help
		ON al.[ObjectName] = help.[ObjectName] AND al.[InnerObjectId] = help.[InnerObjectId] AND al.[IsUndo] = 0
	)
	SELECT CASE 
		WHEN EXISTS (
			SELECT 1 FROM RankedActions
			WHERE [UserId] = [CheckUserId] AND rn = 1
		)
		THEN CAST(1 AS BIT)
		ELSE CAST(0 AS BIT)
	END

END