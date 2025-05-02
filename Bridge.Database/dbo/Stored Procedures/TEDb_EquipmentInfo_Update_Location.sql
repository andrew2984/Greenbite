

-- =============================================
-- Author:		<Author,,Name>
-- Create date: <Create Date,,>
-- Description:	<Description,,>
-- =============================================
CREATE PROCEDURE [dbo].[TEDb_EquipmentInfo_Update_Location]
	-- Add the parameters for the stored procedure here
	@TENumberList TENumberList READONLY,
	@AreaId int
AS
BEGIN
	-- SET NOCOUNT ON added to prevent extra result sets from
	-- interfering with SELECT statements.
	SET NOCOUNT ON;

    -- Insert statements for procedure here
	UPDATE [TE-Dev-Copy].[dbo].[Equipment_Info] 
	SET [Location] = @AreaId,
		[Location Date] = GETDATE()
	WHERE [TE Number] IN ( SELECT * FROM @TENumberList)

	SELECT @AreaId;
END