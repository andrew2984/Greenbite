CREATE TABLE [dbo].[Equipment_Info] (
    [TE Number]     INT             NOT NULL,
    [ManufID]       INT             NULL,
    [EquipID]       INT             NULL,
    [Model]         NVARCHAR (50)   NULL,
    [Description]   NVARCHAR (50)   NULL,
    [Serial]        NVARCHAR (50)   NULL,
    [Firmware]      NVARCHAR (50)   NULL,
    [SoftVersion]   NVARCHAR (50)   NULL,
    [GCom]          NVARCHAR (1000) NULL,
    [Location]      INT             NULL,
    [Location Date] DATETIME        NULL,
    [JobNumber]     NVARCHAR (50)   NULL,
    [Test]          INT             NULL,
    [T1FileN]       NVARCHAR (50)   NULL,
    [T2FileN]       NVARCHAR (50)   NULL,
    [T3FileN]       NVARCHAR (50)   NULL,
    [T4FileN]       NVARCHAR (50)   NULL,
    [T5FileN]       NVARCHAR (50)   NULL,
    [T6FileN]       NVARCHAR (50)   NULL,
    [T7FileN]       NVARCHAR (50)   NULL,
    [T8FileN]       NVARCHAR (50)   NULL,
    [T9FileN]       NVARCHAR (50)   NULL,
    [T10FileN]      NVARCHAR (50)   NULL,
    [T11FileN]      NVARCHAR (50)   NULL,
    [T12FileN]      NVARCHAR (50)   NULL,
    [T13FileN]      NVARCHAR (50)   NULL,
    [T14FileN]      NVARCHAR (50)   NULL,
    [T15FileN]      NVARCHAR (50)   NULL,
    [T1Desc]        NVARCHAR (50)   NULL,
    [T2Desc]        NVARCHAR (50)   NULL,
    [T3Desc]        NVARCHAR (50)   NULL,
    [T4Desc]        NVARCHAR (50)   NULL,
    [T5Desc]        NVARCHAR (50)   NULL,
    [T6Desc]        NVARCHAR (50)   NULL,
    [T7Desc]        NVARCHAR (50)   NULL,
    [T8Desc]        NVARCHAR (50)   NULL,
    [T9Desc]        NVARCHAR (50)   NULL,
    [T10Desc]       NVARCHAR (50)   NULL,
    [T11Desc]       NVARCHAR (50)   NULL,
    [T12Desc]       NVARCHAR (50)   NULL,
    [T13Desc]       NVARCHAR (50)   NULL,
    [T14Desc]       NVARCHAR (50)   NULL,
    [T15Desc]       NVARCHAR (50)   NULL,
    [LastUpdatedBy] NVARCHAR (50)   NULL,
    CONSTRAINT [aaaaaEquipment_Info_PK] PRIMARY KEY NONCLUSTERED ([TE Number] ASC)
);


GO
EXECUTE sp_addextendedproperty @name = N'UnicodeCompression', @value = N'True', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T15Desc';


GO
EXECUTE sp_addextendedproperty @name = N'Type', @value = N'10', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T15Desc';


GO
EXECUTE sp_addextendedproperty @name = N'TextAlign', @value = N'0', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T15Desc';


GO
EXECUTE sp_addextendedproperty @name = N'SourceTable', @value = N'Equipment_Info', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T15Desc';


GO
EXECUTE sp_addextendedproperty @name = N'SourceField', @value = N'T15Desc', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T15Desc';


GO
EXECUTE sp_addextendedproperty @name = N'Size', @value = N'50', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T15Desc';


GO
EXECUTE sp_addextendedproperty @name = N'Required', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T15Desc';


GO
EXECUTE sp_addextendedproperty @name = N'OrdinalPosition', @value = N'42', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T15Desc';


GO
EXECUTE sp_addextendedproperty @name = N'Name', @value = N'T15Desc', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T15Desc';


GO
EXECUTE sp_addextendedproperty @name = N'MS_IMESentMode', @value = N'3', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T15Desc';


GO
EXECUTE sp_addextendedproperty @name = N'MS_IMEMode', @value = N'0', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T15Desc';


GO
EXECUTE sp_addextendedproperty @name = N'MS_DisplayControl', @value = N'109', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T15Desc';


GO
EXECUTE sp_addextendedproperty @name = N'MS_Description', @value = N'Transducer Description', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T15Desc';


GO
EXECUTE sp_addextendedproperty @name = N'GUID', @value = N'愹圭凞佾꺌ꕝ咱㦴', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T15Desc';


GO
EXECUTE sp_addextendedproperty @name = N'DataUpdatable', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T15Desc';


GO
EXECUTE sp_addextendedproperty @name = N'ColumnWidth', @value = N'-1', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T15Desc';


GO
EXECUTE sp_addextendedproperty @name = N'ColumnOrder', @value = N'0', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T15Desc';


GO
EXECUTE sp_addextendedproperty @name = N'ColumnHidden', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T15Desc';


GO
EXECUTE sp_addextendedproperty @name = N'CollatingOrder', @value = N'1033', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T15Desc';


GO
EXECUTE sp_addextendedproperty @name = N'Attributes', @value = N'2', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T15Desc';


GO
EXECUTE sp_addextendedproperty @name = N'AppendOnly', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T15Desc';


GO
EXECUTE sp_addextendedproperty @name = N'AllowZeroLength', @value = N'True', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T15Desc';


GO
EXECUTE sp_addextendedproperty @name = N'AggregateType', @value = N'-1', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T15Desc';


GO
EXECUTE sp_addextendedproperty @name = N'UnicodeCompression', @value = N'True', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T14Desc';


GO
EXECUTE sp_addextendedproperty @name = N'Type', @value = N'10', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T14Desc';


GO
EXECUTE sp_addextendedproperty @name = N'TextAlign', @value = N'0', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T14Desc';


GO
EXECUTE sp_addextendedproperty @name = N'SourceTable', @value = N'Equipment_Info', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T14Desc';


GO
EXECUTE sp_addextendedproperty @name = N'SourceField', @value = N'T14Desc', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T14Desc';


GO
EXECUTE sp_addextendedproperty @name = N'Size', @value = N'50', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T14Desc';


GO
EXECUTE sp_addextendedproperty @name = N'Required', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T14Desc';


GO
EXECUTE sp_addextendedproperty @name = N'OrdinalPosition', @value = N'41', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T14Desc';


GO
EXECUTE sp_addextendedproperty @name = N'Name', @value = N'T14Desc', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T14Desc';


GO
EXECUTE sp_addextendedproperty @name = N'MS_IMESentMode', @value = N'3', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T14Desc';


GO
EXECUTE sp_addextendedproperty @name = N'MS_IMEMode', @value = N'0', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T14Desc';


GO
EXECUTE sp_addextendedproperty @name = N'MS_DisplayControl', @value = N'109', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T14Desc';


GO
EXECUTE sp_addextendedproperty @name = N'MS_Description', @value = N'Transducer Description', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T14Desc';


GO
EXECUTE sp_addextendedproperty @name = N'GUID', @value = N'盪旐꾂䩟ﺹꆔ罱', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T14Desc';


GO
EXECUTE sp_addextendedproperty @name = N'DataUpdatable', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T14Desc';


GO
EXECUTE sp_addextendedproperty @name = N'ColumnWidth', @value = N'-1', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T14Desc';


GO
EXECUTE sp_addextendedproperty @name = N'ColumnOrder', @value = N'0', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T14Desc';


GO
EXECUTE sp_addextendedproperty @name = N'ColumnHidden', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T14Desc';


GO
EXECUTE sp_addextendedproperty @name = N'CollatingOrder', @value = N'1033', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T14Desc';


GO
EXECUTE sp_addextendedproperty @name = N'Attributes', @value = N'2', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T14Desc';


GO
EXECUTE sp_addextendedproperty @name = N'AppendOnly', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T14Desc';


GO
EXECUTE sp_addextendedproperty @name = N'AllowZeroLength', @value = N'True', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T14Desc';


GO
EXECUTE sp_addextendedproperty @name = N'AggregateType', @value = N'-1', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T14Desc';


GO
EXECUTE sp_addextendedproperty @name = N'UnicodeCompression', @value = N'True', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T13Desc';


GO
EXECUTE sp_addextendedproperty @name = N'Type', @value = N'10', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T13Desc';


GO
EXECUTE sp_addextendedproperty @name = N'TextAlign', @value = N'0', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T13Desc';


GO
EXECUTE sp_addextendedproperty @name = N'SourceTable', @value = N'Equipment_Info', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T13Desc';


GO
EXECUTE sp_addextendedproperty @name = N'SourceField', @value = N'T13Desc', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T13Desc';


GO
EXECUTE sp_addextendedproperty @name = N'Size', @value = N'50', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T13Desc';


GO
EXECUTE sp_addextendedproperty @name = N'Required', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T13Desc';


GO
EXECUTE sp_addextendedproperty @name = N'OrdinalPosition', @value = N'40', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T13Desc';


GO
EXECUTE sp_addextendedproperty @name = N'Name', @value = N'T13Desc', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T13Desc';


GO
EXECUTE sp_addextendedproperty @name = N'MS_IMESentMode', @value = N'3', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T13Desc';


GO
EXECUTE sp_addextendedproperty @name = N'MS_IMEMode', @value = N'0', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T13Desc';


GO
EXECUTE sp_addextendedproperty @name = N'MS_DisplayControl', @value = N'109', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T13Desc';


GO
EXECUTE sp_addextendedproperty @name = N'MS_Description', @value = N'Transducer Description', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T13Desc';


GO
EXECUTE sp_addextendedproperty @name = N'GUID', @value = N'װუ䁈�⭨䯺緵', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T13Desc';


GO
EXECUTE sp_addextendedproperty @name = N'DataUpdatable', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T13Desc';


GO
EXECUTE sp_addextendedproperty @name = N'ColumnWidth', @value = N'-1', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T13Desc';


GO
EXECUTE sp_addextendedproperty @name = N'ColumnOrder', @value = N'0', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T13Desc';


GO
EXECUTE sp_addextendedproperty @name = N'ColumnHidden', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T13Desc';


GO
EXECUTE sp_addextendedproperty @name = N'CollatingOrder', @value = N'1033', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T13Desc';


GO
EXECUTE sp_addextendedproperty @name = N'Attributes', @value = N'2', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T13Desc';


GO
EXECUTE sp_addextendedproperty @name = N'AppendOnly', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T13Desc';


GO
EXECUTE sp_addextendedproperty @name = N'AllowZeroLength', @value = N'True', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T13Desc';


GO
EXECUTE sp_addextendedproperty @name = N'AggregateType', @value = N'-1', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T13Desc';


GO
EXECUTE sp_addextendedproperty @name = N'UnicodeCompression', @value = N'True', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T12Desc';


GO
EXECUTE sp_addextendedproperty @name = N'Type', @value = N'10', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T12Desc';


GO
EXECUTE sp_addextendedproperty @name = N'TextAlign', @value = N'0', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T12Desc';


GO
EXECUTE sp_addextendedproperty @name = N'SourceTable', @value = N'Equipment_Info', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T12Desc';


GO
EXECUTE sp_addextendedproperty @name = N'SourceField', @value = N'T12Desc', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T12Desc';


GO
EXECUTE sp_addextendedproperty @name = N'Size', @value = N'50', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T12Desc';


GO
EXECUTE sp_addextendedproperty @name = N'Required', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T12Desc';


GO
EXECUTE sp_addextendedproperty @name = N'OrdinalPosition', @value = N'39', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T12Desc';


GO
EXECUTE sp_addextendedproperty @name = N'Name', @value = N'T12Desc', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T12Desc';


GO
EXECUTE sp_addextendedproperty @name = N'MS_IMESentMode', @value = N'3', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T12Desc';


GO
EXECUTE sp_addextendedproperty @name = N'MS_IMEMode', @value = N'0', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T12Desc';


GO
EXECUTE sp_addextendedproperty @name = N'MS_DisplayControl', @value = N'109', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T12Desc';


GO
EXECUTE sp_addextendedproperty @name = N'MS_Description', @value = N'Transducer Description', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T12Desc';


GO
EXECUTE sp_addextendedproperty @name = N'GUID', @value = N'吀캙俔垆䨢뀶', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T12Desc';


GO
EXECUTE sp_addextendedproperty @name = N'DataUpdatable', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T12Desc';


GO
EXECUTE sp_addextendedproperty @name = N'ColumnWidth', @value = N'-1', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T12Desc';


GO
EXECUTE sp_addextendedproperty @name = N'ColumnOrder', @value = N'0', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T12Desc';


GO
EXECUTE sp_addextendedproperty @name = N'ColumnHidden', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T12Desc';


GO
EXECUTE sp_addextendedproperty @name = N'CollatingOrder', @value = N'1033', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T12Desc';


GO
EXECUTE sp_addextendedproperty @name = N'Attributes', @value = N'2', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T12Desc';


GO
EXECUTE sp_addextendedproperty @name = N'AppendOnly', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T12Desc';


GO
EXECUTE sp_addextendedproperty @name = N'AllowZeroLength', @value = N'True', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T12Desc';


GO
EXECUTE sp_addextendedproperty @name = N'AggregateType', @value = N'-1', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T12Desc';


GO
EXECUTE sp_addextendedproperty @name = N'UnicodeCompression', @value = N'True', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T11Desc';


GO
EXECUTE sp_addextendedproperty @name = N'Type', @value = N'10', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T11Desc';


GO
EXECUTE sp_addextendedproperty @name = N'TextAlign', @value = N'0', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T11Desc';


GO
EXECUTE sp_addextendedproperty @name = N'SourceTable', @value = N'Equipment_Info', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T11Desc';


GO
EXECUTE sp_addextendedproperty @name = N'SourceField', @value = N'T11Desc', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T11Desc';


GO
EXECUTE sp_addextendedproperty @name = N'Size', @value = N'50', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T11Desc';


GO
EXECUTE sp_addextendedproperty @name = N'Required', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T11Desc';


GO
EXECUTE sp_addextendedproperty @name = N'OrdinalPosition', @value = N'38', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T11Desc';


GO
EXECUTE sp_addextendedproperty @name = N'Name', @value = N'T11Desc', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T11Desc';


GO
EXECUTE sp_addextendedproperty @name = N'MS_IMESentMode', @value = N'3', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T11Desc';


