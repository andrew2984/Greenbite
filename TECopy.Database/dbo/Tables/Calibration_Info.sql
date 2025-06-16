CREATE TABLE [dbo].[Calibration_Info] (
    [TE Number]           INT            NOT NULL,
    [CalType]             NVARCHAR (1)   NULL,
    [CalProc]             INT            NULL,
    [CalCom]              NVARCHAR (MAX) NULL,
    [CalRange]            NVARCHAR (500) NULL,
    [CalPer]              INT            NULL,
    [CalExtension]        INT            NULL,
    [NCalDue]             DATETIME       NULL,
    [LCalRep]             NVARCHAR (50)  NULL,
    [LCalDate]            DATETIME       NULL,
    [LCalBy]              INT            NULL,
    [LCalCost]            MONEY          NULL,
    [LCalTime]            FLOAT (53)     NULL,
    [LCalEngTime]         FLOAT (53)     NULL,
    [DOut]                DATETIME       NULL,
    [DIn]                 DATETIME       NULL,
    [PCost]               MONEY          NULL,
    [PDate]               DATETIME       NULL,
    [Dep]                 NVARCHAR (7)   NULL,
    [EMC]                 INT            NULL,
    [INV]                 INT            NULL,
    [R3Asset]             NVARCHAR (50)  NULL,
    [EstimatedValue]      MONEY          NULL,
    [Estmationdate]       DATETIME       NULL,
    [Keepinhouse]         NVARCHAR (50)  NULL,
    [InRepair]            NVARCHAR (50)  NULL,
    [CheckingInstability] NVARCHAR (50)  NULL,
    [RequiresApproval]    NVARCHAR (50)  NULL,
    [LPTDate]             DATETIME       NULL,
    [LPTBy]               INT            NULL,
    [ACPowered]           NVARCHAR (255) NULL,
    [WarrentyExp]         DATETIME       NULL,
    [LastUpdatedBy]       NVARCHAR (50)  NULL,
    CONSTRAINT [aaaaaCalibration_Info_PK] PRIMARY KEY NONCLUSTERED ([TE Number] ASC),
    CONSTRAINT [Calibration_Info_FK00] FOREIGN KEY ([CalProc]) REFERENCES [dbo].[Calibration_Procedures] ([CalProc ID]),
    CONSTRAINT [Calibration_Info_FK01] FOREIGN KEY ([CalType]) REFERENCES [dbo].[Calibration_Types] ([Cal ID]),
    CONSTRAINT [Calibration_Info_FK02] FOREIGN KEY ([LCalBy]) REFERENCES [dbo].[Calibration_House] ([CalHouse ID])
);


GO
EXECUTE sp_addextendedproperty @name = N'Type', @value = N'8', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'WarrentyExp';


GO
EXECUTE sp_addextendedproperty @name = N'SourceTable', @value = N'Calibration_Info', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'WarrentyExp';


GO
EXECUTE sp_addextendedproperty @name = N'SourceField', @value = N'WarrentyExp', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'WarrentyExp';


GO
EXECUTE sp_addextendedproperty @name = N'Size', @value = N'8', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'WarrentyExp';


GO
EXECUTE sp_addextendedproperty @name = N'Required', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'WarrentyExp';


GO
EXECUTE sp_addextendedproperty @name = N'OrdinalPosition', @value = N'31', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'WarrentyExp';


GO
EXECUTE sp_addextendedproperty @name = N'Name', @value = N'WarrentyExp', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'WarrentyExp';


GO
EXECUTE sp_addextendedproperty @name = N'MS_IMESentMode', @value = N'3', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'WarrentyExp';


GO
EXECUTE sp_addextendedproperty @name = N'MS_IMEMode', @value = N'0', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'WarrentyExp';


GO
EXECUTE sp_addextendedproperty @name = N'MS_Description', @value = N'Date warrenty expires', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'WarrentyExp';


GO
EXECUTE sp_addextendedproperty @name = N'GUID', @value = N'鍠趻煰䩖沯棨턇縼', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'WarrentyExp';


GO
EXECUTE sp_addextendedproperty @name = N'DataUpdatable', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'WarrentyExp';


GO
EXECUTE sp_addextendedproperty @name = N'ColumnWidth', @value = N'-1', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'WarrentyExp';


GO
EXECUTE sp_addextendedproperty @name = N'ColumnOrder', @value = N'0', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'WarrentyExp';


GO
EXECUTE sp_addextendedproperty @name = N'ColumnHidden', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'WarrentyExp';


GO
EXECUTE sp_addextendedproperty @name = N'CollatingOrder', @value = N'1033', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'WarrentyExp';


GO
EXECUTE sp_addextendedproperty @name = N'Attributes', @value = N'1', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'WarrentyExp';


GO
EXECUTE sp_addextendedproperty @name = N'AppendOnly', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'WarrentyExp';


GO
EXECUTE sp_addextendedproperty @name = N'AllowZeroLength', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'WarrentyExp';


GO
EXECUTE sp_addextendedproperty @name = N'UnicodeCompression', @value = N'True', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'ACPowered';


GO
EXECUTE sp_addextendedproperty @name = N'Type', @value = N'10', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'ACPowered';


GO
EXECUTE sp_addextendedproperty @name = N'TextAlign', @value = N'0', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'ACPowered';


GO
EXECUTE sp_addextendedproperty @name = N'SourceTable', @value = N'Calibration_Info', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'ACPowered';


GO
EXECUTE sp_addextendedproperty @name = N'SourceField', @value = N'ACPowered', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'ACPowered';


GO
EXECUTE sp_addextendedproperty @name = N'Size', @value = N'255', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'ACPowered';


GO
EXECUTE sp_addextendedproperty @name = N'Required', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'ACPowered';


GO
EXECUTE sp_addextendedproperty @name = N'OrdinalPosition', @value = N'30', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'ACPowered';


GO
EXECUTE sp_addextendedproperty @name = N'Name', @value = N'ACPowered', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'ACPowered';


GO
EXECUTE sp_addextendedproperty @name = N'MS_IMESentMode', @value = N'3', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'ACPowered';


GO
EXECUTE sp_addextendedproperty @name = N'MS_IMEMode', @value = N'0', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'ACPowered';


GO
EXECUTE sp_addextendedproperty @name = N'MS_DisplayControl', @value = N'109', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'ACPowered';


GO
EXECUTE sp_addextendedproperty @name = N'GUID', @value = N'㨲⠷뱟䎧辬皫ሧꣳ', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'ACPowered';


GO
EXECUTE sp_addextendedproperty @name = N'DataUpdatable', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'ACPowered';


GO
EXECUTE sp_addextendedproperty @name = N'ColumnWidth', @value = N'-1', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'ACPowered';


GO
EXECUTE sp_addextendedproperty @name = N'ColumnOrder', @value = N'0', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'ACPowered';


GO
EXECUTE sp_addextendedproperty @name = N'ColumnHidden', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'ACPowered';


GO
EXECUTE sp_addextendedproperty @name = N'CollatingOrder', @value = N'1033', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'ACPowered';


GO
EXECUTE sp_addextendedproperty @name = N'Attributes', @value = N'2', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'ACPowered';


GO
EXECUTE sp_addextendedproperty @name = N'AppendOnly', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'ACPowered';


GO
EXECUTE sp_addextendedproperty @name = N'AllowZeroLength', @value = N'True', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'ACPowered';


GO
EXECUTE sp_addextendedproperty @name = N'AggregateType', @value = N'-1', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'ACPowered';


GO
EXECUTE sp_addextendedproperty @name = N'Type', @value = N'4', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'LPTBy';


GO
EXECUTE sp_addextendedproperty @name = N'TextAlign', @value = N'0', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'LPTBy';


GO
EXECUTE sp_addextendedproperty @name = N'SourceTable', @value = N'Calibration_Info', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'LPTBy';


GO
EXECUTE sp_addextendedproperty @name = N'SourceField', @value = N'LPTBy', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'LPTBy';


GO
EXECUTE sp_addextendedproperty @name = N'Size', @value = N'4', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'LPTBy';


GO
EXECUTE sp_addextendedproperty @name = N'Required', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'LPTBy';


GO
EXECUTE sp_addextendedproperty @name = N'OrdinalPosition', @value = N'29', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'LPTBy';


GO
EXECUTE sp_addextendedproperty @name = N'Name', @value = N'LPTBy', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'LPTBy';


GO
EXECUTE sp_addextendedproperty @name = N'MS_DisplayControl', @value = N'109', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'LPTBy';


GO
EXECUTE sp_addextendedproperty @name = N'MS_Description', @value = N'Pat Tested By', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'LPTBy';


GO
EXECUTE sp_addextendedproperty @name = N'MS_DecimalPlaces', @value = N'255', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'LPTBy';


GO
EXECUTE sp_addextendedproperty @name = N'GUID', @value = N'䈐ꩠ舙䴃㶜電堘뛵', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'LPTBy';


GO
EXECUTE sp_addextendedproperty @name = N'DataUpdatable', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'LPTBy';


GO
EXECUTE sp_addextendedproperty @name = N'ColumnWidth', @value = N'-1', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'LPTBy';


GO
EXECUTE sp_addextendedproperty @name = N'ColumnOrder', @value = N'0', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'LPTBy';


GO
EXECUTE sp_addextendedproperty @name = N'ColumnHidden', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'LPTBy';


GO
EXECUTE sp_addextendedproperty @name = N'CollatingOrder', @value = N'1033', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'LPTBy';


GO
EXECUTE sp_addextendedproperty @name = N'Attributes', @value = N'1', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'LPTBy';


GO
EXECUTE sp_addextendedproperty @name = N'AppendOnly', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'LPTBy';


GO
EXECUTE sp_addextendedproperty @name = N'AllowZeroLength', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'LPTBy';


GO
EXECUTE sp_addextendedproperty @name = N'AggregateType', @value = N'-1', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'LPTBy';


GO
EXECUTE sp_addextendedproperty @name = N'Type', @value = N'8', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'LPTDate';


GO
EXECUTE sp_addextendedproperty @name = N'TextAlign', @value = N'0', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'LPTDate';


GO
EXECUTE sp_addextendedproperty @name = N'SourceTable', @value = N'Calibration_Info', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'LPTDate';


GO
EXECUTE sp_addextendedproperty @name = N'SourceField', @value = N'LPTDate', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'LPTDate';


GO
EXECUTE sp_addextendedproperty @name = N'Size', @value = N'8', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'LPTDate';


GO
EXECUTE sp_addextendedproperty @name = N'ShowDatePicker', @value = N'1', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'LPTDate';


GO
EXECUTE sp_addextendedproperty @name = N'Required', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'LPTDate';


GO
EXECUTE sp_addextendedproperty @name = N'OrdinalPosition', @value = N'28', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'LPTDate';


