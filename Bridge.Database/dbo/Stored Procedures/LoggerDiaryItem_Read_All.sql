

-- =============================================
-- Author:		<Author,,Name>
-- Create date: <Create Date,,>
-- Description:	<Description,,>
-- =============================================
CREATE PROCEDURE [dbo].[LoggerDiaryItem_Read_All]
	-- Add the parameters for the stored procedure here
AS
BEGIN
	-- SET NOCOUNT ON added to prevent extra result sets from
	-- interfering with SELECT statements.
	SET NOCOUNT ON;

    -- Insert statements for procedure here

	-- TENumber is selected twice to populate parent and child properties
	SELECT  ldi.*,
			ldline.*,
			lcf.*,
			l.LoggerItemId,
			l.CMSNumber,
			l.DateApproved,
				[l].[TENumber],
				[l].[TENumber], 
				[t_manu].[ManName] AS 'ManufacturerName', 
				[t_equip_info].[Model],
				[t_equip_info].[Description],
				[t_cal_info].[NCalDue] AS 'CalibrationDueDate',
				[t_dep].[DepName] AS 'DepartmentName',
				[b_dep].[DepartmentNumber],
				[t_areas].[Area_Description] AS 'Location',
				[t_equip_types].[EquipCat] AS 'EquipmentType',
				[t_cal_types].[CalTypeDesc] AS 'CalibrationType',
				[t_cal_info].[LCalTime] AS 'EstimatedHoursToCalibrate',
				[t_cal_info].[EMC] AS 'EMCNumber',
				[t_cal_info].[INV] AS 'INVNumber',
				[t_equip_info].[Serial] AS 'SerialNumber',
				[t_equip_info].[JobNumber] AS 'JobNumber',
				[b_dep].[DepartmentRGB],
				COUNT([t_equip_info].[TE Number]) AS 'TimesUsed',
				[t_equip_info].[TE Number] AS 'TENumber', 
				[t_equip_info].[TE Number] AS 'TENumber', 
				[t_manu].[ManName] AS 'ManufacturerName', 
				[t_equip_info].[Model],
				[t_equip_info].[Description],
				[t_cal_info].[NCalDue] AS 'CalibrationDueDate',
				[t_dep].[DepName] AS 'DepartmentName',
				[b_dep].[DepartmentNumber],
				[t_areas].[Area_Description] AS 'Location',
				[t_equip_types].[EquipCat] AS 'EquipmentType',
				[t_cal_types].[CalTypeDesc] AS 'CalibrationType',
				[t_cal_info].[LCalTime] AS 'EstimatedHoursToCalibrate',
				[t_cal_info].[EMC] AS 'EMCNumber',
				[t_cal_info].[INV] AS 'INVNumber',
				[t_equip_info].[Serial] AS 'SerialNumber',
				[t_equip_info].[JobNumber] AS 'JobNumber',
				[b_dep].[DepartmentRGB],
				COUNT([t_equip_info].[TE Number]) AS 'TimesUsed',
				u.*,
				u.*
	FROM LoggerDiaryItem ldi
	LEFT OUTER JOIN [dbo].[Logger] l
	ON ldi.[LoggerItemId] = l.LoggerItemId
	LEFT OUTER JOIN [dbo].[LoggerDiaryLineItem] ldline
	ON ldline.[LoggerDiaryItemId] = ldi.[LoggerDiaryItemId]
	LEFT OUTER JOIN [dbo].[LoggerCorrectionFileLine] lcf
	ON lcf.[LoggerDiaryItemId] = ldi.[LoggerDiaryItemId]
	LEFT OUTER JOIN [TE-Dev-Copy].[dbo].[Equipment_Info] t_equip_info
	ON l.[TENumber] = t_equip_info.[TE Number]
	LEFT OUTER JOIN [TE-Dev-Copy].dbo.[Manufacturers] t_manu
	ON [t_equip_info].[ManufID] = [t_manu].[Manuf ID]
	LEFT OUTER JOIN [TE-Dev-Copy].dbo.[Equipment_Types] t_equip_types
	ON [t_equip_info].[EquipID] = [t_equip_types].[Equip ID]
	LEFT OUTER JOIN [TE-Dev-Copy].dbo.[Calibration_Info] t_cal_info
	ON [t_cal_info].[TE Number] = [t_equip_info].[TE Number]
	LEFT OUTER JOIN [TE-Dev-Copy].dbo.[Calibration_Types] t_cal_types
	ON [t_cal_types].[Cal ID] = [t_cal_info].[CalType]
	LEFT OUTER JOIN [TE-Dev-Copy].dbo.[Departments] t_dep
	ON [t_dep].Dep = [t_cal_info].Dep
	LEFT OUTER JOIN [dbo].[Department] b_dep
	ON ([b_dep].DepartmentNumber = [t_dep].Dep OR ([b_dep].DepartmentNumber IS NULL AND [t_dep].Dep IS NULL))
	LEFT OUTER JOIN [TE-Dev-Copy].dbo.[Areas] t_areas
	ON [t_areas].[AreaID] = [t_equip_info].[Location]
	LEFT OUTER JOIN [TE-Dev-Copy].dbo.[TEUsed] t_used
	ON [t_used].[TE Number] = [t_equip_info].[TE Number]
	LEFT OUTER JOIN [dbo].[User] u
	ON u.UserId = ldi.UserId
	GROUP BY	ldi.LoggerDiaryItemId,
				ldi.ReportNumber,
				ldi.ReportNumberFull,
				ldi.Temperature,
				ldi.Humidity,
				ldi.Voltage,
				ldi.WarmUpTime,
				ldi.LoggerItemId,
				ldi.UserId,
				ldi.CMSNumber,
				ldi.Customer,
				ldi.[Description],
				ldi.Model,
				ldi.SerialNumber,
				ldi.TENumber,
				ldline.[LoggerDiaryLineItemId],
				ldline.[Date],
				ldline.[LineContent],
				ldline.[LoggerDiaryItemId],
				lcf.[LoggerCorrectionFileLineId],
				lcf.[CorrectionFile],
				lcf.[FileName],
				lcf.[LoggerDiaryItemId],
				l.LoggerItemId,
				l.TENumber,
				l.CMSNumber,
				l.UserId,
				l.ScheduleItemId,
				l.DateApproved,
				b_dep.DepartmentRGB,
				[t_equip_info].[TE Number], 
				[t_manu].[ManName], 
				[t_equip_info].[Model],
				[t_equip_info].[Description],
				[t_cal_info].[NCalDue],
				[t_dep].[DepName],
				[b_dep].[DepartmentNumber],
				[t_areas].[Area_Description],
				[t_equip_types].[EquipCat],
				[t_cal_types].[CalTypeDesc],
				[t_cal_info].[LCalTime],
				[t_cal_info].[EMC],
				[t_cal_info].[INV],
				[t_equip_info].[Serial],
				[t_equip_info].[JobNumber],
				[b_dep].[DepartmentRGB],
				[u].[UserId],
				[u].[FirstName],
				[u].[LastName],
				[u].[RoleId],
				[u].[Username],
				[u].[IsDeleted]
END