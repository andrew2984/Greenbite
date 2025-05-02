CREATE TABLE [dbo].[InvoiceStatus] (
    [InvoiceStatusId]   INT            IDENTITY (1, 1) NOT NULL,
    [InvoiceStatusName] NVARCHAR (200) NOT NULL,
    [InvoiceStatusRGB]  NVARCHAR (50)  NOT NULL,
    CONSTRAINT [PK_InvoiceStatus] PRIMARY KEY CLUSTERED ([InvoiceStatusId] ASC)
);



