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

        [Sql("TEDb_TestEquipment_Read_ByTENumber")]
        Task<TestEquipmentDetailed> GetTestEquipmentDetails(int teNumber);

        [Sql("TEDb_CalibrationProcedures_Read_All")]
        Task<List<CalibrationProcedure>> GetCalibrationProcedures();

        [Sql("TEDb_CalibrationTypes_Read_All")]
        Task<List<CalibrationType>> GetCalibrationTypes();
        #endregion

        #region Update
        [Sql("Workload_Update")]
        Task<WorkloadItem> UpdateWorkloadItem(WorkloadItem workloadItem);

        [Sql("TEDb_TestEquipment_Update")]
        Task<WorkloadItem> UpdateTestEquipmentDetails(TestEquipmentDetailedUpdate update, string username);
        #endregion

        #region Delete
        [Sql("WorkloadItem_Delete")]
        Task<WorkloadItem> DeleteWorkloadItem(int workloadItemId);
        #endregion
    }
}
