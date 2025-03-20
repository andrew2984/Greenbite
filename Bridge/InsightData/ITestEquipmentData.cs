using Bridge.Models;
using Bridge.Models.Scheduler;
using Insight.Database;

namespace Bridge.InsightData
{
    public interface ITestEquipmentData
    {
        #region Create
        [Sql("Department_Create")]
        Task<int> CreateDepartment(Department request);
        #endregion

        #region Read
        [Sql("Department_Read_All")]
        Task<List<Department>> GetAllDepartments();
        #endregion

        #region Update
        [Sql("Department_Update")]
        Task<List<Department>> UpdateDepartment(Department department);
        #endregion

        #region Delete
        [Sql("Department_Delete")]
        Task DeleteDepartment(int departmentId);
        #endregion
    }
}
