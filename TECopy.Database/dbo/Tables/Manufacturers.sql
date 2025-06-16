CREATE TABLE [dbo].[Manufacturers] (
    [Manuf ID]      INT           IDENTITY (1, 1) NOT NULL,
    [ManName]       NVARCHAR (50) NULL,
    [LastUpdatedBy] NVARCHAR (50) NULL,
    CONSTRAINT [aaaaaManufacturers_PK] PRIMARY KEY NONCLUSTERED ([Manuf ID] ASC)
);


GO
EXECUTE sp_addextendedproperty @name = N'UnicodeCompression', @value = N'True', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Manufacturers', @level2type = N'COLUMN', @level2name = N'ManName';


GO
EXECUTE sp_addextendedproperty @name = N'Type', @value = N'10', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Manufacturers', @level2type = N'COLUMN', @level2name = N'ManName';


GO
EXECUTE sp_addextendedproperty @name = N'SourceTable', @value = N'Manufacturers', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Manufacturers', @level2type = N'COLUMN', @level2name = N'ManName';


GO
EXECUTE sp_addextendedproperty @name = N'SourceField', @value = N'ManName', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Manufacturers', @level2type = N'COLUMN', @level2name = N'ManName';


GO
EXECUTE sp_addextendedproperty @name = N'Size', @value = N'50', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Manufacturers', @level2type = N'COLUMN', @level2name = N'ManName';


GO
EXECUTE sp_addextendedproperty @name = N'Required', @value = N'True', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Manufacturers', @level2type = N'COLUMN', @level2name = N'ManName';


GO
EXECUTE sp_addextendedproperty @name = N'OrdinalPosition', @value = N'2', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Manufacturers', @level2type = N'COLUMN', @level2name = N'ManName';


GO
EXECUTE sp_addextendedproperty @name = N'Name', @value = N'ManName', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Manufacturers', @level2type = N'COLUMN', @level2name = N'ManName';


GO
EXECUTE sp_addextendedproperty @name = N'MS_DisplayControl', @value = N'109', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Manufacturers', @level2type = N'COLUMN', @level2name = N'ManName';


GO
EXECUTE sp_addextendedproperty @name = N'MS_Description', @value = N'Manufacturer Name', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Manufacturers', @level2type = N'COLUMN', @level2name = N'ManName';


GO
EXECUTE sp_addextendedproperty @name = N'GUID', @value = N'ٞ홧苌乛늾﹵᫰喅', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Manufacturers', @level2type = N'COLUMN', @level2name = N'ManName';


GO
EXECUTE sp_addextendedproperty @name = N'DataUpdatable', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Manufacturers', @level2type = N'COLUMN', @level2name = N'ManName';


GO
EXECUTE sp_addextendedproperty @name = N'ColumnWidth', @value = N'3060', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Manufacturers', @level2type = N'COLUMN', @level2name = N'ManName';


GO
EXECUTE sp_addextendedproperty @name = N'ColumnOrder', @value = N'0', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Manufacturers', @level2type = N'COLUMN', @level2name = N'ManName';


GO
EXECUTE sp_addextendedproperty @name = N'ColumnHidden', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Manufacturers', @level2type = N'COLUMN', @level2name = N'ManName';


GO
EXECUTE sp_addextendedproperty @name = N'CollatingOrder', @value = N'1033', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Manufacturers', @level2type = N'COLUMN', @level2name = N'ManName';


GO
EXECUTE sp_addextendedproperty @name = N'Attributes', @value = N'2', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Manufacturers', @level2type = N'COLUMN', @level2name = N'ManName';


GO
EXECUTE sp_addextendedproperty @name = N'AppendOnly', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Manufacturers', @level2type = N'COLUMN', @level2name = N'ManName';


GO
EXECUTE sp_addextendedproperty @name = N'AllowZeroLength', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Manufacturers', @level2type = N'COLUMN', @level2name = N'ManName';


GO
EXECUTE sp_addextendedproperty @name = N'Type', @value = N'4', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Manufacturers', @level2type = N'COLUMN', @level2name = N'Manuf ID';


