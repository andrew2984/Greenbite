
-- =============================================
-- Author:		<Author,,Name>
-- Create date: <Create Date,,>
-- Description:	<Description,,>
-- =============================================
CREATE PROCEDURE [dbo].[PackingNote_Create]
	-- Add the parameters for the stored procedure here
	@PackingNoteId int,
	@SendDate datetime,
	@Recipient nvarchar(200),
	@PackingNoteNumber nvarchar(50),
	@IsBearley bit,
	@TENumbers [dbo].[TENumbersTable] READONLY
AS
BEGIN
	-- SET NOCOUNT ON added to prevent extra result sets from
	-- interfering with SELECT statements.
	SET NOCOUNT ON;

	DECLARE @AddedId TABLE(PackingNoteId int);

    -- Insert statements for procedure here
	INSERT INTO [dbo].[PackingNote] ([SendDate], [Recipient], [PackingNoteNumber], [IsBearley])
		OUTPUT INSERTED.PackingNoteId
		INTO @AddedId
	VALUES (@SendDate, @Recipient, @PackingNoteNumber, @IsBearley)

	INSERT INTO [dbo].[PackingNoteTestEquipment] ([PackingNoteId], [TENumber])
	SELECT [PackingNoteId], [TENumber] FROM @TENumbers, @AddedId

	SELECT p.*, j.TENumber FROM [dbo].[PackingNote] p
	JOIN [dbo].[PackingNoteTestEquipment] j
	ON j.PackingNoteId = p.PackingNoteId
	JOIN [dbo].[TestEquipment] t
	ON t.TENumber = j.TENumber
	WHERE p.PackingNoteId = @PackingNoteId;
END