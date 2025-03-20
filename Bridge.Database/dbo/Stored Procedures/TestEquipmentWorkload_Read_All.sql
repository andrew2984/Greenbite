
-- =============================================
-- Author:		<Author,,Name>
-- Create date: <Create Date,,>
-- Description:	<Description,,>
-- =============================================
CREATE PROCEDURE [dbo].[TestEquipmentWorkload_Read_All]
	-- Add the parameters for the stored procedure here
	
AS
BEGIN
	-- SET NOCOUNT ON added to prevent extra result sets from
	-- interfering with SELECT statements.
	SET NOCOUNT ON;

    -- Insert statements for procedure here
	SELECT [t_equip_info].[TE Number] AS 'TENumber',  
		[t_manu].[ManName] AS 'ManufacturerName', 
		[t_equip_types].[EquipCat] AS 'EquipmentType',
		[t_equip_info].[Model],
		[t_cal_types].[CalTypeDesc] AS 'CalibrationType',
		[t_cal_info].[NCalDue] AS 'CalibrationDueDate',
		[t_dep].[DepName] AS 'DepartmentName',
		[b_dep].[DepartmentRGB],
		[t_areas].[Area_Description] AS 'Location',
		COUNT([t_equip_info].[TE Number]) AS 'TimesUsed'
	FROM [TE-Dev-Copy].dbo.[Equipment_Info] t_equip_info
	JOIN [TE-Dev-Copy].dbo.[Manufacturers] t_manu
	ON [t_equip_info].[ManufID] = [t_manu].[Manuf ID]
	JOIN [TE-Dev-Copy].dbo.[Equipment_Types] t_equip_types
	ON [t_equip_info].[EquipID] = [t_equip_types].[Equip ID]
	JOIN [TE-Dev-Copy].dbo.[Calibration_Info] t_cal_info
	ON [t_cal_info].[TE Number] = [t_equip_info].[TE Number]
	JOIN [TE-Dev-Copy].dbo.[Calibration_Types] t_cal_types
	ON [t_cal_types].[Cal ID] = [t_cal_info].[CalType]
	JOIN [TE-Dev-Copy].dbo.[Departments] t_dep
	ON [t_dep].Dep = [t_cal_info].Dep
	JOIN [dbo].[Department] b_dep
	ON [b_dep].DepartmentId = [t_dep].Dep
	JOIN [TE-Dev-Copy].dbo.[Areas] t_areas
	ON [t_areas].[AreaID] = [t_equip_info].[Location]
	JOIN [TE-Dev-Copy].dbo.[TEUsed] t_used
	ON [t_used].[TE Number] = [t_equip_info].[TE Number]

	WHERE [t_used].[Date Used] >= DATEADD(YYYY, -5, CAST(CURRENT_TIMESTAMP AS DATE))
	GROUP BY [t_equip_info].[TE Number],
		[t_manu].[ManName], 
		[t_equip_types].[EquipCat],
		[t_equip_info].[Model],
		[t_cal_types].[CalTypeDesc],
		[t_cal_info].[NCalDue],
		[t_dep].[DepName],
		[b_dep].[DepartmentRGB],
		[t_areas].[Area_Description]
END