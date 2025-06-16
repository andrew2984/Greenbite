using Bridge.Models.Scheduler;

namespace Bridge.Exceptions
{
    public class ShuffleFailedException : Exception
    {
        public ScheduleItem LockedItem { get; set; }
        public ShuffleFailedException(ScheduleItem lockedItem)
        {
            LockedItem = lockedItem;
        }
    }
}
