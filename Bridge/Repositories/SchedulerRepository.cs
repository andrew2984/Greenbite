using Bridge.InsightData;
using Bridge.Models;
using Bridge.Models.Scheduler;
using Bridge.Repositories;
using Bridge.Repositories.Contracts;
using Bridge.Services;
using Insight.Database;
using Microsoft.Data.SqlClient;
using Microsoft.VisualBasic;

namespace Bridge.Repositories
{
    public class SchedulerRepository(ISchedulerData data, AuthorisationService authService, IActionLogRepository actionLogRepo, UndoService undoService)
    : RepositoryBase(authService, actionLogRepo, undoService), ISchedulerRepository
    {
        public async Task CreateScheduleItem(ScheduleItem scheduleItem)
        {
            var createdItem = await data.CreateScheduleItem(scheduleItem);

            var user = await authService.GetCurrentUser();
            var dateTime = DateTime.UtcNow;
            var newActionLog = new ActionLog()
            {
                DateTime = dateTime,
                UserId = user.UserId,
                IsUndo = false,
                ObjectName = nameof(ScheduleItem),
                InnerObjectId = createdItem.ScheduleItemId
            };
            await CreateActionLog(newActionLog);

            var checkUndoList = new List<ActionLog>();
            var undoList = new List<Func<Task>>();

            checkUndoList.Add(newActionLog);
            undoList.Add(() => DeleteScheduleItem(createdItem.ScheduleItemId));
            undoService.UpdateUndoLists(checkUndoList, undoList);
        }
        public async Task UpdateScheduleItem(ScheduleItem scheduleItem) => await data.UpdateScheduleItem(scheduleItem);
        public async Task UpdateScheduleItemDropped(int scheduleItemId, int? userId, float? startHour, DateTime? startDate, DateTime? expectedEndDate, float? expectedEndHour) => await data.UpdateScheduleItemDropped(scheduleItemId, userId, startHour, startDate, expectedEndDate, expectedEndHour);
        public async Task UpdateScheduleItemDuration(int scheduleItemId, float estimatedDuration, DateTime? expectedEndDate, float? expectedEndHour) => await data.UpdateScheduleItemDuration(scheduleItemId, estimatedDuration, expectedEndDate, expectedEndHour);
        public async Task UpdateScheduleItemsShuffled(List<ShuffleResult> shuffleResults) => await data.UpdateScheduleItemsShuffled(shuffleResults);
        public async Task UpdateScheduleItemsShuffledPlusCreate(List<ShuffleResult> shuffleResults, ScheduleItem scheduleItem) => await data.UpdateScheduleItemsShuffledPlusCreate(shuffleResults, scheduleItem);
        public async Task<List<ScheduleItem>> GetSchedulerConflicts(int userId, DateTime startDate, DateTime endDate, float startHour, float endHour, int scheduleItemId) => await data.GetSchedulerConflicts(userId, startDate, endDate, startHour, endHour, scheduleItemId);
        public async Task<List<ScheduleItem>> GetDropZoneScheduleItemsByDate(DateTime? date) => await data.GetScheduleItemsByStartDate(date);
        public async Task<List<ScheduleItem>> GetDropZoneScheduleItemsByTENumber(int teNumber) => await data.GetScheduleItemsByTENumber(teNumber);
        public async Task<List<ScheduleItem>> GetScheduleItemsAfterDate(DateTime date) => await data.GetScheduleItemsAfterDate(date);
        public async Task<List<ScheduleItem>> GetScheduleItemsAfterDateAndByUserId(DateTime date, int userId) => await data.GetScheduleItemsAfterDateAndByUserId(date, userId);
        public async Task UpdateScheduleItemRunDate(int scheduleItemId, DateTime runDate) => await data.UpdateScheduleItemRunDate(scheduleItemId, runDate);
        public async Task UpdateScheduleItemCompletionDate(int scheduleItemId, DateTime completionDate) => await data.UpdateScheduleItemCompletionDate(scheduleItemId, completionDate);
        public async Task UpdateScheduleItemIsSubcontract(int scheduleItemId, bool isSubcontract) => await data.UpdateScheduleItemIsSubcontract(scheduleItemId, isSubcontract);
        public async Task UpdateScheduleItemIsLocked(int scheduleItemId, bool isLocked) => await data.UpdateScheduleItemIsLocked(scheduleItemId, isLocked);
        public async Task UpsertSchedulerUserCellModeByUserId(SchedulerUserCellMode request) => await data.UpsertSchedulerUserCellMode(request);
        public async Task<List<ScheduleItem>> GetScheduleItemsStarted() => await data.GetScheduleItemsStarted();
        public async Task<int?> GetLoggerItemId(int scheduleItemId) => await data.GetLoggerItemId(scheduleItemId);
        public async Task<SchedulerUserCellMode?> GetSchedulerUserCellModeByUserId(int userId) => await data.GetSchedulerUserCellModeByUserId(userId);
        public async Task DeleteScheduleItem(int scheduleItemId) => await data.DeleteScheduleItem(scheduleItemId);
    }
}
