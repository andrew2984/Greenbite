using Bridge.Models;
using Bridge.Models.Logger;
using Bridge.Models.Scheduler;
using Bridge.Models.UI;
using Insight.Database;

namespace Bridge.InsightData
{
    public interface ILoggerData
    {
        #region Create
        [Sql("Logger_Create")]
        Task<LoggerItem> CreateLoggerItem(LoggerItem loggerItem);

        [Sql("LoggerDiaryItem_Create")]
        Task<LoggerDiaryItem> CreateLoggerDiaryItem(LoggerDiaryItem loggerDiaryItem);
        #endregion

        #region Read
        [Sql("Logger_Read_All")]
        [Recordset(typeof(LoggerItem), typeof(TestEquipment), typeof(ScheduleItem), typeof(User))]
        Task<List<LoggerItem>> GetAllLoggerItems();

        [Sql("LoggerDiaryItem_Read_All")]
        [Recordset(typeof(LoggerDiaryItem), typeof(LoggerDiaryLineItem), typeof(LoggerCorrectionFileLine), typeof(TestEquipment))]
        Task<List<LoggerDiaryItem>> GetAllLoggerDiaryItems();
        #endregion

        #region Update
        [Sql("Logger_Approve")]
        Task<LoggerItem> ApproveLoggerItem(int loggerItemId, DateTime date);
        #endregion

        #region Delete
        [Sql("LoggerDiaryItem_Delete")]
        Task<LoggerItem> DeleteLoggerdiaryItem(int loggerDiaryItemId);

        #endregion
    }
}