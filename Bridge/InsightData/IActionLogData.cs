using Bridge.Models;
using Insight.Database;

namespace Bridge.InsightData
{
    public interface IActionLogData
    {
        #region Create
        [Sql("ActionLog_Create")]
        Task<ActionLog> CreateActionLog(ActionLog request);
        [Sql("ActionLog_Create_Multiple")]
        Task<List<ActionLog>> CreateActionLogs(List<ActionLog> request);
        #endregion

        #region Read
        [Sql("ActionLog_CheckLastActionOnObject")]
        Task<bool> CheckActionLog(ActionLog request);

        [Sql("ActionLog_CheckLastActionOnMultipleObjects")]
        Task<bool> CheckActionLogs(List<ActionLog> request);
        #endregion

        #region Update
        #endregion

        #region Delete
        #endregion
    }
}
