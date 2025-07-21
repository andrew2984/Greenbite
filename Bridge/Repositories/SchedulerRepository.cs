using Bridge.InsightData;
using Bridge.Models;
using Bridge.Models.Scheduler;
using Bridge.Repositories;
using Bridge.Repositories.Contracts;
using Bridge.Services;
using Insight.Database;
using Microsoft.Data.SqlClient;
using Microsoft.VisualBasic;
using MudBlazor;
using System.Security.Cryptography;

namespace Bridge.Repositories
{
    public class SchedulerRepository(ISchedulerData data, AuthorisationService authService, IActionLogRepository actionLogRepo, UndoService undoService, JsonSerialiseService jsonSerialiseService)
    : RepositoryBase(authService, actionLogRepo, undoService, jsonSerialiseService), ISchedulerRepository
    {
        public async Task CreateScheduleItem(ScheduleItem newItem, bool isUndo = false)
        {
            // Main function
            var newRecord = await data.CreateScheduleItem(newItem);

            // Setting up log
            var user = await authService.GetCurrentUser();
            var dateTime = DateTime.UtcNow;
            var newActionLog = new ActionLog()
            {
                DateTime = dateTime,
                UserId = user.UserId,
                IsUndo = isUndo,
                ObjectName = nameof(ScheduleItem),
                InnerObjectId = newRecord.ScheduleItemId,
                OldObjectJson = jsonSerialiseService.SerialiseObject(null),
                NewObjectJson = jsonSerialiseService.SerialiseObject(newRecord)
            };

            // Creating log
            await CreateActionLog(newActionLog);

            // Setting up undo verification and function
            if (!isUndo)
            {
                var undoFunc = () => DeleteScheduleItem(newRecord, true);
                undoService.UpdateUndoLists(newActionLog, undoFunc);
            }
        }

        public async Task UpdateScheduleItem(ScheduleItem newItem, ScheduleItem oldItem, bool isUndo = false)
        {
            // Main function
            var newRecord = await data.UpdateScheduleItem(newItem);

            // Setting up log
            var user = await authService.GetCurrentUser();
            var dateTime = DateTime.UtcNow;
            var newActionLog = new ActionLog()
            {
                DateTime = dateTime,
                UserId = user.UserId,
                IsUndo = isUndo,
                ObjectName = nameof(ScheduleItem),
                InnerObjectId = newRecord.ScheduleItemId,
                OldObjectJson = jsonSerialiseService.SerialiseObject(oldItem),
                NewObjectJson = jsonSerialiseService.SerialiseObject(newRecord)
            };

            // Creating log
            //await CreateActionLog(newActionLog);

            // Setting up undo verification and function
            if (!isUndo)
            {
                var undoFunc = () => UpdateScheduleItem(oldItem, newRecord, true);
                undoService.UpdateUndoLists(newActionLog, undoFunc);
            }
        }
        public async Task UpdateScheduleItemDropped(int scheduleItemId, int? userId, float? startHour, DateTime? startDate, DateTime? expectedEndDate, float? expectedEndHour) => await data.UpdateScheduleItemDropped(scheduleItemId, userId, startHour, startDate, expectedEndDate, expectedEndHour);
        public async Task UpdateScheduleItemDuration(int scheduleItemId, float estimatedDuration, DateTime? expectedEndDate, float? expectedEndHour) => await data.UpdateScheduleItemDuration(scheduleItemId, estimatedDuration, expectedEndDate, expectedEndHour);
        public async Task UpdateScheduleItemsShuffled(List<ShuffleResult> shuffleResults, bool isUndo = false) 
        {
            // Main function
            var newRecords = await data.UpdateScheduleItemsShuffled(shuffleResults);

            // Setting up log
            var user = await authService.GetCurrentUser();
            var dateTime = DateTime.UtcNow;
            var newActionLogs = shuffleResults
                .Select(x => new ActionLog()
                {
                    DateTime = dateTime,
                    UserId = user.UserId,
                    IsUndo = isUndo,
                    ObjectName = nameof(ScheduleItem),
                    InnerObjectId = x.ScheduleItemId,
                    OldObjectJson = jsonSerialiseService.SerialiseObject(x.OldScheduleItem),
                    NewObjectJson = jsonSerialiseService.SerialiseObject(newRecords.FirstOrDefault(y => y.ScheduleItemId == x.ScheduleItemId))
                })
                .ToList();

            // Creating log
            await CreateActionLogs(newActionLogs);

            // Setting up undo verification and function
            if (!isUndo)
            {
                List<ShuffleResult> reverseShuffleResults = new List<ShuffleResult>();
                foreach (var shuffleResult in shuffleResults)
                {
                    var oldScheduleItem = shuffleResult.OldScheduleItem;
                    var updatedScheduleItem = newRecords.FirstOrDefault(x => x.ScheduleItemId == shuffleResult.ScheduleItemId);

                    var reverseShuffle = new ShuffleResult()
                    {
                        ScheduleItemId = shuffleResult.ScheduleItemId,
                        UserId = (int)oldScheduleItem.UserId,
                        StartDate = (DateTime)oldScheduleItem.StartDate,
                        ExpectedEndDate = (DateTime)oldScheduleItem.ExpectedEndDate,
                        StartHour = (float)oldScheduleItem.StartHour,
                        ExpectedEndHour = (float)oldScheduleItem.ExpectedEndHour,
                        Duration = (float)oldScheduleItem.EstimatedDuration,
                        OldScheduleItem = oldScheduleItem,
                    };
                    reverseShuffleResults.Add(reverseShuffle);
                }

                var undoFunc = () => UpdateScheduleItemsShuffled(reverseShuffleResults, true);
                undoService.UpdateUndoLists(newActionLogs, undoFunc);
            }
        }
        public async Task UpdateScheduleItemsShuffledPlusCreate(List<ShuffleResult> shuffleResults, ScheduleItem scheduleItem) => await data.UpdateScheduleItemsShuffledPlusCreate(shuffleResults, scheduleItem);
        public async Task<List<ScheduleItem>> GetSchedulerConflicts(int userId, DateTime startDate, DateTime endDate, float startHour, float endHour, int scheduleItemId) => await data.GetSchedulerConflicts(userId, startDate, endDate, startHour, endHour, scheduleItemId);
        public async Task<List<ScheduleItem>> GetDropZoneScheduleItemsByDate(DateTime? date) => await data.GetScheduleItemsByStartDate(date);
        public async Task<List<ScheduleItem>> GetDropZoneScheduleItemsByTENumber(int teNumber) => await data.GetScheduleItemsByTENumber(teNumber);
        public async Task<List<ScheduleItem>> GetScheduleItemsAfterDate(DateTime date) => await data.GetScheduleItemsAfterDate(date);
        public async Task<List<ScheduleItem>> GetScheduleItemsAfterDateAndByUserId(DateTime date, int userId) => await data.GetScheduleItemsAfterDateAndByUserId(date, userId);
        public async Task<SchedulerTechnicianOrder> GetTechnicianOrderByUserId(int userId) => await data.GetSchedulerTechnicianOrderByUserId(userId);
        public async Task UpdateScheduleItemRunDate(int scheduleItemId, DateTime runDate) => await data.UpdateScheduleItemRunDate(scheduleItemId, runDate);
        public async Task UpdateScheduleItemCompletionDate(int scheduleItemId, DateTime completionDate) => await data.UpdateScheduleItemCompletionDate(scheduleItemId, completionDate);
        public async Task UpdateScheduleItemIsSubcontract(int scheduleItemId, bool isSubcontract) => await data.UpdateScheduleItemIsSubcontract(scheduleItemId, isSubcontract);
        public async Task UpdateScheduleItemIsLocked(int scheduleItemId, bool isLocked) => await data.UpdateScheduleItemIsLocked(scheduleItemId, isLocked);
        public async Task UpsertSchedulerUserCellModeByUserId(SchedulerUserCellMode request) => await data.UpsertSchedulerUserCellMode(request);
        public async Task UpsertSchedulerTechnicianOrder(SchedulerTechnicianOrder request) => await data.UpsertSchedulerTechnicianOrder(request);
        public async Task<List<ScheduleItem>> GetScheduleItemsStarted() => await data.GetScheduleItemsStarted();
        public async Task<int?> GetLoggerItemId(int scheduleItemId) => await data.GetLoggerItemId(scheduleItemId);
        public async Task<SchedulerUserCellMode?> GetSchedulerUserCellModeByUserId(int userId) => await data.GetSchedulerUserCellModeByUserId(userId);
        public async Task DeleteScheduleItem(int scheduleItemId) => await data.DeleteScheduleItem(scheduleItemId);
        public async Task DeleteScheduleItem(ScheduleItem scheduleItem, bool isUndo = false)
        {
            // Main function
            await data.DeleteScheduleItem(scheduleItem.ScheduleItemId);

            // Setting up log
            var user = await authService.GetCurrentUser();
            var dateTime = DateTime.UtcNow;
            var newActionLog = new ActionLog()
            {
                DateTime = dateTime,
                UserId = user.UserId,
                IsUndo = isUndo,
                ObjectName = nameof(ScheduleItem),
                InnerObjectId = scheduleItem.ScheduleItemId,
                OldObjectJson = jsonSerialiseService.SerialiseObject(scheduleItem),
                NewObjectJson = jsonSerialiseService.SerialiseObject(null)
            }; ;

            // Creating log
            await CreateActionLog(newActionLog);

            // Setting up undo verification and function
            if (!isUndo)
            {
                var undoFunc = () => CreateScheduleItem(scheduleItem);
                undoService.UpdateUndoLists(newActionLog, undoFunc);
            }
        }
    }
}