GO
EXECUTE sp_addextendedproperty @name = N'Name', @value = N'LPTDate', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'LPTDate';


GO
EXECUTE sp_addextendedproperty @name = N'MS_IMESentMode', @value = N'3', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'LPTDate';


GO
EXECUTE sp_addextendedproperty @name = N'MS_IMEMode', @value = N'0', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'LPTDate';


GO
EXECUTE sp_addextendedproperty @name = N'MS_Description', @value = N'Date of Last Pat Test', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'LPTDate';


GO
EXECUTE sp_addextendedproperty @name = N'GUID', @value = N'꿱쏌練䆠趹⺝⁒סּ', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'LPTDate';


GO
EXECUTE sp_addextendedproperty @name = N'DataUpdatable', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'LPTDate';


GO
EXECUTE sp_addextendedproperty @name = N'ColumnWidth', @value = N'-1', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'LPTDate';


GO
EXECUTE sp_addextendedproperty @name = N'ColumnOrder', @value = N'0', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'LPTDate';


GO
EXECUTE sp_addextendedproperty @name = N'ColumnHidden', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'LPTDate';


GO
EXECUTE sp_addextendedproperty @name = N'CollatingOrder', @value = N'1033', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'LPTDate';


GO
EXECUTE sp_addextendedproperty @name = N'Attributes', @value = N'1', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'LPTDate';


GO
EXECUTE sp_addextendedproperty @name = N'AppendOnly', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'LPTDate';


GO
EXECUTE sp_addextendedproperty @name = N'AllowZeroLength', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'LPTDate';


GO
EXECUTE sp_addextendedproperty @name = N'AggregateType', @value = N'-1', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'LPTDate';


GO
EXECUTE sp_addextendedproperty @name = N'UnicodeCompression', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'RequiresApproval';


GO
EXECUTE sp_addextendedproperty @name = N'Type', @value = N'10', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'RequiresApproval';


GO
EXECUTE sp_addextendedproperty @name = N'TextAlign', @value = N'0', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'RequiresApproval';


GO
EXECUTE sp_addextendedproperty @name = N'SourceTable', @value = N'Calibration_Info', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'RequiresApproval';


GO
EXECUTE sp_addextendedproperty @name = N'SourceField', @value = N'RequiresApproval', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'RequiresApproval';


GO
EXECUTE sp_addextendedproperty @name = N'Size', @value = N'50', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'RequiresApproval';


GO
EXECUTE sp_addextendedproperty @name = N'Required', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'RequiresApproval';


GO
EXECUTE sp_addextendedproperty @name = N'OrdinalPosition', @value = N'27', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'RequiresApproval';


GO
EXECUTE sp_addextendedproperty @name = N'Name', @value = N'RequiresApproval', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'RequiresApproval';


GO
EXECUTE sp_addextendedproperty @name = N'MS_IMESentMode', @value = N'3', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'RequiresApproval';


GO
EXECUTE sp_addextendedproperty @name = N'MS_IMEMode', @value = N'0', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'RequiresApproval';


GO
EXECUTE sp_addextendedproperty @name = N'MS_DisplayControl', @value = N'109', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'RequiresApproval';


GO
EXECUTE sp_addextendedproperty @name = N'GUID', @value = N'䝫꫕㿖修솨삿硧쟟', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'RequiresApproval';


GO
EXECUTE sp_addextendedproperty @name = N'DefaultValue', @value = N'No', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'RequiresApproval';


GO
EXECUTE sp_addextendedproperty @name = N'DataUpdatable', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'RequiresApproval';


GO
EXECUTE sp_addextendedproperty @name = N'ColumnWidth', @value = N'-1', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'RequiresApproval';


GO
EXECUTE sp_addextendedproperty @name = N'ColumnOrder', @value = N'0', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'RequiresApproval';


GO
EXECUTE sp_addextendedproperty @name = N'ColumnHidden', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'RequiresApproval';


GO
EXECUTE sp_addextendedproperty @name = N'CollatingOrder', @value = N'1033', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'RequiresApproval';


GO
EXECUTE sp_addextendedproperty @name = N'Attributes', @value = N'2', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'RequiresApproval';


GO
EXECUTE sp_addextendedproperty @name = N'AppendOnly', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'RequiresApproval';


GO
EXECUTE sp_addextendedproperty @name = N'AllowZeroLength', @value = N'True', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'RequiresApproval';


GO
EXECUTE sp_addextendedproperty @name = N'AggregateType', @value = N'-1', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'RequiresApproval';


GO
EXECUTE sp_addextendedproperty @name = N'UnicodeCompression', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'CheckingInstability';


GO
EXECUTE sp_addextendedproperty @name = N'Type', @value = N'10', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'CheckingInstability';


GO
EXECUTE sp_addextendedproperty @name = N'TextAlign', @value = N'0', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'CheckingInstability';


GO
EXECUTE sp_addextendedproperty @name = N'SourceTable', @value = N'Calibration_Info', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'CheckingInstability';


GO
EXECUTE sp_addextendedproperty @name = N'SourceField', @value = N'CheckingInstability', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'CheckingInstability';


GO
EXECUTE sp_addextendedproperty @name = N'Size', @value = N'50', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'CheckingInstability';


GO
EXECUTE sp_addextendedproperty @name = N'Required', @value = N'True', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'CheckingInstability';


GO
EXECUTE sp_addextendedproperty @name = N'OrdinalPosition', @value = N'26', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'CheckingInstability';


GO
EXECUTE sp_addextendedproperty @name = N'Name', @value = N'CheckingInstability', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'CheckingInstability';


GO
EXECUTE sp_addextendedproperty @name = N'MS_IMESentMode', @value = N'3', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'CheckingInstability';


GO
EXECUTE sp_addextendedproperty @name = N'MS_IMEMode', @value = N'0', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'CheckingInstability';


GO
EXECUTE sp_addextendedproperty @name = N'MS_DisplayControl', @value = N'109', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'CheckingInstability';


GO
EXECUTE sp_addextendedproperty @name = N'GUID', @value = N'తϗ沨侾㶻㈱ా鹯', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'CheckingInstability';


GO
EXECUTE sp_addextendedproperty @name = N'DefaultValue', @value = N'No', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'CheckingInstability';


GO
EXECUTE sp_addextendedproperty @name = N'DataUpdatable', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'CheckingInstability';


GO
EXECUTE sp_addextendedproperty @name = N'ColumnWidth', @value = N'-1', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'CheckingInstability';


GO
EXECUTE sp_addextendedproperty @name = N'ColumnOrder', @value = N'0', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'CheckingInstability';


GO
EXECUTE sp_addextendedproperty @name = N'ColumnHidden', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'CheckingInstability';


GO
EXECUTE sp_addextendedproperty @name = N'CollatingOrder', @value = N'1033', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'CheckingInstability';


GO
EXECUTE sp_addextendedproperty @name = N'Attributes', @value = N'2', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'CheckingInstability';


GO
EXECUTE sp_addextendedproperty @name = N'AppendOnly', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'CheckingInstability';


GO
EXECUTE sp_addextendedproperty @name = N'AllowZeroLength', @value = N'True', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'CheckingInstability';


GO
EXECUTE sp_addextendedproperty @name = N'AggregateType', @value = N'-1', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'CheckingInstability';


GO
EXECUTE sp_addextendedproperty @name = N'UnicodeCompression', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'InRepair';


GO
EXECUTE sp_addextendedproperty @name = N'Type', @value = N'10', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'InRepair';


GO
EXECUTE sp_addextendedproperty @name = N'TextAlign', @value = N'0', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'InRepair';


GO
EXECUTE sp_addextendedproperty @name = N'SourceTable', @value = N'Calibration_Info', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'InRepair';


GO
EXECUTE sp_addextendedproperty @name = N'SourceField', @value = N'InRepair', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'InRepair';


GO
EXECUTE sp_addextendedproperty @name = N'Size', @value = N'50', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'InRepair';


GO
EXECUTE sp_addextendedproperty @name = N'Required', @value = N'True', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'InRepair';


GO
EXECUTE sp_addextendedproperty @name = N'OrdinalPosition', @value = N'25', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'InRepair';


GO
EXECUTE sp_addextendedproperty @name = N'Name', @value = N'InRepair', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'InRepair';


GO
EXECUTE sp_addextendedproperty @name = N'MS_IMESentMode', @value = N'3', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'InRepair';


GO
EXECUTE sp_addextendedproperty @name = N'MS_IMEMode', @value = N'0', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'InRepair';


GO
EXECUTE sp_addextendedproperty @name = N'MS_DisplayControl', @value = N'109', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'InRepair';


GO
EXECUTE sp_addextendedproperty @name = N'GUID', @value = N'鹺䚙캊議괨㗏', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'InRepair';


GO
EXECUTE sp_addextendedproperty @name = N'DefaultValue', @value = N'No', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'InRepair';


GO
EXECUTE sp_addextendedproperty @name = N'DataUpdatable', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'InRepair';


GO
EXECUTE sp_addextendedproperty @name = N'ColumnWidth', @value = N'-1', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'InRepair';


GO
EXECUTE sp_addextendedproperty @name = N'ColumnOrder', @value = N'0', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'InRepair';


GO
EXECUTE sp_addextendedproperty @name = N'ColumnHidden', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'InRepair';


GO
EXECUTE sp_addextendedproperty @name = N'CollatingOrder', @value = N'1033', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'InRepair';


GO
EXECUTE sp_addextendedproperty @name = N'Attributes', @value = N'2', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'InRepair';


GO
EXECUTE sp_addextendedproperty @name = N'AppendOnly', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'InRepair';


GO
EXECUTE sp_addextendedproperty @name = N'AllowZeroLength', @value = N'True', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'InRepair';


GO
EXECUTE sp_addextendedproperty @name = N'AggregateType', @value = N'-1', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'InRepair';


GO
EXECUTE sp_addextendedproperty @name = N'UnicodeCompression', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'Keepinhouse';


GO
EXECUTE sp_addextendedproperty @name = N'Type', @value = N'10', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'Keepinhouse';


GO
EXECUTE sp_addextendedproperty @name = N'TextAlign', @value = N'0', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'Keepinhouse';


GO
EXECUTE sp_addextendedproperty @name = N'SourceTable', @value = N'Calibration_Info', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'Keepinhouse';


GO
EXECUTE sp_addextendedproperty @name = N'SourceField', @value = N'Keepinhouse', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'Keepinhouse';


GO
EXECUTE sp_addextendedproperty @name = N'Size', @value = N'50', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'Keepinhouse';


GO
EXECUTE sp_addextendedproperty @name = N'Required', @value = N'True', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'Keepinhouse';


GO
EXECUTE sp_addextendedproperty @name = N'OrdinalPosition', @value = N'24', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'Keepinhouse';


