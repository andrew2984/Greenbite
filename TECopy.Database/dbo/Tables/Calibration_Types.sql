CREATE TABLE [dbo].[Calibration_Types] (
    [Cal ID]      NVARCHAR (1)  NOT NULL,
    [CalTypeDesc] NVARCHAR (50) NULL,
    CONSTRAINT [aaaaaCalibration_Types_PK] PRIMARY KEY NONCLUSTERED ([Cal ID] ASC)
);


GO
EXECUTE sp_addextendedproperty @name = N'UnicodeCompression', @value = N'True', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Types', @level2type = N'COLUMN', @level2name = N'CalTypeDesc';


GO
EXECUTE sp_addextendedproperty @name = N'Type', @value = N'10', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Types', @level2type = N'COLUMN', @level2name = N'CalTypeDesc';


GO
EXECUTE sp_addextendedproperty @name = N'SourceTable', @value = N'Calibration_Types', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Types', @level2type = N'COLUMN', @level2name = N'CalTypeDesc';


GO
EXECUTE sp_addextendedproperty @name = N'SourceField', @value = N'CalTypeDesc', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Types', @level2type = N'COLUMN', @level2name = N'CalTypeDesc';


GO
EXECUTE sp_addextendedproperty @name = N'Size', @value = N'50', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Types', @level2type = N'COLUMN', @level2name = N'CalTypeDesc';


GO
EXECUTE sp_addextendedproperty @name = N'Required', @value = N'True', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Types', @level2type = N'COLUMN', @level2name = N'CalTypeDesc';


GO
EXECUTE sp_addextendedproperty @name = N'OrdinalPosition', @value = N'2', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Types', @level2type = N'COLUMN', @level2name = N'CalTypeDesc';


GO
EXECUTE sp_addextendedproperty @name = N'Name', @value = N'CalTypeDesc', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Types', @level2type = N'COLUMN', @level2name = N'CalTypeDesc';


GO
EXECUTE sp_addextendedproperty @name = N'MS_DisplayControl', @value = N'109', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Types', @level2type = N'COLUMN', @level2name = N'CalTypeDesc';


GO
EXECUTE sp_addextendedproperty @name = N'MS_Description', @value = N'Description of Calibration Types', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Types', @level2type = N'COLUMN', @level2name = N'CalTypeDesc';


GO
EXECUTE sp_addextendedproperty @name = N'GUID', @value = N'�﹞㬢䯼놬ˊᯤᾯ', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Types', @level2type = N'COLUMN', @level2name = N'CalTypeDesc';


GO
EXECUTE sp_addextendedproperty @name = N'DataUpdatable', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Types', @level2type = N'COLUMN', @level2name = N'CalTypeDesc';


GO
EXECUTE sp_addextendedproperty @name = N'ColumnWidth', @value = N'3060', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Types', @level2type = N'COLUMN', @level2name = N'CalTypeDesc';


GO
EXECUTE sp_addextendedproperty @name = N'ColumnOrder', @value = N'0', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Types', @level2type = N'COLUMN', @level2name = N'CalTypeDesc';


GO
EXECUTE sp_addextendedproperty @name = N'ColumnHidden', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Types', @level2type = N'COLUMN', @level2name = N'CalTypeDesc';


GO
EXECUTE sp_addextendedproperty @name = N'CollatingOrder', @value = N'1033', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Types', @level2type = N'COLUMN', @level2name = N'CalTypeDesc';


GO
EXECUTE sp_addextendedproperty @name = N'Attributes', @value = N'2', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Types', @level2type = N'COLUMN', @level2name = N'CalTypeDesc';


GO
EXECUTE sp_addextendedproperty @name = N'AppendOnly', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Types', @level2type = N'COLUMN', @level2name = N'CalTypeDesc';


GO
EXECUTE sp_addextendedproperty @name = N'AllowZeroLength', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Types', @level2type = N'COLUMN', @level2name = N'CalTypeDesc';


GO
EXECUTE sp_addextendedproperty @name = N'UnicodeCompression', @value = N'True', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Types', @level2type = N'COLUMN', @level2name = N'Cal ID';


