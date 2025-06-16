CREATE TABLE [dbo].[Calibration_Procedures] (
    [CalProc ID]    INT            IDENTITY (1, 1) NOT NULL,
    [CalProc]       NVARCHAR (50)  NULL,
    [CalProcDesc]   NVARCHAR (200) NULL,
    [LastUpdatedBy] NVARCHAR (50)  NULL,
    CONSTRAINT [aaaaaCalibration_Procedures_PK] PRIMARY KEY NONCLUSTERED ([CalProc ID] ASC)
);


GO
EXECUTE sp_addextendedproperty @name = N'UnicodeCompression', @value = N'True', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Procedures', @level2type = N'COLUMN', @level2name = N'CalProcDesc';


GO
EXECUTE sp_addextendedproperty @name = N'Type', @value = N'10', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Procedures', @level2type = N'COLUMN', @level2name = N'CalProcDesc';


GO
EXECUTE sp_addextendedproperty @name = N'SourceTable', @value = N'Calibration_Procedures', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Procedures', @level2type = N'COLUMN', @level2name = N'CalProcDesc';


GO
EXECUTE sp_addextendedproperty @name = N'SourceField', @value = N'CalProcDesc', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Procedures', @level2type = N'COLUMN', @level2name = N'CalProcDesc';


GO
EXECUTE sp_addextendedproperty @name = N'Size', @value = N'200', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Procedures', @level2type = N'COLUMN', @level2name = N'CalProcDesc';


GO
EXECUTE sp_addextendedproperty @name = N'Required', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Procedures', @level2type = N'COLUMN', @level2name = N'CalProcDesc';


GO
EXECUTE sp_addextendedproperty @name = N'OrdinalPosition', @value = N'3', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Procedures', @level2type = N'COLUMN', @level2name = N'CalProcDesc';


GO
EXECUTE sp_addextendedproperty @name = N'Name', @value = N'CalProcDesc', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Procedures', @level2type = N'COLUMN', @level2name = N'CalProcDesc';


GO
EXECUTE sp_addextendedproperty @name = N'MS_IMESentMode', @value = N'3', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Procedures', @level2type = N'COLUMN', @level2name = N'CalProcDesc';


GO
EXECUTE sp_addextendedproperty @name = N'MS_IMEMode', @value = N'0', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Procedures', @level2type = N'COLUMN', @level2name = N'CalProcDesc';


GO
EXECUTE sp_addextendedproperty @name = N'MS_DisplayControl', @value = N'109', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Procedures', @level2type = N'COLUMN', @level2name = N'CalProcDesc';


GO
EXECUTE sp_addextendedproperty @name = N'MS_Description', @value = N'Description of Calibration Procedure', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Procedures', @level2type = N'COLUMN', @level2name = N'CalProcDesc';


GO
EXECUTE sp_addextendedproperty @name = N'GUID', @value = N'䟢偠侙喧梅昕', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Procedures', @level2type = N'COLUMN', @level2name = N'CalProcDesc';


GO
EXECUTE sp_addextendedproperty @name = N'DataUpdatable', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Procedures', @level2type = N'COLUMN', @level2name = N'CalProcDesc';


GO
EXECUTE sp_addextendedproperty @name = N'ColumnWidth', @value = N'2625', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Procedures', @level2type = N'COLUMN', @level2name = N'CalProcDesc';


GO
EXECUTE sp_addextendedproperty @name = N'ColumnOrder', @value = N'0', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Procedures', @level2type = N'COLUMN', @level2name = N'CalProcDesc';


GO
EXECUTE sp_addextendedproperty @name = N'ColumnHidden', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Procedures', @level2type = N'COLUMN', @level2name = N'CalProcDesc';


GO
EXECUTE sp_addextendedproperty @name = N'CollatingOrder', @value = N'1033', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Procedures', @level2type = N'COLUMN', @level2name = N'CalProcDesc';


GO
EXECUTE sp_addextendedproperty @name = N'Attributes', @value = N'2', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Procedures', @level2type = N'COLUMN', @level2name = N'CalProcDesc';


