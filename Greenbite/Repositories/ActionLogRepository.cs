using Bridge.InsightData;
using Bridge.Models;
using Bridge.Repositories.Contracts;

namespace Bridge.Repositories
{
    public class ActionLogRepository(IActionLogData data) : IActionLogRepository
    {
        public async Task CreateActionLog(ActionLog actionLog)
        {
            await data.CreateActionLog(actionLog);
        }

        public async Task CreateActionLogs(List<ActionLog> actionLogs)
        {
            await data.CreateActionLogs(actionLogs);
        }

        public async Task<bool> CheckActionLog(ActionLog actionLog)
        {
            return await data.CheckActionLog(actionLog);
        }

        public async Task<bool> CheckActionLogs(List<ActionLog> actionLogs)
        {
            return await data.CheckActionLogs(actionLogs);
        }
    }
}
