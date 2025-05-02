using Bridge.Models.Static;

namespace Bridge.Models.Scheduler
{
    public class ConflictState
    {
        public SchedulerConflictEnum Result { get; set; }
        public List<ShuffleResult> ShuffledItems { get; set; }
        public List<ScheduleItem> Conflicts { get; set; }

        public ConflictState(SchedulerConflictEnum result)
        {
            Result = result;
        }

        public ConflictState(SchedulerConflictEnum result, List<ScheduleItem> conflicts)
        {
            Result = result;
            Conflicts = conflicts;
        }

        public ConflictState(SchedulerConflictEnum result, List<ShuffleResult> shuffledItems, List<ScheduleItem> conflicts)
        {
            Result = result;
            ShuffledItems = shuffledItems;
            Conflicts = conflicts;
        }
    }
}
