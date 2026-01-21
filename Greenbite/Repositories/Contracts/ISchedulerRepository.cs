using Bridge.Models.Scheduler;

namespace Bridge.Repositories.Contracts
{
    public interface ISchedulerRepository
    {
        public Task CreateScheduleItem(ScheduleItem scheduleItem, bool isUndo = false);
        public Task UpdateScheduleItem(ScheduleItem scheduleItem, ScheduleItem old, bool isUndo = false);
        public Task UpdateScheduleItemDropped(int scheduleItemId, int? userId, float? startHour, DateTime? startDate, DateTime? expectedEndDate, float? expectedEndHour);
        public Task UpdateScheduleItemDuration(int scheduleItemId, float estimatedDuration, DateTime? expectedEndDate, float? expectedEndHour);
        public Task UpdateScheduleItemRunDate(int scheduleItemId, DateTime runDate);
        public Task UpdateScheduleItemCompletionDate(int scheduleItemId, DateTime completionDate);
        public Task UpdateScheduleItemIsSubcontract(int scheduleItemId, bool isSubcontract);
        public Task UpdateScheduleItemIsLocked(int scheduleItemId, bool isLocked);
        public Task UpdateScheduleItemsShuffled(List<ShuffleResult> shuffleResults, bool isUndo = false);
        public Task UpdateScheduleItemsShuffledPlusCreate(List<ShuffleResult> shuffleResults, ScheduleItem scheduleItem);
        public Task UpsertSchedulerUserCellModeByUserId(SchedulerUserCellMode request);
        public Task UpsertSchedulerTechnicianOrder(SchedulerTechnicianOrder request);
        public Task<List<ScheduleItem>> GetSchedulerConflicts(int userId, DateTime startDate, DateTime endDate, float startHour, float endHour, int scheduleItemId);
        public Task<List<ScheduleItem>> GetDropZoneScheduleItemsByDate(DateTime? date);
        public Task<List<ScheduleItem>> GetDropZoneScheduleItemsByTENumber(int teNumber);
        public Task<List<ScheduleItem>> GetScheduleItemsAfterDate(DateTime date);
        public Task<List<ScheduleItem>> GetScheduleItemsAfterDateAndByUserId(DateTime date, int userId);
        public Task<List<ScheduleItem>> GetScheduleItemsStarted();
        public Task<SchedulerTechnicianOrder> GetTechnicianOrderByUserId(int userId);
        public Task<int?> GetLoggerItemId(int scheduleItemId);
        public Task<SchedulerUserCellMode?> GetSchedulerUserCellModeByUserId(int userId);
        public Task DeleteScheduleItem(int scheduleItemId);
        public Task DeleteScheduleItem(ScheduleItem scheduleItem, bool isUndo = false);
    }
}
