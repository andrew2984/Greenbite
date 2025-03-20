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

        [Sql("ScheduleItem_Read_AfterDate")]
        [Recordset(typeof(ScheduleItem), typeof(TestEquipment), typeof(User))]
        Task<List<ScheduleItem>> GetScheduleItemsAfterDate(DateTime startDate);

        [Sql("ScheduleItem_Read_StartedItems")]
        [Recordset(typeof(ScheduleItem), typeof(TestEquipment), typeof(User))]
        Task<List<ScheduleItem>> GetScheduleItemsStarted();

        [Sql("ScheduleItem_Read_LoggerItemId")]
        Task<int?> GetLoggerItemId(int scheduleItemId);
        #endregion

        #region Update
        [Sql("ScheduleItem_Update")]
        Task<int> UpdateScheduleItem(ScheduleItem request);

        [Sql("ScheduleItem_Update_ItemDroppedOnUser")]
        Task<int> UpdateScheduleItemDropped(int scheduleItemId, int? userId, float? startHour, DateTime? startDate, DateTime? expectedEndDate, float? expectedEndHour);

        [Sql("ScheduleItem_Update_EstimatedDuration")]
        Task<int> UpdateScheduleItemDuration(int scheduleItemId, float estimatedDuration, DateTime? expectedEndDate, float? expectedEndHour);

        [Sql("ScheduleItem_Update_RunDate")]
        Task<int> UpdateScheduleItemRunDate(int scheduleItemId, DateTime runDate);

        [Sql("ScheduleItem_Update_CompletionDate")]
        Task<int> UpdateScheduleItemCompletionDate(int scheduleItemId, DateTime completionDate);

        [Sql("ScheduleItem_Update_IsSubcontract")]
        Task<int> UpdateScheduleItemIsSubcontract(int scheduleItemId, bool isSubcontract);
        #endregion

        #region Delete
        [Sql("ScheduleItem_Delete")]
        Task DeleteScheduleItem(int scheduleItemId);
        #endregion
    }
}
