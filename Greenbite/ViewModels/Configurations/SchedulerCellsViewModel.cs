using Bridge.Models;
using Bridge.Models.Scheduler;
using Bridge.Models.Static;
using Bridge.Repositories.Contracts;

namespace Bridge.ViewModels.Configurations
{
    public class SchedulerCellsViewModel
    {
        public string SelectedSchedulerCellDisplayMode { get; set; } = SchedulerCellDisplayModeStatic.DisplayModeList.First();

        ICustomScheduleCellRepository repo;
        ISchedulerRepository schedulerRepo;

        public SchedulerCellsViewModel(ICustomScheduleCellRepository repo, ISchedulerRepository schedulerRepo)
        {
            this.repo = repo;
            this.schedulerRepo = schedulerRepo;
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

        public async Task<SchedulerUserCellMode?> GetSchedulerUserCellMode(int userId)
        {
            return await schedulerRepo.GetSchedulerUserCellModeByUserId(userId);
        }

        public async Task UpsertSchedulerUserCellMode(SchedulerUserCellMode request)
        {
            await schedulerRepo.UpsertSchedulerUserCellModeByUserId(request);
        }
    }
}
