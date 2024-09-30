using Bridge.Models;
using Bridge.Models.Scheduler;
using Insight.Database;

namespace Bridge.InsightData
{
    public interface ISchedulerData
    {
        #region Create
        [Sql("ScheduleItem_Create")]
        Task<int> CreateScheduleItem(ScheduleItem request);
        #endregion

        #region Read
        [Sql("ScheduleItem_Read_ByStartDate")]
        [Recordset(typeof(ScheduleItem), typeof(TestEquipment), typeof(User))]
        Task<List<ScheduleItem>> GetScheduleItemsByStartDate(DateTime? startDate);

        [Sql("ScheduleItem_Read_StartedItems")]
        [Recordset(typeof(ScheduleItem), typeof(TestEquipment), typeof(User))]
        Task<List<ScheduleItem>> GetScheduleItemsStarted();
        #endregion

        #region Update
        [Sql("ScheduleItem_Update")]
        Task<int> UpdateScheduleItem(ScheduleItem request);

        [Sql("ScheduleItem_Update_ItemDroppedOnUser")]
        Task<int> UpdateScheduleItemDropped(int scheduleItemId, int? userId, float? startHour, DateTime? startDate);

        [Sql("ScheduleItem_Update_EstimatedDuration")]
        Task<int> UpdateScheduleItemDuration(int scheduleItemId, float estimatedDuration);

        [Sql("ScheduleItem_Update_RunDate")]
        Task<int> UpdateScheduleItemRunDate(int scheduleItemId, DateTime runDate);

        [Sql("ScheduleItem_Update_CompletionDate")]
        Task<int> UpdateScheduleItemCompletionDate(int scheduleItemId, DateTime completionDate);

        [Sql("ScheduleItem_Update_IsSubcontract")]
        Task<int> UpdateScheduleItemIsSubcontract(int scheduleItemId, bool isSubcontract);
        #endregion
    }
}
