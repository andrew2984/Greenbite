using Bridge.InsightData;
using Bridge.Models;
using Bridge.Repositories.Contracts;

namespace Bridge.Repositories
{
    public class UserRepository(IUserData data) : IUserRepository
    {
        public async Task<User> CreateUser(User user) => await data.CreateUser(user);
        public async Task<User> UpdateUser(User user) => await data.UpdateUser(user);
        public async Task<List<User>> GetAllUsers() => await data.GetAllUsers();
        public async Task<List<User>> GetAllUsersWithRoles() => await data.GetAllUsersWithRoles();
        public async Task<User> GetUserByUsername(string username) => await data.GetUserByUsername(username);
        public async Task<List<User>> GetUsersByPrivilege(int privilegeId) => await data.GetUsersByPrivilege(privilegeId);
        public async Task<User> DeleteUser(int id) => await data.DeleteUser(id);
    }
}
