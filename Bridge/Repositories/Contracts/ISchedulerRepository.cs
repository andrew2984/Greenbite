using Bridge.Models.Scheduler;

namespace Bridge.Repositories.Contracts
{
    public interface ISchedulerRepository
    {
        public Task CreateScheduleItem(ScheduleItem scheduleItem);
        public Task UpdateScheduleItem(ScheduleItem scheduleItem);
        public Task UpdateScheduleItemDropped(int scheduleItemId, int? userId, float? startHour, DateTime? startDate);
        public Task UpdateScheduleItemDuration(int scheduleItemId, float estimatedDuration);
        public Task UpdateScheduleItemRunDate(int scheduleItemId, DateTime runDate);
        public Task UpdateScheduleItemCompletionDate (int scheduleItemId, DateTime completionDate);
        public Task UpdateScheduleItemIsSubcontract (int scheduleItemId, bool isSubcontract);
        public Task<List<ScheduleItem>> GetDropZoneScheduleItemsByDate(DateTime? date);
        public Task<List<ScheduleItem>> GetScheduleItemsStarted();
    }
}