GO
EXECUTE sp_addextendedproperty @name = N'Name', @value = N'Keepinhouse', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'Keepinhouse';


GO
EXECUTE sp_addextendedproperty @name = N'MS_IMESentMode', @value = N'3', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'Keepinhouse';


GO
EXECUTE sp_addextendedproperty @name = N'MS_IMEMode', @value = N'0', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'Keepinhouse';


GO
EXECUTE sp_addextendedproperty @name = N'MS_DisplayControl', @value = N'109', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'Keepinhouse';


GO
EXECUTE sp_addextendedproperty @name = N'GUID', @value = N'᧮ꚜﳙ䕥ﮤ㪈䅫', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'Keepinhouse';


GO
EXECUTE sp_addextendedproperty @name = N'DefaultValue', @value = N'No', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'Keepinhouse';


GO
EXECUTE sp_addextendedproperty @name = N'DataUpdatable', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'Keepinhouse';


GO
EXECUTE sp_addextendedproperty @name = N'ColumnWidth', @value = N'-1', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'Keepinhouse';


GO
EXECUTE sp_addextendedproperty @name = N'ColumnOrder', @value = N'0', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'Keepinhouse';


GO
EXECUTE sp_addextendedproperty @name = N'ColumnHidden', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'Keepinhouse';


GO
EXECUTE sp_addextendedproperty @name = N'CollatingOrder', @value = N'1033', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'Keepinhouse';


GO
EXECUTE sp_addextendedproperty @name = N'Attributes', @value = N'2', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'Keepinhouse';


GO
EXECUTE sp_addextendedproperty @name = N'AppendOnly', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'Keepinhouse';


GO
EXECUTE sp_addextendedproperty @name = N'AllowZeroLength', @value = N'True', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'Keepinhouse';


GO
EXECUTE sp_addextendedproperty @name = N'AggregateType', @value = N'-1', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'Keepinhouse';


GO
EXECUTE sp_addextendedproperty @name = N'Type', @value = N'8', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'Estmationdate';


GO
EXECUTE sp_addextendedproperty @name = N'TextAlign', @value = N'0', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'Estmationdate';


GO
EXECUTE sp_addextendedproperty @name = N'SourceTable', @value = N'Calibration_Info', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'Estmationdate';


GO
EXECUTE sp_addextendedproperty @name = N'SourceField', @value = N'Estmationdate', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'Estmationdate';


GO
EXECUTE sp_addextendedproperty @name = N'Size', @value = N'8', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'Estmationdate';


GO
EXECUTE sp_addextendedproperty @name = N'ShowDatePicker', @value = N'1', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'Estmationdate';


GO
EXECUTE sp_addextendedproperty @name = N'Required', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'Estmationdate';


GO
EXECUTE sp_addextendedproperty @name = N'OrdinalPosition', @value = N'23', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'Estmationdate';


GO
EXECUTE sp_addextendedproperty @name = N'Name', @value = N'Estmationdate', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'Estmationdate';


GO
EXECUTE sp_addextendedproperty @name = N'MS_IMESentMode', @value = N'3', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'Estmationdate';


GO
EXECUTE sp_addextendedproperty @name = N'MS_IMEMode', @value = N'0', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'Estmationdate';


GO
EXECUTE sp_addextendedproperty @name = N'MS_Format', @value = N'Medium Date', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'Estmationdate';


GO
EXECUTE sp_addextendedproperty @name = N'GUID', @value = N'�⡑짰䙛鲻瓟頯퇪', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'Estmationdate';


GO
EXECUTE sp_addextendedproperty @name = N'DataUpdatable', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'Estmationdate';


GO
EXECUTE sp_addextendedproperty @name = N'ColumnWidth', @value = N'-1', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'Estmationdate';


GO
EXECUTE sp_addextendedproperty @name = N'ColumnOrder', @value = N'0', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'Estmationdate';


GO
EXECUTE sp_addextendedproperty @name = N'ColumnHidden', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'Estmationdate';


GO
EXECUTE sp_addextendedproperty @name = N'CollatingOrder', @value = N'1033', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'Estmationdate';


GO
EXECUTE sp_addextendedproperty @name = N'Attributes', @value = N'1', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'Estmationdate';


GO
EXECUTE sp_addextendedproperty @name = N'AppendOnly', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'Estmationdate';


GO
EXECUTE sp_addextendedproperty @name = N'AllowZeroLength', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'Estmationdate';


GO
EXECUTE sp_addextendedproperty @name = N'AggregateType', @value = N'-1', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'Estmationdate';


GO
EXECUTE sp_addextendedproperty @name = N'Type', @value = N'5', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'EstimatedValue';


GO
EXECUTE sp_addextendedproperty @name = N'TextAlign', @value = N'0', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'EstimatedValue';


GO
EXECUTE sp_addextendedproperty @name = N'SourceTable', @value = N'Calibration_Info', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'EstimatedValue';


GO
EXECUTE sp_addextendedproperty @name = N'SourceField', @value = N'EstimatedValue', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'EstimatedValue';


GO
EXECUTE sp_addextendedproperty @name = N'Size', @value = N'8', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'EstimatedValue';


GO
EXECUTE sp_addextendedproperty @name = N'Required', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'EstimatedValue';


GO
EXECUTE sp_addextendedproperty @name = N'OrdinalPosition', @value = N'22', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'EstimatedValue';


GO
EXECUTE sp_addextendedproperty @name = N'Name', @value = N'EstimatedValue', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'EstimatedValue';


GO
EXECUTE sp_addextendedproperty @name = N'MS_Format', @value = N'£#,##0.00;-£#,##0.00', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'EstimatedValue';


GO
EXECUTE sp_addextendedproperty @name = N'MS_DecimalPlaces', @value = N'255', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'EstimatedValue';


GO
EXECUTE sp_addextendedproperty @name = N'GUID', @value = N'⚦牷ꣁ䱆ꂭ棏䂍괉', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'EstimatedValue';


GO
EXECUTE sp_addextendedproperty @name = N'DefaultValue', @value = N'0', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'EstimatedValue';


GO
EXECUTE sp_addextendedproperty @name = N'DataUpdatable', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'EstimatedValue';


GO
EXECUTE sp_addextendedproperty @name = N'ColumnWidth', @value = N'-1', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'EstimatedValue';


GO
EXECUTE sp_addextendedproperty @name = N'ColumnOrder', @value = N'0', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'EstimatedValue';


GO
EXECUTE sp_addextendedproperty @name = N'ColumnHidden', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'EstimatedValue';


GO
EXECUTE sp_addextendedproperty @name = N'CollatingOrder', @value = N'1033', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'EstimatedValue';


GO
EXECUTE sp_addextendedproperty @name = N'Attributes', @value = N'1', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'EstimatedValue';


GO
EXECUTE sp_addextendedproperty @name = N'AppendOnly', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'EstimatedValue';


GO
EXECUTE sp_addextendedproperty @name = N'AllowZeroLength', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'EstimatedValue';


GO
EXECUTE sp_addextendedproperty @name = N'AggregateType', @value = N'-1', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'EstimatedValue';


GO
EXECUTE sp_addextendedproperty @name = N'UnicodeCompression', @value = N'True', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'R3Asset';


GO
EXECUTE sp_addextendedproperty @name = N'Type', @value = N'10', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'R3Asset';


GO
EXECUTE sp_addextendedproperty @name = N'TextAlign', @value = N'0', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'R3Asset';


GO
EXECUTE sp_addextendedproperty @name = N'SourceTable', @value = N'Calibration_Info', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'R3Asset';


GO
EXECUTE sp_addextendedproperty @name = N'SourceField', @value = N'R3Asset', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'R3Asset';


GO
EXECUTE sp_addextendedproperty @name = N'Size', @value = N'50', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'R3Asset';


GO
EXECUTE sp_addextendedproperty @name = N'Required', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'R3Asset';


GO
EXECUTE sp_addextendedproperty @name = N'OrdinalPosition', @value = N'21', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'R3Asset';


GO
EXECUTE sp_addextendedproperty @name = N'Name', @value = N'R3Asset', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'R3Asset';


GO
EXECUTE sp_addextendedproperty @name = N'MS_IMESentMode', @value = N'3', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'R3Asset';


GO
EXECUTE sp_addextendedproperty @name = N'MS_IMEMode', @value = N'0', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'R3Asset';


GO
EXECUTE sp_addextendedproperty @name = N'MS_DisplayControl', @value = N'109', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'R3Asset';


GO
EXECUTE sp_addextendedproperty @name = N'GUID', @value = N'Ḹ�䙬벥ᡛ聗捆', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'R3Asset';


GO
EXECUTE sp_addextendedproperty @name = N'DataUpdatable', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'R3Asset';


GO
EXECUTE sp_addextendedproperty @name = N'ColumnWidth', @value = N'-1', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'R3Asset';


GO
EXECUTE sp_addextendedproperty @name = N'ColumnOrder', @value = N'0', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'R3Asset';


GO
EXECUTE sp_addextendedproperty @name = N'ColumnHidden', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'R3Asset';


GO
EXECUTE sp_addextendedproperty @name = N'CollatingOrder', @value = N'1033', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'R3Asset';


GO
EXECUTE sp_addextendedproperty @name = N'Attributes', @value = N'2', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'R3Asset';


GO
EXECUTE sp_addextendedproperty @name = N'AppendOnly', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'R3Asset';


GO
EXECUTE sp_addextendedproperty @name = N'AllowZeroLength', @value = N'True', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'R3Asset';


GO
EXECUTE sp_addextendedproperty @name = N'AggregateType', @value = N'-1', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'R3Asset';


GO
EXECUTE sp_addextendedproperty @name = N'Type', @value = N'4', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'INV';


GO
EXECUTE sp_addextendedproperty @name = N'TextAlign', @value = N'0', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'INV';


GO
EXECUTE sp_addextendedproperty @name = N'SourceTable', @value = N'Calibration_Info', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'INV';


GO
EXECUTE sp_addextendedproperty @name = N'SourceField', @value = N'INV', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'INV';


GO
EXECUTE sp_addextendedproperty @name = N'Size', @value = N'4', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'INV';


GO
EXECUTE sp_addextendedproperty @name = N'Required', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'INV';


GO
EXECUTE sp_addextendedproperty @name = N'OrdinalPosition', @value = N'20', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'INV';


GO
EXECUTE sp_addextendedproperty @name = N'Name', @value = N'INV', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'INV';


GO
EXECUTE sp_addextendedproperty @name = N'MS_DisplayControl', @value = N'109', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'INV';


GO
EXECUTE sp_addextendedproperty @name = N'MS_Description', @value = N'Old INV Number', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'INV';


GO
EXECUTE sp_addextendedproperty @name = N'MS_DecimalPlaces', @value = N'255', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'INV';