GO
EXECUTE sp_addextendedproperty @name = N'Type', @value = N'10', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Types', @level2type = N'COLUMN', @level2name = N'Cal ID';


GO
EXECUTE sp_addextendedproperty @name = N'SourceTable', @value = N'Calibration_Types', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Types', @level2type = N'COLUMN', @level2name = N'Cal ID';


GO
EXECUTE sp_addextendedproperty @name = N'SourceField', @value = N'Cal ID', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Types', @level2type = N'COLUMN', @level2name = N'Cal ID';


GO
EXECUTE sp_addextendedproperty @name = N'Size', @value = N'1', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Types', @level2type = N'COLUMN', @level2name = N'Cal ID';


GO
EXECUTE sp_addextendedproperty @name = N'Required', @value = N'True', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Types', @level2type = N'COLUMN', @level2name = N'Cal ID';


GO
EXECUTE sp_addextendedproperty @name = N'OrdinalPosition', @value = N'1', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Types', @level2type = N'COLUMN', @level2name = N'Cal ID';


GO
EXECUTE sp_addextendedproperty @name = N'Name', @value = N'Cal ID', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Types', @level2type = N'COLUMN', @level2name = N'Cal ID';


GO
EXECUTE sp_addextendedproperty @name = N'MS_DisplayControl', @value = N'109', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Types', @level2type = N'COLUMN', @level2name = N'Cal ID';


GO
EXECUTE sp_addextendedproperty @name = N'MS_Description', @value = N'Calibration ID', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Types', @level2type = N'COLUMN', @level2name = N'Cal ID';


GO
EXECUTE sp_addextendedproperty @name = N'GUID', @value = N'꼛⿺씹䕓⦺㘈Ꞽ혱', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Types', @level2type = N'COLUMN', @level2name = N'Cal ID';


GO
EXECUTE sp_addextendedproperty @name = N'DataUpdatable', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Types', @level2type = N'COLUMN', @level2name = N'Cal ID';


GO
EXECUTE sp_addextendedproperty @name = N'ColumnWidth', @value = N'1860', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Types', @level2type = N'COLUMN', @level2name = N'Cal ID';


GO
EXECUTE sp_addextendedproperty @name = N'ColumnOrder', @value = N'0', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Types', @level2type = N'COLUMN', @level2name = N'Cal ID';


GO
EXECUTE sp_addextendedproperty @name = N'ColumnHidden', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Types', @level2type = N'COLUMN', @level2name = N'Cal ID';


GO
EXECUTE sp_addextendedproperty @name = N'CollatingOrder', @value = N'1033', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Types', @level2type = N'COLUMN', @level2name = N'Cal ID';


GO
EXECUTE sp_addextendedproperty @name = N'Attributes', @value = N'2', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Types', @level2type = N'COLUMN', @level2name = N'Cal ID';


GO
EXECUTE sp_addextendedproperty @name = N'AppendOnly', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Types', @level2type = N'COLUMN', @level2name = N'Cal ID';


GO
EXECUTE sp_addextendedproperty @name = N'AllowZeroLength', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Types', @level2type = N'COLUMN', @level2name = N'Cal ID';


GO
EXECUTE sp_addextendedproperty @name = N'Updatable', @value = N'True', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Types';


GO
EXECUTE sp_addextendedproperty @name = N'RecordCount', @value = N'10', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Types';


GO
EXECUTE sp_addextendedproperty @name = N'Name', @value = N'Calibration_Types', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Types';


GO
EXECUTE sp_addextendedproperty @name = N'MS_Orientation', @value = N'0', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Types';


GO
EXECUTE sp_addextendedproperty @name = N'MS_OrderByOn', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Types';


GO
EXECUTE sp_addextendedproperty @name = N'LastUpdated', @value = N'08/05/2006 09:24:46', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Types';


GO
EXECUTE sp_addextendedproperty @name = N'DateCreated', @value = N'25/01/2005 08:47:18', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Types';


GO
EXECUTE sp_addextendedproperty @name = N'Attributes', @value = N'0', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Types';

