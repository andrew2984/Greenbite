using Bridge.InsightData;
using Bridge.Models;
using Bridge.Repositories.Contracts;
using static System.Runtime.InteropServices.JavaScript.JSType;

namespace Bridge.Repositories
{
    public class TestHouseRepository(ITestHouseData data) : ITestHouseRepository
    {
        public async Task CreateTestHouse(TestHouse testHouse) => await data.CreateTestHouse(testHouse);

        public async Task DeleteTestHouse(int id) => await data.DeleteTestHouse(id);

        public async Task<List<TestHouse>> GetAllTestHouses() => await data.GetAllTestHouses();

        public async Task UpdateTestHouse(TestHouse testHouse) => await data.UpdateTestHouse(testHouse);
    }
}
