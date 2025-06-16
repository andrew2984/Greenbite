using Bridge.InsightData;
using Bridge.Models;
using Bridge.Models.Scheduler;
using Bridge.Repositories.Contracts;

namespace Bridge.Repositories
{
    public class CustomScheduleCellRepository(ICustomScheduleCellData customScheduleCellData) : ICustomScheduleCellRepository
    {
        public async Task CreateCustomScheduleCell(CustomScheduleCell customScheduleCell) => await customScheduleCellData.CreateCustomScheduleCell(customScheduleCell);
        public async Task<List<CustomScheduleCell>> GetAllCustomScheduleCells() => await customScheduleCellData.GetAllCustomScheduleCells();
        public async Task UpdateCustomScheduleCell(CustomScheduleCell customScheduleCell) => await customScheduleCellData.UpdateCustomScheduleCell(customScheduleCell);
        public async Task DeleteCustomScheduleCell(int customScheduleCellId) => await customScheduleCellData.DeleteCustomScheduleCell(customScheduleCellId);
    }
}
