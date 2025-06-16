using Bridge.Models;

namespace Bridge.Repositories.Contracts
{
    public interface ITestHouseRepository
    {
        public Task CreateTestHouse(TestHouse testHouse);
        public Task<List<TestHouse>> GetAllTestHouses();
        public Task UpdateTestHouse(TestHouse testHouse);
        public Task DeleteTestHouse(int id);
    }
}
