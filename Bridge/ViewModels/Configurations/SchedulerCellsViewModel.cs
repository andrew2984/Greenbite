using Bridge.Models;
using Bridge.Models.Scheduler;
using Bridge.Repositories.Contracts;

namespace Bridge.ViewModels.Configurations
{
    public class SchedulerCellsViewModel
    {
        ICustomScheduleCellRepository repo;

        public SchedulerCellsViewModel(ICustomScheduleCellRepository repo)
        {
            this.repo = repo;
        }

        public async Task<List<CustomScheduleCell>> GetCustomScheduleCells()
        {
            return await repo.GetAllCustomScheduleCells();
        }

        public async Task UpdateCustomScheduleCell(CustomScheduleCell customScheduleCell)
        {
            await repo.UpdateCustomScheduleCell(customScheduleCell);
        }

        public async Task AddCustomScheduleCell(CustomScheduleCell customScheduleCell)
        {
            await repo.CreateCustomScheduleCell(customScheduleCell);
        }

        public async Task DeleteCustomScheduleCell(int customScheduleCellId)
        {
            await repo.DeleteCustomScheduleCell(customScheduleCellId);
        }
    }
}
