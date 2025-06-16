using Bridge.Models;
using Bridge.Models.Scheduler;
using Bridge.Models.UI;
using Insight.Database;

namespace Bridge.InsightData
{
    public interface IWorkloadData
    {
        #region Create
        [Sql("Workload_Create")]
        Task<WorkloadItem> CreateWorkloadItem(WorkloadItem workloadItem);
        #endregion

        #region Read
        [Sql("Workload_Read_All")]
        Task<List<WorkloadItem>> GetAllWorkloadItems();
        #endregion

        #region Update
        [Sql("Workload_Update")]
        Task<WorkloadItem> UpdateWorkloadItem(WorkloadItem workloadItem);
        #endregion

        #region Delete
        [Sql("WorkloadItem_Delete")]
        Task<WorkloadItem> DeleteWorkloadItem(int workloadItemId);
        #endregion
    }
}
