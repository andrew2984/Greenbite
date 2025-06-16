using Bridge.Models;
using Bridge.Models.Scheduler;

namespace Bridge.Repositories.Contracts
{
    public interface ICustomScheduleCellRepository
    {
        public Task CreateCustomScheduleCell(CustomScheduleCell customScheduleCell);
        public Task<List<CustomScheduleCell>> GetAllCustomScheduleCells();
        public Task UpdateCustomScheduleCell(CustomScheduleCell customScheduleCell);
        public Task DeleteCustomScheduleCell(int customScheduleCellId);
    }
}
