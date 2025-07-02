using Bridge.Models;
using Insight.Database;

namespace Bridge.InsightData
{
    public interface IActionLogData
    {
        #region Create
        [Sql("ActionLog_Create")]
        Task<ActionLog> CreateActionLog(ActionLog request);
        #endregion

        #region Read
        [Sql("ActionLog_CheckLastActionOnObject")]
        Task<bool> CheckActionLog(ActionLog request);
        #endregion

        #region Update
        #endregion

        #region Delete
        #endregion
    }
}
