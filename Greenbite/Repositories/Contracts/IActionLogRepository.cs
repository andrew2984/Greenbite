using Bridge.Models;

namespace Bridge.Repositories.Contracts
{
    public interface IActionLogRepository
    {
        public Task CreateActionLog(ActionLog actionLog);
        public Task CreateActionLogs(List<ActionLog> actionLogs);
        public Task<bool> CheckActionLog(ActionLog actionLog);
        public Task<bool> CheckActionLogs(List<ActionLog> actionLog);
    }
}
