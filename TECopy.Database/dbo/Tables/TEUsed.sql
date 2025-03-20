CREATE TABLE [dbo].[TEUsed] (
    [Job Number]    NVARCHAR (25) NULL,
    [Op Number]     NVARCHAR (50) NULL,
    [TE Number]     INT           NULL,
    [Date Used]     DATETIME      NULL,
    [Test]          SMALLINT      NULL,
    [CalDue]        DATETIME      NULL,
    [LastUpdatedBy] NVARCHAR (50) NULL
);


GO
EXECUTE sp_addextendedproperty @name = N'Type', @value = N'8', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'TEUsed', @level2type = N'COLUMN', @level2name = N'CalDue';


GO
EXECUTE sp_addextendedproperty @name = N'TextAlign', @value = N'0', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'TEUsed', @level2type = N'COLUMN', @level2name = N'CalDue';


GO
EXECUTE sp_addextendedproperty @name = N'SourceTable', @value = N'TEUsed', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'TEUsed', @level2type = N'COLUMN', @level2name = N'CalDue';


GO
EXECUTE sp_addextendedproperty @name = N'SourceField', @value = N'CalDue', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'TEUsed', @level2type = N'COLUMN', @level2name = N'CalDue';


GO
EXECUTE sp_addextendedproperty @name = N'Size', @value = N'8', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'TEUsed', @level2type = N'COLUMN', @level2name = N'CalDue';


GO
EXECUTE sp_addextendedproperty @name = N'Required', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'TEUsed', @level2type = N'COLUMN', @level2name = N'CalDue';


GO
EXECUTE sp_addextendedproperty @name = N'OrdinalPosition', @value = N'5', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'TEUsed', @level2type = N'COLUMN', @level2name = N'CalDue';


GO
EXECUTE sp_addextendedproperty @name = N'Name', @value = N'CalDue', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'TEUsed', @level2type = N'COLUMN', @level2name = N'CalDue';


GO
EXECUTE sp_addextendedproperty @name = N'MS_IMESentMode', @value = N'3', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'TEUsed', @level2type = N'COLUMN', @level2name = N'CalDue';


GO
EXECUTE sp_addextendedproperty @name = N'MS_IMEMode', @value = N'0', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'TEUsed', @level2type = N'COLUMN', @level2name = N'CalDue';


GO
EXECUTE sp_addextendedproperty @name = N'MS_Format', @value = N'Short Date', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'TEUsed', @level2type = N'COLUMN', @level2name = N'CalDue';


GO
EXECUTE sp_addextendedproperty @name = N'MS_Description', @value = N'Date instrument cal due - at time of use', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'TEUsed', @level2type = N'COLUMN', @level2name = N'CalDue';


GO
EXECUTE sp_addextendedproperty @name = N'GUID', @value = N'㦐䙝嗳䤭璪놉筝ỻ', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'TEUsed', @level2type = N'COLUMN', @level2name = N'CalDue';


GO
EXECUTE sp_addextendedproperty @name = N'DataUpdatable', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'TEUsed', @level2type = N'COLUMN', @level2name = N'CalDue';


GO
EXECUTE sp_addextendedproperty @name = N'ColumnWidth', @value = N'-1', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'TEUsed', @level2type = N'COLUMN', @level2name = N'CalDue';


GO
EXECUTE sp_addextendedproperty @name = N'ColumnOrder', @value = N'6', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'TEUsed', @level2type = N'COLUMN', @level2name = N'CalDue';


GO
EXECUTE sp_addextendedproperty @name = N'ColumnHidden', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'TEUsed', @level2type = N'COLUMN', @level2name = N'CalDue';


GO
EXECUTE sp_addextendedproperty @name = N'CollatingOrder', @value = N'1033', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'TEUsed', @level2type = N'COLUMN', @level2name = N'CalDue';


GO
EXECUTE sp_addextendedproperty @name = N'Attributes', @value = N'1', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'TEUsed', @level2type = N'COLUMN', @level2name = N'CalDue';


GO
EXECUTE sp_addextendedproperty @name = N'AppendOnly', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'TEUsed', @level2type = N'COLUMN', @level2name = N'CalDue';


GO
EXECUTE sp_addextendedproperty @name = N'AllowZeroLength', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'TEUsed', @level2type = N'COLUMN', @level2name = N'CalDue';


