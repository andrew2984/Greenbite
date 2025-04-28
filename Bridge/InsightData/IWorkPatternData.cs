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
        
        #endregion

        #region Delete
        
        #endregion
    }
}
