using Bridge.Models.Scheduler;
using Bridge.Models;

namespace Bridge.Repositories.Contracts
{
    public interface ILoggerRepository
    {
        public Task CreateLoggerItem(LoggerItem workloadItem);
        public Task CreateLoggerDiaryItem(LoggerDiaryItem workloadItem);
        public Task ApproveLoggerItem(int workloadItemId, DateTime date);
        public Task<List<LoggerItem>> GetLoggerItems();
        public Task<List<LoggerDiaryItem>> GetLoggerDiaryItems();
        public Task DeleteLoggerItem(int workloadItemId);
    }
}
