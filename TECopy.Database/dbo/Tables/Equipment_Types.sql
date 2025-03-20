CREATE TABLE [dbo].[Equipment_Types] (
    [Equip ID]      INT           IDENTITY (1, 1) NOT NULL,
    [EquipCat]      NVARCHAR (50) NULL,
    [LastUpdatedBy] NVARCHAR (50) NULL,
    CONSTRAINT [aaaaaEquipment_Types_PK] PRIMARY KEY NONCLUSTERED ([Equip ID] ASC)
);


GO
EXECUTE sp_addextendedproperty @name = N'UnicodeCompression', @value = N'True', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Types', @level2type = N'COLUMN', @level2name = N'EquipCat';


GO
EXECUTE sp_addextendedproperty @name = N'Type', @value = N'10', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Types', @level2type = N'COLUMN', @level2name = N'EquipCat';


GO
EXECUTE sp_addextendedproperty @name = N'SourceTable', @value = N'Equipment_Types', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Types', @level2type = N'COLUMN', @level2name = N'EquipCat';


GO
EXECUTE sp_addextendedproperty @name = N'SourceField', @value = N'EquipCat', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Types', @level2type = N'COLUMN', @level2name = N'EquipCat';


GO
EXECUTE sp_addextendedproperty @name = N'Size', @value = N'50', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Types', @level2type = N'COLUMN', @level2name = N'EquipCat';


GO
EXECUTE sp_addextendedproperty @name = N'Required', @value = N'True', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Types', @level2type = N'COLUMN', @level2name = N'EquipCat';


GO
EXECUTE sp_addextendedproperty @name = N'OrdinalPosition', @value = N'1', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Types', @level2type = N'COLUMN', @level2name = N'EquipCat';


GO
EXECUTE sp_addextendedproperty @name = N'Name', @value = N'EquipCat', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Types', @level2type = N'COLUMN', @level2name = N'EquipCat';


GO
EXECUTE sp_addextendedproperty @name = N'MS_DisplayControl', @value = N'109', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Types', @level2type = N'COLUMN', @level2name = N'EquipCat';


GO
EXECUTE sp_addextendedproperty @name = N'MS_Description', @value = N'Equipment Category', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Types', @level2type = N'COLUMN', @level2name = N'EquipCat';


GO
EXECUTE sp_addextendedproperty @name = N'GUID', @value = N'튔ݍ腓䪱増�哣钻', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Types', @level2type = N'COLUMN', @level2name = N'EquipCat';


GO
EXECUTE sp_addextendedproperty @name = N'DataUpdatable', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Types', @level2type = N'COLUMN', @level2name = N'EquipCat';


GO
EXECUTE sp_addextendedproperty @name = N'ColumnWidth', @value = N'3060', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Types', @level2type = N'COLUMN', @level2name = N'EquipCat';


GO
EXECUTE sp_addextendedproperty @name = N'ColumnOrder', @value = N'0', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Types', @level2type = N'COLUMN', @level2name = N'EquipCat';


GO
EXECUTE sp_addextendedproperty @name = N'ColumnHidden', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Types', @level2type = N'COLUMN', @level2name = N'EquipCat';


GO
EXECUTE sp_addextendedproperty @name = N'CollatingOrder', @value = N'1033', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Types', @level2type = N'COLUMN', @level2name = N'EquipCat';


GO
EXECUTE sp_addextendedproperty @name = N'Attributes', @value = N'2', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Types', @level2type = N'COLUMN', @level2name = N'EquipCat';


GO
EXECUTE sp_addextendedproperty @name = N'AppendOnly', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Types', @level2type = N'COLUMN', @level2name = N'EquipCat';


GO
EXECUTE sp_addextendedproperty @name = N'AllowZeroLength', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Types', @level2type = N'COLUMN', @level2name = N'EquipCat';


GO
EXECUTE sp_addextendedproperty @name = N'Type', @value = N'4', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Types', @level2type = N'COLUMN', @level2name = N'Equip ID';


GO
EXECUTE sp_addextendedproperty @name = N'SourceTable', @value = N'Equipment_Types', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Types', @level2type = N'COLUMN', @level2name = N'Equip ID';


GO
EXECUTE sp_addextendedproperty @name = N'SourceField', @value = N'Equip ID', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Types', @level2type = N'COLUMN', @level2name = N'Equip ID';


GO
EXECUTE sp_addextendedproperty @name = N'Size', @value = N'4', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Types', @level2type = N'COLUMN', @level2name = N'Equip ID';


GO
EXECUTE sp_addextendedproperty @name = N'Required', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Types', @level2type = N'COLUMN', @level2name = N'Equip ID';


GO
EXECUTE sp_addextendedproperty @name = N'OrdinalPosition', @value = N'0', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Types', @level2type = N'COLUMN', @level2name = N'Equip ID';


GO
EXECUTE sp_addextendedproperty @name = N'Name', @value = N'Equip ID', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Types', @level2type = N'COLUMN', @level2name = N'Equip ID';


GO
EXECUTE sp_addextendedproperty @name = N'MS_Description', @value = N'Equipment Type ID', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Types', @level2type = N'COLUMN', @level2name = N'Equip ID';


GO
EXECUTE sp_addextendedproperty @name = N'GUID', @value = N'숲뼼㦔䑢墀얿︝�', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Types', @level2type = N'COLUMN', @level2name = N'Equip ID';


GO
EXECUTE sp_addextendedproperty @name = N'DataUpdatable', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Types', @level2type = N'COLUMN', @level2name = N'Equip ID';


GO
EXECUTE sp_addextendedproperty @name = N'ColumnWidth', @value = N'1860', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Types', @level2type = N'COLUMN', @level2name = N'Equip ID';


GO
EXECUTE sp_addextendedproperty @name = N'ColumnOrder', @value = N'0', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Types', @level2type = N'COLUMN', @level2name = N'Equip ID';


GO
EXECUTE sp_addextendedproperty @name = N'ColumnHidden', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Types', @level2type = N'COLUMN', @level2name = N'Equip ID';


GO
EXECUTE sp_addextendedproperty @name = N'CollatingOrder', @value = N'1033', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Types', @level2type = N'COLUMN', @level2name = N'Equip ID';


GO
EXECUTE sp_addextendedproperty @name = N'Attributes', @value = N'17', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Types', @level2type = N'COLUMN', @level2name = N'Equip ID';


GO
EXECUTE sp_addextendedproperty @name = N'AppendOnly', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Types', @level2type = N'COLUMN', @level2name = N'Equip ID';


GO
EXECUTE sp_addextendedproperty @name = N'AllowZeroLength', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Types', @level2type = N'COLUMN', @level2name = N'Equip ID';


GO
EXECUTE sp_addextendedproperty @name = N'Updatable', @value = N'True', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Types';


GO
EXECUTE sp_addextendedproperty @name = N'RecordCount', @value = N'182', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Types';


GO
EXECUTE sp_addextendedproperty @name = N'Name', @value = N'Equipment_Types', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Types';


GO
EXECUTE sp_addextendedproperty @name = N'MS_Orientation', @value = N'0', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Types';


GO
EXECUTE sp_addextendedproperty @name = N'MS_OrderByOn', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Types';


GO
EXECUTE sp_addextendedproperty @name = N'LastUpdated', @value = N'17/08/2005 16:02:12', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Types';


GO
EXECUTE sp_addextendedproperty @name = N'DateCreated', @value = N'25/01/2005 08:58:27', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Types';


GO
EXECUTE sp_addextendedproperty @name = N'Attributes', @value = N'0', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Equipment_Types';

