CREATE TABLE [dbo].[TestEquipment] (
    [TestEquipmentId]       INT           IDENTITY (1, 1) NOT NULL,
    [TENumber]              NVARCHAR (50) NOT NULL,
    [ManufacturerName]      NVARCHAR (50) NOT NULL,
    [ModelNo]               NVARCHAR (50) NOT NULL,
    [CalibrationExpiration] DATETIME      NULL,
    [DepartmentId]          INT           NULL,
    CONSTRAINT [PK_TestEquipment] PRIMARY KEY CLUSTERED ([TestEquipmentId] ASC)
);

