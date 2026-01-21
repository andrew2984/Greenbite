using Bridge.Models;
using Bridge.Models.Scheduler;
using Insight.Database;

namespace Bridge.InsightData
{
    public interface ITestEquipmentData
    {
        #region Create
        
        #endregion

        #region Read
        [Sql("Department_Read_All")]
        Task<List<Department>> GetAllDepartments();
        #endregion

        #region Update
        
        #endregion

        #region Delete
        
        #endregion
    }
}
