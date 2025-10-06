CREATE TABLE [dbo].[TestHouseContact] (
    [TestHouseContactId] INT            IDENTITY (1, 1) NOT NULL,
    [TestHouseId]        INT            CONSTRAINT [DF_TestHouseContact_TestHouseId] DEFAULT ((0)) NOT NULL,
    [EmailAddress]       NVARCHAR (250) NOT NULL,
    [FirstName]          NVARCHAR (50)  NULL,
    [LastName]           NVARCHAR (50)  NULL,
    CONSTRAINT [PK_TestHouseContact] PRIMARY KEY CLUSTERED ([TestHouseContactId] ASC)
);

