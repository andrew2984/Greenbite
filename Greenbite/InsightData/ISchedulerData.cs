using Bridge.Models;
using Bridge.Models.Scheduler;
using Insight.Database;

namespace Bridge.InsightData
{
    public interface ISchedulerData
    {
        #region Create
        [Sql("ScheduleItem_Create")]
        Task<ScheduleItem> CreateScheduleItem(ScheduleItem request);
        #endregion

        #region Read
        [Sql("ScheduleItem_Read_Conflicts")]
        [Recordset(typeof(ScheduleItem), typeof(TestEquipment), typeof(User))]
        Task<List<ScheduleItem>> GetSchedulerConflicts(int userId, DateTime startDate, DateTime endDate, float startHour, float endHour, int scheduleItemId);

        [Sql("ScheduleItem_Read_ByStartDate")]
        [Recordset(typeof(ScheduleItem), typeof(TestEquipment), typeof(User))]
        Task<List<ScheduleItem>> GetScheduleItemsByStartDate(DateTime? startDate);

        [Sql("ScheduleItem_Read_ByTENumber")]
        [Recordset(typeof(ScheduleItem), typeof(TestEquipment), typeof(User))]
        Task<List<ScheduleItem>> GetScheduleItemsByTENumber(int teNumber);

        [Sql("ScheduleItem_Read_AfterDate")]
        [Recordset(typeof(ScheduleItem), typeof(TestEquipment), typeof(User))]
        Task<List<ScheduleItem>> GetScheduleItemsAfterDate(DateTime startDate);

        [Sql("ScheduleItem_Read_AfterDateAndByUserId")]
        [Recordset(typeof(ScheduleItem), typeof(TestEquipment), typeof(User))]
        Task<List<ScheduleItem>> GetScheduleItemsAfterDateAndByUserId(DateTime startDate, int userId);

        [Sql("ScheduleItem_Read_StartedItems")]
        [Recordset(typeof(ScheduleItem), typeof(TestEquipment), typeof(User))]
        Task<List<ScheduleItem>> GetScheduleItemsStarted();

        [Sql("ScheduleItem_Read_LoggerItemId")]
        Task<int?> GetLoggerItemId(int scheduleItemId);

        [Sql("SchedulerUserCellMode_Read_ByUserId")]
        Task<SchedulerUserCellMode?> GetSchedulerUserCellModeByUserId(int userId);

        [Sql("SchedulerTechnicianOrder_Read_ByUserId")]
        Task<SchedulerTechnicianOrder> GetSchedulerTechnicianOrderByUserId(int userId);

        #endregion

        #region Update
        [Sql("ScheduleItem_Update")]
        [Recordset(typeof(ScheduleItem), typeof(TestEquipment), typeof(User))]
        Task<ScheduleItem> UpdateScheduleItem(ScheduleItem request);

        [Sql("ScheduleItem_Update_ItemDroppedOnUser")]
        [Recordset(typeof(ScheduleItem), typeof(TestEquipment), typeof(User))]
        Task<int> UpdateScheduleItemDropped(int scheduleItemId, int? userId, float? startHour, DateTime? startDate, DateTime? expectedEndDate, float? expectedEndHour);

        [Sql("ScheduleItem_Update_EstimatedDuration")]
        [Recordset(typeof(ScheduleItem), typeof(TestEquipment), typeof(User))]
        Task<int> UpdateScheduleItemDuration(int scheduleItemId, float estimatedDuration, DateTime? expectedEndDate, float? expectedEndHour);

        [Sql("ScheduleItem_Update_RunDate")]
        [Recordset(typeof(ScheduleItem), typeof(TestEquipment), typeof(User))]
        Task<int> UpdateScheduleItemRunDate(int scheduleItemId, DateTime runDate);

        [Sql("ScheduleItem_Update_CompletionDate")]
        [Recordset(typeof(ScheduleItem), typeof(TestEquipment), typeof(User))]
        Task<int> UpdateScheduleItemCompletionDate(int scheduleItemId, DateTime completionDate);

        [Sql("ScheduleItem_Update_IsSubcontract")]
        [Recordset(typeof(ScheduleItem), typeof(TestEquipment), typeof(User))]
        Task<int> UpdateScheduleItemIsSubcontract(int scheduleItemId, bool isSubcontract);

        [Sql("ScheduleItem_Update_IsLocked")]
        [Recordset(typeof(ScheduleItem), typeof(TestEquipment), typeof(User))]
        Task<int> UpdateScheduleItemIsLocked(int scheduleItemId, bool isLocked);

        [Sql("ScheduleItem_Update_ItemsShuffled")]
        [Recordset(typeof(ScheduleItem), typeof(TestEquipment), typeof(User))]
        Task<List<ScheduleItem>> UpdateScheduleItemsShuffled(List<ShuffleResult> shuffleResults);

        [Sql("ScheduleItem_Update_ItemsShuffledPlusCreate")]
        [Recordset(typeof(ScheduleItem), typeof(TestEquipment), typeof(User))]
        Task<int> UpdateScheduleItemsShuffledPlusCreate(List<ShuffleResult> shuffleResults, ScheduleItem scheduleItem);

        [Sql("SchedulerUserCellMode_Upsert")]
        [Recordset(typeof(ScheduleItem), typeof(TestEquipment), typeof(User))]
        Task<int> UpsertSchedulerUserCellMode(SchedulerUserCellMode request);

        [Sql("SchedulerTechnicianOrder_Upsert")]
        Task<int> UpsertSchedulerTechnicianOrder(SchedulerTechnicianOrder request);

        #endregion

        #region Delete
        [Sql("ScheduleItem_Delete")]
        Task DeleteScheduleItem(int scheduleItemId);
        #endregion
    }
}