GO
EXECUTE sp_addextendedproperty @name = N'GUID', @value = N'뿧뽽謜䲇뺋咄ޭ㨼', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'INV';


GO
EXECUTE sp_addextendedproperty @name = N'DefaultValue', @value = N'0', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'INV';


GO
EXECUTE sp_addextendedproperty @name = N'DataUpdatable', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'INV';


GO
EXECUTE sp_addextendedproperty @name = N'ColumnWidth', @value = N'-1', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'INV';


GO
EXECUTE sp_addextendedproperty @name = N'ColumnOrder', @value = N'0', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'INV';


GO
EXECUTE sp_addextendedproperty @name = N'ColumnHidden', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'INV';


GO
EXECUTE sp_addextendedproperty @name = N'CollatingOrder', @value = N'1033', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'INV';


GO
EXECUTE sp_addextendedproperty @name = N'Attributes', @value = N'1', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'INV';


GO
EXECUTE sp_addextendedproperty @name = N'AppendOnly', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'INV';


GO
EXECUTE sp_addextendedproperty @name = N'AllowZeroLength', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'INV';


GO
EXECUTE sp_addextendedproperty @name = N'AggregateType', @value = N'-1', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'INV';


GO
EXECUTE sp_addextendedproperty @name = N'Type', @value = N'4', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'EMC';


GO
EXECUTE sp_addextendedproperty @name = N'TextAlign', @value = N'0', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'EMC';


GO
EXECUTE sp_addextendedproperty @name = N'SourceTable', @value = N'Calibration_Info', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'EMC';


GO
EXECUTE sp_addextendedproperty @name = N'SourceField', @value = N'EMC', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'EMC';


GO
EXECUTE sp_addextendedproperty @name = N'Size', @value = N'4', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'EMC';


GO
EXECUTE sp_addextendedproperty @name = N'Required', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'EMC';


GO
EXECUTE sp_addextendedproperty @name = N'OrdinalPosition', @value = N'19', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'EMC';


GO
EXECUTE sp_addextendedproperty @name = N'Name', @value = N'EMC', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'EMC';


GO
EXECUTE sp_addextendedproperty @name = N'MS_DisplayControl', @value = N'109', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'EMC';


GO
EXECUTE sp_addextendedproperty @name = N'MS_Description', @value = N'Old EMC Number', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'EMC';


GO
EXECUTE sp_addextendedproperty @name = N'MS_DecimalPlaces', @value = N'255', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'EMC';


GO
EXECUTE sp_addextendedproperty @name = N'GUID', @value = N'�ᇡ晝䇢趀ř', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'EMC';


GO
EXECUTE sp_addextendedproperty @name = N'DefaultValue', @value = N'0', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'EMC';


GO
EXECUTE sp_addextendedproperty @name = N'DataUpdatable', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'EMC';


GO
EXECUTE sp_addextendedproperty @name = N'ColumnWidth', @value = N'-1', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'EMC';


GO
EXECUTE sp_addextendedproperty @name = N'ColumnOrder', @value = N'0', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'EMC';


GO
EXECUTE sp_addextendedproperty @name = N'ColumnHidden', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'EMC';


GO
EXECUTE sp_addextendedproperty @name = N'CollatingOrder', @value = N'1033', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'EMC';


GO
EXECUTE sp_addextendedproperty @name = N'Attributes', @value = N'1', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'EMC';


GO
EXECUTE sp_addextendedproperty @name = N'AppendOnly', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'EMC';


GO
EXECUTE sp_addextendedproperty @name = N'AllowZeroLength', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'EMC';


GO
EXECUTE sp_addextendedproperty @name = N'AggregateType', @value = N'-1', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'EMC';


GO
EXECUTE sp_addextendedproperty @name = N'UnicodeCompression', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'Dep';


GO
EXECUTE sp_addextendedproperty @name = N'Type', @value = N'10', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'Dep';


GO
EXECUTE sp_addextendedproperty @name = N'TextAlign', @value = N'0', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'Dep';


GO
EXECUTE sp_addextendedproperty @name = N'SourceTable', @value = N'Calibration_Info', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'Dep';


GO
EXECUTE sp_addextendedproperty @name = N'SourceField', @value = N'Dep', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'Dep';


GO
EXECUTE sp_addextendedproperty @name = N'Size', @value = N'7', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'Dep';


GO
EXECUTE sp_addextendedproperty @name = N'Required', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'Dep';


GO
EXECUTE sp_addextendedproperty @name = N'OrdinalPosition', @value = N'18', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'Dep';


GO
EXECUTE sp_addextendedproperty @name = N'Name', @value = N'Dep', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'Dep';


GO
EXECUTE sp_addextendedproperty @name = N'MS_IMESentMode', @value = N'3', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'Dep';


GO
EXECUTE sp_addextendedproperty @name = N'MS_IMEMode', @value = N'0', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'Dep';


GO
EXECUTE sp_addextendedproperty @name = N'MS_DisplayControl', @value = N'109', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'Dep';


GO
EXECUTE sp_addextendedproperty @name = N'MS_Description', @value = N'Presently Owned by', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'Dep';


GO
EXECUTE sp_addextendedproperty @name = N'GUID', @value = N'쪸㌞ᘩ䖶뼯佽�', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'Dep';


GO
EXECUTE sp_addextendedproperty @name = N'DataUpdatable', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'Dep';


GO
EXECUTE sp_addextendedproperty @name = N'ColumnWidth', @value = N'-1', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'Dep';


GO
EXECUTE sp_addextendedproperty @name = N'ColumnOrder', @value = N'0', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'Dep';


GO
EXECUTE sp_addextendedproperty @name = N'ColumnHidden', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'Dep';


GO
EXECUTE sp_addextendedproperty @name = N'CollatingOrder', @value = N'1033', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'Dep';


GO
EXECUTE sp_addextendedproperty @name = N'Attributes', @value = N'2', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'Dep';


GO
EXECUTE sp_addextendedproperty @name = N'AppendOnly', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'Dep';


GO
EXECUTE sp_addextendedproperty @name = N'AllowZeroLength', @value = N'True', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'Dep';


GO
EXECUTE sp_addextendedproperty @name = N'AggregateType', @value = N'-1', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'Dep';


GO
EXECUTE sp_addextendedproperty @name = N'Type', @value = N'8', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'PDate';


GO
EXECUTE sp_addextendedproperty @name = N'TextAlign', @value = N'0', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'PDate';


GO
EXECUTE sp_addextendedproperty @name = N'SourceTable', @value = N'Calibration_Info', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'PDate';


GO
EXECUTE sp_addextendedproperty @name = N'SourceField', @value = N'PDate', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'PDate';


GO
EXECUTE sp_addextendedproperty @name = N'Size', @value = N'8', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'PDate';


GO
EXECUTE sp_addextendedproperty @name = N'ShowDatePicker', @value = N'1', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'PDate';


GO
EXECUTE sp_addextendedproperty @name = N'Required', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'PDate';


GO
EXECUTE sp_addextendedproperty @name = N'OrdinalPosition', @value = N'17', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'PDate';


GO
EXECUTE sp_addextendedproperty @name = N'Name', @value = N'PDate', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'PDate';


GO
EXECUTE sp_addextendedproperty @name = N'MS_IMESentMode', @value = N'3', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'PDate';


GO
EXECUTE sp_addextendedproperty @name = N'MS_IMEMode', @value = N'0', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'PDate';


GO
EXECUTE sp_addextendedproperty @name = N'MS_Format', @value = N'Medium Date', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'PDate';


GO
EXECUTE sp_addextendedproperty @name = N'MS_Description', @value = N'Date Of Purchase', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'PDate';


GO
EXECUTE sp_addextendedproperty @name = N'GUID', @value = N'쭀䖅䘞ꊌ댛⣵戤', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'PDate';


GO
EXECUTE sp_addextendedproperty @name = N'DataUpdatable', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'PDate';


GO
EXECUTE sp_addextendedproperty @name = N'ColumnWidth', @value = N'-1', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'PDate';


GO
EXECUTE sp_addextendedproperty @name = N'ColumnOrder', @value = N'0', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'PDate';


GO
EXECUTE sp_addextendedproperty @name = N'ColumnHidden', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'PDate';


GO
EXECUTE sp_addextendedproperty @name = N'CollatingOrder', @value = N'1033', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'PDate';


GO
EXECUTE sp_addextendedproperty @name = N'Attributes', @value = N'1', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'PDate';


GO
EXECUTE sp_addextendedproperty @name = N'AppendOnly', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'PDate';


GO
EXECUTE sp_addextendedproperty @name = N'AllowZeroLength', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'PDate';


GO
EXECUTE sp_addextendedproperty @name = N'AggregateType', @value = N'-1', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'PDate';


GO
EXECUTE sp_addextendedproperty @name = N'Type', @value = N'5', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'PCost';


GO
EXECUTE sp_addextendedproperty @name = N'TextAlign', @value = N'0', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'PCost';


GO
EXECUTE sp_addextendedproperty @name = N'SourceTable', @value = N'Calibration_Info', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'PCost';


GO
EXECUTE sp_addextendedproperty @name = N'SourceField', @value = N'PCost', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'PCost';


GO
EXECUTE sp_addextendedproperty @name = N'Size', @value = N'8', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'PCost';


GO
EXECUTE sp_addextendedproperty @name = N'Required', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'PCost';


GO
EXECUTE sp_addextendedproperty @name = N'OrdinalPosition', @value = N'16', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'PCost';


GO
EXECUTE sp_addextendedproperty @name = N'Name', @value = N'PCost', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'PCost';


GO
EXECUTE sp_addextendedproperty @name = N'MS_Format', @value = N'£#,##0.00;-£#,##0.00', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'PCost';


GO
EXECUTE sp_addextendedproperty @name = N'MS_Description', @value = N'Cost At Time Of Purchase', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'PCost';


GO
EXECUTE sp_addextendedproperty @name = N'MS_DecimalPlaces', @value = N'255', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'PCost';


GO
EXECUTE sp_addextendedproperty @name = N'GUID', @value = N'兣ﶹ뜕䑏춍띹퍷껝', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'PCost';


GO
EXECUTE sp_addextendedproperty @name = N'DefaultValue', @value = N'0', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'PCost';


GO
EXECUTE sp_addextendedproperty @name = N'DataUpdatable', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'PCost';


GO
EXECUTE sp_addextendedproperty @name = N'ColumnWidth', @value = N'-1', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'PCost';


GO
EXECUTE sp_addextendedproperty @name = N'ColumnOrder', @value = N'0', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'PCost';


GO
EXECUTE sp_addextendedproperty @name = N'ColumnHidden', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'PCost';


