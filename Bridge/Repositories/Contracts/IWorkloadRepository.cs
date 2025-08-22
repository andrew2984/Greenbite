using Bridge.Models.Scheduler;
using Bridge.Models;

namespace Bridge.Repositories.Contracts
{
    public interface IWorkloadRepository
    {
        public Task CreateWorkloadItem(WorkloadItem workloadItem);
        public Task UpdateWorkloadItem(WorkloadItem workloadItem);
        public Task UpdateTestEquipmentDetails(TestEquipmentDetailedUpdate update, string username);
        public Task<List<WorkloadItem>> GetWorkloadItems();
        public Task<TestEquipmentDetailed> GetTestEquipmentDetails(int teNumber);
        public Task<List<CalibrationType>> GetCalibrationTypes();
        public Task<List<CalibrationProcedure>> GetCalibrationProcedures();
        public Task DeleteWorkloadItem(int workloadItemId);
    }
}