GO
EXECUTE sp_addextendedproperty @name = N'AggregateType', @value = N'-1', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'TEUsed', @level2type = N'COLUMN', @level2name = N'CalDue';


GO
EXECUTE sp_addextendedproperty @name = N'Type', @value = N'3', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'TEUsed', @level2type = N'COLUMN', @level2name = N'Test';


GO
EXECUTE sp_addextendedproperty @name = N'TextAlign', @value = N'0', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'TEUsed', @level2type = N'COLUMN', @level2name = N'Test';


GO
EXECUTE sp_addextendedproperty @name = N'SourceTable', @value = N'TEUsed', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'TEUsed', @level2type = N'COLUMN', @level2name = N'Test';


GO
EXECUTE sp_addextendedproperty @name = N'SourceField', @value = N'Test', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'TEUsed', @level2type = N'COLUMN', @level2name = N'Test';


GO
EXECUTE sp_addextendedproperty @name = N'Size', @value = N'2', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'TEUsed', @level2type = N'COLUMN', @level2name = N'Test';


GO
EXECUTE sp_addextendedproperty @name = N'Required', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'TEUsed', @level2type = N'COLUMN', @level2name = N'Test';


GO
EXECUTE sp_addextendedproperty @name = N'OrdinalPosition', @value = N'4', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'TEUsed', @level2type = N'COLUMN', @level2name = N'Test';


GO
EXECUTE sp_addextendedproperty @name = N'Name', @value = N'Test', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'TEUsed', @level2type = N'COLUMN', @level2name = N'Test';


GO
EXECUTE sp_addextendedproperty @name = N'MS_DisplayControl', @value = N'109', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'TEUsed', @level2type = N'COLUMN', @level2name = N'Test';


GO
EXECUTE sp_addextendedproperty @name = N'MS_DecimalPlaces', @value = N'255', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'TEUsed', @level2type = N'COLUMN', @level2name = N'Test';


GO
EXECUTE sp_addextendedproperty @name = N'GUID', @value = N'䳶暨ⴲ䌘覔Ꞅ蓏ኾ', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'TEUsed', @level2type = N'COLUMN', @level2name = N'Test';


GO
EXECUTE sp_addextendedproperty @name = N'DefaultValue', @value = N'0', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'TEUsed', @level2type = N'COLUMN', @level2name = N'Test';


GO
EXECUTE sp_addextendedproperty @name = N'DataUpdatable', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'TEUsed', @level2type = N'COLUMN', @level2name = N'Test';


GO
EXECUTE sp_addextendedproperty @name = N'ColumnWidth', @value = N'-1', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'TEUsed', @level2type = N'COLUMN', @level2name = N'Test';


GO
EXECUTE sp_addextendedproperty @name = N'ColumnOrder', @value = N'5', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'TEUsed', @level2type = N'COLUMN', @level2name = N'Test';


GO
EXECUTE sp_addextendedproperty @name = N'ColumnHidden', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'TEUsed', @level2type = N'COLUMN', @level2name = N'Test';


GO
EXECUTE sp_addextendedproperty @name = N'CollatingOrder', @value = N'1033', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'TEUsed', @level2type = N'COLUMN', @level2name = N'Test';


GO
EXECUTE sp_addextendedproperty @name = N'Attributes', @value = N'1', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'TEUsed', @level2type = N'COLUMN', @level2name = N'Test';


GO
EXECUTE sp_addextendedproperty @name = N'AppendOnly', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'TEUsed', @level2type = N'COLUMN', @level2name = N'Test';


GO
EXECUTE sp_addextendedproperty @name = N'AllowZeroLength', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'TEUsed', @level2type = N'COLUMN', @level2name = N'Test';


GO
EXECUTE sp_addextendedproperty @name = N'AggregateType', @value = N'-1', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'TEUsed', @level2type = N'COLUMN', @level2name = N'Test';


GO
EXECUTE sp_addextendedproperty @name = N'Type', @value = N'8', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'TEUsed', @level2type = N'COLUMN', @level2name = N'Date Used';


GO
EXECUTE sp_addextendedproperty @name = N'TextAlign', @value = N'0', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'TEUsed', @level2type = N'COLUMN', @level2name = N'Date Used';


