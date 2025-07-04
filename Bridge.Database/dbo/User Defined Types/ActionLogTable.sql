CREATE TYPE [dbo].[ActionLogTable] AS TABLE (
    [DateTime]      DATETIME       NOT NULL,
    [ObjectName]    NVARCHAR (250) NOT NULL,
    [InnerObjectId] INT            NOT NULL,
    [OldObjectJson] NVARCHAR (MAX) NULL,
    [NewObjectJson] NVARCHAR (MAX) NULL,
    [IsUndo]        BIT            NOT NULL,
    [UserId]        INT            NOT NULL);