GO
EXECUTE sp_addextendedproperty @name = N'AppendOnly', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Procedures', @level2type = N'COLUMN', @level2name = N'CalProcDesc';


GO
EXECUTE sp_addextendedproperty @name = N'AllowZeroLength', @value = N'True', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Procedures', @level2type = N'COLUMN', @level2name = N'CalProcDesc';


GO
EXECUTE sp_addextendedproperty @name = N'UnicodeCompression', @value = N'True', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Procedures', @level2type = N'COLUMN', @level2name = N'CalProc';


GO
EXECUTE sp_addextendedproperty @name = N'Type', @value = N'10', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Procedures', @level2type = N'COLUMN', @level2name = N'CalProc';


GO
EXECUTE sp_addextendedproperty @name = N'SourceTable', @value = N'Calibration_Procedures', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Procedures', @level2type = N'COLUMN', @level2name = N'CalProc';


GO
EXECUTE sp_addextendedproperty @name = N'SourceField', @value = N'CalProc', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Procedures', @level2type = N'COLUMN', @level2name = N'CalProc';


GO
EXECUTE sp_addextendedproperty @name = N'Size', @value = N'50', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Procedures', @level2type = N'COLUMN', @level2name = N'CalProc';


GO
EXECUTE sp_addextendedproperty @name = N'Required', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Procedures', @level2type = N'COLUMN', @level2name = N'CalProc';


GO
EXECUTE sp_addextendedproperty @name = N'OrdinalPosition', @value = N'2', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Procedures', @level2type = N'COLUMN', @level2name = N'CalProc';


GO
EXECUTE sp_addextendedproperty @name = N'Name', @value = N'CalProc', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Procedures', @level2type = N'COLUMN', @level2name = N'CalProc';


GO
EXECUTE sp_addextendedproperty @name = N'MS_IMESentMode', @value = N'3', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Procedures', @level2type = N'COLUMN', @level2name = N'CalProc';


GO
EXECUTE sp_addextendedproperty @name = N'MS_IMEMode', @value = N'0', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Procedures', @level2type = N'COLUMN', @level2name = N'CalProc';


GO
EXECUTE sp_addextendedproperty @name = N'MS_DisplayControl', @value = N'109', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Procedures', @level2type = N'COLUMN', @level2name = N'CalProc';


GO
EXECUTE sp_addextendedproperty @name = N'MS_Description', @value = N'Name of Calibration Procedure', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Procedures', @level2type = N'COLUMN', @level2name = N'CalProc';


GO
EXECUTE sp_addextendedproperty @name = N'GUID', @value = N'揄抌鏯伬鞊꒭ﲏ檶', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Procedures', @level2type = N'COLUMN', @level2name = N'CalProc';


GO
EXECUTE sp_addextendedproperty @name = N'DataUpdatable', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Procedures', @level2type = N'COLUMN', @level2name = N'CalProc';


GO
EXECUTE sp_addextendedproperty @name = N'ColumnWidth', @value = N'3060', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Procedures', @level2type = N'COLUMN', @level2name = N'CalProc';


GO
EXECUTE sp_addextendedproperty @name = N'ColumnOrder', @value = N'0', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Procedures', @level2type = N'COLUMN', @level2name = N'CalProc';


GO
EXECUTE sp_addextendedproperty @name = N'ColumnHidden', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Procedures', @level2type = N'COLUMN', @level2name = N'CalProc';


GO
EXECUTE sp_addextendedproperty @name = N'CollatingOrder', @value = N'1033', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Procedures', @level2type = N'COLUMN', @level2name = N'CalProc';


GO
EXECUTE sp_addextendedproperty @name = N'Attributes', @value = N'2', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Procedures', @level2type = N'COLUMN', @level2name = N'CalProc';


GO
EXECUTE sp_addextendedproperty @name = N'AppendOnly', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Procedures', @level2type = N'COLUMN', @level2name = N'CalProc';


GO
EXECUTE sp_addextendedproperty @name = N'AllowZeroLength', @value = N'True', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Procedures', @level2type = N'COLUMN', @level2name = N'CalProc';