GO
EXECUTE sp_addextendedproperty @name = N'CollatingOrder', @value = N'1033', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'PCost';


GO
EXECUTE sp_addextendedproperty @name = N'Attributes', @value = N'1', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'PCost';


GO
EXECUTE sp_addextendedproperty @name = N'AppendOnly', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'PCost';


GO
EXECUTE sp_addextendedproperty @name = N'AllowZeroLength', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'PCost';


GO
EXECUTE sp_addextendedproperty @name = N'AggregateType', @value = N'-1', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'PCost';


GO
EXECUTE sp_addextendedproperty @name = N'Type', @value = N'8', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'DIn';


GO
EXECUTE sp_addextendedproperty @name = N'TextAlign', @value = N'0', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'DIn';


GO
EXECUTE sp_addextendedproperty @name = N'SourceTable', @value = N'Calibration_Info', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'DIn';


GO
EXECUTE sp_addextendedproperty @name = N'SourceField', @value = N'DIn', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'DIn';


GO
EXECUTE sp_addextendedproperty @name = N'Size', @value = N'8', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'DIn';


GO
EXECUTE sp_addextendedproperty @name = N'ShowDatePicker', @value = N'1', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'DIn';


GO
EXECUTE sp_addextendedproperty @name = N'Required', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'DIn';


GO
EXECUTE sp_addextendedproperty @name = N'OrdinalPosition', @value = N'15', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'DIn';


GO
EXECUTE sp_addextendedproperty @name = N'Name', @value = N'DIn', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'DIn';


GO
EXECUTE sp_addextendedproperty @name = N'MS_IMESentMode', @value = N'3', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'DIn';


GO
EXECUTE sp_addextendedproperty @name = N'MS_IMEMode', @value = N'0', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'DIn';


GO
EXECUTE sp_addextendedproperty @name = N'MS_Format', @value = N'Medium Date', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'DIn';


GO
EXECUTE sp_addextendedproperty @name = N'MS_Description', @value = N'Date Last Returned From External Calibration', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'DIn';


GO
EXECUTE sp_addextendedproperty @name = N'GUID', @value = N'뵲ㅏ�䈰ᖩꎫ䎇滤', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'DIn';


GO
EXECUTE sp_addextendedproperty @name = N'DataUpdatable', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'DIn';


GO
EXECUTE sp_addextendedproperty @name = N'ColumnWidth', @value = N'-1', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'DIn';


GO
EXECUTE sp_addextendedproperty @name = N'ColumnOrder', @value = N'0', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'DIn';


GO
EXECUTE sp_addextendedproperty @name = N'ColumnHidden', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'DIn';


GO
EXECUTE sp_addextendedproperty @name = N'CollatingOrder', @value = N'1033', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'DIn';


GO
EXECUTE sp_addextendedproperty @name = N'Attributes', @value = N'1', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'DIn';


GO
EXECUTE sp_addextendedproperty @name = N'AppendOnly', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'DIn';


GO
EXECUTE sp_addextendedproperty @name = N'AllowZeroLength', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'DIn';


GO
EXECUTE sp_addextendedproperty @name = N'AggregateType', @value = N'-1', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'DIn';


GO
EXECUTE sp_addextendedproperty @name = N'Type', @value = N'8', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'DOut';


GO
EXECUTE sp_addextendedproperty @name = N'TextAlign', @value = N'0', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'DOut';


GO
EXECUTE sp_addextendedproperty @name = N'SourceTable', @value = N'Calibration_Info', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'DOut';


GO
EXECUTE sp_addextendedproperty @name = N'SourceField', @value = N'DOut', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'DOut';


GO
EXECUTE sp_addextendedproperty @name = N'Size', @value = N'8', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'DOut';


GO
EXECUTE sp_addextendedproperty @name = N'ShowDatePicker', @value = N'1', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'DOut';


GO
EXECUTE sp_addextendedproperty @name = N'Required', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'DOut';


GO
EXECUTE sp_addextendedproperty @name = N'OrdinalPosition', @value = N'14', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'DOut';


GO
EXECUTE sp_addextendedproperty @name = N'Name', @value = N'DOut', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'DOut';


GO
EXECUTE sp_addextendedproperty @name = N'MS_IMESentMode', @value = N'3', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'DOut';


GO
EXECUTE sp_addextendedproperty @name = N'MS_IMEMode', @value = N'0', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'DOut';


GO
EXECUTE sp_addextendedproperty @name = N'MS_Format', @value = N'Medium Date', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'DOut';


GO
EXECUTE sp_addextendedproperty @name = N'MS_Description', @value = N'Date Last Sent For External Calibration', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'DOut';


GO
EXECUTE sp_addextendedproperty @name = N'GUID', @value = N'㥹猀䬘綳㗩쿃虁', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'DOut';


GO
EXECUTE sp_addextendedproperty @name = N'DataUpdatable', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'DOut';


GO
EXECUTE sp_addextendedproperty @name = N'ColumnWidth', @value = N'-1', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'DOut';


GO
EXECUTE sp_addextendedproperty @name = N'ColumnOrder', @value = N'0', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'DOut';


GO
EXECUTE sp_addextendedproperty @name = N'ColumnHidden', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'DOut';


GO
EXECUTE sp_addextendedproperty @name = N'CollatingOrder', @value = N'1033', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'DOut';


GO
EXECUTE sp_addextendedproperty @name = N'Attributes', @value = N'1', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'DOut';


GO
EXECUTE sp_addextendedproperty @name = N'AppendOnly', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'DOut';


GO
EXECUTE sp_addextendedproperty @name = N'AllowZeroLength', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'DOut';


GO
EXECUTE sp_addextendedproperty @name = N'AggregateType', @value = N'-1', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'DOut';


GO
EXECUTE sp_addextendedproperty @name = N'Type', @value = N'7', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'LCalEngTime';


GO
EXECUTE sp_addextendedproperty @name = N'TextAlign', @value = N'0', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'LCalEngTime';


GO
EXECUTE sp_addextendedproperty @name = N'SourceTable', @value = N'Calibration_Info', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'LCalEngTime';


GO
EXECUTE sp_addextendedproperty @name = N'SourceField', @value = N'LCalEngTime', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'LCalEngTime';


GO
EXECUTE sp_addextendedproperty @name = N'Size', @value = N'8', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'LCalEngTime';


GO
EXECUTE sp_addextendedproperty @name = N'Required', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'LCalEngTime';


GO
EXECUTE sp_addextendedproperty @name = N'OrdinalPosition', @value = N'13', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'LCalEngTime';


GO
EXECUTE sp_addextendedproperty @name = N'Name', @value = N'LCalEngTime', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'LCalEngTime';


GO
EXECUTE sp_addextendedproperty @name = N'MS_DisplayControl', @value = N'109', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'LCalEngTime';


GO
EXECUTE sp_addextendedproperty @name = N'MS_Description', @value = N'Last Calibration Time Hrs (Engineer Time)', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'LCalEngTime';


GO
EXECUTE sp_addextendedproperty @name = N'MS_DecimalPlaces', @value = N'255', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'LCalEngTime';


GO
EXECUTE sp_addextendedproperty @name = N'GUID', @value = N'氅肇䌨辆�ა编', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'LCalEngTime';


GO
EXECUTE sp_addextendedproperty @name = N'DataUpdatable', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'LCalEngTime';


GO
EXECUTE sp_addextendedproperty @name = N'ColumnWidth', @value = N'-1', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'LCalEngTime';


GO
EXECUTE sp_addextendedproperty @name = N'ColumnOrder', @value = N'0', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'LCalEngTime';


GO
EXECUTE sp_addextendedproperty @name = N'ColumnHidden', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'LCalEngTime';


GO
EXECUTE sp_addextendedproperty @name = N'CollatingOrder', @value = N'1033', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'LCalEngTime';


GO
EXECUTE sp_addextendedproperty @name = N'Attributes', @value = N'1', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'LCalEngTime';


GO
EXECUTE sp_addextendedproperty @name = N'AppendOnly', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'LCalEngTime';


GO
EXECUTE sp_addextendedproperty @name = N'AllowZeroLength', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'LCalEngTime';


GO
EXECUTE sp_addextendedproperty @name = N'AggregateType', @value = N'-1', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'LCalEngTime';


GO
EXECUTE sp_addextendedproperty @name = N'Type', @value = N'7', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'LCalTime';


GO
EXECUTE sp_addextendedproperty @name = N'TextAlign', @value = N'0', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'LCalTime';


GO
EXECUTE sp_addextendedproperty @name = N'SourceTable', @value = N'Calibration_Info', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'LCalTime';


GO
EXECUTE sp_addextendedproperty @name = N'SourceField', @value = N'LCalTime', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'LCalTime';


GO
EXECUTE sp_addextendedproperty @name = N'Size', @value = N'8', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'LCalTime';


GO
EXECUTE sp_addextendedproperty @name = N'Required', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'LCalTime';


GO
EXECUTE sp_addextendedproperty @name = N'OrdinalPosition', @value = N'12', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'LCalTime';


GO
EXECUTE sp_addextendedproperty @name = N'Name', @value = N'LCalTime', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'LCalTime';


GO
EXECUTE sp_addextendedproperty @name = N'MS_DisplayControl', @value = N'109', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'LCalTime';


GO
EXECUTE sp_addextendedproperty @name = N'MS_Description', @value = N'Last Calibration Time Hrs', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'LCalTime';


GO
EXECUTE sp_addextendedproperty @name = N'MS_DecimalPlaces', @value = N'255', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'LCalTime';


GO
EXECUTE sp_addextendedproperty @name = N'GUID', @value = N'ਝ㟅䢳ಹፘ髟犓', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'LCalTime';


GO
EXECUTE sp_addextendedproperty @name = N'DataUpdatable', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'LCalTime';


GO
EXECUTE sp_addextendedproperty @name = N'ColumnWidth', @value = N'-1', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'LCalTime';


GO
EXECUTE sp_addextendedproperty @name = N'ColumnOrder', @value = N'0', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'LCalTime';


GO
EXECUTE sp_addextendedproperty @name = N'ColumnHidden', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'LCalTime';


GO
EXECUTE sp_addextendedproperty @name = N'CollatingOrder', @value = N'1033', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'LCalTime';


GO
EXECUTE sp_addextendedproperty @name = N'Attributes', @value = N'1', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'LCalTime';


GO
EXECUTE sp_addextendedproperty @name = N'AppendOnly', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'LCalTime';


GO
EXECUTE sp_addextendedproperty @name = N'AllowZeroLength', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'LCalTime';


GO
EXECUTE sp_addextendedproperty @name = N'AggregateType', @value = N'-1', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'LCalTime';


GO
EXECUTE sp_addextendedproperty @name = N'Type', @value = N'5', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'LCalCost';


