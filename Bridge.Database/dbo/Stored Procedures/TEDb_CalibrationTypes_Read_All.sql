


-- =============================================
-- Author:		<Author,,Name>
-- Create date: <Create Date,,>
-- Description:	<Description,,>
-- =============================================
CREATE PROCEDURE [dbo].[TEDb_CalibrationTypes_Read_All]
	-- Add the parameters for the stored procedure here
AS
BEGIN
	-- SET NOCOUNT ON added to prevent extra result sets from
	-- interfering with SELECT statements.
	SET NOCOUNT ON;

    -- Insert statements for procedure here
	SELECT [Cal ID] AS 'CalibrationTypeId', [CalTypeDesc] AS 'CalibrationTypeDescription' FROM [TE-Dev].[dbo].[Calibration_Types]
END