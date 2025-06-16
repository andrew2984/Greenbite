CREATE TABLE [dbo].[Calibration_Engineers] (
    [CalEngID]       INT           IDENTITY (1, 1) NOT NULL,
    [CalibrationEng] NVARCHAR (50) NULL,
    CONSTRAINT [aaaaaCalibration_Engineers_PK] PRIMARY KEY NONCLUSTERED ([CalEngID] ASC)
);


GO
EXECUTE sp_addextendedproperty @name = N'UnicodeCompression', @value = N'True', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Engineers', @level2type = N'COLUMN', @level2name = N'CalibrationEng';


GO
EXECUTE sp_addextendedproperty @name = N'Type', @value = N'10', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Engineers', @level2type = N'COLUMN', @level2name = N'CalibrationEng';


GO
EXECUTE sp_addextendedproperty @name = N'SourceTable', @value = N'Calibration_Engineers', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Engineers', @level2type = N'COLUMN', @level2name = N'CalibrationEng';


GO
EXECUTE sp_addextendedproperty @name = N'SourceField', @value = N'CalibrationEng', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Engineers', @level2type = N'COLUMN', @level2name = N'CalibrationEng';


GO
EXECUTE sp_addextendedproperty @name = N'Size', @value = N'50', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Engineers', @level2type = N'COLUMN', @level2name = N'CalibrationEng';


GO
EXECUTE sp_addextendedproperty @name = N'Required', @value = N'True', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Engineers', @level2type = N'COLUMN', @level2name = N'CalibrationEng';


GO
EXECUTE sp_addextendedproperty @name = N'OrdinalPosition', @value = N'1', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Engineers', @level2type = N'COLUMN', @level2name = N'CalibrationEng';


GO
EXECUTE sp_addextendedproperty @name = N'Name', @value = N'CalibrationEng', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Engineers', @level2type = N'COLUMN', @level2name = N'CalibrationEng';


GO
EXECUTE sp_addextendedproperty @name = N'MS_IMESentMode', @value = N'3', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Engineers', @level2type = N'COLUMN', @level2name = N'CalibrationEng';


GO
EXECUTE sp_addextendedproperty @name = N'MS_IMEMode', @value = N'0', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Engineers', @level2type = N'COLUMN', @level2name = N'CalibrationEng';


GO
EXECUTE sp_addextendedproperty @name = N'MS_DisplayControl', @value = N'109', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Engineers', @level2type = N'COLUMN', @level2name = N'CalibrationEng';


GO
EXECUTE sp_addextendedproperty @name = N'DataUpdatable', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Engineers', @level2type = N'COLUMN', @level2name = N'CalibrationEng';


GO
EXECUTE sp_addextendedproperty @name = N'ColumnWidth', @value = N'-1', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Engineers', @level2type = N'COLUMN', @level2name = N'CalibrationEng';


GO
EXECUTE sp_addextendedproperty @name = N'ColumnOrder', @value = N'0', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Engineers', @level2type = N'COLUMN', @level2name = N'CalibrationEng';


GO
EXECUTE sp_addextendedproperty @name = N'ColumnHidden', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Engineers', @level2type = N'COLUMN', @level2name = N'CalibrationEng';


GO
EXECUTE sp_addextendedproperty @name = N'CollatingOrder', @value = N'1033', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Engineers', @level2type = N'COLUMN', @level2name = N'CalibrationEng';


GO
EXECUTE sp_addextendedproperty @name = N'Attributes', @value = N'2', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Engineers', @level2type = N'COLUMN', @level2name = N'CalibrationEng';


GO
EXECUTE sp_addextendedproperty @name = N'AppendOnly', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Engineers', @level2type = N'COLUMN', @level2name = N'CalibrationEng';


GO
EXECUTE sp_addextendedproperty @name = N'AllowZeroLength', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Engineers', @level2type = N'COLUMN', @level2name = N'CalibrationEng';


GO
EXECUTE sp_addextendedproperty @name = N'Type', @value = N'4', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Engineers', @level2type = N'COLUMN', @level2name = N'CalEngID';


GO
EXECUTE sp_addextendedproperty @name = N'SourceTable', @value = N'Calibration_Engineers', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Engineers', @level2type = N'COLUMN', @level2name = N'CalEngID';


GO
EXECUTE sp_addextendedproperty @name = N'SourceField', @value = N'CalEngID', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Engineers', @level2type = N'COLUMN', @level2name = N'CalEngID';


GO
EXECUTE sp_addextendedproperty @name = N'Size', @value = N'4', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Engineers', @level2type = N'COLUMN', @level2name = N'CalEngID';


GO
EXECUTE sp_addextendedproperty @name = N'Required', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Engineers', @level2type = N'COLUMN', @level2name = N'CalEngID';


GO
EXECUTE sp_addextendedproperty @name = N'OrdinalPosition', @value = N'0', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Engineers', @level2type = N'COLUMN', @level2name = N'CalEngID';


GO
EXECUTE sp_addextendedproperty @name = N'Name', @value = N'CalEngID', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Engineers', @level2type = N'COLUMN', @level2name = N'CalEngID';


GO
EXECUTE sp_addextendedproperty @name = N'DataUpdatable', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Engineers', @level2type = N'COLUMN', @level2name = N'CalEngID';


GO
EXECUTE sp_addextendedproperty @name = N'ColumnWidth', @value = N'-1', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Engineers', @level2type = N'COLUMN', @level2name = N'CalEngID';


GO
EXECUTE sp_addextendedproperty @name = N'ColumnOrder', @value = N'0', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Engineers', @level2type = N'COLUMN', @level2name = N'CalEngID';


GO
EXECUTE sp_addextendedproperty @name = N'ColumnHidden', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Engineers', @level2type = N'COLUMN', @level2name = N'CalEngID';


GO
EXECUTE sp_addextendedproperty @name = N'CollatingOrder', @value = N'1033', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Engineers', @level2type = N'COLUMN', @level2name = N'CalEngID';


GO
EXECUTE sp_addextendedproperty @name = N'Attributes', @value = N'17', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Engineers', @level2type = N'COLUMN', @level2name = N'CalEngID';


GO
EXECUTE sp_addextendedproperty @name = N'AppendOnly', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Engineers', @level2type = N'COLUMN', @level2name = N'CalEngID';


GO
EXECUTE sp_addextendedproperty @name = N'AllowZeroLength', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Engineers', @level2type = N'COLUMN', @level2name = N'CalEngID';


GO
EXECUTE sp_addextendedproperty @name = N'Updatable', @value = N'True', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Engineers';


GO
EXECUTE sp_addextendedproperty @name = N'RecordCount', @value = N'12', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Engineers';


GO
EXECUTE sp_addextendedproperty @name = N'Name', @value = N'Calibration_Engineers', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Engineers';


GO
EXECUTE sp_addextendedproperty @name = N'MS_Orientation', @value = N'0', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Engineers';


GO
EXECUTE sp_addextendedproperty @name = N'MS_OrderByOn', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Engineers';


GO
EXECUTE sp_addextendedproperty @name = N'MS_DefaultView', @value = N'2', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Engineers';


GO
EXECUTE sp_addextendedproperty @name = N'LastUpdated', @value = N'15/09/2005 11:22:38', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Engineers';


GO
EXECUTE sp_addextendedproperty @name = N'DateCreated', @value = N'15/09/2005 11:22:37', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Engineers';


GO
EXECUTE sp_addextendedproperty @name = N'Attributes', @value = N'0', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Engineers';

