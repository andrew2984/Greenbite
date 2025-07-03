
-- =============================================
-- Author:		<Author,,Name>
-- Create date: <Create Date,,>
-- Description:	<Description,,>
-- =============================================
CREATE PROCEDURE [dbo].[ActionLog_Create]
	-- Add the parameters for the stored procedure here
	@DateTime datetime,
	@ObjectName nvarchar(250),
	@InnerObjectId int,
	@OldObjectJson nvarchar(MAX),
	@NewObjectJson nvarchar(MAX),
	@IsUndo bit,
	@UserId int
AS
BEGIN
	-- SET NOCOUNT ON added to prevent extra result sets from
	-- interfering with SELECT statements.
	SET NOCOUNT ON;

    -- Insert statements for procedure here
	INSERT INTO [dbo].[ActionLog] ([DateTime], [ObjectName], [InnerObjectId], [OldObjectJson], [NewObjectJson], [IsUndo], [UserId])
	VALUES (@DateTime, @ObjectName, @InnerObjectId, @OldObjectJson, @NewObjectJson, @IsUndo, @UserId)

	SELECT TOP 1 * FROM [dbo].ActionLog
END