GO
EXECUTE sp_addextendedproperty @name = N'MS_IMEMode', @value = N'0', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T11Desc';


GO
EXECUTE sp_addextendedproperty @name = N'MS_DisplayControl', @value = N'109', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T11Desc';


GO
EXECUTE sp_addextendedproperty @name = N'MS_Description', @value = N'Transducer Description', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T11Desc';


GO
EXECUTE sp_addextendedproperty @name = N'GUID', @value = N'䎥蘅⅗䷃厈岘镾巔', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T11Desc';


GO
EXECUTE sp_addextendedproperty @name = N'DataUpdatable', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T11Desc';


GO
EXECUTE sp_addextendedproperty @name = N'ColumnWidth', @value = N'-1', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T11Desc';


GO
EXECUTE sp_addextendedproperty @name = N'ColumnOrder', @value = N'0', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T11Desc';


GO
EXECUTE sp_addextendedproperty @name = N'ColumnHidden', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T11Desc';


GO
EXECUTE sp_addextendedproperty @name = N'CollatingOrder', @value = N'1033', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T11Desc';


GO
EXECUTE sp_addextendedproperty @name = N'Attributes', @value = N'2', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T11Desc';


GO
EXECUTE sp_addextendedproperty @name = N'AppendOnly', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T11Desc';


GO
EXECUTE sp_addextendedproperty @name = N'AllowZeroLength', @value = N'True', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T11Desc';


GO
EXECUTE sp_addextendedproperty @name = N'AggregateType', @value = N'-1', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T11Desc';


GO
EXECUTE sp_addextendedproperty @name = N'UnicodeCompression', @value = N'True', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T10Desc';


GO
EXECUTE sp_addextendedproperty @name = N'Type', @value = N'10', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T10Desc';


GO
EXECUTE sp_addextendedproperty @name = N'TextAlign', @value = N'0', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T10Desc';


GO
EXECUTE sp_addextendedproperty @name = N'SourceTable', @value = N'Equipment_Info', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T10Desc';


GO
EXECUTE sp_addextendedproperty @name = N'SourceField', @value = N'T10Desc', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T10Desc';


GO
EXECUTE sp_addextendedproperty @name = N'Size', @value = N'50', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T10Desc';


GO
EXECUTE sp_addextendedproperty @name = N'Required', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T10Desc';


GO
EXECUTE sp_addextendedproperty @name = N'OrdinalPosition', @value = N'37', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T10Desc';


GO
EXECUTE sp_addextendedproperty @name = N'Name', @value = N'T10Desc', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T10Desc';


GO
EXECUTE sp_addextendedproperty @name = N'MS_IMESentMode', @value = N'3', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T10Desc';


GO
EXECUTE sp_addextendedproperty @name = N'MS_IMEMode', @value = N'0', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T10Desc';


GO
EXECUTE sp_addextendedproperty @name = N'MS_DisplayControl', @value = N'109', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T10Desc';


GO
EXECUTE sp_addextendedproperty @name = N'MS_Description', @value = N'Transducer Description', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T10Desc';


GO
EXECUTE sp_addextendedproperty @name = N'GUID', @value = N'¡䉠踨䚭钷⢊ꩂ', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T10Desc';


GO
EXECUTE sp_addextendedproperty @name = N'DataUpdatable', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T10Desc';


GO
EXECUTE sp_addextendedproperty @name = N'ColumnWidth', @value = N'-1', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T10Desc';


GO
EXECUTE sp_addextendedproperty @name = N'ColumnOrder', @value = N'0', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T10Desc';


GO
EXECUTE sp_addextendedproperty @name = N'ColumnHidden', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T10Desc';


GO
EXECUTE sp_addextendedproperty @name = N'CollatingOrder', @value = N'1033', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T10Desc';


GO
EXECUTE sp_addextendedproperty @name = N'Attributes', @value = N'2', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T10Desc';


GO
EXECUTE sp_addextendedproperty @name = N'AppendOnly', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T10Desc';


GO
EXECUTE sp_addextendedproperty @name = N'AllowZeroLength', @value = N'True', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T10Desc';


GO
EXECUTE sp_addextendedproperty @name = N'AggregateType', @value = N'-1', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T10Desc';


GO
EXECUTE sp_addextendedproperty @name = N'UnicodeCompression', @value = N'True', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T9Desc';


GO
EXECUTE sp_addextendedproperty @name = N'Type', @value = N'10', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T9Desc';


GO
EXECUTE sp_addextendedproperty @name = N'TextAlign', @value = N'0', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T9Desc';


GO
EXECUTE sp_addextendedproperty @name = N'SourceTable', @value = N'Equipment_Info', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T9Desc';


GO
EXECUTE sp_addextendedproperty @name = N'SourceField', @value = N'T9Desc', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T9Desc';


GO
EXECUTE sp_addextendedproperty @name = N'Size', @value = N'50', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T9Desc';


GO
EXECUTE sp_addextendedproperty @name = N'Required', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T9Desc';


GO
EXECUTE sp_addextendedproperty @name = N'OrdinalPosition', @value = N'36', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T9Desc';


GO
EXECUTE sp_addextendedproperty @name = N'Name', @value = N'T9Desc', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T9Desc';


GO
EXECUTE sp_addextendedproperty @name = N'MS_IMESentMode', @value = N'3', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T9Desc';


GO
EXECUTE sp_addextendedproperty @name = N'MS_IMEMode', @value = N'0', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T9Desc';


GO
EXECUTE sp_addextendedproperty @name = N'MS_DisplayControl', @value = N'109', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T9Desc';


GO
EXECUTE sp_addextendedproperty @name = N'MS_Description', @value = N'Transducer Description', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T9Desc';


GO
EXECUTE sp_addextendedproperty @name = N'GUID', @value = N'䒩鉋䚜릊原钛儹', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T9Desc';


GO
EXECUTE sp_addextendedproperty @name = N'DataUpdatable', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T9Desc';


GO
EXECUTE sp_addextendedproperty @name = N'ColumnWidth', @value = N'-1', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T9Desc';


GO
EXECUTE sp_addextendedproperty @name = N'ColumnOrder', @value = N'0', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T9Desc';


GO
EXECUTE sp_addextendedproperty @name = N'ColumnHidden', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T9Desc';


GO
EXECUTE sp_addextendedproperty @name = N'CollatingOrder', @value = N'1033', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T9Desc';


GO
EXECUTE sp_addextendedproperty @name = N'Attributes', @value = N'2', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T9Desc';


GO
EXECUTE sp_addextendedproperty @name = N'AppendOnly', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T9Desc';


GO
EXECUTE sp_addextendedproperty @name = N'AllowZeroLength', @value = N'True', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T9Desc';


GO
EXECUTE sp_addextendedproperty @name = N'AggregateType', @value = N'-1', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T9Desc';


GO
EXECUTE sp_addextendedproperty @name = N'UnicodeCompression', @value = N'True', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T8Desc';


GO
EXECUTE sp_addextendedproperty @name = N'Type', @value = N'10', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T8Desc';


GO
EXECUTE sp_addextendedproperty @name = N'TextAlign', @value = N'0', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T8Desc';


GO
EXECUTE sp_addextendedproperty @name = N'SourceTable', @value = N'Equipment_Info', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T8Desc';


GO
EXECUTE sp_addextendedproperty @name = N'SourceField', @value = N'T8Desc', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T8Desc';


GO
EXECUTE sp_addextendedproperty @name = N'Size', @value = N'50', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T8Desc';


GO
EXECUTE sp_addextendedproperty @name = N'Required', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T8Desc';


GO
EXECUTE sp_addextendedproperty @name = N'OrdinalPosition', @value = N'35', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T8Desc';


GO
EXECUTE sp_addextendedproperty @name = N'Name', @value = N'T8Desc', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T8Desc';


GO
EXECUTE sp_addextendedproperty @name = N'MS_IMESentMode', @value = N'3', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T8Desc';


GO
EXECUTE sp_addextendedproperty @name = N'MS_IMEMode', @value = N'0', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T8Desc';


GO
EXECUTE sp_addextendedproperty @name = N'MS_DisplayControl', @value = N'109', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T8Desc';


GO
EXECUTE sp_addextendedproperty @name = N'MS_Description', @value = N'Transducer Description', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T8Desc';


GO
EXECUTE sp_addextendedproperty @name = N'GUID', @value = N'猈�毊䍭쒯襛棣緈', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T8Desc';


GO
EXECUTE sp_addextendedproperty @name = N'DataUpdatable', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T8Desc';


GO
EXECUTE sp_addextendedproperty @name = N'ColumnWidth', @value = N'-1', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T8Desc';


GO
EXECUTE sp_addextendedproperty @name = N'ColumnOrder', @value = N'0', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T8Desc';


GO
EXECUTE sp_addextendedproperty @name = N'ColumnHidden', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T8Desc';


GO
EXECUTE sp_addextendedproperty @name = N'CollatingOrder', @value = N'1033', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T8Desc';


GO
EXECUTE sp_addextendedproperty @name = N'Attributes', @value = N'2', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T8Desc';


GO
EXECUTE sp_addextendedproperty @name = N'AppendOnly', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T8Desc';


GO
EXECUTE sp_addextendedproperty @name = N'AllowZeroLength', @value = N'True', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T8Desc';


GO
EXECUTE sp_addextendedproperty @name = N'AggregateType', @value = N'-1', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T8Desc';


GO
EXECUTE sp_addextendedproperty @name = N'UnicodeCompression', @value = N'True', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T7Desc';


GO
EXECUTE sp_addextendedproperty @name = N'Type', @value = N'10', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T7Desc';


GO
EXECUTE sp_addextendedproperty @name = N'TextAlign', @value = N'0', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T7Desc';


GO
EXECUTE sp_addextendedproperty @name = N'SourceTable', @value = N'Equipment_Info', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T7Desc';


GO
EXECUTE sp_addextendedproperty @name = N'SourceField', @value = N'T7Desc', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T7Desc';


GO
EXECUTE sp_addextendedproperty @name = N'Size', @value = N'50', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T7Desc';


GO
EXECUTE sp_addextendedproperty @name = N'Required', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T7Desc';


GO
EXECUTE sp_addextendedproperty @name = N'OrdinalPosition', @value = N'34', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T7Desc';


GO
EXECUTE sp_addextendedproperty @name = N'Name', @value = N'T7Desc', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T7Desc';


GO
EXECUTE sp_addextendedproperty @name = N'MS_IMESentMode', @value = N'3', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T7Desc';


GO
EXECUTE sp_addextendedproperty @name = N'MS_IMEMode', @value = N'0', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T7Desc';


GO
EXECUTE sp_addextendedproperty @name = N'MS_DisplayControl', @value = N'109', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T7Desc';


GO
EXECUTE sp_addextendedproperty @name = N'MS_Description', @value = N'Transducer Description', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T7Desc';


GO
EXECUTE sp_addextendedproperty @name = N'GUID', @value = N'䙪ݏ䟧㊺ꧨ캝ꨓ', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T7Desc';


GO
EXECUTE sp_addextendedproperty @name = N'DataUpdatable', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T7Desc';


GO
EXECUTE sp_addextendedproperty @name = N'ColumnWidth', @value = N'-1', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T7Desc';


GO
EXECUTE sp_addextendedproperty @name = N'ColumnOrder', @value = N'0', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T7Desc';


GO
EXECUTE sp_addextendedproperty @name = N'ColumnHidden', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T7Desc';


GO
EXECUTE sp_addextendedproperty @name = N'CollatingOrder', @value = N'1033', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T7Desc';


GO
EXECUTE sp_addextendedproperty @name = N'Attributes', @value = N'2', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T7Desc';


GO
EXECUTE sp_addextendedproperty @name = N'AppendOnly', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T7Desc';


GO
EXECUTE sp_addextendedproperty @name = N'AllowZeroLength', @value = N'True', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T7Desc';


GO
EXECUTE sp_addextendedproperty @name = N'AggregateType', @value = N'-1', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T7Desc';


GO
EXECUTE sp_addextendedproperty @name = N'UnicodeCompression', @value = N'True', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T6Desc';


GO
EXECUTE sp_addextendedproperty @name = N'Type', @value = N'10', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T6Desc';


GO
EXECUTE sp_addextendedproperty @name = N'TextAlign', @value = N'0', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T6Desc';


GO
EXECUTE sp_addextendedproperty @name = N'SourceTable', @value = N'Equipment_Info', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T6Desc';


GO
EXECUTE sp_addextendedproperty @name = N'SourceField', @value = N'T6Desc', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T6Desc';


GO
EXECUTE sp_addextendedproperty @name = N'Size', @value = N'50', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T6Desc';


GO
EXECUTE sp_addextendedproperty @name = N'Required', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T6Desc';


GO
EXECUTE sp_addextendedproperty @name = N'OrdinalPosition', @value = N'33', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T6Desc';


GO
EXECUTE sp_addextendedproperty @name = N'Name', @value = N'T6Desc', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T6Desc';


GO
EXECUTE sp_addextendedproperty @name = N'MS_IMESentMode', @value = N'3', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T6Desc';


GO
EXECUTE sp_addextendedproperty @name = N'MS_IMEMode', @value = N'0', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T6Desc';


GO
EXECUTE sp_addextendedproperty @name = N'MS_DisplayControl', @value = N'109', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T6Desc';


GO
EXECUTE sp_addextendedproperty @name = N'MS_Description', @value = N'Transducer Description', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T6Desc';


GO
EXECUTE sp_addextendedproperty @name = N'GUID', @value = N'캯ᅆ哙䵗鎫࿿蠎䬿', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T6Desc';


GO
EXECUTE sp_addextendedproperty @name = N'DataUpdatable', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T6Desc';


GO
EXECUTE sp_addextendedproperty @name = N'ColumnWidth', @value = N'-1', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T6Desc';


GO
EXECUTE sp_addextendedproperty @name = N'ColumnOrder', @value = N'0', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T6Desc';


GO
EXECUTE sp_addextendedproperty @name = N'ColumnHidden', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T6Desc';


GO
EXECUTE sp_addextendedproperty @name = N'CollatingOrder', @value = N'1033', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T6Desc';


GO
EXECUTE sp_addextendedproperty @name = N'Attributes', @value = N'2', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T6Desc';


GO
EXECUTE sp_addextendedproperty @name = N'AppendOnly', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T6Desc';


