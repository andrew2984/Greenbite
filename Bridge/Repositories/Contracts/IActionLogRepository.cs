using Bridge.Models;

namespace Bridge.Repositories.Contracts
{
    public interface IActionLogRepository
    {
        public Task CreateActionLog(ActionLog actionLog);
        public Task<bool> CheckActionLog(ActionLog actionLog);
    }
}
