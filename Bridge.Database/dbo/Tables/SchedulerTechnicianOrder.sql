CREATE TABLE [dbo].[SchedulerTechnicianOrder] (
    [SchedulerTechnicianOrderId] INT            IDENTITY (1, 1) NOT NULL,
    [UserId]                     INT            NOT NULL,
    [TechnicianOrderCSV]         NVARCHAR (MAX) NOT NULL
);