GO
EXECUTE sp_addextendedproperty @name = N'AllowZeroLength', @value = N'True', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T6Desc';


GO
EXECUTE sp_addextendedproperty @name = N'AggregateType', @value = N'-1', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T6Desc';


GO
EXECUTE sp_addextendedproperty @name = N'UnicodeCompression', @value = N'True', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T5Desc';


GO
EXECUTE sp_addextendedproperty @name = N'Type', @value = N'10', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T5Desc';


GO
EXECUTE sp_addextendedproperty @name = N'TextAlign', @value = N'0', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T5Desc';


GO
EXECUTE sp_addextendedproperty @name = N'SourceTable', @value = N'Equipment_Info', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T5Desc';


GO
EXECUTE sp_addextendedproperty @name = N'SourceField', @value = N'T5Desc', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T5Desc';


GO
EXECUTE sp_addextendedproperty @name = N'Size', @value = N'50', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T5Desc';


GO
EXECUTE sp_addextendedproperty @name = N'Required', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T5Desc';


GO
EXECUTE sp_addextendedproperty @name = N'OrdinalPosition', @value = N'32', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T5Desc';


GO
EXECUTE sp_addextendedproperty @name = N'Name', @value = N'T5Desc', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T5Desc';


GO
EXECUTE sp_addextendedproperty @name = N'MS_IMESentMode', @value = N'3', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T5Desc';


GO
EXECUTE sp_addextendedproperty @name = N'MS_IMEMode', @value = N'0', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T5Desc';


GO
EXECUTE sp_addextendedproperty @name = N'MS_DisplayControl', @value = N'109', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T5Desc';


GO
EXECUTE sp_addextendedproperty @name = N'MS_Description', @value = N'Transducer Description', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T5Desc';


GO
EXECUTE sp_addextendedproperty @name = N'GUID', @value = N'洌ᕇ㓺䨄溧䭸멂', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T5Desc';


GO
EXECUTE sp_addextendedproperty @name = N'DataUpdatable', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T5Desc';


GO
EXECUTE sp_addextendedproperty @name = N'ColumnWidth', @value = N'-1', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T5Desc';


GO
EXECUTE sp_addextendedproperty @name = N'ColumnOrder', @value = N'0', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T5Desc';


GO
EXECUTE sp_addextendedproperty @name = N'ColumnHidden', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T5Desc';


GO
EXECUTE sp_addextendedproperty @name = N'CollatingOrder', @value = N'1033', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T5Desc';


GO
EXECUTE sp_addextendedproperty @name = N'Attributes', @value = N'2', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T5Desc';


GO
EXECUTE sp_addextendedproperty @name = N'AppendOnly', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T5Desc';


GO
EXECUTE sp_addextendedproperty @name = N'AllowZeroLength', @value = N'True', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T5Desc';


GO
EXECUTE sp_addextendedproperty @name = N'AggregateType', @value = N'-1', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T5Desc';


GO
EXECUTE sp_addextendedproperty @name = N'UnicodeCompression', @value = N'True', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T4Desc';


GO
EXECUTE sp_addextendedproperty @name = N'Type', @value = N'10', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T4Desc';


GO
EXECUTE sp_addextendedproperty @name = N'TextAlign', @value = N'0', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T4Desc';


GO
EXECUTE sp_addextendedproperty @name = N'SourceTable', @value = N'Equipment_Info', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T4Desc';


GO
EXECUTE sp_addextendedproperty @name = N'SourceField', @value = N'T4Desc', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T4Desc';


GO
EXECUTE sp_addextendedproperty @name = N'Size', @value = N'50', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T4Desc';


GO
EXECUTE sp_addextendedproperty @name = N'Required', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T4Desc';


GO
EXECUTE sp_addextendedproperty @name = N'OrdinalPosition', @value = N'31', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T4Desc';


GO
EXECUTE sp_addextendedproperty @name = N'Name', @value = N'T4Desc', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T4Desc';


GO
EXECUTE sp_addextendedproperty @name = N'MS_IMESentMode', @value = N'3', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T4Desc';


GO
EXECUTE sp_addextendedproperty @name = N'MS_IMEMode', @value = N'0', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T4Desc';


GO
EXECUTE sp_addextendedproperty @name = N'MS_DisplayControl', @value = N'109', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T4Desc';


GO
EXECUTE sp_addextendedproperty @name = N'MS_Description', @value = N'Transducer Description', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T4Desc';


GO
EXECUTE sp_addextendedproperty @name = N'GUID', @value = N'퓉ാ떾䚎涁༠ﱙ췁', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T4Desc';


GO
EXECUTE sp_addextendedproperty @name = N'DataUpdatable', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T4Desc';


GO
EXECUTE sp_addextendedproperty @name = N'ColumnWidth', @value = N'-1', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T4Desc';


GO
EXECUTE sp_addextendedproperty @name = N'ColumnOrder', @value = N'0', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T4Desc';


GO
EXECUTE sp_addextendedproperty @name = N'ColumnHidden', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T4Desc';


GO
EXECUTE sp_addextendedproperty @name = N'CollatingOrder', @value = N'1033', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T4Desc';


GO
EXECUTE sp_addextendedproperty @name = N'Attributes', @value = N'2', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T4Desc';


GO
EXECUTE sp_addextendedproperty @name = N'AppendOnly', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T4Desc';


GO
EXECUTE sp_addextendedproperty @name = N'AllowZeroLength', @value = N'True', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T4Desc';


GO
EXECUTE sp_addextendedproperty @name = N'AggregateType', @value = N'-1', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T4Desc';


GO
EXECUTE sp_addextendedproperty @name = N'UnicodeCompression', @value = N'True', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T3Desc';


GO
EXECUTE sp_addextendedproperty @name = N'Type', @value = N'10', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T3Desc';


GO
EXECUTE sp_addextendedproperty @name = N'TextAlign', @value = N'0', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T3Desc';


GO
EXECUTE sp_addextendedproperty @name = N'SourceTable', @value = N'Equipment_Info', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T3Desc';


GO
EXECUTE sp_addextendedproperty @name = N'SourceField', @value = N'T3Desc', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T3Desc';


GO
EXECUTE sp_addextendedproperty @name = N'Size', @value = N'50', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T3Desc';


GO
EXECUTE sp_addextendedproperty @name = N'Required', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T3Desc';


GO
EXECUTE sp_addextendedproperty @name = N'OrdinalPosition', @value = N'30', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T3Desc';


GO
EXECUTE sp_addextendedproperty @name = N'Name', @value = N'T3Desc', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T3Desc';


GO
EXECUTE sp_addextendedproperty @name = N'MS_IMESentMode', @value = N'3', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T3Desc';


GO
EXECUTE sp_addextendedproperty @name = N'MS_IMEMode', @value = N'0', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T3Desc';


GO
EXECUTE sp_addextendedproperty @name = N'MS_DisplayControl', @value = N'109', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T3Desc';


GO
EXECUTE sp_addextendedproperty @name = N'MS_Description', @value = N'Transducer Description', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T3Desc';


GO
EXECUTE sp_addextendedproperty @name = N'GUID', @value = N'뤼添䌄㖮瞈姲퐜', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T3Desc';


GO
EXECUTE sp_addextendedproperty @name = N'DataUpdatable', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T3Desc';


GO
EXECUTE sp_addextendedproperty @name = N'ColumnWidth', @value = N'-1', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T3Desc';


GO
EXECUTE sp_addextendedproperty @name = N'ColumnOrder', @value = N'0', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T3Desc';


GO
EXECUTE sp_addextendedproperty @name = N'ColumnHidden', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T3Desc';


GO
EXECUTE sp_addextendedproperty @name = N'CollatingOrder', @value = N'1033', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T3Desc';


GO
EXECUTE sp_addextendedproperty @name = N'Attributes', @value = N'2', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T3Desc';


GO
EXECUTE sp_addextendedproperty @name = N'AppendOnly', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T3Desc';


GO
EXECUTE sp_addextendedproperty @name = N'AllowZeroLength', @value = N'True', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T3Desc';


GO
EXECUTE sp_addextendedproperty @name = N'AggregateType', @value = N'-1', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T3Desc';


GO
EXECUTE sp_addextendedproperty @name = N'UnicodeCompression', @value = N'True', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T2Desc';


GO
EXECUTE sp_addextendedproperty @name = N'Type', @value = N'10', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T2Desc';


GO
EXECUTE sp_addextendedproperty @name = N'TextAlign', @value = N'0', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T2Desc';


GO
EXECUTE sp_addextendedproperty @name = N'SourceTable', @value = N'Equipment_Info', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T2Desc';


GO
EXECUTE sp_addextendedproperty @name = N'SourceField', @value = N'T2Desc', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T2Desc';


GO
EXECUTE sp_addextendedproperty @name = N'Size', @value = N'50', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T2Desc';


GO
EXECUTE sp_addextendedproperty @name = N'Required', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T2Desc';


GO
EXECUTE sp_addextendedproperty @name = N'OrdinalPosition', @value = N'29', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T2Desc';


GO
EXECUTE sp_addextendedproperty @name = N'Name', @value = N'T2Desc', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T2Desc';


GO
EXECUTE sp_addextendedproperty @name = N'MS_IMESentMode', @value = N'3', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T2Desc';


GO
EXECUTE sp_addextendedproperty @name = N'MS_IMEMode', @value = N'0', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T2Desc';


GO
EXECUTE sp_addextendedproperty @name = N'MS_DisplayControl', @value = N'109', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T2Desc';


GO
EXECUTE sp_addextendedproperty @name = N'MS_Description', @value = N'Transducer Description', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T2Desc';


GO
EXECUTE sp_addextendedproperty @name = N'GUID', @value = N'䩖꫙䉩낆췲ᖀ', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T2Desc';


GO
EXECUTE sp_addextendedproperty @name = N'DataUpdatable', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T2Desc';


GO
EXECUTE sp_addextendedproperty @name = N'ColumnWidth', @value = N'-1', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T2Desc';


GO
EXECUTE sp_addextendedproperty @name = N'ColumnOrder', @value = N'0', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T2Desc';


GO
EXECUTE sp_addextendedproperty @name = N'ColumnHidden', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T2Desc';


GO
EXECUTE sp_addextendedproperty @name = N'CollatingOrder', @value = N'1033', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T2Desc';


GO
EXECUTE sp_addextendedproperty @name = N'Attributes', @value = N'2', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T2Desc';


GO
EXECUTE sp_addextendedproperty @name = N'AppendOnly', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T2Desc';


GO
EXECUTE sp_addextendedproperty @name = N'AllowZeroLength', @value = N'True', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T2Desc';


GO
EXECUTE sp_addextendedproperty @name = N'AggregateType', @value = N'-1', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T2Desc';


GO
EXECUTE sp_addextendedproperty @name = N'UnicodeCompression', @value = N'True', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T1Desc';


GO
EXECUTE sp_addextendedproperty @name = N'Type', @value = N'10', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T1Desc';


GO
EXECUTE sp_addextendedproperty @name = N'TextAlign', @value = N'0', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T1Desc';


GO
EXECUTE sp_addextendedproperty @name = N'SourceTable', @value = N'Equipment_Info', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T1Desc';


GO
EXECUTE sp_addextendedproperty @name = N'SourceField', @value = N'T1Desc', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T1Desc';


GO
EXECUTE sp_addextendedproperty @name = N'Size', @value = N'50', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T1Desc';


GO
EXECUTE sp_addextendedproperty @name = N'Required', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T1Desc';


GO
EXECUTE sp_addextendedproperty @name = N'OrdinalPosition', @value = N'28', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T1Desc';


GO
EXECUTE sp_addextendedproperty @name = N'Name', @value = N'T1Desc', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T1Desc';


GO
EXECUTE sp_addextendedproperty @name = N'MS_IMESentMode', @value = N'3', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T1Desc';


GO
EXECUTE sp_addextendedproperty @name = N'MS_IMEMode', @value = N'0', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T1Desc';


GO
EXECUTE sp_addextendedproperty @name = N'MS_DisplayControl', @value = N'109', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T1Desc';


GO
EXECUTE sp_addextendedproperty @name = N'MS_Description', @value = N'Transducer Description', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T1Desc';


GO
EXECUTE sp_addextendedproperty @name = N'GUID', @value = N'섇㎿∾䓤ꢝ㹓긨峴', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T1Desc';


GO
EXECUTE sp_addextendedproperty @name = N'DataUpdatable', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T1Desc';


GO
EXECUTE sp_addextendedproperty @name = N'ColumnWidth', @value = N'-1', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T1Desc';


GO
EXECUTE sp_addextendedproperty @name = N'ColumnOrder', @value = N'0', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T1Desc';


GO
EXECUTE sp_addextendedproperty @name = N'ColumnHidden', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T1Desc';


GO
EXECUTE sp_addextendedproperty @name = N'CollatingOrder', @value = N'1033', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T1Desc';


GO
EXECUTE sp_addextendedproperty @name = N'Attributes', @value = N'2', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T1Desc';


GO
EXECUTE sp_addextendedproperty @name = N'AppendOnly', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T1Desc';


GO
EXECUTE sp_addextendedproperty @name = N'AllowZeroLength', @value = N'True', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T1Desc';


GO
EXECUTE sp_addextendedproperty @name = N'AggregateType', @value = N'-1', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T1Desc';


GO
EXECUTE sp_addextendedproperty @name = N'UnicodeCompression', @value = N'True', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T15FileN';


GO
EXECUTE sp_addextendedproperty @name = N'Type', @value = N'10', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T15FileN';


GO
EXECUTE sp_addextendedproperty @name = N'TextAlign', @value = N'0', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T15FileN';


GO
EXECUTE sp_addextendedproperty @name = N'SourceTable', @value = N'Equipment_Info', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T15FileN';


GO
EXECUTE sp_addextendedproperty @name = N'SourceField', @value = N'T15FileN', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T15FileN';


GO
EXECUTE sp_addextendedproperty @name = N'Size', @value = N'50', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T15FileN';


GO
EXECUTE sp_addextendedproperty @name = N'Required', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T15FileN';


GO
EXECUTE sp_addextendedproperty @name = N'OrdinalPosition', @value = N'27', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T15FileN';


GO
EXECUTE sp_addextendedproperty @name = N'Name', @value = N'T15FileN', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T15FileN';


GO
EXECUTE sp_addextendedproperty @name = N'MS_IMESentMode', @value = N'3', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T15FileN';


