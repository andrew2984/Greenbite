namespace Bridge.Models.Static
{
    public enum SchedulerConflictEnum
    {
        Cancel = 1,
        NoIssue = 2,
        ExceedsAndShowConfirmation = 3,
        HasConflict = 4,
        HasConflictWithLocked = 5
    }
}
