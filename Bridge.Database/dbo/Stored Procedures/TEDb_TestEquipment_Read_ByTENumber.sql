

-- =============================================
-- Author:		<Author,,Name>
-- Create date: <Create Date,,>
-- Description:	<Description,,>
-- =============================================
CREATE PROCEDURE [dbo].[TEDb_TestEquipment_Read_ByTENumber]
	-- Add the parameters for the stored procedure here
	@TENumber int
	
AS
BEGIN
	-- SET NOCOUNT ON added to prevent extra result sets from
	-- interfering with SELECT statements.
	SET NOCOUNT ON;

    -- Insert statements for procedure here
	SELECT TOP 1 [t_equip_info].[TE Number] AS 'TENumber',  
		[t_manu].[ManName] AS 'ManufacturerName', 
		[t_equip_types].[EquipCat] AS 'EquipmentType',
		[t_equip_info].[Serial] AS 'SerialNumber',
		[t_equip_info].[SoftVersion] AS 'VersionNumber',
		[t_equip_info].[Model] AS 'ModelName',
		[t_equip_info].[Description],
		[t_equip_info].[Firmware] AS 'Firmware',
		[t_equip_info].[GCom] AS 'GeneralComments',
		[t_cal_info].[Dep] AS 'DepartmentNumber',
		[t_cal_info].[EMC],
		[t_cal_info].[INV],
		[t_cal_types].[CalTypeDesc] AS 'CalibrationType',
		CASE
			WHEN [t_cal_info].[Keepinhouse] = 'Yes' THEN 1
			ELSE 0
		END AS 'StatusInHouse',
		CASE
			WHEN [t_cal_info].[InRepair] = 'Yes' THEN 1
			ELSE 0
		END AS 'StatusInRepair',
		CASE
			WHEN [t_cal_info].[CheckingInstability] = 'Yes' THEN 1
			ELSE 0
		END AS 'StatusInstability',
		[t_cal_info].[LCalBy] AS 'LastCalBy',
		[t_cal_info].[LCalDate] AS 'LastCalOn',
		[t_cal_info].[LCalTime] AS 'CalDuration',
		[t_cal_info].[LCalEngTime] AS 'CalDurationEng',
		[t_cal_info].[LCalRep] AS 'CalRepNo',
		[t_cal_info].[LCalCost] AS 'CalCost',
		[t_cal_info].[CalPer] AS 'CalPeriodMonths',
		[t_cal_info].[CalExtension] AS 'CalExtensionPeriodDays',
		[t_cal_info].[NCalDue] AS 'CalExpiryDate',
		CASE
			WHEN [t_cal_info].[RequiresApproval] = 'Yes' THEN 1
			ELSE 0
		END AS 'CalApproval',
		[t_cal_info].[NCalDue] AS 'CalibrationDueDate',
		[t_cal_info].[DIn] AS 'DateSent',
		[t_cal_info].[DOut] AS 'DateReturned',
		CASE
			WHEN [t_cal_info].[ACPowered] = 'Yes' THEN 1
			ELSE 0
		END AS 'ACPowered',
		[t_LPTBy].[Name] AS 'PATTestedBy',
		[t_cal_info].[LPTDate] AS 'PATTestDate',
		[t_cal_info].[CalProc] AS 'CalProcedure',
		[t_cal_info].[CalRange],
		[t_cal_info].[CalCom] AS 'CalComments',
		[t_cal_info].[PCost] AS 'PurchaseCost',
		[t_cal_info].[PDate] AS 'PurchaseDate',
		[t_cal_info].[WarrentyExp] AS 'WarrantyExpiryDate',
		[t_cal_info].[R3Asset] AS 'R3AssetNo',
		[t_cal_info].[EstimatedValue] AS 'ReplacementCost',
		[t_cal_info].[Estmationdate] AS 'EstimationDate'
	FROM [TE-Dev].dbo.[Equipment_Info] t_equip_info
	LEFT JOIN [TE-Dev].dbo.[Manufacturers] t_manu
	ON [t_equip_info].[ManufID] = [t_manu].[Manuf ID]
	LEFT JOIN [TE-Dev].dbo.[Equipment_Types] t_equip_types
	ON [t_equip_info].[EquipID] = [t_equip_types].[Equip ID]
	LEFT JOIN [TE-Dev].dbo.[Calibration_Info] t_cal_info
	ON [t_cal_info].[TE Number] = [t_equip_info].[TE Number]
	LEFT JOIN [TE-Dev].dbo.[Calibration_Types] t_cal_types
	ON [t_cal_types].[Cal ID] = [t_cal_info].[CalType]
	LEFT JOIN [TE-Dev].dbo.[Departments] t_dep
	ON [t_dep].Dep = [t_cal_info].Dep
	LEFT JOIN [TE-Dev].dbo.[Areas] t_areas
	ON [t_areas].[AreaID] = [t_equip_info].[Location]
	LEFT JOIN [TE-Dev].dbo.[Calibration_House] t_LCalBy
	ON [t_cal_info].[LCalBy] = [t_LCalBy].[CalHouse ID]
	LEFT JOIN [TE-Dev].dbo.[Calibration_House] t_LPTBy
	ON [t_cal_info].[LPTBy] = [t_LCalby].[CalHouse ID]
	LEFT JOIN [TE-Dev].dbo.[Calibration_Procedures] t_cal_proc
	ON [t_cal_info].[CalProc] = [t_cal_proc].[CalProc ID]
	WHERE [t_equip_info].[TE Number] = @TENumber
	ORDEr BY [t_equip_info].[TE Number] DESC

END