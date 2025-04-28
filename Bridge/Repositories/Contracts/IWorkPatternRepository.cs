using Bridge.Models;

namespace Bridge.Repositories.Contracts
{
    public interface IWorkPatternRepository
    {
        public Task CreateWorkPattern(WorkPattern workPattern);
        public Task<List<WorkPattern>> GetAllWorkPatterns();
    }
}
