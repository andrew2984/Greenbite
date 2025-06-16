using Bridge.InsightData;
using Bridge.Models.Scheduler;
using Bridge.Models;
using Bridge.Repositories.Contracts;
using Insight.Database;
using Microsoft.Data.SqlClient;
using Microsoft.VisualBasic;

namespace Bridge.Repositories
{
    public class LoggerRepository(ILoggerData data) : ILoggerRepository
    {
        public Task CreateLoggerItem(LoggerItem workloadItem) => data.CreateLoggerItem(workloadItem);
        public Task CreateLoggerDiaryItem(LoggerDiaryItem workloadItem) => data.CreateLoggerDiaryItem(workloadItem);

        public Task<List<LoggerItem>> GetLoggerItems() => data.GetAllLoggerItems();
        public Task<List<LoggerDiaryItem>> GetLoggerDiaryItems() => data.GetAllLoggerDiaryItems();

        public Task ApproveLoggerItem(int workloadItemId, DateTime date) => data.ApproveLoggerItem(workloadItemId, date);

        public Task DeleteLoggerItem(int workloadItemId) => data.DeleteLoggerDiaryItem(workloadItemId);
    }
}