GO
EXECUTE sp_addextendedproperty @name = N'Type', @value = N'4', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Procedures', @level2type = N'COLUMN', @level2name = N'CalProc ID';


GO
EXECUTE sp_addextendedproperty @name = N'SourceTable', @value = N'Calibration_Procedures', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Procedures', @level2type = N'COLUMN', @level2name = N'CalProc ID';


GO
EXECUTE sp_addextendedproperty @name = N'SourceField', @value = N'CalProc ID', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Procedures', @level2type = N'COLUMN', @level2name = N'CalProc ID';


GO
EXECUTE sp_addextendedproperty @name = N'Size', @value = N'4', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Procedures', @level2type = N'COLUMN', @level2name = N'CalProc ID';


GO
EXECUTE sp_addextendedproperty @name = N'Required', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Procedures', @level2type = N'COLUMN', @level2name = N'CalProc ID';


GO
EXECUTE sp_addextendedproperty @name = N'OrdinalPosition', @value = N'1', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Procedures', @level2type = N'COLUMN', @level2name = N'CalProc ID';


GO
EXECUTE sp_addextendedproperty @name = N'Name', @value = N'CalProc ID', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Procedures', @level2type = N'COLUMN', @level2name = N'CalProc ID';


GO
EXECUTE sp_addextendedproperty @name = N'MS_Description', @value = N'Calibration Procedure ID', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Procedures', @level2type = N'COLUMN', @level2name = N'CalProc ID';


GO
EXECUTE sp_addextendedproperty @name = N'GUID', @value = N'ꐸ瓕翪䏿䪵ꇍ䯯厬', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Procedures', @level2type = N'COLUMN', @level2name = N'CalProc ID';


GO
EXECUTE sp_addextendedproperty @name = N'DataUpdatable', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Procedures', @level2type = N'COLUMN', @level2name = N'CalProc ID';


GO
EXECUTE sp_addextendedproperty @name = N'ColumnWidth', @value = N'1860', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Procedures', @level2type = N'COLUMN', @level2name = N'CalProc ID';


GO
EXECUTE sp_addextendedproperty @name = N'ColumnOrder', @value = N'0', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Procedures', @level2type = N'COLUMN', @level2name = N'CalProc ID';


GO
EXECUTE sp_addextendedproperty @name = N'ColumnHidden', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Procedures', @level2type = N'COLUMN', @level2name = N'CalProc ID';


GO
EXECUTE sp_addextendedproperty @name = N'CollatingOrder', @value = N'1033', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Procedures', @level2type = N'COLUMN', @level2name = N'CalProc ID';


GO
EXECUTE sp_addextendedproperty @name = N'Attributes', @value = N'17', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Procedures', @level2type = N'COLUMN', @level2name = N'CalProc ID';


GO
EXECUTE sp_addextendedproperty @name = N'AppendOnly', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Procedures', @level2type = N'COLUMN', @level2name = N'CalProc ID';


GO
EXECUTE sp_addextendedproperty @name = N'AllowZeroLength', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Procedures', @level2type = N'COLUMN', @level2name = N'CalProc ID';


GO
EXECUTE sp_addextendedproperty @name = N'Updatable', @value = N'True', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Procedures';


GO
EXECUTE sp_addextendedproperty @name = N'RecordCount', @value = N'271', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Procedures';


GO
EXECUTE sp_addextendedproperty @name = N'Name', @value = N'Calibration_Procedures', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Procedures';


GO
EXECUTE sp_addextendedproperty @name = N'MS_Orientation', @value = N'0', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Procedures';


GO
EXECUTE sp_addextendedproperty @name = N'MS_OrderByOn', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Procedures';


GO
EXECUTE sp_addextendedproperty @name = N'MS_DefaultView', @value = N'2', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Procedures';


GO
EXECUTE sp_addextendedproperty @name = N'LastUpdated', @value = N'11/08/2005 16:34:10', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Procedures';


GO
EXECUTE sp_addextendedproperty @name = N'DateCreated', @value = N'25/01/2005 08:55:58', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Procedures';


GO
EXECUTE sp_addextendedproperty @name = N'Attributes', @value = N'0', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Procedures';

