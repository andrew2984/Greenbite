-- =============================================
-- Author:		<Author,,Name>
-- Create date: <Create Date,,>
-- Description:	<Description,,>
-- =============================================
CREATE PROCEDURE [dbo].[Department_Create]
	-- Add the parameters for the stored procedure here
	@DepartmentName nvarchar(50),
	@DepartmentNumber int,
	@DepartmentRGB nvarchar(50),
	@ISRContact nvarchar(50),
	@StatusMonitorContact nvarchar(50),
	@SchedulerContact nvarchar(50)
AS
BEGIN
	-- SET NOCOUNT ON added to prevent extra result sets from
	-- interfering with SELECT statements.
	SET NOCOUNT ON;

    -- Insert statements for procedure here
	INSERT INTO [dbo].[Department] (DepartmentName, DepartmentNumber, DepartmentRGB, ISRContact, SchedulerContact, StatusMonitorContact)
	VALUES (@DepartmentName, @DepartmentNumber, @DepartmentRGB, @ISRContact, @SchedulerContact, @StatusMonitorContact);

	SELECT TOP 1 * FROM [dbo].[Department] ORDER BY DepartmentId DESC
END