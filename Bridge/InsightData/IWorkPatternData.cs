using Bridge.Models;
using Bridge.Models.Scheduler;
using Insight.Database;

namespace Bridge.InsightData
{
    public interface IWorkPatternData
    {
        #region Create
        [Sql("WorkPattern_Create")]
        Task<int> CreateWorkPattern(WorkPattern request);
        #endregion

        #region Read
        [Sql("WorkPattern_Read_All")]
        Task<List<WorkPattern>> GetAllWorkPatterns();
        #endregion

        #region Update
        [Sql("WorkPattern_Update")]
        Task<int> UpdateWorkPattern(WorkPattern request);
        #endregion

        #region Delete
        [Sql("WorkPattern_Delete_OvertimeOnUserDate")]
        Task<List<WorkPattern>> DeleteOvertimeOnUserDate(int userId, DateTime date);

        [Sql("WorkPattern_Delete_OvertimeOnUserAfterDate")]
        Task<List<WorkPattern>> DeleteOvertimeOnUserAfterDate(int userId, DateTime date);
        #endregion
    }
}
