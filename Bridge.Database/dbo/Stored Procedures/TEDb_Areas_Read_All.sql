

-- =============================================
-- Author:		<Author,,Name>
-- Create date: <Create Date,,>
-- Description:	<Description,,>
-- =============================================
CREATE PROCEDURE [dbo].[TEDb_Areas_Read_All]
	-- Add the parameters for the stored procedure here
AS
BEGIN
	-- SET NOCOUNT ON added to prevent extra result sets from
	-- interfering with SELECT statements.
	SET NOCOUNT ON;

    -- Insert statements for procedure here
	SELECT [AreaID] AS 'AreaId', [Area_Description] AS 'AreaDescription', [Barcode_Text] AS 'BarcodeText', [ForUseInTEDb], [ForUseInMachTS], [SiteID] AS 'SiteId' FROM [TE-Dev-Copy].[dbo].[Areas]
END