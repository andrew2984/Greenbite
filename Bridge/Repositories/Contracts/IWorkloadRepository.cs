using Bridge.Models.Scheduler;
using Bridge.Models;

namespace Bridge.Repositories.Contracts
{
    public interface IWorkloadRepository
    {
        public Task CreateWorkloadItem(WorkloadItem workloadItem);
        public Task UpdateWorkloadItem(WorkloadItem workloadItem);
        public Task<List<WorkloadItem>> GetWorkloadItems();
        public Task DeleteWorkloadItem(int workloadItemId);
    }
}
