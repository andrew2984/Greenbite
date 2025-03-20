using Bridge.InsightData;
using Bridge.Models.Scheduler;
using Bridge.Repositories.Contracts;
using Insight.Database;
using Microsoft.Data.SqlClient;
using Microsoft.VisualBasic;

namespace Bridge.Repositories
{
    public class SchedulerRepository(ISchedulerData data) : ISchedulerRepository
    {
        public async Task CreateScheduleItem(ScheduleItem scheduleItem) => await data.CreateScheduleItem(scheduleItem);
        public async Task UpdateScheduleItem(ScheduleItem scheduleItem) => await data.UpdateScheduleItem(scheduleItem);
        public async Task UpdateScheduleItemDropped(int scheduleItemId, int? userId, float? startHour, DateTime? startDate, DateTime? expectedEndDate, float? expectedEndHour) => await data.UpdateScheduleItemDropped(scheduleItemId, userId, startHour, startDate, expectedEndDate, expectedEndHour);
        public async Task UpdateScheduleItemDuration(int scheduleItemId, float estimatedDuration, DateTime? expectedEndDate, float? expectedEndHour) => await data.UpdateScheduleItemDuration(scheduleItemId, estimatedDuration, expectedEndDate, expectedEndHour);
        public async Task<List<ScheduleItem>> GetSchedulerConflicts(int userId, DateTime startDate, DateTime endDate, float startHour, float endHour, int scheduleItemId) => await data.GetSchedulerConflicts(userId, startDate, endDate, startHour, endHour, scheduleItemId);
        public async Task<List<ScheduleItem>> GetDropZoneScheduleItemsByDate(DateTime? date) => await data.GetScheduleItemsByStartDate(date);
        public async Task<List<ScheduleItem>> GetScheduleItemsAfterDate(DateTime date) => await data.GetScheduleItemsAfterDate(date);
        public async Task UpdateScheduleItemRunDate(int scheduleItemId, DateTime runDate) => await data.UpdateScheduleItemRunDate(scheduleItemId, runDate);
        public async Task UpdateScheduleItemCompletionDate(int scheduleItemId, DateTime completionDate) => await data.UpdateScheduleItemCompletionDate(scheduleItemId, completionDate);
        public async Task UpdateScheduleItemIsSubcontract(int scheduleItemId, bool isSubcontract) => await data.UpdateScheduleItemIsSubcontract(scheduleItemId, isSubcontract);
        public async Task<List<ScheduleItem>> GetScheduleItemsStarted() => await data.GetScheduleItemsStarted();
        public async Task<int?> GetLoggerItemId(int scheduleItemId) => await data.GetLoggerItemId(scheduleItemId);
        public async Task DeleteScheduleItem(int scheduleItemId) => await data.DeleteScheduleItem(scheduleItemId);
    }
}
