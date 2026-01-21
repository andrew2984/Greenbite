using Bridge.Models;
using Bridge.Repositories.Contracts;

namespace Bridge.ViewModels.Configurations
{
    public class ManufacturersViewModel
    {
        ITestHouseRepository repo;

        public ManufacturersViewModel(ITestHouseRepository repo)
        {
            this.repo = repo;
        }

        public async Task<List<TestHouse>> GetTestHouses()
        {
            return await repo.GetAllTestHouses();
        }

        public async Task UpdateTestHouse(TestHouse testHouse)
        {
            await repo.UpdateTestHouse(testHouse);
        }

        public async Task AddTestHouse(TestHouse testHouse)
        {
            await repo.CreateTestHouse(testHouse);
        }

        public async Task DeleteTestHouse(int id)
        {
            await repo.DeleteTestHouse(id);
        }
    }
}