GO
EXECUTE sp_addextendedproperty @name = N'TextAlign', @value = N'0', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'LCalCost';


GO
EXECUTE sp_addextendedproperty @name = N'SourceTable', @value = N'Calibration_Info', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'LCalCost';


GO
EXECUTE sp_addextendedproperty @name = N'SourceField', @value = N'LCalCost', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'LCalCost';


GO
EXECUTE sp_addextendedproperty @name = N'Size', @value = N'8', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'LCalCost';


GO
EXECUTE sp_addextendedproperty @name = N'Required', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'LCalCost';


GO
EXECUTE sp_addextendedproperty @name = N'OrdinalPosition', @value = N'11', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'LCalCost';


GO
EXECUTE sp_addextendedproperty @name = N'Name', @value = N'LCalCost', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'LCalCost';


GO
EXECUTE sp_addextendedproperty @name = N'MS_Format', @value = N'£#,##0.00;-£#,##0.00', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'LCalCost';


GO
EXECUTE sp_addextendedproperty @name = N'MS_Description', @value = N'Last Calibration Cost', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'LCalCost';


GO
EXECUTE sp_addextendedproperty @name = N'MS_DecimalPlaces', @value = N'255', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'LCalCost';


GO
EXECUTE sp_addextendedproperty @name = N'GUID', @value = N'㝠ལ䙷龓幼騗꼚', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'LCalCost';


GO
EXECUTE sp_addextendedproperty @name = N'DefaultValue', @value = N'0', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'LCalCost';


GO
EXECUTE sp_addextendedproperty @name = N'DataUpdatable', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'LCalCost';


GO
EXECUTE sp_addextendedproperty @name = N'ColumnWidth', @value = N'-1', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'LCalCost';


GO
EXECUTE sp_addextendedproperty @name = N'ColumnOrder', @value = N'0', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'LCalCost';


GO
EXECUTE sp_addextendedproperty @name = N'ColumnHidden', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'LCalCost';


GO
EXECUTE sp_addextendedproperty @name = N'CollatingOrder', @value = N'1033', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'LCalCost';


GO
EXECUTE sp_addextendedproperty @name = N'Attributes', @value = N'1', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'LCalCost';


GO
EXECUTE sp_addextendedproperty @name = N'AppendOnly', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'LCalCost';


GO
EXECUTE sp_addextendedproperty @name = N'AllowZeroLength', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'LCalCost';


GO
EXECUTE sp_addextendedproperty @name = N'AggregateType', @value = N'-1', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'LCalCost';


GO
EXECUTE sp_addextendedproperty @name = N'Type', @value = N'4', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'LCalBy';


GO
EXECUTE sp_addextendedproperty @name = N'TextAlign', @value = N'0', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'LCalBy';


GO
EXECUTE sp_addextendedproperty @name = N'SourceTable', @value = N'Calibration_Info', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'LCalBy';


GO
EXECUTE sp_addextendedproperty @name = N'SourceField', @value = N'LCalBy', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'LCalBy';


GO
EXECUTE sp_addextendedproperty @name = N'Size', @value = N'4', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'LCalBy';


GO
EXECUTE sp_addextendedproperty @name = N'Required', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'LCalBy';


GO
EXECUTE sp_addextendedproperty @name = N'OrdinalPosition', @value = N'10', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'LCalBy';


GO
EXECUTE sp_addextendedproperty @name = N'Name', @value = N'LCalBy', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'LCalBy';


GO
EXECUTE sp_addextendedproperty @name = N'MS_DisplayControl', @value = N'109', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'LCalBy';


GO
EXECUTE sp_addextendedproperty @name = N'MS_Description', @value = N'Last Calibrated by', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'LCalBy';


GO
EXECUTE sp_addextendedproperty @name = N'MS_DecimalPlaces', @value = N'255', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'LCalBy';


GO
EXECUTE sp_addextendedproperty @name = N'GUID', @value = N'쌏㿷鐨佮뒎샣⡕', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'LCalBy';


GO
EXECUTE sp_addextendedproperty @name = N'DefaultValue', @value = N'0', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'LCalBy';


GO
EXECUTE sp_addextendedproperty @name = N'DataUpdatable', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'LCalBy';


GO
EXECUTE sp_addextendedproperty @name = N'ColumnWidth', @value = N'-1', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'LCalBy';


GO
EXECUTE sp_addextendedproperty @name = N'ColumnOrder', @value = N'0', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'LCalBy';


GO
EXECUTE sp_addextendedproperty @name = N'ColumnHidden', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'LCalBy';


GO
EXECUTE sp_addextendedproperty @name = N'CollatingOrder', @value = N'1033', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'LCalBy';


GO
EXECUTE sp_addextendedproperty @name = N'Attributes', @value = N'1', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'LCalBy';


GO
EXECUTE sp_addextendedproperty @name = N'AppendOnly', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'LCalBy';


GO
EXECUTE sp_addextendedproperty @name = N'AllowZeroLength', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'LCalBy';


GO
EXECUTE sp_addextendedproperty @name = N'AggregateType', @value = N'-1', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'LCalBy';


GO
EXECUTE sp_addextendedproperty @name = N'Type', @value = N'8', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'LCalDate';


GO
EXECUTE sp_addextendedproperty @name = N'TextAlign', @value = N'0', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'LCalDate';


GO
EXECUTE sp_addextendedproperty @name = N'SourceTable', @value = N'Calibration_Info', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'LCalDate';


GO
EXECUTE sp_addextendedproperty @name = N'SourceField', @value = N'LCalDate', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'LCalDate';


GO
EXECUTE sp_addextendedproperty @name = N'Size', @value = N'8', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'LCalDate';


GO
EXECUTE sp_addextendedproperty @name = N'ShowDatePicker', @value = N'1', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'LCalDate';


GO
EXECUTE sp_addextendedproperty @name = N'Required', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'LCalDate';


GO
EXECUTE sp_addextendedproperty @name = N'OrdinalPosition', @value = N'9', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'LCalDate';


GO
EXECUTE sp_addextendedproperty @name = N'Name', @value = N'LCalDate', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'LCalDate';


GO
EXECUTE sp_addextendedproperty @name = N'MS_IMESentMode', @value = N'3', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'LCalDate';


GO
EXECUTE sp_addextendedproperty @name = N'MS_IMEMode', @value = N'0', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'LCalDate';


GO
EXECUTE sp_addextendedproperty @name = N'MS_Format', @value = N'Medium Date', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'LCalDate';


GO
EXECUTE sp_addextendedproperty @name = N'MS_Description', @value = N'Date of last Calibration', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'LCalDate';


GO
EXECUTE sp_addextendedproperty @name = N'GUID', @value = N'岗蓏牥仜', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'LCalDate';


GO
EXECUTE sp_addextendedproperty @name = N'DataUpdatable', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'LCalDate';


GO
EXECUTE sp_addextendedproperty @name = N'ColumnWidth', @value = N'-1', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'LCalDate';


GO
EXECUTE sp_addextendedproperty @name = N'ColumnOrder', @value = N'0', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'LCalDate';


GO
EXECUTE sp_addextendedproperty @name = N'ColumnHidden', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'LCalDate';


GO
EXECUTE sp_addextendedproperty @name = N'CollatingOrder', @value = N'1033', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'LCalDate';


GO
EXECUTE sp_addextendedproperty @name = N'Attributes', @value = N'1', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'LCalDate';


GO
EXECUTE sp_addextendedproperty @name = N'AppendOnly', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'LCalDate';


GO
EXECUTE sp_addextendedproperty @name = N'AllowZeroLength', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'LCalDate';


GO
EXECUTE sp_addextendedproperty @name = N'AggregateType', @value = N'-1', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'LCalDate';


GO
EXECUTE sp_addextendedproperty @name = N'UnicodeCompression', @value = N'True', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'LCalRep';


GO
EXECUTE sp_addextendedproperty @name = N'Type', @value = N'10', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'LCalRep';


GO
EXECUTE sp_addextendedproperty @name = N'TextAlign', @value = N'0', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'LCalRep';


GO
EXECUTE sp_addextendedproperty @name = N'SourceTable', @value = N'Calibration_Info', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'LCalRep';


GO
EXECUTE sp_addextendedproperty @name = N'SourceField', @value = N'LCalRep', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'LCalRep';


GO
EXECUTE sp_addextendedproperty @name = N'Size', @value = N'50', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'LCalRep';


GO
EXECUTE sp_addextendedproperty @name = N'Required', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'LCalRep';


GO
EXECUTE sp_addextendedproperty @name = N'OrdinalPosition', @value = N'8', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'LCalRep';


GO
EXECUTE sp_addextendedproperty @name = N'Name', @value = N'LCalRep', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'LCalRep';


GO
EXECUTE sp_addextendedproperty @name = N'MS_IMESentMode', @value = N'3', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'LCalRep';


GO
EXECUTE sp_addextendedproperty @name = N'MS_IMEMode', @value = N'0', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'LCalRep';


GO
EXECUTE sp_addextendedproperty @name = N'MS_DisplayControl', @value = N'109', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'LCalRep';


GO
EXECUTE sp_addextendedproperty @name = N'MS_Description', @value = N'Last Calibration Report Number', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'LCalRep';


GO
EXECUTE sp_addextendedproperty @name = N'GUID', @value = N'徭胑㨽伯钐Թ憖ඹ', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'LCalRep';


GO
EXECUTE sp_addextendedproperty @name = N'DataUpdatable', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'LCalRep';


GO
EXECUTE sp_addextendedproperty @name = N'ColumnWidth', @value = N'-1', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'LCalRep';


GO
EXECUTE sp_addextendedproperty @name = N'ColumnOrder', @value = N'0', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'LCalRep';


GO
EXECUTE sp_addextendedproperty @name = N'ColumnHidden', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'LCalRep';


GO
EXECUTE sp_addextendedproperty @name = N'CollatingOrder', @value = N'1033', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'LCalRep';


GO
EXECUTE sp_addextendedproperty @name = N'Attributes', @value = N'2', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'LCalRep';


GO
EXECUTE sp_addextendedproperty @name = N'AppendOnly', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'LCalRep';


GO
EXECUTE sp_addextendedproperty @name = N'AllowZeroLength', @value = N'True', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'LCalRep';


GO
EXECUTE sp_addextendedproperty @name = N'AggregateType', @value = N'-1', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'LCalRep';


GO
EXECUTE sp_addextendedproperty @name = N'Type', @value = N'8', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'NCalDue';


GO
EXECUTE sp_addextendedproperty @name = N'TextAlign', @value = N'0', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'NCalDue';


GO
EXECUTE sp_addextendedproperty @name = N'SourceTable', @value = N'Calibration_Info', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'NCalDue';


GO
EXECUTE sp_addextendedproperty @name = N'SourceField', @value = N'NCalDue', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'NCalDue';


