using Bridge.Models;

namespace Bridge.Repositories.Contracts
{
    public interface IWorkPatternRepository
    {
        public Task CreateWorkPattern(WorkPattern workPattern);
        public Task<List<WorkPattern>> GetAllWorkPatterns();
        public Task UpdateWorkPattern(WorkPattern workPattern);
        public Task DeleteOvertimeOnUserDate(int userId, DateTime date);
        public Task DeleteOvertimeOnUserAfterDate(int userId, DateTime date);
    }
}
