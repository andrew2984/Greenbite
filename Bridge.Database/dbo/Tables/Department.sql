CREATE TABLE [dbo].[Department] (
    [DepartmentId]         INT           IDENTITY (1, 1) NOT NULL,
    [DepartmentName]       NVARCHAR (50) NOT NULL,
    [DepartmentNumber]     NVARCHAR (10) NULL,
    [DepartmentRGB]        NVARCHAR (50) NOT NULL,
    [ISRContact]           NVARCHAR (50) NOT NULL,
    [StatusMonitorContact] NVARCHAR (50) NOT NULL,
    [SchedulerContact]     NVARCHAR (50) NOT NULL,
    CONSTRAINT [PK_Department] PRIMARY KEY CLUSTERED ([DepartmentId] ASC)
);





