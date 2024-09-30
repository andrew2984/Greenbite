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
        Task<List<User>> GetAllUsers();
        
        [Sql("UserRole_Read_All")]
        [Recordset(typeof(UserWithRole), typeof(User), typeof(Role))]
        Task<List<UserWithRole>> GetAllUsersWithRoles();

        [Sql("User_Read_ByUsername")]
        Task<User> GetUserByUsername(string username);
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