GO
EXECUTE sp_addextendedproperty @name = N'MS_IMEMode', @value = N'0', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T15FileN';


GO
EXECUTE sp_addextendedproperty @name = N'MS_DisplayControl', @value = N'109', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T15FileN';


GO
EXECUTE sp_addextendedproperty @name = N'MS_Description', @value = N'Transducer File Name', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T15FileN';


GO
EXECUTE sp_addextendedproperty @name = N'GUID', @value = N'쫟離私䒈↣➅庇', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T15FileN';


GO
EXECUTE sp_addextendedproperty @name = N'DataUpdatable', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T15FileN';


GO
EXECUTE sp_addextendedproperty @name = N'ColumnWidth', @value = N'-1', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T15FileN';


GO
EXECUTE sp_addextendedproperty @name = N'ColumnOrder', @value = N'0', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T15FileN';


GO
EXECUTE sp_addextendedproperty @name = N'ColumnHidden', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T15FileN';


GO
EXECUTE sp_addextendedproperty @name = N'CollatingOrder', @value = N'1033', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T15FileN';


GO
EXECUTE sp_addextendedproperty @name = N'Attributes', @value = N'2', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T15FileN';


GO
EXECUTE sp_addextendedproperty @name = N'AppendOnly', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T15FileN';


GO
EXECUTE sp_addextendedproperty @name = N'AllowZeroLength', @value = N'True', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T15FileN';


GO
EXECUTE sp_addextendedproperty @name = N'AggregateType', @value = N'-1', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T15FileN';


GO
EXECUTE sp_addextendedproperty @name = N'UnicodeCompression', @value = N'True', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T14FileN';


GO
EXECUTE sp_addextendedproperty @name = N'Type', @value = N'10', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T14FileN';


GO
EXECUTE sp_addextendedproperty @name = N'TextAlign', @value = N'0', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T14FileN';


GO
EXECUTE sp_addextendedproperty @name = N'SourceTable', @value = N'Equipment_Info', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T14FileN';


GO
EXECUTE sp_addextendedproperty @name = N'SourceField', @value = N'T14FileN', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T14FileN';


GO
EXECUTE sp_addextendedproperty @name = N'Size', @value = N'50', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T14FileN';


GO
EXECUTE sp_addextendedproperty @name = N'Required', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T14FileN';


GO
EXECUTE sp_addextendedproperty @name = N'OrdinalPosition', @value = N'26', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T14FileN';


GO
EXECUTE sp_addextendedproperty @name = N'Name', @value = N'T14FileN', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T14FileN';


GO
EXECUTE sp_addextendedproperty @name = N'MS_IMESentMode', @value = N'3', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T14FileN';


GO
EXECUTE sp_addextendedproperty @name = N'MS_IMEMode', @value = N'0', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T14FileN';


GO
EXECUTE sp_addextendedproperty @name = N'MS_DisplayControl', @value = N'109', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T14FileN';


GO
EXECUTE sp_addextendedproperty @name = N'MS_Description', @value = N'Transducer File Name', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T14FileN';


GO
EXECUTE sp_addextendedproperty @name = N'GUID', @value = N'⣅䘗뛯䷠汃䢗峜', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T14FileN';


GO
EXECUTE sp_addextendedproperty @name = N'DataUpdatable', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T14FileN';


GO
EXECUTE sp_addextendedproperty @name = N'ColumnWidth', @value = N'-1', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T14FileN';


GO
EXECUTE sp_addextendedproperty @name = N'ColumnOrder', @value = N'0', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T14FileN';


GO
EXECUTE sp_addextendedproperty @name = N'ColumnHidden', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T14FileN';


GO
EXECUTE sp_addextendedproperty @name = N'CollatingOrder', @value = N'1033', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T14FileN';


GO
EXECUTE sp_addextendedproperty @name = N'Attributes', @value = N'2', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T14FileN';


GO
EXECUTE sp_addextendedproperty @name = N'AppendOnly', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T14FileN';


GO
EXECUTE sp_addextendedproperty @name = N'AllowZeroLength', @value = N'True', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T14FileN';


GO
EXECUTE sp_addextendedproperty @name = N'AggregateType', @value = N'-1', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T14FileN';


GO
EXECUTE sp_addextendedproperty @name = N'UnicodeCompression', @value = N'True', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T13FileN';


GO
EXECUTE sp_addextendedproperty @name = N'Type', @value = N'10', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T13FileN';


GO
EXECUTE sp_addextendedproperty @name = N'TextAlign', @value = N'0', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T13FileN';


GO
EXECUTE sp_addextendedproperty @name = N'SourceTable', @value = N'Equipment_Info', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T13FileN';


GO
EXECUTE sp_addextendedproperty @name = N'SourceField', @value = N'T13FileN', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T13FileN';


GO
EXECUTE sp_addextendedproperty @name = N'Size', @value = N'50', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T13FileN';


GO
EXECUTE sp_addextendedproperty @name = N'Required', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T13FileN';


GO
EXECUTE sp_addextendedproperty @name = N'OrdinalPosition', @value = N'25', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T13FileN';


GO
EXECUTE sp_addextendedproperty @name = N'Name', @value = N'T13FileN', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T13FileN';


GO
EXECUTE sp_addextendedproperty @name = N'MS_IMESentMode', @value = N'3', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T13FileN';


GO
EXECUTE sp_addextendedproperty @name = N'MS_IMEMode', @value = N'0', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T13FileN';


GO
EXECUTE sp_addextendedproperty @name = N'MS_DisplayControl', @value = N'109', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T13FileN';


GO
EXECUTE sp_addextendedproperty @name = N'MS_Description', @value = N'Transducer File Name', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T13FileN';


GO
EXECUTE sp_addextendedproperty @name = N'GUID', @value = N'቏䷺⭈䈆岁ࠇ蕼', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T13FileN';


GO
EXECUTE sp_addextendedproperty @name = N'DataUpdatable', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T13FileN';


GO
EXECUTE sp_addextendedproperty @name = N'ColumnWidth', @value = N'-1', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T13FileN';


GO
EXECUTE sp_addextendedproperty @name = N'ColumnOrder', @value = N'0', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T13FileN';


GO
EXECUTE sp_addextendedproperty @name = N'ColumnHidden', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T13FileN';


GO
EXECUTE sp_addextendedproperty @name = N'CollatingOrder', @value = N'1033', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T13FileN';


GO
EXECUTE sp_addextendedproperty @name = N'Attributes', @value = N'2', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T13FileN';


GO
EXECUTE sp_addextendedproperty @name = N'AppendOnly', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T13FileN';


GO
EXECUTE sp_addextendedproperty @name = N'AllowZeroLength', @value = N'True', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T13FileN';


GO
EXECUTE sp_addextendedproperty @name = N'AggregateType', @value = N'-1', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T13FileN';


GO
EXECUTE sp_addextendedproperty @name = N'UnicodeCompression', @value = N'True', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T12FileN';


GO
EXECUTE sp_addextendedproperty @name = N'Type', @value = N'10', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T12FileN';


GO
EXECUTE sp_addextendedproperty @name = N'TextAlign', @value = N'0', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T12FileN';


GO
EXECUTE sp_addextendedproperty @name = N'SourceTable', @value = N'Equipment_Info', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T12FileN';


GO
EXECUTE sp_addextendedproperty @name = N'SourceField', @value = N'T12FileN', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T12FileN';


GO
EXECUTE sp_addextendedproperty @name = N'Size', @value = N'50', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T12FileN';


GO
EXECUTE sp_addextendedproperty @name = N'Required', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T12FileN';


GO
EXECUTE sp_addextendedproperty @name = N'OrdinalPosition', @value = N'24', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T12FileN';


GO
EXECUTE sp_addextendedproperty @name = N'Name', @value = N'T12FileN', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T12FileN';


GO
EXECUTE sp_addextendedproperty @name = N'MS_IMESentMode', @value = N'3', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T12FileN';


GO
EXECUTE sp_addextendedproperty @name = N'MS_IMEMode', @value = N'0', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T12FileN';


GO
EXECUTE sp_addextendedproperty @name = N'MS_DisplayControl', @value = N'109', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T12FileN';


GO
EXECUTE sp_addextendedproperty @name = N'MS_Description', @value = N'Transducer File Name', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T12FileN';


GO
EXECUTE sp_addextendedproperty @name = N'GUID', @value = N'䤐䇵೷俳ኺ䂡繌ꑾ', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T12FileN';


GO
EXECUTE sp_addextendedproperty @name = N'DataUpdatable', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T12FileN';


GO
EXECUTE sp_addextendedproperty @name = N'ColumnWidth', @value = N'-1', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T12FileN';


GO
EXECUTE sp_addextendedproperty @name = N'ColumnOrder', @value = N'0', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T12FileN';


GO
EXECUTE sp_addextendedproperty @name = N'ColumnHidden', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T12FileN';


GO
EXECUTE sp_addextendedproperty @name = N'CollatingOrder', @value = N'1033', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T12FileN';


GO
EXECUTE sp_addextendedproperty @name = N'Attributes', @value = N'2', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T12FileN';


GO
EXECUTE sp_addextendedproperty @name = N'AppendOnly', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T12FileN';


GO
EXECUTE sp_addextendedproperty @name = N'AllowZeroLength', @value = N'True', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T12FileN';


GO
EXECUTE sp_addextendedproperty @name = N'AggregateType', @value = N'-1', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T12FileN';


GO
EXECUTE sp_addextendedproperty @name = N'UnicodeCompression', @value = N'True', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T11FileN';


GO
EXECUTE sp_addextendedproperty @name = N'Type', @value = N'10', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T11FileN';


GO
EXECUTE sp_addextendedproperty @name = N'TextAlign', @value = N'0', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T11FileN';


GO
EXECUTE sp_addextendedproperty @name = N'SourceTable', @value = N'Equipment_Info', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T11FileN';


GO
EXECUTE sp_addextendedproperty @name = N'SourceField', @value = N'T11FileN', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T11FileN';


GO
EXECUTE sp_addextendedproperty @name = N'Size', @value = N'50', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T11FileN';


GO
EXECUTE sp_addextendedproperty @name = N'Required', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T11FileN';


GO
EXECUTE sp_addextendedproperty @name = N'OrdinalPosition', @value = N'23', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T11FileN';


GO
EXECUTE sp_addextendedproperty @name = N'Name', @value = N'T11FileN', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T11FileN';


GO
EXECUTE sp_addextendedproperty @name = N'MS_IMESentMode', @value = N'3', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T11FileN';


GO
EXECUTE sp_addextendedproperty @name = N'MS_IMEMode', @value = N'0', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T11FileN';


GO
EXECUTE sp_addextendedproperty @name = N'MS_DisplayControl', @value = N'109', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T11FileN';


GO
EXECUTE sp_addextendedproperty @name = N'MS_Description', @value = N'Transducer File Name', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T11FileN';


GO
EXECUTE sp_addextendedproperty @name = N'GUID', @value = N'裈�哽䀕銳玕완↎', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T11FileN';


GO
EXECUTE sp_addextendedproperty @name = N'DataUpdatable', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T11FileN';


GO
EXECUTE sp_addextendedproperty @name = N'ColumnWidth', @value = N'-1', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T11FileN';


GO
EXECUTE sp_addextendedproperty @name = N'ColumnOrder', @value = N'0', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T11FileN';


GO
EXECUTE sp_addextendedproperty @name = N'ColumnHidden', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T11FileN';


GO
EXECUTE sp_addextendedproperty @name = N'CollatingOrder', @value = N'1033', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T11FileN';


GO
EXECUTE sp_addextendedproperty @name = N'Attributes', @value = N'2', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T11FileN';


GO
EXECUTE sp_addextendedproperty @name = N'AppendOnly', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T11FileN';


GO
EXECUTE sp_addextendedproperty @name = N'AllowZeroLength', @value = N'True', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T11FileN';


GO
EXECUTE sp_addextendedproperty @name = N'AggregateType', @value = N'-1', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T11FileN';


GO
EXECUTE sp_addextendedproperty @name = N'UnicodeCompression', @value = N'True', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T10FileN';


GO
EXECUTE sp_addextendedproperty @name = N'Type', @value = N'10', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T10FileN';


GO
EXECUTE sp_addextendedproperty @name = N'TextAlign', @value = N'0', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T10FileN';


GO
EXECUTE sp_addextendedproperty @name = N'SourceTable', @value = N'Equipment_Info', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T10FileN';


GO
EXECUTE sp_addextendedproperty @name = N'SourceField', @value = N'T10FileN', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T10FileN';


GO
EXECUTE sp_addextendedproperty @name = N'Size', @value = N'50', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T10FileN';


GO
EXECUTE sp_addextendedproperty @name = N'Required', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T10FileN';


GO
EXECUTE sp_addextendedproperty @name = N'OrdinalPosition', @value = N'22', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T10FileN';


GO
EXECUTE sp_addextendedproperty @name = N'Name', @value = N'T10FileN', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T10FileN';


GO
EXECUTE sp_addextendedproperty @name = N'MS_IMESentMode', @value = N'3', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T10FileN';


GO
EXECUTE sp_addextendedproperty @name = N'MS_IMEMode', @value = N'0', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T10FileN';


GO
EXECUTE sp_addextendedproperty @name = N'MS_DisplayControl', @value = N'109', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T10FileN';


GO
EXECUTE sp_addextendedproperty @name = N'MS_Description', @value = N'Transducer File Name', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T10FileN';


GO
EXECUTE sp_addextendedproperty @name = N'GUID', @value = N'�掠뱆䜡䞰᳈롟쥚', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T10FileN';


GO
EXECUTE sp_addextendedproperty @name = N'DataUpdatable', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T10FileN';


GO
EXECUTE sp_addextendedproperty @name = N'ColumnWidth', @value = N'-1', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T10FileN';


GO
EXECUTE sp_addextendedproperty @name = N'ColumnOrder', @value = N'0', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T10FileN';


GO
EXECUTE sp_addextendedproperty @name = N'ColumnHidden', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T10FileN';


GO
EXECUTE sp_addextendedproperty @name = N'CollatingOrder', @value = N'1033', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T10FileN';


GO
EXECUTE sp_addextendedproperty @name = N'Attributes', @value = N'2', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T10FileN';


GO
EXECUTE sp_addextendedproperty @name = N'AppendOnly', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T10FileN';


