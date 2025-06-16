using Bridge.InsightData;
using Bridge.Models;
using Bridge.Repositories.Contracts;

namespace Bridge.Repositories
{
    public class WorkPatternRepository(IWorkPatternData workPatternData) : IWorkPatternRepository
    {
        public async Task CreateWorkPattern(WorkPattern workPattern) => await workPatternData.CreateWorkPattern(workPattern);
        public async Task<List<WorkPattern>> GetAllWorkPatterns() => await workPatternData.GetAllWorkPatterns();
        public async Task UpdateWorkPattern(WorkPattern workPattern) => await workPatternData.UpdateWorkPattern(workPattern);

        public async Task DeleteOvertimeOnUserDate(int userId, DateTime date) => await workPatternData.DeleteOvertimeOnUserDate(userId, date);
        public async Task DeleteOvertimeOnUserAfterDate(int userId, DateTime date) => await workPatternData.DeleteOvertimeOnUserAfterDate(userId, date);
    }
}
