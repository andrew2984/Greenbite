


-- =============================================
-- Author:		<Author,,Name>
-- Create date: <Create Date,,>
-- Description:	<Description,,>
-- =============================================
CREATE PROCEDURE [dbo].[TEDb_CalibrationProcedures_Read_All]
	-- Add the parameters for the stored procedure here
AS
BEGIN
	-- SET NOCOUNT ON added to prevent extra result sets from
	-- interfering with SELECT statements.
	SET NOCOUNT ON;

    -- Insert statements for procedure here
	SELECT [CalProc ID] AS 'CalibrationProcedureId', [CalProc] AS 'CalibrationProcedureName', [CalProcDesc] AS 'CalibrationProcedureDescription', [LastUpdatedBy] FROM [TE-Dev].[dbo].[Calibration_Procedures]
END