GO
EXECUTE sp_addextendedproperty @name = N'AllowZeroLength', @value = N'True', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T10FileN';


GO
EXECUTE sp_addextendedproperty @name = N'AggregateType', @value = N'-1', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T10FileN';


GO
EXECUTE sp_addextendedproperty @name = N'UnicodeCompression', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T9FileN';


GO
EXECUTE sp_addextendedproperty @name = N'Type', @value = N'10', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T9FileN';


GO
EXECUTE sp_addextendedproperty @name = N'TextAlign', @value = N'0', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T9FileN';


GO
EXECUTE sp_addextendedproperty @name = N'SourceTable', @value = N'Equipment_Info', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T9FileN';


GO
EXECUTE sp_addextendedproperty @name = N'SourceField', @value = N'T9FileN', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T9FileN';


GO
EXECUTE sp_addextendedproperty @name = N'Size', @value = N'50', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T9FileN';


GO
EXECUTE sp_addextendedproperty @name = N'Required', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T9FileN';


GO
EXECUTE sp_addextendedproperty @name = N'OrdinalPosition', @value = N'21', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T9FileN';


GO
EXECUTE sp_addextendedproperty @name = N'Name', @value = N'T9FileN', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T9FileN';


GO
EXECUTE sp_addextendedproperty @name = N'MS_IMESentMode', @value = N'3', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T9FileN';


GO
EXECUTE sp_addextendedproperty @name = N'MS_IMEMode', @value = N'0', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T9FileN';


GO
EXECUTE sp_addextendedproperty @name = N'MS_DisplayControl', @value = N'109', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T9FileN';


GO
EXECUTE sp_addextendedproperty @name = N'MS_Description', @value = N'Transducer File Name', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T9FileN';


GO
EXECUTE sp_addextendedproperty @name = N'GUID', @value = N'텖챦ᨤ䙛徆穛潕⛢', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T9FileN';


GO
EXECUTE sp_addextendedproperty @name = N'DataUpdatable', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T9FileN';


GO
EXECUTE sp_addextendedproperty @name = N'ColumnWidth', @value = N'-1', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T9FileN';


GO
EXECUTE sp_addextendedproperty @name = N'ColumnOrder', @value = N'0', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T9FileN';


GO
EXECUTE sp_addextendedproperty @name = N'ColumnHidden', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T9FileN';


GO
EXECUTE sp_addextendedproperty @name = N'CollatingOrder', @value = N'1033', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T9FileN';


GO
EXECUTE sp_addextendedproperty @name = N'Attributes', @value = N'2', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T9FileN';


GO
EXECUTE sp_addextendedproperty @name = N'AppendOnly', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T9FileN';


GO
EXECUTE sp_addextendedproperty @name = N'AllowZeroLength', @value = N'True', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T9FileN';


GO
EXECUTE sp_addextendedproperty @name = N'AggregateType', @value = N'-1', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T9FileN';


GO
EXECUTE sp_addextendedproperty @name = N'UnicodeCompression', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T8FileN';


GO
EXECUTE sp_addextendedproperty @name = N'Type', @value = N'10', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T8FileN';


GO
EXECUTE sp_addextendedproperty @name = N'TextAlign', @value = N'0', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T8FileN';


GO
EXECUTE sp_addextendedproperty @name = N'SourceTable', @value = N'Equipment_Info', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T8FileN';


GO
EXECUTE sp_addextendedproperty @name = N'SourceField', @value = N'T8FileN', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T8FileN';


GO
EXECUTE sp_addextendedproperty @name = N'Size', @value = N'50', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T8FileN';


GO
EXECUTE sp_addextendedproperty @name = N'Required', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T8FileN';


GO
EXECUTE sp_addextendedproperty @name = N'OrdinalPosition', @value = N'20', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T8FileN';


GO
EXECUTE sp_addextendedproperty @name = N'Name', @value = N'T8FileN', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T8FileN';


GO
EXECUTE sp_addextendedproperty @name = N'MS_IMESentMode', @value = N'3', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T8FileN';


GO
EXECUTE sp_addextendedproperty @name = N'MS_IMEMode', @value = N'0', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T8FileN';


GO
EXECUTE sp_addextendedproperty @name = N'MS_DisplayControl', @value = N'109', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T8FileN';


GO
EXECUTE sp_addextendedproperty @name = N'MS_Description', @value = N'Transducer File Name', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T8FileN';


GO
EXECUTE sp_addextendedproperty @name = N'GUID', @value = N'煬ᝈ䍞禙됲援�', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T8FileN';


GO
EXECUTE sp_addextendedproperty @name = N'DataUpdatable', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T8FileN';


GO
EXECUTE sp_addextendedproperty @name = N'ColumnWidth', @value = N'-1', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T8FileN';


GO
EXECUTE sp_addextendedproperty @name = N'ColumnOrder', @value = N'0', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T8FileN';


GO
EXECUTE sp_addextendedproperty @name = N'ColumnHidden', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T8FileN';


GO
EXECUTE sp_addextendedproperty @name = N'CollatingOrder', @value = N'1033', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T8FileN';


GO
EXECUTE sp_addextendedproperty @name = N'Attributes', @value = N'2', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T8FileN';


GO
EXECUTE sp_addextendedproperty @name = N'AppendOnly', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T8FileN';


GO
EXECUTE sp_addextendedproperty @name = N'AllowZeroLength', @value = N'True', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T8FileN';


GO
EXECUTE sp_addextendedproperty @name = N'AggregateType', @value = N'-1', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T8FileN';


GO
EXECUTE sp_addextendedproperty @name = N'UnicodeCompression', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T7FileN';


GO
EXECUTE sp_addextendedproperty @name = N'Type', @value = N'10', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T7FileN';


GO
EXECUTE sp_addextendedproperty @name = N'TextAlign', @value = N'0', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T7FileN';


GO
EXECUTE sp_addextendedproperty @name = N'SourceTable', @value = N'Equipment_Info', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T7FileN';


GO
EXECUTE sp_addextendedproperty @name = N'SourceField', @value = N'T7FileN', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T7FileN';


GO
EXECUTE sp_addextendedproperty @name = N'Size', @value = N'50', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T7FileN';


GO
EXECUTE sp_addextendedproperty @name = N'Required', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T7FileN';


GO
EXECUTE sp_addextendedproperty @name = N'OrdinalPosition', @value = N'19', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T7FileN';


GO
EXECUTE sp_addextendedproperty @name = N'Name', @value = N'T7FileN', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T7FileN';


GO
EXECUTE sp_addextendedproperty @name = N'MS_IMESentMode', @value = N'3', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T7FileN';


GO
EXECUTE sp_addextendedproperty @name = N'MS_IMEMode', @value = N'0', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T7FileN';


GO
EXECUTE sp_addextendedproperty @name = N'MS_DisplayControl', @value = N'109', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T7FileN';


GO
EXECUTE sp_addextendedproperty @name = N'MS_Description', @value = N'Transducer File Name', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T7FileN';


GO
EXECUTE sp_addextendedproperty @name = N'GUID', @value = N'�ꥉﺸ䵶㶰袛ব볙', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T7FileN';


GO
EXECUTE sp_addextendedproperty @name = N'DataUpdatable', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T7FileN';


GO
EXECUTE sp_addextendedproperty @name = N'ColumnWidth', @value = N'-1', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T7FileN';


GO
EXECUTE sp_addextendedproperty @name = N'ColumnOrder', @value = N'0', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T7FileN';


GO
EXECUTE sp_addextendedproperty @name = N'ColumnHidden', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T7FileN';


GO
EXECUTE sp_addextendedproperty @name = N'CollatingOrder', @value = N'1033', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T7FileN';


GO
EXECUTE sp_addextendedproperty @name = N'Attributes', @value = N'2', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T7FileN';


GO
EXECUTE sp_addextendedproperty @name = N'AppendOnly', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T7FileN';


GO
EXECUTE sp_addextendedproperty @name = N'AllowZeroLength', @value = N'True', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T7FileN';


GO
EXECUTE sp_addextendedproperty @name = N'AggregateType', @value = N'-1', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T7FileN';


GO
EXECUTE sp_addextendedproperty @name = N'UnicodeCompression', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T6FileN';


GO
EXECUTE sp_addextendedproperty @name = N'Type', @value = N'10', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T6FileN';


GO
EXECUTE sp_addextendedproperty @name = N'TextAlign', @value = N'0', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T6FileN';


GO
EXECUTE sp_addextendedproperty @name = N'SourceTable', @value = N'Equipment_Info', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T6FileN';


GO
EXECUTE sp_addextendedproperty @name = N'SourceField', @value = N'T6FileN', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T6FileN';


GO
EXECUTE sp_addextendedproperty @name = N'Size', @value = N'50', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T6FileN';


GO
EXECUTE sp_addextendedproperty @name = N'Required', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T6FileN';


GO
EXECUTE sp_addextendedproperty @name = N'OrdinalPosition', @value = N'18', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T6FileN';


GO
EXECUTE sp_addextendedproperty @name = N'Name', @value = N'T6FileN', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T6FileN';


GO
EXECUTE sp_addextendedproperty @name = N'MS_IMESentMode', @value = N'3', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T6FileN';


GO
EXECUTE sp_addextendedproperty @name = N'MS_IMEMode', @value = N'0', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T6FileN';


GO
EXECUTE sp_addextendedproperty @name = N'MS_DisplayControl', @value = N'109', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T6FileN';


GO
EXECUTE sp_addextendedproperty @name = N'MS_Description', @value = N'Transducer File Name', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T6FileN';


GO
EXECUTE sp_addextendedproperty @name = N'GUID', @value = N'̞縪郴䘒㞈쓥㢭䂑', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T6FileN';


GO
EXECUTE sp_addextendedproperty @name = N'DataUpdatable', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T6FileN';


GO
EXECUTE sp_addextendedproperty @name = N'ColumnWidth', @value = N'-1', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T6FileN';


GO
EXECUTE sp_addextendedproperty @name = N'ColumnOrder', @value = N'0', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T6FileN';


GO
EXECUTE sp_addextendedproperty @name = N'ColumnHidden', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T6FileN';


GO
EXECUTE sp_addextendedproperty @name = N'CollatingOrder', @value = N'1033', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T6FileN';


GO
EXECUTE sp_addextendedproperty @name = N'Attributes', @value = N'2', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T6FileN';


GO
EXECUTE sp_addextendedproperty @name = N'AppendOnly', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T6FileN';


GO
EXECUTE sp_addextendedproperty @name = N'AllowZeroLength', @value = N'True', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T6FileN';


GO
EXECUTE sp_addextendedproperty @name = N'AggregateType', @value = N'-1', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T6FileN';


GO
EXECUTE sp_addextendedproperty @name = N'UnicodeCompression', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T5FileN';


GO
EXECUTE sp_addextendedproperty @name = N'Type', @value = N'10', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T5FileN';


GO
EXECUTE sp_addextendedproperty @name = N'TextAlign', @value = N'0', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T5FileN';


GO
EXECUTE sp_addextendedproperty @name = N'SourceTable', @value = N'Equipment_Info', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T5FileN';


GO
EXECUTE sp_addextendedproperty @name = N'SourceField', @value = N'T5FileN', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T5FileN';


GO
EXECUTE sp_addextendedproperty @name = N'Size', @value = N'50', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T5FileN';


GO
EXECUTE sp_addextendedproperty @name = N'Required', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T5FileN';


GO
EXECUTE sp_addextendedproperty @name = N'OrdinalPosition', @value = N'17', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T5FileN';


GO
EXECUTE sp_addextendedproperty @name = N'Name', @value = N'T5FileN', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T5FileN';


GO
EXECUTE sp_addextendedproperty @name = N'MS_IMESentMode', @value = N'3', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T5FileN';


GO
EXECUTE sp_addextendedproperty @name = N'MS_IMEMode', @value = N'0', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T5FileN';


GO
EXECUTE sp_addextendedproperty @name = N'MS_DisplayControl', @value = N'109', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T5FileN';


GO
EXECUTE sp_addextendedproperty @name = N'MS_Description', @value = N'Transducer File Name', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T5FileN';


GO
EXECUTE sp_addextendedproperty @name = N'GUID', @value = N'⡰铥�䒡瞩莭冭㳺', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T5FileN';


GO
EXECUTE sp_addextendedproperty @name = N'DataUpdatable', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T5FileN';


GO
EXECUTE sp_addextendedproperty @name = N'ColumnWidth', @value = N'-1', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T5FileN';


GO
EXECUTE sp_addextendedproperty @name = N'ColumnOrder', @value = N'0', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T5FileN';


GO
EXECUTE sp_addextendedproperty @name = N'ColumnHidden', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T5FileN';


GO
EXECUTE sp_addextendedproperty @name = N'CollatingOrder', @value = N'1033', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T5FileN';


GO
EXECUTE sp_addextendedproperty @name = N'Attributes', @value = N'2', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T5FileN';


GO
EXECUTE sp_addextendedproperty @name = N'AppendOnly', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T5FileN';


GO
EXECUTE sp_addextendedproperty @name = N'AllowZeroLength', @value = N'True', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T5FileN';


GO
EXECUTE sp_addextendedproperty @name = N'AggregateType', @value = N'-1', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T5FileN';


GO
EXECUTE sp_addextendedproperty @name = N'UnicodeCompression', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T4FileN';


GO
EXECUTE sp_addextendedproperty @name = N'Type', @value = N'10', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T4FileN';


GO
EXECUTE sp_addextendedproperty @name = N'TextAlign', @value = N'0', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T4FileN';


GO
EXECUTE sp_addextendedproperty @name = N'SourceTable', @value = N'Equipment_Info', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T4FileN';


GO
EXECUTE sp_addextendedproperty @name = N'SourceField', @value = N'T4FileN', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T4FileN';


GO
EXECUTE sp_addextendedproperty @name = N'Size', @value = N'50', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T4FileN';


GO
EXECUTE sp_addextendedproperty @name = N'Required', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T4FileN';


GO
EXECUTE sp_addextendedproperty @name = N'OrdinalPosition', @value = N'16', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T4FileN';


GO
EXECUTE sp_addextendedproperty @name = N'Name', @value = N'T4FileN', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T4FileN';


GO
EXECUTE sp_addextendedproperty @name = N'MS_IMESentMode', @value = N'3', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T4FileN';


GO
EXECUTE sp_addextendedproperty @name = N'MS_IMEMode', @value = N'0', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T4FileN';


