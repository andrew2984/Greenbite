-- =============================================
-- Author:		<Author,,Name>
-- Create date: <Create Date,,>
-- Description:	<Description,,>
-- =============================================
CREATE PROCEDURE [dbo].[Department_Update]
	-- Add the parameters for the stored procedure here
	@DepartmentId int,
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
	UPDATE [dbo].[Department]
		SET [DepartmentName] = @DepartmentName,
			[DepartmentNumber] = @DepartmentNumber,
			[DepartmentRGB] = @DepartmentRGB,
			[ISRContact] = @ISRContact,
			[StatusMonitorContact] = @StatusMonitorContact,
			[SchedulerContact] = @SchedulerContact
		WHERE [DepartmentId] = @DepartmentId;
END