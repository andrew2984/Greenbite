

-- =============================================
-- Author:		<Author,,Name>
-- Create date: <Create Date,,>
-- Description:	<Description,,>
-- =============================================
CREATE PROCEDURE [dbo].[TEDb_EquipmentCategory_Read_All]
	-- Add the parameters for the stored procedure here
AS
BEGIN
	-- SET NOCOUNT ON added to prevent extra result sets from
	-- interfering with SELECT statements.
	SET NOCOUNT ON;

    -- Insert statements for procedure here
	SELECT [Equip ID] AS 'EquipmentTypeId', [EquipCat] AS 'Category', [LastUpdatedBy] FROM [TE-Dev-Copy].[dbo].[Equipment_Types]
END