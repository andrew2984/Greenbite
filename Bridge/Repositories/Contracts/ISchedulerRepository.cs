using Bridge.Models.Scheduler;

namespace Bridge.Repositories.Contracts
{
    public interface ISchedulerRepository
    {
        public Task CreateScheduleItem(ScheduleItem scheduleItem);
        public Task UpdateScheduleItem(ScheduleItem scheduleItem);
        public Task UpdateScheduleItemDropped(int scheduleItemId, int? userId, float? startHour, DateTime? startDate, DateTime? expectedEndDate, float? expectedEndHour);
        public Task UpdateScheduleItemDuration(int scheduleItemId, float estimatedDuration, DateTime? expectedEndDate, float? expectedEndHour);
        public Task UpdateScheduleItemRunDate(int scheduleItemId, DateTime runDate);
        public Task UpdateScheduleItemCompletionDate (int scheduleItemId, DateTime completionDate);
        public Task UpdateScheduleItemIsSubcontract (int scheduleItemId, bool isSubcontract);
        public Task<List<ScheduleItem>> GetSchedulerConflicts(int userId, DateTime startDate, DateTime endDate, float startHour, float endHour, int scheduleItemId);
        public Task<List<ScheduleItem>> GetDropZoneScheduleItemsByDate(DateTime? date);
        public Task<List<ScheduleItem>> GetScheduleItemsAfterDate(DateTime date);
        public Task<List<ScheduleItem>> GetScheduleItemsStarted();
        public Task<int?> GetLoggerItemId(int scheduleItemId);
        public Task DeleteScheduleItem(int scheduleItemId);
    }
}
