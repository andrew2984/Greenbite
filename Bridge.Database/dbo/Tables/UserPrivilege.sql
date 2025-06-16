CREATE TABLE [dbo].[UserPrivilege] (
    [UserPrivilegeId] INT IDENTITY (1, 1) NOT NULL,
    [UserId]          INT NOT NULL,
    [PrivilegeId]     INT NOT NULL,
    CONSTRAINT [PK_UserPrivilege] PRIMARY KEY CLUSTERED ([UserPrivilegeId] ASC)
);