GO
EXECUTE sp_addextendedproperty @name = N'MS_DisplayControl', @value = N'109', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T4FileN';


GO
EXECUTE sp_addextendedproperty @name = N'MS_Description', @value = N'Transducer File Name', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T4FileN';


GO
EXECUTE sp_addextendedproperty @name = N'GUID', @value = N'様˻慣䖏袼⁬Ɐ', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T4FileN';


GO
EXECUTE sp_addextendedproperty @name = N'DataUpdatable', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T4FileN';


GO
EXECUTE sp_addextendedproperty @name = N'ColumnWidth', @value = N'-1', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T4FileN';


GO
EXECUTE sp_addextendedproperty @name = N'ColumnOrder', @value = N'0', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T4FileN';


GO
EXECUTE sp_addextendedproperty @name = N'ColumnHidden', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T4FileN';


GO
EXECUTE sp_addextendedproperty @name = N'CollatingOrder', @value = N'1033', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T4FileN';


GO
EXECUTE sp_addextendedproperty @name = N'Attributes', @value = N'2', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T4FileN';


GO
EXECUTE sp_addextendedproperty @name = N'AppendOnly', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T4FileN';


GO
EXECUTE sp_addextendedproperty @name = N'AllowZeroLength', @value = N'True', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T4FileN';


GO
EXECUTE sp_addextendedproperty @name = N'AggregateType', @value = N'-1', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T4FileN';


GO
EXECUTE sp_addextendedproperty @name = N'UnicodeCompression', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T3FileN';


GO
EXECUTE sp_addextendedproperty @name = N'Type', @value = N'10', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T3FileN';


GO
EXECUTE sp_addextendedproperty @name = N'TextAlign', @value = N'0', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T3FileN';


GO
EXECUTE sp_addextendedproperty @name = N'SourceTable', @value = N'Equipment_Info', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T3FileN';


GO
EXECUTE sp_addextendedproperty @name = N'SourceField', @value = N'T3FileN', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T3FileN';


GO
EXECUTE sp_addextendedproperty @name = N'Size', @value = N'50', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T3FileN';


GO
EXECUTE sp_addextendedproperty @name = N'Required', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T3FileN';


GO
EXECUTE sp_addextendedproperty @name = N'OrdinalPosition', @value = N'15', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T3FileN';


GO
EXECUTE sp_addextendedproperty @name = N'Name', @value = N'T3FileN', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T3FileN';


GO
EXECUTE sp_addextendedproperty @name = N'MS_IMESentMode', @value = N'3', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T3FileN';


GO
EXECUTE sp_addextendedproperty @name = N'MS_IMEMode', @value = N'0', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T3FileN';


GO
EXECUTE sp_addextendedproperty @name = N'MS_DisplayControl', @value = N'109', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T3FileN';


GO
EXECUTE sp_addextendedproperty @name = N'MS_Description', @value = N'Transducer File Name', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T3FileN';


GO
EXECUTE sp_addextendedproperty @name = N'GUID', @value = N'圱脶䝞劢뱊雦嶅', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T3FileN';


GO
EXECUTE sp_addextendedproperty @name = N'DataUpdatable', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T3FileN';


GO
EXECUTE sp_addextendedproperty @name = N'ColumnWidth', @value = N'-1', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T3FileN';


GO
EXECUTE sp_addextendedproperty @name = N'ColumnOrder', @value = N'0', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T3FileN';


GO
EXECUTE sp_addextendedproperty @name = N'ColumnHidden', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T3FileN';


GO
EXECUTE sp_addextendedproperty @name = N'CollatingOrder', @value = N'1033', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T3FileN';


GO
EXECUTE sp_addextendedproperty @name = N'Attributes', @value = N'2', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T3FileN';


GO
EXECUTE sp_addextendedproperty @name = N'AppendOnly', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T3FileN';


GO
EXECUTE sp_addextendedproperty @name = N'AllowZeroLength', @value = N'True', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T3FileN';


GO
EXECUTE sp_addextendedproperty @name = N'AggregateType', @value = N'-1', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T3FileN';


GO
EXECUTE sp_addextendedproperty @name = N'UnicodeCompression', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T2FileN';


GO
EXECUTE sp_addextendedproperty @name = N'Type', @value = N'10', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T2FileN';


GO
EXECUTE sp_addextendedproperty @name = N'TextAlign', @value = N'0', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T2FileN';


GO
EXECUTE sp_addextendedproperty @name = N'SourceTable', @value = N'Equipment_Info', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T2FileN';


GO
EXECUTE sp_addextendedproperty @name = N'SourceField', @value = N'T2FileN', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T2FileN';


GO
EXECUTE sp_addextendedproperty @name = N'Size', @value = N'50', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T2FileN';


GO
EXECUTE sp_addextendedproperty @name = N'Required', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T2FileN';


GO
EXECUTE sp_addextendedproperty @name = N'OrdinalPosition', @value = N'14', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T2FileN';


GO
EXECUTE sp_addextendedproperty @name = N'Name', @value = N'T2FileN', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T2FileN';


GO
EXECUTE sp_addextendedproperty @name = N'MS_IMESentMode', @value = N'3', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T2FileN';


GO
EXECUTE sp_addextendedproperty @name = N'MS_IMEMode', @value = N'0', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T2FileN';


GO
EXECUTE sp_addextendedproperty @name = N'MS_DisplayControl', @value = N'109', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T2FileN';


GO
EXECUTE sp_addextendedproperty @name = N'MS_Description', @value = N'Transducer File Name', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T2FileN';


GO
EXECUTE sp_addextendedproperty @name = N'GUID', @value = N'❹鏡铕䠓ޢ诳χ嘀', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T2FileN';


GO
EXECUTE sp_addextendedproperty @name = N'DataUpdatable', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T2FileN';


GO
EXECUTE sp_addextendedproperty @name = N'ColumnWidth', @value = N'-1', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T2FileN';


GO
EXECUTE sp_addextendedproperty @name = N'ColumnOrder', @value = N'0', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T2FileN';


GO
EXECUTE sp_addextendedproperty @name = N'ColumnHidden', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T2FileN';


GO
EXECUTE sp_addextendedproperty @name = N'CollatingOrder', @value = N'1033', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T2FileN';


GO
EXECUTE sp_addextendedproperty @name = N'Attributes', @value = N'2', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T2FileN';


GO
EXECUTE sp_addextendedproperty @name = N'AppendOnly', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T2FileN';


GO
EXECUTE sp_addextendedproperty @name = N'AllowZeroLength', @value = N'True', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T2FileN';


GO
EXECUTE sp_addextendedproperty @name = N'AggregateType', @value = N'-1', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T2FileN';


GO
EXECUTE sp_addextendedproperty @name = N'UnicodeCompression', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T1FileN';


GO
EXECUTE sp_addextendedproperty @name = N'Type', @value = N'10', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T1FileN';


GO
EXECUTE sp_addextendedproperty @name = N'TextAlign', @value = N'0', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T1FileN';


GO
EXECUTE sp_addextendedproperty @name = N'SourceTable', @value = N'Equipment_Info', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T1FileN';


GO
EXECUTE sp_addextendedproperty @name = N'SourceField', @value = N'T1FileN', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T1FileN';


GO
EXECUTE sp_addextendedproperty @name = N'Size', @value = N'50', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T1FileN';


GO
EXECUTE sp_addextendedproperty @name = N'Required', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T1FileN';


GO
EXECUTE sp_addextendedproperty @name = N'OrdinalPosition', @value = N'13', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T1FileN';


GO
EXECUTE sp_addextendedproperty @name = N'Name', @value = N'T1FileN', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T1FileN';


GO
EXECUTE sp_addextendedproperty @name = N'MS_IMESentMode', @value = N'3', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T1FileN';


GO
EXECUTE sp_addextendedproperty @name = N'MS_IMEMode', @value = N'0', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T1FileN';


GO
EXECUTE sp_addextendedproperty @name = N'MS_DisplayControl', @value = N'109', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T1FileN';


GO
EXECUTE sp_addextendedproperty @name = N'MS_Description', @value = N'Transducer File Name', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T1FileN';


GO
EXECUTE sp_addextendedproperty @name = N'GUID', @value = N'ᗤ渥㢓䵜瞕貲縢✞', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T1FileN';


GO
EXECUTE sp_addextendedproperty @name = N'DataUpdatable', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T1FileN';


GO
EXECUTE sp_addextendedproperty @name = N'ColumnWidth', @value = N'-1', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T1FileN';


GO
EXECUTE sp_addextendedproperty @name = N'ColumnOrder', @value = N'0', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T1FileN';


GO
EXECUTE sp_addextendedproperty @name = N'ColumnHidden', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T1FileN';


GO
EXECUTE sp_addextendedproperty @name = N'CollatingOrder', @value = N'1033', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T1FileN';


GO
EXECUTE sp_addextendedproperty @name = N'Attributes', @value = N'2', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T1FileN';


GO
EXECUTE sp_addextendedproperty @name = N'AppendOnly', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T1FileN';


GO
EXECUTE sp_addextendedproperty @name = N'AllowZeroLength', @value = N'True', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T1FileN';


GO
EXECUTE sp_addextendedproperty @name = N'AggregateType', @value = N'-1', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'T1FileN';


GO
EXECUTE sp_addextendedproperty @name = N'Type', @value = N'4', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'Test';


GO
EXECUTE sp_addextendedproperty @name = N'TextAlign', @value = N'0', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'Test';


GO
EXECUTE sp_addextendedproperty @name = N'SourceTable', @value = N'Equipment_Info', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'Test';


GO
EXECUTE sp_addextendedproperty @name = N'SourceField', @value = N'Test', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'Test';


GO
EXECUTE sp_addextendedproperty @name = N'Size', @value = N'4', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'Test';


GO
EXECUTE sp_addextendedproperty @name = N'Required', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'Test';


GO
EXECUTE sp_addextendedproperty @name = N'OrdinalPosition', @value = N'12', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'Test';


GO
EXECUTE sp_addextendedproperty @name = N'Name', @value = N'Test', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'Test';


GO
EXECUTE sp_addextendedproperty @name = N'MS_DisplayControl', @value = N'109', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'Test';


GO
EXECUTE sp_addextendedproperty @name = N'MS_Description', @value = N'Present Test', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'Test';


GO
EXECUTE sp_addextendedproperty @name = N'MS_DecimalPlaces', @value = N'255', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'Test';


GO
EXECUTE sp_addextendedproperty @name = N'GUID', @value = N'귒췷䊿즷떕∂㨠', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'Test';


GO
EXECUTE sp_addextendedproperty @name = N'DataUpdatable', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'Test';


GO
EXECUTE sp_addextendedproperty @name = N'ColumnWidth', @value = N'-1', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'Test';


GO
EXECUTE sp_addextendedproperty @name = N'ColumnOrder', @value = N'0', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'Test';


GO
EXECUTE sp_addextendedproperty @name = N'ColumnHidden', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'Test';


GO
EXECUTE sp_addextendedproperty @name = N'CollatingOrder', @value = N'1033', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'Test';


GO
EXECUTE sp_addextendedproperty @name = N'Attributes', @value = N'1', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'Test';


GO
EXECUTE sp_addextendedproperty @name = N'AppendOnly', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'Test';


GO
EXECUTE sp_addextendedproperty @name = N'AllowZeroLength', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'Test';


GO
EXECUTE sp_addextendedproperty @name = N'AggregateType', @value = N'-1', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'Test';


GO
EXECUTE sp_addextendedproperty @name = N'UnicodeCompression', @value = N'True', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'JobNumber';


GO
EXECUTE sp_addextendedproperty @name = N'Type', @value = N'10', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'JobNumber';


GO
EXECUTE sp_addextendedproperty @name = N'TextAlign', @value = N'0', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'JobNumber';


GO
EXECUTE sp_addextendedproperty @name = N'SourceTable', @value = N'Equipment_Info', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'JobNumber';


GO
EXECUTE sp_addextendedproperty @name = N'SourceField', @value = N'JobNumber', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'JobNumber';


GO
EXECUTE sp_addextendedproperty @name = N'Size', @value = N'50', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'JobNumber';


GO
EXECUTE sp_addextendedproperty @name = N'Required', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'JobNumber';


GO
EXECUTE sp_addextendedproperty @name = N'OrdinalPosition', @value = N'11', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'JobNumber';


GO
EXECUTE sp_addextendedproperty @name = N'Name', @value = N'JobNumber', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'JobNumber';


GO
EXECUTE sp_addextendedproperty @name = N'MS_IMESentMode', @value = N'3', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'JobNumber';


GO
EXECUTE sp_addextendedproperty @name = N'MS_IMEMode', @value = N'0', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'JobNumber';


GO
EXECUTE sp_addextendedproperty @name = N'MS_DisplayControl', @value = N'109', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'JobNumber';


GO
EXECUTE sp_addextendedproperty @name = N'MS_Description', @value = N'Job Number if Applicable', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'JobNumber';


GO
EXECUTE sp_addextendedproperty @name = N'GUID', @value = N'萖涋癪䀆䊌䖙藋豆', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'JobNumber';


GO
EXECUTE sp_addextendedproperty @name = N'DataUpdatable', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'JobNumber';


GO
EXECUTE sp_addextendedproperty @name = N'ColumnWidth', @value = N'-1', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'JobNumber';


GO
EXECUTE sp_addextendedproperty @name = N'ColumnOrder', @value = N'0', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'JobNumber';


GO
EXECUTE sp_addextendedproperty @name = N'ColumnHidden', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'JobNumber';


GO
EXECUTE sp_addextendedproperty @name = N'CollatingOrder', @value = N'1033', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'JobNumber';


GO
EXECUTE sp_addextendedproperty @name = N'Attributes', @value = N'2', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'JobNumber';


GO
EXECUTE sp_addextendedproperty @name = N'AppendOnly', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'JobNumber';


GO
EXECUTE sp_addextendedproperty @name = N'AllowZeroLength', @value = N'True', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'JobNumber';


GO
EXECUTE sp_addextendedproperty @name = N'AggregateType', @value = N'-1', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'JobNumber';


GO
EXECUTE sp_addextendedproperty @name = N'Type', @value = N'8', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'Location Date';


GO
EXECUTE sp_addextendedproperty @name = N'TextAlign', @value = N'0', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'Location Date';