GO
EXECUTE sp_addextendedproperty @name = N'Size', @value = N'8', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'NCalDue';


GO
EXECUTE sp_addextendedproperty @name = N'ShowDatePicker', @value = N'1', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'NCalDue';


GO
EXECUTE sp_addextendedproperty @name = N'Required', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'NCalDue';


GO
EXECUTE sp_addextendedproperty @name = N'OrdinalPosition', @value = N'7', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'NCalDue';


GO
EXECUTE sp_addextendedproperty @name = N'Name', @value = N'NCalDue', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'NCalDue';


GO
EXECUTE sp_addextendedproperty @name = N'MS_IMESentMode', @value = N'3', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'NCalDue';


GO
EXECUTE sp_addextendedproperty @name = N'MS_IMEMode', @value = N'0', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'NCalDue';


GO
EXECUTE sp_addextendedproperty @name = N'MS_Format', @value = N'Medium Date', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'NCalDue';


GO
EXECUTE sp_addextendedproperty @name = N'MS_Description', @value = N'Calibration Period', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'NCalDue';


GO
EXECUTE sp_addextendedproperty @name = N'GUID', @value = N'涰⃕ᰣ䁮劇橏덻ਜ਼', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'NCalDue';


GO
EXECUTE sp_addextendedproperty @name = N'DataUpdatable', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'NCalDue';


GO
EXECUTE sp_addextendedproperty @name = N'ColumnWidth', @value = N'-1', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'NCalDue';


GO
EXECUTE sp_addextendedproperty @name = N'ColumnOrder', @value = N'0', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'NCalDue';


GO
EXECUTE sp_addextendedproperty @name = N'ColumnHidden', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'NCalDue';


GO
EXECUTE sp_addextendedproperty @name = N'CollatingOrder', @value = N'1033', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'NCalDue';


GO
EXECUTE sp_addextendedproperty @name = N'Attributes', @value = N'1', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'NCalDue';


GO
EXECUTE sp_addextendedproperty @name = N'AppendOnly', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'NCalDue';


GO
EXECUTE sp_addextendedproperty @name = N'AllowZeroLength', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'NCalDue';


GO
EXECUTE sp_addextendedproperty @name = N'AggregateType', @value = N'-1', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'NCalDue';


GO
EXECUTE sp_addextendedproperty @name = N'Type', @value = N'4', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'CalExtension';


GO
EXECUTE sp_addextendedproperty @name = N'TextAlign', @value = N'0', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'CalExtension';


GO
EXECUTE sp_addextendedproperty @name = N'SourceTable', @value = N'Calibration_Info', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'CalExtension';


GO
EXECUTE sp_addextendedproperty @name = N'SourceField', @value = N'CalExtension', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'CalExtension';


GO
EXECUTE sp_addextendedproperty @name = N'Size', @value = N'4', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'CalExtension';


GO
EXECUTE sp_addextendedproperty @name = N'Required', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'CalExtension';


GO
EXECUTE sp_addextendedproperty @name = N'OrdinalPosition', @value = N'6', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'CalExtension';


GO
EXECUTE sp_addextendedproperty @name = N'Name', @value = N'CalExtension', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'CalExtension';


GO
EXECUTE sp_addextendedproperty @name = N'MS_DisplayControl', @value = N'109', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'CalExtension';


GO
EXECUTE sp_addextendedproperty @name = N'MS_Description', @value = N'Present Calibration Extension Period in Number of days', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'CalExtension';


GO
EXECUTE sp_addextendedproperty @name = N'MS_DecimalPlaces', @value = N'255', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'CalExtension';


GO
EXECUTE sp_addextendedproperty @name = N'GUID', @value = N'ᘪϏ䋪䉌쪟ᖍŽ�', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'CalExtension';


GO
EXECUTE sp_addextendedproperty @name = N'DefaultValue', @value = N'0', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'CalExtension';


GO
EXECUTE sp_addextendedproperty @name = N'DataUpdatable', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'CalExtension';


GO
EXECUTE sp_addextendedproperty @name = N'ColumnWidth', @value = N'-1', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'CalExtension';


GO
EXECUTE sp_addextendedproperty @name = N'ColumnOrder', @value = N'0', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'CalExtension';


GO
EXECUTE sp_addextendedproperty @name = N'ColumnHidden', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'CalExtension';


GO
EXECUTE sp_addextendedproperty @name = N'CollatingOrder', @value = N'1033', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'CalExtension';


GO
EXECUTE sp_addextendedproperty @name = N'Attributes', @value = N'1', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'CalExtension';


GO
EXECUTE sp_addextendedproperty @name = N'AppendOnly', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'CalExtension';


GO
EXECUTE sp_addextendedproperty @name = N'AllowZeroLength', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'CalExtension';


GO
EXECUTE sp_addextendedproperty @name = N'AggregateType', @value = N'-1', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'CalExtension';


GO
EXECUTE sp_addextendedproperty @name = N'Type', @value = N'4', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'CalPer';


GO
EXECUTE sp_addextendedproperty @name = N'TextAlign', @value = N'0', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'CalPer';


GO
EXECUTE sp_addextendedproperty @name = N'SourceTable', @value = N'Calibration_Info', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'CalPer';


GO
EXECUTE sp_addextendedproperty @name = N'SourceField', @value = N'CalPer', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'CalPer';


GO
EXECUTE sp_addextendedproperty @name = N'Size', @value = N'4', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'CalPer';


GO
EXECUTE sp_addextendedproperty @name = N'Required', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'CalPer';


GO
EXECUTE sp_addextendedproperty @name = N'OrdinalPosition', @value = N'5', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'CalPer';


GO
EXECUTE sp_addextendedproperty @name = N'Name', @value = N'CalPer', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'CalPer';


GO
EXECUTE sp_addextendedproperty @name = N'MS_DisplayControl', @value = N'109', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'CalPer';


GO
EXECUTE sp_addextendedproperty @name = N'MS_Description', @value = N'Calibration Period in Number of months', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'CalPer';


GO
EXECUTE sp_addextendedproperty @name = N'MS_DecimalPlaces', @value = N'255', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'CalPer';


GO
EXECUTE sp_addextendedproperty @name = N'GUID', @value = N'뭩锐ᵼ䣏抒愁㟯', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'CalPer';


GO
EXECUTE sp_addextendedproperty @name = N'DefaultValue', @value = N'0', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'CalPer';


GO
EXECUTE sp_addextendedproperty @name = N'DataUpdatable', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'CalPer';


GO
EXECUTE sp_addextendedproperty @name = N'ColumnWidth', @value = N'-1', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'CalPer';


GO
EXECUTE sp_addextendedproperty @name = N'ColumnOrder', @value = N'0', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'CalPer';


GO
EXECUTE sp_addextendedproperty @name = N'ColumnHidden', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'CalPer';


GO
EXECUTE sp_addextendedproperty @name = N'CollatingOrder', @value = N'1033', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'CalPer';


GO
EXECUTE sp_addextendedproperty @name = N'Attributes', @value = N'1', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'CalPer';


GO
EXECUTE sp_addextendedproperty @name = N'AppendOnly', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'CalPer';


GO
EXECUTE sp_addextendedproperty @name = N'AllowZeroLength', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'CalPer';


GO
EXECUTE sp_addextendedproperty @name = N'AggregateType', @value = N'-1', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'CalPer';


GO
EXECUTE sp_addextendedproperty @name = N'UnicodeCompression', @value = N'True', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'CalRange';


GO
EXECUTE sp_addextendedproperty @name = N'Type', @value = N'12', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'CalRange';


GO
EXECUTE sp_addextendedproperty @name = N'TextFormat', @value = N'0', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'CalRange';


GO
EXECUTE sp_addextendedproperty @name = N'TextAlign', @value = N'0', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'CalRange';


GO
EXECUTE sp_addextendedproperty @name = N'SourceTable', @value = N'Calibration_Info', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'CalRange';


GO
EXECUTE sp_addextendedproperty @name = N'SourceField', @value = N'CalRange', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'CalRange';


GO
EXECUTE sp_addextendedproperty @name = N'Size', @value = N'0', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'CalRange';


GO
EXECUTE sp_addextendedproperty @name = N'Required', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'CalRange';


GO
EXECUTE sp_addextendedproperty @name = N'OrdinalPosition', @value = N'4', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'CalRange';


GO
EXECUTE sp_addextendedproperty @name = N'Name', @value = N'CalRange', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'CalRange';


GO
EXECUTE sp_addextendedproperty @name = N'MS_IMESentMode', @value = N'3', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'CalRange';


GO
EXECUTE sp_addextendedproperty @name = N'MS_IMEMode', @value = N'0', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'CalRange';


GO
EXECUTE sp_addextendedproperty @name = N'MS_Description', @value = N'Calibration Range', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'CalRange';


GO
EXECUTE sp_addextendedproperty @name = N'GUID', @value = N'⫌诒䵘腐욪蕫', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'CalRange';


GO
EXECUTE sp_addextendedproperty @name = N'DataUpdatable', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'CalRange';


GO
EXECUTE sp_addextendedproperty @name = N'ColumnWidth', @value = N'-1', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'CalRange';


GO
EXECUTE sp_addextendedproperty @name = N'ColumnOrder', @value = N'0', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'CalRange';


GO
EXECUTE sp_addextendedproperty @name = N'ColumnHidden', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'CalRange';


GO
EXECUTE sp_addextendedproperty @name = N'CollatingOrder', @value = N'1033', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'CalRange';


GO
EXECUTE sp_addextendedproperty @name = N'Attributes', @value = N'2', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'CalRange';


GO
EXECUTE sp_addextendedproperty @name = N'AppendOnly', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'CalRange';


GO
EXECUTE sp_addextendedproperty @name = N'AllowZeroLength', @value = N'True', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'CalRange';


GO
EXECUTE sp_addextendedproperty @name = N'AggregateType', @value = N'-1', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'CalRange';


GO
EXECUTE sp_addextendedproperty @name = N'UnicodeCompression', @value = N'True', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'CalCom';


GO
EXECUTE sp_addextendedproperty @name = N'Type', @value = N'12', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'CalCom';


GO
EXECUTE sp_addextendedproperty @name = N'TextFormat', @value = N'0', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'CalCom';


GO
EXECUTE sp_addextendedproperty @name = N'TextAlign', @value = N'0', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'CalCom';


GO
EXECUTE sp_addextendedproperty @name = N'SourceTable', @value = N'Calibration_Info', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'CalCom';


GO
EXECUTE sp_addextendedproperty @name = N'SourceField', @value = N'CalCom', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'CalCom';


GO
EXECUTE sp_addextendedproperty @name = N'Size', @value = N'0', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'CalCom';


GO
EXECUTE sp_addextendedproperty @name = N'Required', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'CalCom';