GO
EXECUTE sp_addextendedproperty @name = N'SourceTable', @value = N'TEUsed', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'TEUsed', @level2type = N'COLUMN', @level2name = N'Date Used';


GO
EXECUTE sp_addextendedproperty @name = N'SourceField', @value = N'Date Used', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'TEUsed', @level2type = N'COLUMN', @level2name = N'Date Used';


GO
EXECUTE sp_addextendedproperty @name = N'Size', @value = N'8', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'TEUsed', @level2type = N'COLUMN', @level2name = N'Date Used';


GO
EXECUTE sp_addextendedproperty @name = N'Required', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'TEUsed', @level2type = N'COLUMN', @level2name = N'Date Used';


GO
EXECUTE sp_addextendedproperty @name = N'OrdinalPosition', @value = N'3', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'TEUsed', @level2type = N'COLUMN', @level2name = N'Date Used';


GO
EXECUTE sp_addextendedproperty @name = N'Name', @value = N'Date Used', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'TEUsed', @level2type = N'COLUMN', @level2name = N'Date Used';


GO
EXECUTE sp_addextendedproperty @name = N'MS_IMESentMode', @value = N'3', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'TEUsed', @level2type = N'COLUMN', @level2name = N'Date Used';


GO
EXECUTE sp_addextendedproperty @name = N'MS_IMEMode', @value = N'0', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'TEUsed', @level2type = N'COLUMN', @level2name = N'Date Used';


GO
EXECUTE sp_addextendedproperty @name = N'MS_Format', @value = N'Short Date', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'TEUsed', @level2type = N'COLUMN', @level2name = N'Date Used';


GO
EXECUTE sp_addextendedproperty @name = N'GUID', @value = N'褆忌낑䶺ꚣꙆ鳳', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'TEUsed', @level2type = N'COLUMN', @level2name = N'Date Used';


GO
EXECUTE sp_addextendedproperty @name = N'DataUpdatable', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'TEUsed', @level2type = N'COLUMN', @level2name = N'Date Used';


GO
EXECUTE sp_addextendedproperty @name = N'ColumnWidth', @value = N'-1', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'TEUsed', @level2type = N'COLUMN', @level2name = N'Date Used';


GO
EXECUTE sp_addextendedproperty @name = N'ColumnOrder', @value = N'4', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'TEUsed', @level2type = N'COLUMN', @level2name = N'Date Used';


GO
EXECUTE sp_addextendedproperty @name = N'ColumnHidden', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'TEUsed', @level2type = N'COLUMN', @level2name = N'Date Used';


GO
EXECUTE sp_addextendedproperty @name = N'CollatingOrder', @value = N'1033', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'TEUsed', @level2type = N'COLUMN', @level2name = N'Date Used';


GO
EXECUTE sp_addextendedproperty @name = N'Attributes', @value = N'1', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'TEUsed', @level2type = N'COLUMN', @level2name = N'Date Used';


GO
EXECUTE sp_addextendedproperty @name = N'AppendOnly', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'TEUsed', @level2type = N'COLUMN', @level2name = N'Date Used';


GO
EXECUTE sp_addextendedproperty @name = N'AllowZeroLength', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'TEUsed', @level2type = N'COLUMN', @level2name = N'Date Used';


GO
EXECUTE sp_addextendedproperty @name = N'AggregateType', @value = N'-1', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'TEUsed', @level2type = N'COLUMN', @level2name = N'Date Used';


GO
EXECUTE sp_addextendedproperty @name = N'Type', @value = N'4', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'TEUsed', @level2type = N'COLUMN', @level2name = N'TE Number';


GO
EXECUTE sp_addextendedproperty @name = N'TextAlign', @value = N'0', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'TEUsed', @level2type = N'COLUMN', @level2name = N'TE Number';


GO
EXECUTE sp_addextendedproperty @name = N'SourceTable', @value = N'TEUsed', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'TEUsed', @level2type = N'COLUMN', @level2name = N'TE Number';


GO
EXECUTE sp_addextendedproperty @name = N'SourceField', @value = N'TE Number', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'TEUsed', @level2type = N'COLUMN', @level2name = N'TE Number';


GO
EXECUTE sp_addextendedproperty @name = N'Size', @value = N'4', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'TEUsed', @level2type = N'COLUMN', @level2name = N'TE Number';


