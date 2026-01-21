using Bridge.Models;
using Bridge.Models.Scheduler;
using Insight.Database;

namespace Bridge.InsightData
{
    public interface IPrivilegeData
    {
        #region Create
        
        #endregion

        #region Read
        [Sql("Privilege_Read_All")]
        Task<List<Privilege>> GetAllPrivileges();
        #endregion

        #region Update
        
        #endregion

        #region Delete
        
        #endregion
    }
}