GO
EXECUTE sp_addextendedproperty @name = N'SourceTable', @value = N'Manufacturers', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Manufacturers', @level2type = N'COLUMN', @level2name = N'Manuf ID';


GO
EXECUTE sp_addextendedproperty @name = N'SourceField', @value = N'Manuf ID', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Manufacturers', @level2type = N'COLUMN', @level2name = N'Manuf ID';


GO
EXECUTE sp_addextendedproperty @name = N'Size', @value = N'4', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Manufacturers', @level2type = N'COLUMN', @level2name = N'Manuf ID';


GO
EXECUTE sp_addextendedproperty @name = N'Required', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Manufacturers', @level2type = N'COLUMN', @level2name = N'Manuf ID';


GO
EXECUTE sp_addextendedproperty @name = N'OrdinalPosition', @value = N'1', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Manufacturers', @level2type = N'COLUMN', @level2name = N'Manuf ID';


GO
EXECUTE sp_addextendedproperty @name = N'Name', @value = N'Manuf ID', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Manufacturers', @level2type = N'COLUMN', @level2name = N'Manuf ID';


GO
EXECUTE sp_addextendedproperty @name = N'MS_Description', @value = N'Manufacturer ID', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Manufacturers', @level2type = N'COLUMN', @level2name = N'Manuf ID';


GO
EXECUTE sp_addextendedproperty @name = N'GUID', @value = N'푶ﳇ඀䛺ꚪ롫䷈㒈', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Manufacturers', @level2type = N'COLUMN', @level2name = N'Manuf ID';


GO
EXECUTE sp_addextendedproperty @name = N'DataUpdatable', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Manufacturers', @level2type = N'COLUMN', @level2name = N'Manuf ID';


GO
EXECUTE sp_addextendedproperty @name = N'ColumnWidth', @value = N'1860', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Manufacturers', @level2type = N'COLUMN', @level2name = N'Manuf ID';


GO
EXECUTE sp_addextendedproperty @name = N'ColumnOrder', @value = N'1', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Manufacturers', @level2type = N'COLUMN', @level2name = N'Manuf ID';


GO
EXECUTE sp_addextendedproperty @name = N'ColumnHidden', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Manufacturers', @level2type = N'COLUMN', @level2name = N'Manuf ID';


GO
EXECUTE sp_addextendedproperty @name = N'CollatingOrder', @value = N'1033', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Manufacturers', @level2type = N'COLUMN', @level2name = N'Manuf ID';


GO
EXECUTE sp_addextendedproperty @name = N'Attributes', @value = N'17', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Manufacturers', @level2type = N'COLUMN', @level2name = N'Manuf ID';


GO
EXECUTE sp_addextendedproperty @name = N'AppendOnly', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Manufacturers', @level2type = N'COLUMN', @level2name = N'Manuf ID';


GO
EXECUTE sp_addextendedproperty @name = N'AllowZeroLength', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Manufacturers', @level2type = N'COLUMN', @level2name = N'Manuf ID';


GO
EXECUTE sp_addextendedproperty @name = N'Updatable', @value = N'True', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Manufacturers';


GO
EXECUTE sp_addextendedproperty @name = N'RecordCount', @value = N'439', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Manufacturers';


GO
EXECUTE sp_addextendedproperty @name = N'Name', @value = N'Manufacturers', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Manufacturers';


GO
EXECUTE sp_addextendedproperty @name = N'MS_Orientation', @value = N'0', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Manufacturers';


GO
EXECUTE sp_addextendedproperty @name = N'MS_OrderByOn', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Manufacturers';


GO
EXECUTE sp_addextendedproperty @name = N'MS_DefaultView', @value = N'2', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Manufacturers';


GO
EXECUTE sp_addextendedproperty @name = N'LastUpdated', @value = N'09/08/2005 15:57:02', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Manufacturers';


GO
EXECUTE sp_addextendedproperty @name = N'DateCreated', @value = N'25/01/2005 08:53:53', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Manufacturers';


GO
EXECUTE sp_addextendedproperty @name = N'Attributes', @value = N'0', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Manufacturers';

