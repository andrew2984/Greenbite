CREATE TABLE [dbo].[TestHouse] (
    [TestHouseId]        INT            IDENTITY (1, 1) NOT NULL,
    [TestHouseName]      NVARCHAR (250) CONSTRAINT [DF_TestHouse_TestHouseName] DEFAULT ('') NOT NULL,
    [Address]            NVARCHAR (250) NULL,
    [ContactNumber]      NVARCHAR (50)  NULL,
    [Email]              NVARCHAR (250) CONSTRAINT [DF_TestHouse_Email] DEFAULT ((0)) NULL,
    [RequiresJobNumbers] BIT            CONSTRAINT [DF_TestHouse_RequiresJobNumbers] DEFAULT ((0)) NOT NULL,
    [JobNumberName]      NVARCHAR (50)  NULL,
    CONSTRAINT [PK_TestHouse] PRIMARY KEY CLUSTERED ([TestHouseId] ASC)
);