GO
EXECUTE sp_addextendedproperty @name = N'Required', @value = N'True', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'TEUsed', @level2type = N'COLUMN', @level2name = N'TE Number';


GO
EXECUTE sp_addextendedproperty @name = N'OrdinalPosition', @value = N'2', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'TEUsed', @level2type = N'COLUMN', @level2name = N'TE Number';


GO
EXECUTE sp_addextendedproperty @name = N'Name', @value = N'TE Number', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'TEUsed', @level2type = N'COLUMN', @level2name = N'TE Number';


GO
EXECUTE sp_addextendedproperty @name = N'MS_DisplayControl', @value = N'109', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'TEUsed', @level2type = N'COLUMN', @level2name = N'TE Number';


GO
EXECUTE sp_addextendedproperty @name = N'MS_DecimalPlaces', @value = N'255', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'TEUsed', @level2type = N'COLUMN', @level2name = N'TE Number';


GO
EXECUTE sp_addextendedproperty @name = N'GUID', @value = N'챯錿ኸ䎏쪄䒥쥎橈', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'TEUsed', @level2type = N'COLUMN', @level2name = N'TE Number';


GO
EXECUTE sp_addextendedproperty @name = N'DefaultValue', @value = N'0', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'TEUsed', @level2type = N'COLUMN', @level2name = N'TE Number';


GO
EXECUTE sp_addextendedproperty @name = N'DataUpdatable', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'TEUsed', @level2type = N'COLUMN', @level2name = N'TE Number';


GO
EXECUTE sp_addextendedproperty @name = N'ColumnWidth', @value = N'-1', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'TEUsed', @level2type = N'COLUMN', @level2name = N'TE Number';


GO
EXECUTE sp_addextendedproperty @name = N'ColumnOrder', @value = N'3', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'TEUsed', @level2type = N'COLUMN', @level2name = N'TE Number';


GO
EXECUTE sp_addextendedproperty @name = N'ColumnHidden', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'TEUsed', @level2type = N'COLUMN', @level2name = N'TE Number';


GO
EXECUTE sp_addextendedproperty @name = N'CollatingOrder', @value = N'1033', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'TEUsed', @level2type = N'COLUMN', @level2name = N'TE Number';


GO
EXECUTE sp_addextendedproperty @name = N'Attributes', @value = N'1', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'TEUsed', @level2type = N'COLUMN', @level2name = N'TE Number';


GO
EXECUTE sp_addextendedproperty @name = N'AppendOnly', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'TEUsed', @level2type = N'COLUMN', @level2name = N'TE Number';


GO
EXECUTE sp_addextendedproperty @name = N'AllowZeroLength', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'TEUsed', @level2type = N'COLUMN', @level2name = N'TE Number';


GO
EXECUTE sp_addextendedproperty @name = N'AggregateType', @value = N'-1', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'TEUsed', @level2type = N'COLUMN', @level2name = N'TE Number';


GO
EXECUTE sp_addextendedproperty @name = N'UnicodeCompression', @value = N'True', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'TEUsed', @level2type = N'COLUMN', @level2name = N'Op Number';


GO
EXECUTE sp_addextendedproperty @name = N'Type', @value = N'10', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'TEUsed', @level2type = N'COLUMN', @level2name = N'Op Number';


GO
EXECUTE sp_addextendedproperty @name = N'TextAlign', @value = N'0', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'TEUsed', @level2type = N'COLUMN', @level2name = N'Op Number';


GO
EXECUTE sp_addextendedproperty @name = N'SourceTable', @value = N'TEUsed', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'TEUsed', @level2type = N'COLUMN', @level2name = N'Op Number';


GO
EXECUTE sp_addextendedproperty @name = N'SourceField', @value = N'Op Number', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'TEUsed', @level2type = N'COLUMN', @level2name = N'Op Number';


GO
EXECUTE sp_addextendedproperty @name = N'Size', @value = N'50', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'TEUsed', @level2type = N'COLUMN', @level2name = N'Op Number';


GO
EXECUTE sp_addextendedproperty @name = N'Required', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'TEUsed', @level2type = N'COLUMN', @level2name = N'Op Number';


GO
EXECUTE sp_addextendedproperty @name = N'OrdinalPosition', @value = N'1', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'TEUsed', @level2type = N'COLUMN', @level2name = N'Op Number';


