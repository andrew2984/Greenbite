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

        public Task UpdateWorkloadItem(WorkloadItem workloadItem) => data.UpdateWorkloadItem(workloadItem);

        public Task DeleteWorkloadItem(int workloadItemId) => data.DeleteWorkloadItem(workloadItemId);
    }
}