GO
EXECUTE sp_addextendedproperty @name = N'OrdinalPosition', @value = N'3', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'CalCom';


GO
EXECUTE sp_addextendedproperty @name = N'Name', @value = N'CalCom', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'CalCom';


GO
EXECUTE sp_addextendedproperty @name = N'MS_IMESentMode', @value = N'3', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'CalCom';


GO
EXECUTE sp_addextendedproperty @name = N'MS_IMEMode', @value = N'0', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'CalCom';


GO
EXECUTE sp_addextendedproperty @name = N'MS_Description', @value = N'Calibration Comments', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'CalCom';


GO
EXECUTE sp_addextendedproperty @name = N'GUID', @value = N'�䆲㶙䅘⚶좎路饆', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'CalCom';


GO
EXECUTE sp_addextendedproperty @name = N'DataUpdatable', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'CalCom';


GO
EXECUTE sp_addextendedproperty @name = N'ColumnWidth', @value = N'1830', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'CalCom';


GO
EXECUTE sp_addextendedproperty @name = N'ColumnOrder', @value = N'0', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'CalCom';


GO
EXECUTE sp_addextendedproperty @name = N'ColumnHidden', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'CalCom';


GO
EXECUTE sp_addextendedproperty @name = N'CollatingOrder', @value = N'1033', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'CalCom';


GO
EXECUTE sp_addextendedproperty @name = N'Attributes', @value = N'2', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'CalCom';


GO
EXECUTE sp_addextendedproperty @name = N'AppendOnly', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'CalCom';


GO
EXECUTE sp_addextendedproperty @name = N'AllowZeroLength', @value = N'True', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'CalCom';


GO
EXECUTE sp_addextendedproperty @name = N'AggregateType', @value = N'-1', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'CalCom';


GO
EXECUTE sp_addextendedproperty @name = N'Type', @value = N'4', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'CalProc';


GO
EXECUTE sp_addextendedproperty @name = N'TextAlign', @value = N'0', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'CalProc';


GO
EXECUTE sp_addextendedproperty @name = N'SourceTable', @value = N'Calibration_Info', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'CalProc';


GO
EXECUTE sp_addextendedproperty @name = N'SourceField', @value = N'CalProc', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'CalProc';


GO
EXECUTE sp_addextendedproperty @name = N'Size', @value = N'4', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'CalProc';


GO
EXECUTE sp_addextendedproperty @name = N'Required', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'CalProc';


GO
EXECUTE sp_addextendedproperty @name = N'OrdinalPosition', @value = N'2', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'CalProc';


GO
EXECUTE sp_addextendedproperty @name = N'Name', @value = N'CalProc', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'CalProc';


GO
EXECUTE sp_addextendedproperty @name = N'MS_DisplayControl', @value = N'109', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'CalProc';


GO
EXECUTE sp_addextendedproperty @name = N'MS_Description', @value = N'Calibration Procedure', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'CalProc';


GO
EXECUTE sp_addextendedproperty @name = N'MS_DecimalPlaces', @value = N'255', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'CalProc';


GO
EXECUTE sp_addextendedproperty @name = N'GUID', @value = N'㭒鐄큀䂺놟얅ྚ', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'CalProc';


GO
EXECUTE sp_addextendedproperty @name = N'DefaultValue', @value = N'0', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'CalProc';


GO
EXECUTE sp_addextendedproperty @name = N'DataUpdatable', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'CalProc';


GO
EXECUTE sp_addextendedproperty @name = N'ColumnWidth', @value = N'-1', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'CalProc';


GO
EXECUTE sp_addextendedproperty @name = N'ColumnOrder', @value = N'0', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'CalProc';


GO
EXECUTE sp_addextendedproperty @name = N'ColumnHidden', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'CalProc';


GO
EXECUTE sp_addextendedproperty @name = N'CollatingOrder', @value = N'1033', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'CalProc';


GO
EXECUTE sp_addextendedproperty @name = N'Attributes', @value = N'1', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'CalProc';


GO
EXECUTE sp_addextendedproperty @name = N'AppendOnly', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'CalProc';


GO
EXECUTE sp_addextendedproperty @name = N'AllowZeroLength', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'CalProc';


GO
EXECUTE sp_addextendedproperty @name = N'AggregateType', @value = N'-1', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'CalProc';


GO
EXECUTE sp_addextendedproperty @name = N'UnicodeCompression', @value = N'True', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'CalType';


GO
EXECUTE sp_addextendedproperty @name = N'Type', @value = N'10', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'CalType';


GO
EXECUTE sp_addextendedproperty @name = N'TextAlign', @value = N'0', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'CalType';


GO
EXECUTE sp_addextendedproperty @name = N'SourceTable', @value = N'Calibration_Info', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'CalType';


GO
EXECUTE sp_addextendedproperty @name = N'SourceField', @value = N'CalType', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'CalType';


GO
EXECUTE sp_addextendedproperty @name = N'Size', @value = N'1', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'CalType';


GO
EXECUTE sp_addextendedproperty @name = N'Required', @value = N'True', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'CalType';


GO
EXECUTE sp_addextendedproperty @name = N'OrdinalPosition', @value = N'1', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'CalType';


GO
EXECUTE sp_addextendedproperty @name = N'Name', @value = N'CalType', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'CalType';


GO
EXECUTE sp_addextendedproperty @name = N'MS_IMESentMode', @value = N'3', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'CalType';


GO
EXECUTE sp_addextendedproperty @name = N'MS_IMEMode', @value = N'0', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'CalType';


GO
EXECUTE sp_addextendedproperty @name = N'MS_DisplayControl', @value = N'109', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'CalType';


GO
EXECUTE sp_addextendedproperty @name = N'MS_Description', @value = N'Calibration Type', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'CalType';


GO
EXECUTE sp_addextendedproperty @name = N'GUID', @value = N'⯂쌾᫯佫螻馒⾆뿜', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'CalType';


GO
EXECUTE sp_addextendedproperty @name = N'DataUpdatable', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'CalType';


GO
EXECUTE sp_addextendedproperty @name = N'ColumnWidth', @value = N'-1', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'CalType';


GO
EXECUTE sp_addextendedproperty @name = N'ColumnOrder', @value = N'0', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'CalType';


GO
EXECUTE sp_addextendedproperty @name = N'ColumnHidden', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'CalType';


GO
EXECUTE sp_addextendedproperty @name = N'CollatingOrder', @value = N'1033', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'CalType';


GO
EXECUTE sp_addextendedproperty @name = N'Attributes', @value = N'2', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'CalType';


GO
EXECUTE sp_addextendedproperty @name = N'AppendOnly', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'CalType';


GO
EXECUTE sp_addextendedproperty @name = N'AllowZeroLength', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'CalType';


GO
EXECUTE sp_addextendedproperty @name = N'AggregateType', @value = N'-1', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'CalType';


GO
EXECUTE sp_addextendedproperty @name = N'Type', @value = N'4', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'TE Number';


GO
EXECUTE sp_addextendedproperty @name = N'TextAlign', @value = N'0', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'TE Number';


GO
EXECUTE sp_addextendedproperty @name = N'SourceTable', @value = N'Calibration_Info', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'TE Number';


GO
EXECUTE sp_addextendedproperty @name = N'SourceField', @value = N'TE Number', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'TE Number';


GO
EXECUTE sp_addextendedproperty @name = N'Size', @value = N'4', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'TE Number';


GO
EXECUTE sp_addextendedproperty @name = N'Required', @value = N'True', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'TE Number';


GO
EXECUTE sp_addextendedproperty @name = N'OrdinalPosition', @value = N'0', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'TE Number';


GO
EXECUTE sp_addextendedproperty @name = N'Name', @value = N'TE Number', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'TE Number';


GO
EXECUTE sp_addextendedproperty @name = N'MS_DisplayControl', @value = N'109', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'TE Number';


GO
EXECUTE sp_addextendedproperty @name = N'MS_DecimalPlaces', @value = N'255', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'TE Number';


GO
EXECUTE sp_addextendedproperty @name = N'GUID', @value = N'⧥讴㹀䚬鶚⑩㎓', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'TE Number';


GO
EXECUTE sp_addextendedproperty @name = N'DefaultValue', @value = N'0', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'TE Number';


GO
EXECUTE sp_addextendedproperty @name = N'DataUpdatable', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'TE Number';


GO
EXECUTE sp_addextendedproperty @name = N'ColumnWidth', @value = N'-1', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'TE Number';


GO
EXECUTE sp_addextendedproperty @name = N'ColumnOrder', @value = N'0', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'TE Number';


GO
EXECUTE sp_addextendedproperty @name = N'ColumnHidden', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'TE Number';


GO
EXECUTE sp_addextendedproperty @name = N'CollatingOrder', @value = N'1033', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'TE Number';


GO
EXECUTE sp_addextendedproperty @name = N'Attributes', @value = N'1', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'TE Number';


GO
EXECUTE sp_addextendedproperty @name = N'AppendOnly', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'TE Number';


GO
EXECUTE sp_addextendedproperty @name = N'AllowZeroLength', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'TE Number';


GO
EXECUTE sp_addextendedproperty @name = N'AggregateType', @value = N'-1', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info', @level2type = N'COLUMN', @level2name = N'TE Number';


GO
EXECUTE sp_addextendedproperty @name = N'Updatable', @value = N'True', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info';


GO
EXECUTE sp_addextendedproperty @name = N'TotalsRow', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info';


GO
EXECUTE sp_addextendedproperty @name = N'RecordCount', @value = N'4373', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info';


GO
EXECUTE sp_addextendedproperty @name = N'OrderByOnLoad', @value = N'True', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info';


GO
EXECUTE sp_addextendedproperty @name = N'Name', @value = N'Calibration_Info', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info';


GO
EXECUTE sp_addextendedproperty @name = N'MS_Orientation', @value = N'0', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info';


GO
EXECUTE sp_addextendedproperty @name = N'MS_OrderByOn', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info';


GO
EXECUTE sp_addextendedproperty @name = N'MS_DefaultView', @value = N'2', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info';


GO
EXECUTE sp_addextendedproperty @name = N'LastUpdated', @value = N'04/10/2013 11:24:39', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info';


GO
EXECUTE sp_addextendedproperty @name = N'HideNewField', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info';


GO
EXECUTE sp_addextendedproperty @name = N'FilterOnLoad', @value = N'False', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info';


GO
EXECUTE sp_addextendedproperty @name = N'DisplayViewsOnSharePointSite', @value = N'1', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info';


GO
EXECUTE sp_addextendedproperty @name = N'DateCreated', @value = N'25/01/2005 09:05:48', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info';


GO
EXECUTE sp_addextendedproperty @name = N'Attributes', @value = N'0', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Calibration_Info';

