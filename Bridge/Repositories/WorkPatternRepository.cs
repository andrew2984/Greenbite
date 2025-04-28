using Bridge.InsightData;
using Bridge.Models;
using Bridge.Repositories.Contracts;

namespace Bridge.Repositories
{
    public class WorkPatternRepository(IWorkPatternData workPatternData) : IWorkPatternRepository
    {
        public async Task CreateWorkPattern(WorkPattern workPattern) => await workPatternData.CreateWorkPattern(workPattern);
        public async Task<List<WorkPattern>> GetAllWorkPatterns() => await workPatternData.GetAllWorkPatterns();
    }
}