GO
EXECUTE sp_addextendedproperty @name = N'Name', @value = N'Op Number', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'TEUsed', @level2type = N'COLUMN', @level2name = N'Op Number';


GO
EXECUTE sp_addextendedproperty @name = N'MS_IMESentMode', @value = N'3', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'TEUsed', @level2type = N'COLUMN', @level2name = N'Op Number';


GO
EXECUTE sp_addextendedproperty @name = N'MS_IMEMode', @value = N'0', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'TEUsed', @level2type = N'COLUMN', @level2name = N'Op Number';


GO
EXECUTE sp_addextendedproperty @name = N'MS_DisplayControl', @value = N'109', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'TEUsed', @level2type = N'COLUMN', @level2name = N'Op Number';


GO
EXECUTE sp_addextendedproperty @name = N'GUID', @value = N'肌ﴱ䤨횆䘓៹꽾', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'TEUsed', @level2type = N'COLUMN', @level2name = N'Op Number';


GO
EXECUTE sp_addextendedproperty @name = N'DataUpdatable', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'TEUsed', @level2type = N'COLUMN', @level2name = N'Op Number';


GO
EXECUTE sp_addextendedproperty @name = N'ColumnWidth', @value = N'-1', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'TEUsed', @level2type = N'COLUMN', @level2name = N'Op Number';


GO
EXECUTE sp_addextendedproperty @name = N'ColumnOrder', @value = N'2', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'TEUsed', @level2type = N'COLUMN', @level2name = N'Op Number';


GO
EXECUTE sp_addextendedproperty @name = N'ColumnHidden', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'TEUsed', @level2type = N'COLUMN', @level2name = N'Op Number';


GO
EXECUTE sp_addextendedproperty @name = N'CollatingOrder', @value = N'1033', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'TEUsed', @level2type = N'COLUMN', @level2name = N'Op Number';


GO
EXECUTE sp_addextendedproperty @name = N'Attributes', @value = N'2', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'TEUsed', @level2type = N'COLUMN', @level2name = N'Op Number';


GO
EXECUTE sp_addextendedproperty @name = N'AppendOnly', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'TEUsed', @level2type = N'COLUMN', @level2name = N'Op Number';


GO
EXECUTE sp_addextendedproperty @name = N'AllowZeroLength', @value = N'True', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'TEUsed', @level2type = N'COLUMN', @level2name = N'Op Number';


GO
EXECUTE sp_addextendedproperty @name = N'AggregateType', @value = N'-1', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'TEUsed', @level2type = N'COLUMN', @level2name = N'Op Number';


GO
EXECUTE sp_addextendedproperty @name = N'UnicodeCompression', @value = N'True', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'TEUsed', @level2type = N'COLUMN', @level2name = N'Job Number';


GO
EXECUTE sp_addextendedproperty @name = N'Type', @value = N'10', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'TEUsed', @level2type = N'COLUMN', @level2name = N'Job Number';


GO
EXECUTE sp_addextendedproperty @name = N'TextAlign', @value = N'0', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'TEUsed', @level2type = N'COLUMN', @level2name = N'Job Number';


GO
EXECUTE sp_addextendedproperty @name = N'SourceTable', @value = N'TEUsed', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'TEUsed', @level2type = N'COLUMN', @level2name = N'Job Number';


GO
EXECUTE sp_addextendedproperty @name = N'SourceField', @value = N'Job Number', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'TEUsed', @level2type = N'COLUMN', @level2name = N'Job Number';


GO
EXECUTE sp_addextendedproperty @name = N'Size', @value = N'25', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'TEUsed', @level2type = N'COLUMN', @level2name = N'Job Number';


GO
EXECUTE sp_addextendedproperty @name = N'Required', @value = N'True', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'TEUsed', @level2type = N'COLUMN', @level2name = N'Job Number';


GO
EXECUTE sp_addextendedproperty @name = N'OrdinalPosition', @value = N'0', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'TEUsed', @level2type = N'COLUMN', @level2name = N'Job Number';


GO
EXECUTE sp_addextendedproperty @name = N'Name', @value = N'Job Number', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'TEUsed', @level2type = N'COLUMN', @level2name = N'Job Number';


GO
EXECUTE sp_addextendedproperty @name = N'MS_IMESentMode', @value = N'3', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'TEUsed', @level2type = N'COLUMN', @level2name = N'Job Number';