GO
EXECUTE sp_addextendedproperty @name = N'SourceTable', @value = N'Equipment_Info', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'Location Date';


GO
EXECUTE sp_addextendedproperty @name = N'SourceField', @value = N'Location Date', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'Location Date';


GO
EXECUTE sp_addextendedproperty @name = N'Size', @value = N'8', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'Location Date';


GO
EXECUTE sp_addextendedproperty @name = N'Required', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'Location Date';


GO
EXECUTE sp_addextendedproperty @name = N'OrdinalPosition', @value = N'10', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'Location Date';


GO
EXECUTE sp_addextendedproperty @name = N'Name', @value = N'Location Date', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'Location Date';


GO
EXECUTE sp_addextendedproperty @name = N'MS_IMESentMode', @value = N'3', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'Location Date';


GO
EXECUTE sp_addextendedproperty @name = N'MS_IMEMode', @value = N'0', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'Location Date';


GO
EXECUTE sp_addextendedproperty @name = N'MS_Format', @value = N'Medium Date', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'Location Date';


GO
EXECUTE sp_addextendedproperty @name = N'MS_Description', @value = N'Location Date', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'Location Date';


GO
EXECUTE sp_addextendedproperty @name = N'GUID', @value = N'몐蠽䭎䂪Ƨ佖�身', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'Location Date';


GO
EXECUTE sp_addextendedproperty @name = N'DataUpdatable', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'Location Date';


GO
EXECUTE sp_addextendedproperty @name = N'ColumnWidth', @value = N'-1', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'Location Date';


GO
EXECUTE sp_addextendedproperty @name = N'ColumnOrder', @value = N'0', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'Location Date';


GO
EXECUTE sp_addextendedproperty @name = N'ColumnHidden', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'Location Date';


GO
EXECUTE sp_addextendedproperty @name = N'CollatingOrder', @value = N'1033', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'Location Date';


GO
EXECUTE sp_addextendedproperty @name = N'Attributes', @value = N'1', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'Location Date';


GO
EXECUTE sp_addextendedproperty @name = N'AppendOnly', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'Location Date';


GO
EXECUTE sp_addextendedproperty @name = N'AllowZeroLength', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'Location Date';


GO
EXECUTE sp_addextendedproperty @name = N'AggregateType', @value = N'-1', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'Location Date';


GO
EXECUTE sp_addextendedproperty @name = N'Type', @value = N'4', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'Location';


GO
EXECUTE sp_addextendedproperty @name = N'TextAlign', @value = N'0', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'Location';


GO
EXECUTE sp_addextendedproperty @name = N'SourceTable', @value = N'Equipment_Info', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'Location';


GO
EXECUTE sp_addextendedproperty @name = N'SourceField', @value = N'Location', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'Location';


GO
EXECUTE sp_addextendedproperty @name = N'Size', @value = N'4', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'Location';


GO
EXECUTE sp_addextendedproperty @name = N'Required', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'Location';


GO
EXECUTE sp_addextendedproperty @name = N'OrdinalPosition', @value = N'9', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'Location';


GO
EXECUTE sp_addextendedproperty @name = N'Name', @value = N'Location', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'Location';


GO
EXECUTE sp_addextendedproperty @name = N'MS_DisplayControl', @value = N'109', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'Location';


GO
EXECUTE sp_addextendedproperty @name = N'MS_Description', @value = N'Present Location', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'Location';


GO
EXECUTE sp_addextendedproperty @name = N'MS_DecimalPlaces', @value = N'255', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'Location';


GO
EXECUTE sp_addextendedproperty @name = N'GUID', @value = N'⧠譢늼䲆螗睏栏', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'Location';


GO
EXECUTE sp_addextendedproperty @name = N'DataUpdatable', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'Location';


GO
EXECUTE sp_addextendedproperty @name = N'ColumnWidth', @value = N'-1', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'Location';


GO
EXECUTE sp_addextendedproperty @name = N'ColumnOrder', @value = N'0', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'Location';


GO
EXECUTE sp_addextendedproperty @name = N'ColumnHidden', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'Location';


GO
EXECUTE sp_addextendedproperty @name = N'CollatingOrder', @value = N'1033', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'Location';


GO
EXECUTE sp_addextendedproperty @name = N'Attributes', @value = N'1', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'Location';


GO
EXECUTE sp_addextendedproperty @name = N'AppendOnly', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'Location';


GO
EXECUTE sp_addextendedproperty @name = N'AllowZeroLength', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'Location';


GO
EXECUTE sp_addextendedproperty @name = N'AggregateType', @value = N'-1', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'Location';


GO
EXECUTE sp_addextendedproperty @name = N'UnicodeCompression', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'GCom';


GO
EXECUTE sp_addextendedproperty @name = N'Type', @value = N'12', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'GCom';


GO
EXECUTE sp_addextendedproperty @name = N'TextAlign', @value = N'0', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'GCom';


GO
EXECUTE sp_addextendedproperty @name = N'SourceTable', @value = N'Equipment_Info', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'GCom';


GO
EXECUTE sp_addextendedproperty @name = N'SourceField', @value = N'GCom', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'GCom';


GO
EXECUTE sp_addextendedproperty @name = N'Size', @value = N'0', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'GCom';


GO
EXECUTE sp_addextendedproperty @name = N'Required', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'GCom';


GO
EXECUTE sp_addextendedproperty @name = N'OrdinalPosition', @value = N'8', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'GCom';


GO
EXECUTE sp_addextendedproperty @name = N'Name', @value = N'GCom', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'GCom';


GO
EXECUTE sp_addextendedproperty @name = N'MS_IMESentMode', @value = N'3', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'GCom';


GO
EXECUTE sp_addextendedproperty @name = N'MS_IMEMode', @value = N'0', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'GCom';


GO
EXECUTE sp_addextendedproperty @name = N'MS_Description', @value = N'General Comment', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'GCom';


GO
EXECUTE sp_addextendedproperty @name = N'GUID', @value = N'법쩉䰸莤餒鴼ꨒ', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'GCom';


GO
EXECUTE sp_addextendedproperty @name = N'DataUpdatable', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'GCom';


GO
EXECUTE sp_addextendedproperty @name = N'ColumnWidth', @value = N'-1', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'GCom';


GO
EXECUTE sp_addextendedproperty @name = N'ColumnOrder', @value = N'0', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'GCom';


GO
EXECUTE sp_addextendedproperty @name = N'ColumnHidden', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'GCom';


GO
EXECUTE sp_addextendedproperty @name = N'CollatingOrder', @value = N'1033', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'GCom';


GO
EXECUTE sp_addextendedproperty @name = N'Attributes', @value = N'2', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'GCom';


GO
EXECUTE sp_addextendedproperty @name = N'AppendOnly', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'GCom';


GO
EXECUTE sp_addextendedproperty @name = N'AllowZeroLength', @value = N'True', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'GCom';


GO
EXECUTE sp_addextendedproperty @name = N'AggregateType', @value = N'-1', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'GCom';


GO
EXECUTE sp_addextendedproperty @name = N'UnicodeCompression', @value = N'True', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'SoftVersion';


GO
EXECUTE sp_addextendedproperty @name = N'Type', @value = N'10', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'SoftVersion';


GO
EXECUTE sp_addextendedproperty @name = N'TextAlign', @value = N'0', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'SoftVersion';


GO
EXECUTE sp_addextendedproperty @name = N'SourceTable', @value = N'Equipment_Info', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'SoftVersion';


GO
EXECUTE sp_addextendedproperty @name = N'SourceField', @value = N'SoftVersion', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'SoftVersion';


GO
EXECUTE sp_addextendedproperty @name = N'Size', @value = N'50', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'SoftVersion';


GO
EXECUTE sp_addextendedproperty @name = N'Required', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'SoftVersion';


GO
EXECUTE sp_addextendedproperty @name = N'OrdinalPosition', @value = N'7', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'SoftVersion';


GO
EXECUTE sp_addextendedproperty @name = N'Name', @value = N'SoftVersion', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'SoftVersion';


GO
EXECUTE sp_addextendedproperty @name = N'MS_IMESentMode', @value = N'3', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'SoftVersion';


GO
EXECUTE sp_addextendedproperty @name = N'MS_IMEMode', @value = N'0', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'SoftVersion';


GO
EXECUTE sp_addextendedproperty @name = N'MS_DisplayControl', @value = N'109', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'SoftVersion';


GO
EXECUTE sp_addextendedproperty @name = N'MS_Description', @value = N'If Software - Used as Version Number', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'SoftVersion';


GO
EXECUTE sp_addextendedproperty @name = N'GUID', @value = N'＋᷑༂䡓�蜑Շ㾾', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'SoftVersion';


GO
EXECUTE sp_addextendedproperty @name = N'DataUpdatable', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'SoftVersion';


GO
EXECUTE sp_addextendedproperty @name = N'ColumnWidth', @value = N'-1', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'SoftVersion';


GO
EXECUTE sp_addextendedproperty @name = N'ColumnOrder', @value = N'0', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'SoftVersion';


GO
EXECUTE sp_addextendedproperty @name = N'ColumnHidden', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'SoftVersion';


GO
EXECUTE sp_addextendedproperty @name = N'CollatingOrder', @value = N'1033', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'SoftVersion';


GO
EXECUTE sp_addextendedproperty @name = N'Attributes', @value = N'2', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'SoftVersion';


GO
EXECUTE sp_addextendedproperty @name = N'AppendOnly', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'SoftVersion';


GO
EXECUTE sp_addextendedproperty @name = N'AllowZeroLength', @value = N'True', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'SoftVersion';


GO
EXECUTE sp_addextendedproperty @name = N'AggregateType', @value = N'-1', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'SoftVersion';


GO
EXECUTE sp_addextendedproperty @name = N'UnicodeCompression', @value = N'True', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'Firmware';


GO
EXECUTE sp_addextendedproperty @name = N'Type', @value = N'10', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'Firmware';


GO
EXECUTE sp_addextendedproperty @name = N'TextAlign', @value = N'0', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'Firmware';


GO
EXECUTE sp_addextendedproperty @name = N'SourceTable', @value = N'Equipment_Info', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'Firmware';


GO
EXECUTE sp_addextendedproperty @name = N'SourceField', @value = N'Firmware', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'Firmware';


GO
EXECUTE sp_addextendedproperty @name = N'Size', @value = N'50', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'Firmware';


GO
EXECUTE sp_addextendedproperty @name = N'Required', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'Firmware';


GO
EXECUTE sp_addextendedproperty @name = N'OrdinalPosition', @value = N'6', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'Firmware';


GO
EXECUTE sp_addextendedproperty @name = N'Name', @value = N'Firmware', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'Firmware';


GO
EXECUTE sp_addextendedproperty @name = N'MS_IMESentMode', @value = N'3', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'Firmware';


GO
EXECUTE sp_addextendedproperty @name = N'MS_IMEMode', @value = N'0', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'Firmware';


GO
EXECUTE sp_addextendedproperty @name = N'MS_DisplayControl', @value = N'109', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'Firmware';


GO
EXECUTE sp_addextendedproperty @name = N'MS_Description', @value = N'Firmware Version', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'Firmware';


GO
EXECUTE sp_addextendedproperty @name = N'GUID', @value = N'쎃䳉捤䝚麭峐ᡖ', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'Firmware';


GO
EXECUTE sp_addextendedproperty @name = N'DataUpdatable', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'Firmware';


GO
EXECUTE sp_addextendedproperty @name = N'ColumnWidth', @value = N'-1', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'Firmware';


GO
EXECUTE sp_addextendedproperty @name = N'ColumnOrder', @value = N'0', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'Firmware';


GO
EXECUTE sp_addextendedproperty @name = N'ColumnHidden', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'Firmware';


GO
EXECUTE sp_addextendedproperty @name = N'CollatingOrder', @value = N'1033', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'Firmware';


GO
EXECUTE sp_addextendedproperty @name = N'Attributes', @value = N'2', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'Firmware';


GO
EXECUTE sp_addextendedproperty @name = N'AppendOnly', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'Firmware';


GO
EXECUTE sp_addextendedproperty @name = N'AllowZeroLength', @value = N'True', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'Firmware';


GO
EXECUTE sp_addextendedproperty @name = N'AggregateType', @value = N'-1', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'Firmware';


GO
EXECUTE sp_addextendedproperty @name = N'UnicodeCompression', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'Serial';


GO
EXECUTE sp_addextendedproperty @name = N'Type', @value = N'10', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'Serial';


GO
EXECUTE sp_addextendedproperty @name = N'TextAlign', @value = N'0', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'Serial';


GO
EXECUTE sp_addextendedproperty @name = N'SourceTable', @value = N'Equipment_Info', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'Serial';


GO
EXECUTE sp_addextendedproperty @name = N'SourceField', @value = N'Serial', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'Serial';


GO
EXECUTE sp_addextendedproperty @name = N'Size', @value = N'50', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'Serial';


GO
EXECUTE sp_addextendedproperty @name = N'Required', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'Serial';


GO
EXECUTE sp_addextendedproperty @name = N'OrdinalPosition', @value = N'5', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'Serial';


GO
EXECUTE sp_addextendedproperty @name = N'Name', @value = N'Serial', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'Serial';


GO
EXECUTE sp_addextendedproperty @name = N'MS_IMESentMode', @value = N'3', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'Serial';


GO
EXECUTE sp_addextendedproperty @name = N'MS_IMEMode', @value = N'0', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'Serial';


GO
EXECUTE sp_addextendedproperty @name = N'MS_DisplayControl', @value = N'109', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'Serial';


GO
EXECUTE sp_addextendedproperty @name = N'MS_Description', @value = N'Serial Number', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'Serial';


GO
EXECUTE sp_addextendedproperty @name = N'GUID', @value = N'麗놨뱸䏖Ჾ퐻㜩ﵒ', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'Serial';


GO
EXECUTE sp_addextendedproperty @name = N'DataUpdatable', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'Serial';


GO
EXECUTE sp_addextendedproperty @name = N'ColumnWidth', @value = N'-1', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'Serial';


GO
EXECUTE sp_addextendedproperty @name = N'ColumnOrder', @value = N'0', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'Serial';


GO
EXECUTE sp_addextendedproperty @name = N'ColumnHidden', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'Serial';


GO
EXECUTE sp_addextendedproperty @name = N'CollatingOrder', @value = N'1033', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'Serial';


