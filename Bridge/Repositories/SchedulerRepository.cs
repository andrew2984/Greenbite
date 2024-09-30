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
        public async Task UpdateScheduleItemDropped(int scheduleItemId, int? userId, float? startHour, DateTime? startDate) => await data.UpdateScheduleItemDropped(scheduleItemId, userId, startHour, startDate);
        public async Task UpdateScheduleItemDuration(int scheduleItemId, float estimatedDuration) => await data.UpdateScheduleItemDuration(scheduleItemId, estimatedDuration);
        public async Task<List<ScheduleItem>> GetDropZoneScheduleItemsByDate(DateTime? date) => await data.GetScheduleItemsByStartDate(date);
        public async Task UpdateScheduleItemRunDate(int scheduleItemId, DateTime runDate) => await data.UpdateScheduleItemRunDate(scheduleItemId, runDate);
        public async Task UpdateScheduleItemCompletionDate(int scheduleItemId, DateTime completionDate) => await data.UpdateScheduleItemCompletionDate(scheduleItemId, completionDate);
        public async Task UpdateScheduleItemIsSubcontract(int scheduleItemId, bool isSubcontract) => await data.UpdateScheduleItemIsSubcontract(scheduleItemId, isSubcontract);
        public async Task<List<ScheduleItem>> GetScheduleItemsStarted() => await data.GetScheduleItemsStarted();
    }
}