GO
EXECUTE sp_addextendedproperty @name = N'MS_IMEMode', @value = N'0', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'TEUsed', @level2type = N'COLUMN', @level2name = N'Job Number';


GO
EXECUTE sp_addextendedproperty @name = N'MS_DisplayControl', @value = N'109', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'TEUsed', @level2type = N'COLUMN', @level2name = N'Job Number';


GO
EXECUTE sp_addextendedproperty @name = N'GUID', @value = N'빹쎑㞧䪮ᾇ첶䘜', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'TEUsed', @level2type = N'COLUMN', @level2name = N'Job Number';


GO
EXECUTE sp_addextendedproperty @name = N'DataUpdatable', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'TEUsed', @level2type = N'COLUMN', @level2name = N'Job Number';


GO
EXECUTE sp_addextendedproperty @name = N'ColumnWidth', @value = N'-1', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'TEUsed', @level2type = N'COLUMN', @level2name = N'Job Number';


GO
EXECUTE sp_addextendedproperty @name = N'ColumnOrder', @value = N'1', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'TEUsed', @level2type = N'COLUMN', @level2name = N'Job Number';


GO
EXECUTE sp_addextendedproperty @name = N'ColumnHidden', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'TEUsed', @level2type = N'COLUMN', @level2name = N'Job Number';


GO
EXECUTE sp_addextendedproperty @name = N'CollatingOrder', @value = N'1033', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'TEUsed', @level2type = N'COLUMN', @level2name = N'Job Number';


GO
EXECUTE sp_addextendedproperty @name = N'Attributes', @value = N'2', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'TEUsed', @level2type = N'COLUMN', @level2name = N'Job Number';


GO
EXECUTE sp_addextendedproperty @name = N'AppendOnly', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'TEUsed', @level2type = N'COLUMN', @level2name = N'Job Number';


GO
EXECUTE sp_addextendedproperty @name = N'AllowZeroLength', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'TEUsed', @level2type = N'COLUMN', @level2name = N'Job Number';


GO
EXECUTE sp_addextendedproperty @name = N'AggregateType', @value = N'-1', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'TEUsed', @level2type = N'COLUMN', @level2name = N'Job Number';


GO
EXECUTE sp_addextendedproperty @name = N'Updatable', @value = N'True', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'TEUsed';


GO
EXECUTE sp_addextendedproperty @name = N'TotalsRow', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'TEUsed';


GO
EXECUTE sp_addextendedproperty @name = N'RecordCount', @value = N'297551', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'TEUsed';


GO
EXECUTE sp_addextendedproperty @name = N'OrderByOnLoad', @value = N'True', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'TEUsed';


GO
EXECUTE sp_addextendedproperty @name = N'Name', @value = N'TEUsed', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'TEUsed';


GO
EXECUTE sp_addextendedproperty @name = N'MS_Orientation', @value = N'0', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'TEUsed';


GO
EXECUTE sp_addextendedproperty @name = N'MS_OrderByOn', @value = N'True', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'TEUsed';


GO
EXECUTE sp_addextendedproperty @name = N'MS_OrderBy', @value = N'[TEUsed].[Job Number], [TEUsed].[Date Used]', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'TEUsed';


GO
EXECUTE sp_addextendedproperty @name = N'MS_Filter', @value = N'([TEUsed].[Job Number]="75914903")', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'TEUsed';


GO
EXECUTE sp_addextendedproperty @name = N'MS_DefaultView', @value = N'2', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'TEUsed';


GO
EXECUTE sp_addextendedproperty @name = N'LastUpdated', @value = N'06/02/2014 15:51:15', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'TEUsed';


GO
EXECUTE sp_addextendedproperty @name = N'HideNewField', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'TEUsed';


GO
EXECUTE sp_addextendedproperty @name = N'FilterOnLoad', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'TEUsed';


GO
EXECUTE sp_addextendedproperty @name = N'DisplayViewsOnSharePointSite', @value = N'1', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'TEUsed';


GO
EXECUTE sp_addextendedproperty @name = N'DateCreated', @value = N'28/01/2005 09:12:33', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'TEUsed';


GO
EXECUTE sp_addextendedproperty @name = N'Attributes', @value = N'0', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'TEUsed';

