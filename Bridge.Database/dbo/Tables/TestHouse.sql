CREATE TABLE [dbo].[TestHouse] (
    [TestHouseId]   INT            IDENTITY (1, 1) NOT NULL,
    [TestHouseName] NVARCHAR (100) NOT NULL,
    [Address]       NVARCHAR (100) NULL,
    [ContactNumber] NVARCHAR (50)  NULL,
    [Email]         NVARCHAR (50)  NULL,
    CONSTRAINT [PK_TestHouse] PRIMARY KEY CLUSTERED ([TestHouseId] ASC)
);





