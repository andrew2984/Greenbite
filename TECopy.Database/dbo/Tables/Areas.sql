CREATE TABLE [dbo].[Areas] (
    [AreaID]           INT            IDENTITY (1, 1) NOT NULL,
    [Area_Description] NVARCHAR (200) NULL,
    [Barcode_Text]     NVARCHAR (50)  NULL,
    [ForUseInTEdB]     BIT            NULL,
    [ForUseInMachTS]   BIT            NULL,
    [SiteID]           INT            NULL
);

