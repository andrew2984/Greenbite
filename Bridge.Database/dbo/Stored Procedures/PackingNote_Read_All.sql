
-- =============================================
-- Author:		<Author,,Name>
-- Create date: <Create Date,,>
-- Description:	<Description,,>
-- =============================================
CREATE PROCEDURE [dbo].[PackingNote_Read_All]
	-- Add the parameters for the stored procedure here
	
AS
BEGIN
	-- SET NOCOUNT ON added to prevent extra result sets from
	-- interfering with SELECT statements.
	SET NOCOUNT ON;

    -- Insert statements for procedure here
	SELECT p.*, j.TENumber FROM [dbo].[PackingNote] p
	LEFT JOIN [dbo].[PackingNoteTestEquipment] j
	ON j.PackingNoteId = p.PackingNoteId
	LEFT JOIN [dbo].[TestEquipment] t
	ON t.TENumber = j.TENumber;
END