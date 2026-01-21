using Bridge.InsightData;
using Bridge.Models.Scheduler;
using Bridge.Models;
using Bridge.Repositories.Contracts;
using Insight.Database;
using Microsoft.Data.SqlClient;
using Microsoft.VisualBasic;

namespace Bridge.Repositories
{
    public class WorkloadRepository(IWorkloadData data) : IWorkloadRepository
    {
        public Task CreateWorkloadItem(WorkloadItem workloadItem) => data.CreateWorkloadItem(workloadItem);

        public Task<List<WorkloadItem>> GetWorkloadItems() => data.GetAllWorkloadItems();

        public Task<TestEquipmentDetailed> GetTestEquipmentDetails(int teNumber) => data.GetTestEquipmentDetails(teNumber);

        public Task<List<CalibrationType>> GetCalibrationTypes() => data.GetCalibrationTypes(); 

        public Task<List<CalibrationProcedure>> GetCalibrationProcedures() => data.GetCalibrationProcedures();

        public Task UpdateWorkloadItem(WorkloadItem workloadItem) => data.UpdateWorkloadItem(workloadItem);
        
        public Task UpdateTestEquipmentDetails(TestEquipmentDetailedUpdate update, string username) => data.UpdateTestEquipmentDetails(update, username);

        public Task DeleteWorkloadItem(int workloadItemId) => data.DeleteWorkloadItem(workloadItemId);

    }
}
