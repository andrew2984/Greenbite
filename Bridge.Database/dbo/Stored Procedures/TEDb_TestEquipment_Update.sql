


-- =============================================
-- Author:		<Author,,Name>
-- Create date: <Create Date,,>
-- Description:	<Description,,>
-- =============================================
CREATE PROCEDURE [dbo].[TEDb_TestEquipment_Update]
	-- Add the parameters for the stored procedure here
	@TENumber int,
	@ManufacturerId int NULL,
	@EquipmentTypeId int NULL,
	@SerialNumber nvarchar(MAX) NULL,
	@VersionNumber nvarchar(MAX) NULL,
	@ModelName nvarchar(MAX) NULL,
	@Description nvarchar(MAX) NULL,
	@Firmware nvarchar(MAX) NULL,
	@GeneralComments nvarchar(MAX) NULL,
	@DepartmentNumber nvarchar(MAX) NULL,
	@EMC int NULL,
	@INV int NULL,

	@CalibrationTypeId nvarchar(25) NULL,
	@StatusInHouse bit,
	@StatusInRepair bit,
	@StatusInstability bit,
	@LastCalById int NULL,
	@LastCalOn datetime NULL,
	@CalDuration float NULL,
	@CalDurationEng float NULL,
	@CalRepNo nvarchar(MAX) NULL,
	@CalCost money NULL,
	@CalPeriodMonths int NULL,
	@CalExtensionPeriodDays int NULL,
	@CalExpiryDate datetime NULL,
	@CalApproval bit,
	@DateSent datetime NULL,
	@DateReturned datetime NULL,
	@ACPowered bit,
	@PATTestedById int NULL,
	@PATTestDate datetime NULL,
	@CalProcedureId int NULL,
	@CalRange nvarchar(MAX) NULL,
	@CalComments nvarchar(MAX) NULL,

	@PurchaseCost money NULL,
	@PurchaseDate datetime NULL,
	@WarrantyExpiryDate datetime NULL,
	@R3AssetNo nvarchar(MAX) NULL,
	@ReplacementCost money NULL,
	@EstimationDate datetime NULL,

	@Username nvarchar(MAX)
AS
BEGIN
	-- SET NOCOUNT ON added to prevent extra result sets from
	-- interfering with SELECT statements.
	SET NOCOUNT ON;

    -- Insert statements for procedure here
	BEGIN TRANSACTION

	UPDATE [TE-Dev].dbo.[Equipment_Info]
	SET [ManufID] = @ManufacturerId,
		[EquipID] = @EquipmentTypeId,
		[Serial] = @SerialNumber,
		[SoftVersion] = @VersionNumber,
		[Model] = @ModelName,
		[Description] = @Description,
		[Firmware] = @Firmware,
		[GCom] = @GeneralComments,
		[LastUpdatedBy] = @Username
	WHERE [TE Number] = @TENumber

	UPDATE [TE-Dev].dbo.[Calibration_Info]
	SET [Dep] = @DepartmentNumber,
		[EMC] = @EMC,
		[INV] = @INV,
		[CalType] = @CalibrationTypeId,
		[KeepInhouse] = @StatusInHouse,
		[InRepair] = @StatusInRepair,
		[CheckingInstability] = @StatusInstability,
		[LCalBy] = @LastCalById,
		[LCalDate] = @LastCalOn,
		[LCalTime] = @CalDuration,
		[LCalEngTime] = @CalDurationEng,
		[LCalRep] = @CalRepNo,
		[LCalCost] = @CalCost,
		[CalPer] = @CalPeriodMonths,
		[CalExtension] = @CalExtensionPeriodDays,
		[NCalDue] = @CalExpiryDate,
		[RequiresApproval] = @CalApproval,
		[DOut] = @DateSent,
		[DIn] = @DateReturned,
		[ACPowered] = @ACPowered,
		[LPTBy] = @PATTestedById,
		[LPTDate] = @PATTestDate,
		[CalProc] = @CalProcedureId,
		[CalRange] = @CalRange,
		[CalCom] = @CalComments,
		[PCost] = @PurchaseCost,
		[PDate] = @PurchaseDate,
		[WarrentyExp] = @WarrantyExpiryDate,
		[R3Asset] = @R3AssetNo,
		[EstimatedValue] = @ReplacementCost,
		[Estmationdate] = @EstimationDate,
		[LastUpdatedBy] = @Username
	WHERE [TE Number] = @TENumber

	COMMIT
END