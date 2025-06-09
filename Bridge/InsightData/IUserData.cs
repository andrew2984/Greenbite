using Bridge.Models;
using Bridge.Models.Scheduler;
using Insight.Database;

namespace Bridge.InsightData
{
    public interface IUserData
    {
        #region Create
        [Sql("User_Create")]
        Task<User> CreateUser(User user);
        #endregion

        #region Read
        [Sql("User_Read_All")]
        [Recordset(typeof(User), typeof(Privilege), IsParentAndChild = true)]
        Task<List<User>> GetAllUsers();

        [Sql("User_Read_ByUsername")]
        [Recordset(1, typeof(Privilege), IsChild = true)]
        Task<User> GetUserByUsername(string username);

        [Sql("User_Read_ByPrivilege")]
        [Recordset(typeof(User), typeof(Privilege), IsParentAndChild = true)]
        Task<List<User>> GetUsersByPrivilege(int priviledgeId);
        #endregion

        #region Update
        [Sql("User_Update")]
        Task<User> UpdateUser(User user);
        #endregion

        #region Delete
        [Sql("User_Delete")]
        Task<User> DeleteUser(int userId);
        #endregion
    }
}
