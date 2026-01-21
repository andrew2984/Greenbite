using Bridge.Models;
using Bridge.Models.Scheduler;
using Insight.Database;

namespace Bridge.InsightData
{
    public interface ITestHouseData
    {
        #region Create
        [Sql("TestHouse_Create")]
        Task<TestHouse> CreateTestHouse(TestHouse testHouse);
        #endregion

        #region Read
        [Sql("TestHouse_Read_All")]
        [Recordset(typeof(TestHouse), typeof(TestHouseContact), IsParentAndChild = true, Id = "TestHouseId")]
        Task<List<TestHouse>> GetAllTestHouses();
        #endregion

        #region Update
        [Sql("TestHouse_Update")]
        Task<TestHouse> UpdateTestHouse(TestHouse testHouse);
        #endregion

        #region Delete
        [Sql("TestHouse_Delete")]
        Task<TestHouse> DeleteTestHouse(int testHouseId);
        #endregion
    }
}
