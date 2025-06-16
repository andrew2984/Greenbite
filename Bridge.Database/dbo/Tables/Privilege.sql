CREATE TABLE [dbo].[Privilege] (
    [PrivilegeId]   INT           IDENTITY (1, 1) NOT NULL,
    [PrivilegeName] NVARCHAR (50) NOT NULL,
    CONSTRAINT [PK_Privilege] PRIMARY KEY CLUSTERED ([PrivilegeId] ASC)
);

