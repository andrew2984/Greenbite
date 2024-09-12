using Bridge.Models;
using Bridge.Models.Scheduler;
using Insight.Database;

namespace Bridge.InsightData
{
    public interface IUserData
    {
        #region Read
        [Sql("User_Read_All")]
        Task<List<User>> GetAllUsers();
        #endregion
    }
}
