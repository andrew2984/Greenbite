using Bridge.Models.Scheduler;

namespace Bridge.Exceptions
{
    // Locked = Shuffle would move locked item
    // ConcurrentUserConflict = Shuffle would result in an item being inside of another - usually because another user dropped something in the space already
    public enum ShuffleFailedReason
    {
        Locked,
        ConcurrentUserConflict
    }

    public class ShuffleFailedException : Exception
    {
        public ShuffleFailedReason Reason { get; set; }
        public ScheduleItem LockedItem { get; set; }

        public ShuffleFailedException(ShuffleFailedReason reason)
        {
            Reason = reason;
        }

        public ShuffleFailedException(ScheduleItem lockedItem, ShuffleFailedReason reason = ShuffleFailedReason.Locked)
        {
            LockedItem = lockedItem;
            Reason = reason;
        }
    }
}