GO
EXECUTE sp_addextendedproperty @name = N'Attributes', @value = N'2', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'Serial';


GO
EXECUTE sp_addextendedproperty @name = N'AppendOnly', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'Serial';


GO
EXECUTE sp_addextendedproperty @name = N'AllowZeroLength', @value = N'True', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'Serial';


GO
EXECUTE sp_addextendedproperty @name = N'AggregateType', @value = N'-1', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'Serial';


GO
EXECUTE sp_addextendedproperty @name = N'UnicodeCompression', @value = N'True', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'Description';


GO
EXECUTE sp_addextendedproperty @name = N'Type', @value = N'10', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'Description';


GO
EXECUTE sp_addextendedproperty @name = N'TextAlign', @value = N'0', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'Description';


GO
EXECUTE sp_addextendedproperty @name = N'SourceTable', @value = N'Equipment_Info', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'Description';


GO
EXECUTE sp_addextendedproperty @name = N'SourceField', @value = N'Description', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'Description';


GO
EXECUTE sp_addextendedproperty @name = N'Size', @value = N'50', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'Description';


GO
EXECUTE sp_addextendedproperty @name = N'Required', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'Description';


GO
EXECUTE sp_addextendedproperty @name = N'OrdinalPosition', @value = N'4', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'Description';


GO
EXECUTE sp_addextendedproperty @name = N'Name', @value = N'Description', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'Description';


GO
EXECUTE sp_addextendedproperty @name = N'MS_IMESentMode', @value = N'3', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'Description';


GO
EXECUTE sp_addextendedproperty @name = N'MS_IMEMode', @value = N'0', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'Description';


GO
EXECUTE sp_addextendedproperty @name = N'MS_DisplayControl', @value = N'109', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'Description';


GO
EXECUTE sp_addextendedproperty @name = N'MS_Description', @value = N'Description of Item', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'Description';


GO
EXECUTE sp_addextendedproperty @name = N'GUID', @value = N'㎢沣ꔦ䎝쾴羸矜ୂ', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'Description';


GO
EXECUTE sp_addextendedproperty @name = N'DataUpdatable', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'Description';


GO
EXECUTE sp_addextendedproperty @name = N'ColumnWidth', @value = N'3225', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'Description';


GO
EXECUTE sp_addextendedproperty @name = N'ColumnOrder', @value = N'0', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'Description';


GO
EXECUTE sp_addextendedproperty @name = N'ColumnHidden', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'Description';


GO
EXECUTE sp_addextendedproperty @name = N'CollatingOrder', @value = N'1033', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'Description';


GO
EXECUTE sp_addextendedproperty @name = N'Attributes', @value = N'2', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'Description';


GO
EXECUTE sp_addextendedproperty @name = N'AppendOnly', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'Description';


GO
EXECUTE sp_addextendedproperty @name = N'AllowZeroLength', @value = N'True', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'Description';


GO
EXECUTE sp_addextendedproperty @name = N'AggregateType', @value = N'-1', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'Description';


GO
EXECUTE sp_addextendedproperty @name = N'UnicodeCompression', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'Model';


GO
EXECUTE sp_addextendedproperty @name = N'Type', @value = N'10', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'Model';


GO
EXECUTE sp_addextendedproperty @name = N'TextAlign', @value = N'0', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'Model';


GO
EXECUTE sp_addextendedproperty @name = N'SourceTable', @value = N'Equipment_Info', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'Model';


GO
EXECUTE sp_addextendedproperty @name = N'SourceField', @value = N'Model', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'Model';


GO
EXECUTE sp_addextendedproperty @name = N'Size', @value = N'50', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'Model';


GO
EXECUTE sp_addextendedproperty @name = N'Required', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'Model';


GO
EXECUTE sp_addextendedproperty @name = N'OrdinalPosition', @value = N'3', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'Model';


GO
EXECUTE sp_addextendedproperty @name = N'Name', @value = N'Model', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'Model';


GO
EXECUTE sp_addextendedproperty @name = N'MS_IMESentMode', @value = N'3', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'Model';


GO
EXECUTE sp_addextendedproperty @name = N'MS_IMEMode', @value = N'0', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'Model';


GO
EXECUTE sp_addextendedproperty @name = N'MS_DisplayControl', @value = N'109', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'Model';


GO
EXECUTE sp_addextendedproperty @name = N'MS_Description', @value = N'Model Number', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'Model';


GO
EXECUTE sp_addextendedproperty @name = N'GUID', @value = N'䚹聄ꃖ䭼ࠄ鿨', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'Model';


GO
EXECUTE sp_addextendedproperty @name = N'DataUpdatable', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'Model';


GO
EXECUTE sp_addextendedproperty @name = N'ColumnWidth', @value = N'-1', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'Model';


GO
EXECUTE sp_addextendedproperty @name = N'ColumnOrder', @value = N'0', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'Model';


GO
EXECUTE sp_addextendedproperty @name = N'ColumnHidden', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'Model';


GO
EXECUTE sp_addextendedproperty @name = N'CollatingOrder', @value = N'1033', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'Model';


GO
EXECUTE sp_addextendedproperty @name = N'Attributes', @value = N'2', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'Model';


GO
EXECUTE sp_addextendedproperty @name = N'AppendOnly', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'Model';


GO
EXECUTE sp_addextendedproperty @name = N'AllowZeroLength', @value = N'True', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'Model';


GO
EXECUTE sp_addextendedproperty @name = N'AggregateType', @value = N'-1', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'Model';


GO
EXECUTE sp_addextendedproperty @name = N'Type', @value = N'4', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'EquipID';


GO
EXECUTE sp_addextendedproperty @name = N'TextAlign', @value = N'0', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'EquipID';


GO
EXECUTE sp_addextendedproperty @name = N'SourceTable', @value = N'Equipment_Info', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'EquipID';


GO
EXECUTE sp_addextendedproperty @name = N'SourceField', @value = N'EquipID', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'EquipID';


GO
EXECUTE sp_addextendedproperty @name = N'Size', @value = N'4', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'EquipID';


GO
EXECUTE sp_addextendedproperty @name = N'Required', @value = N'True', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'EquipID';


GO
EXECUTE sp_addextendedproperty @name = N'OrdinalPosition', @value = N'2', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'EquipID';


GO
EXECUTE sp_addextendedproperty @name = N'Name', @value = N'EquipID', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'EquipID';


GO
EXECUTE sp_addextendedproperty @name = N'MS_DisplayControl', @value = N'109', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'EquipID';


GO
EXECUTE sp_addextendedproperty @name = N'MS_Description', @value = N'Equipment Type', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'EquipID';


GO
EXECUTE sp_addextendedproperty @name = N'MS_DecimalPlaces', @value = N'255', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'EquipID';


GO
EXECUTE sp_addextendedproperty @name = N'GUID', @value = N'㠭ꡐ酔依澑㸛螊', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'EquipID';


GO
EXECUTE sp_addextendedproperty @name = N'DefaultValue', @value = N'0', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'EquipID';


GO
EXECUTE sp_addextendedproperty @name = N'DataUpdatable', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'EquipID';


GO
EXECUTE sp_addextendedproperty @name = N'ColumnWidth', @value = N'-1', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'EquipID';


GO
EXECUTE sp_addextendedproperty @name = N'ColumnOrder', @value = N'0', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'EquipID';


GO
EXECUTE sp_addextendedproperty @name = N'ColumnHidden', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'EquipID';


GO
EXECUTE sp_addextendedproperty @name = N'CollatingOrder', @value = N'1033', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'EquipID';


GO
EXECUTE sp_addextendedproperty @name = N'Attributes', @value = N'1', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'EquipID';


GO
EXECUTE sp_addextendedproperty @name = N'AppendOnly', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'EquipID';


GO
EXECUTE sp_addextendedproperty @name = N'AllowZeroLength', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'EquipID';


GO
EXECUTE sp_addextendedproperty @name = N'AggregateType', @value = N'-1', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'EquipID';


GO
EXECUTE sp_addextendedproperty @name = N'Type', @value = N'4', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'ManufID';


GO
EXECUTE sp_addextendedproperty @name = N'TextAlign', @value = N'0', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'ManufID';


GO
EXECUTE sp_addextendedproperty @name = N'SourceTable', @value = N'Equipment_Info', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'ManufID';


GO
EXECUTE sp_addextendedproperty @name = N'SourceField', @value = N'ManufID', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'ManufID';


GO
EXECUTE sp_addextendedproperty @name = N'Size', @value = N'4', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'ManufID';


GO
EXECUTE sp_addextendedproperty @name = N'Required', @value = N'True', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'ManufID';


GO
EXECUTE sp_addextendedproperty @name = N'OrdinalPosition', @value = N'1', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'ManufID';


GO
EXECUTE sp_addextendedproperty @name = N'Name', @value = N'ManufID', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'ManufID';


GO
EXECUTE sp_addextendedproperty @name = N'MS_DisplayControl', @value = N'109', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'ManufID';


GO
EXECUTE sp_addextendedproperty @name = N'MS_Description', @value = N'Manufacturer', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'ManufID';


GO
EXECUTE sp_addextendedproperty @name = N'MS_DecimalPlaces', @value = N'255', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'ManufID';


GO
EXECUTE sp_addextendedproperty @name = N'GUID', @value = N'䑫偤ᘵ䅖튙涭똠鴤', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'ManufID';


GO
EXECUTE sp_addextendedproperty @name = N'DefaultValue', @value = N'0', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'ManufID';


GO
EXECUTE sp_addextendedproperty @name = N'DataUpdatable', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'ManufID';


GO
EXECUTE sp_addextendedproperty @name = N'ColumnWidth', @value = N'-1', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'ManufID';


GO
EXECUTE sp_addextendedproperty @name = N'ColumnOrder', @value = N'0', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'ManufID';


GO
EXECUTE sp_addextendedproperty @name = N'ColumnHidden', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'ManufID';


GO
EXECUTE sp_addextendedproperty @name = N'CollatingOrder', @value = N'1033', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'ManufID';


GO
EXECUTE sp_addextendedproperty @name = N'Attributes', @value = N'1', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'ManufID';


GO
EXECUTE sp_addextendedproperty @name = N'AppendOnly', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'ManufID';


GO
EXECUTE sp_addextendedproperty @name = N'AllowZeroLength', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'ManufID';


GO
EXECUTE sp_addextendedproperty @name = N'AggregateType', @value = N'-1', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'ManufID';


GO
EXECUTE sp_addextendedproperty @name = N'Type', @value = N'4', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'TE Number';


GO
EXECUTE sp_addextendedproperty @name = N'TextAlign', @value = N'0', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'TE Number';


GO
EXECUTE sp_addextendedproperty @name = N'SourceTable', @value = N'Equipment_Info', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'TE Number';


GO
EXECUTE sp_addextendedproperty @name = N'SourceField', @value = N'TE Number', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'TE Number';


GO
EXECUTE sp_addextendedproperty @name = N'Size', @value = N'4', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'TE Number';


GO
EXECUTE sp_addextendedproperty @name = N'Required', @value = N'True', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'TE Number';


GO
EXECUTE sp_addextendedproperty @name = N'OrdinalPosition', @value = N'0', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'TE Number';


GO
EXECUTE sp_addextendedproperty @name = N'Name', @value = N'TE Number', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'TE Number';


GO
EXECUTE sp_addextendedproperty @name = N'MS_DisplayControl', @value = N'109', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'TE Number';


GO
EXECUTE sp_addextendedproperty @name = N'MS_DecimalPlaces', @value = N'255', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'TE Number';


GO
EXECUTE sp_addextendedproperty @name = N'GUID', @value = N'泗嘌�䘲鎨羮㵉翑', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'TE Number';


GO
EXECUTE sp_addextendedproperty @name = N'DefaultValue', @value = N'0', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'TE Number';


GO
EXECUTE sp_addextendedproperty @name = N'DataUpdatable', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'TE Number';


GO
EXECUTE sp_addextendedproperty @name = N'ColumnWidth', @value = N'-1', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'TE Number';


GO
EXECUTE sp_addextendedproperty @name = N'ColumnOrder', @value = N'1', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'TE Number';


GO
EXECUTE sp_addextendedproperty @name = N'ColumnHidden', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'TE Number';


GO
EXECUTE sp_addextendedproperty @name = N'CollatingOrder', @value = N'1033', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'TE Number';


GO
EXECUTE sp_addextendedproperty @name = N'Attributes', @value = N'1', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'TE Number';


GO
EXECUTE sp_addextendedproperty @name = N'AppendOnly', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'TE Number';


GO
EXECUTE sp_addextendedproperty @name = N'AllowZeroLength', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'TE Number';


GO
EXECUTE sp_addextendedproperty @name = N'AggregateType', @value = N'-1', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info', @level2type = N'COLUMN', @level2name = N'TE Number';


GO
EXECUTE sp_addextendedproperty @name = N'Updatable', @value = N'True', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info';


GO
EXECUTE sp_addextendedproperty @name = N'TotalsRow', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info';


GO
EXECUTE sp_addextendedproperty @name = N'RecordCount', @value = N'4373', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info';


GO
EXECUTE sp_addextendedproperty @name = N'OrderByOnLoad', @value = N'True', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info';


GO
EXECUTE sp_addextendedproperty @name = N'Name', @value = N'Equipment_Info', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info';


GO
EXECUTE sp_addextendedproperty @name = N'MS_Orientation', @value = N'0', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info';


GO
EXECUTE sp_addextendedproperty @name = N'MS_OrderByOn', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info';


GO
EXECUTE sp_addextendedproperty @name = N'MS_Filter', @value = N'([Equipment_Info].[Location]=43)', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info';


GO
EXECUTE sp_addextendedproperty @name = N'MS_DefaultView', @value = N'2', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info';


GO
EXECUTE sp_addextendedproperty @name = N'LastUpdated', @value = N'19/06/2008 13:47:02', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info';


GO
EXECUTE sp_addextendedproperty @name = N'HideNewField', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info';


GO
EXECUTE sp_addextendedproperty @name = N'FilterOnLoad', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info';


GO
EXECUTE sp_addextendedproperty @name = N'DisplayViewsOnSharePointSite', @value = N'1', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info';


GO
EXECUTE sp_addextendedproperty @name = N'DateCreated', @value = N'25/01/2005 16:18:49', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info';


GO
EXECUTE sp_addextendedproperty @name = N'Attributes', @value = N'0', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Info';

