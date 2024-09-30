using Bridge.Models;

namespace Bridge.Repositories.Contracts
{
    public interface IUserRepository
    {
        public Task<User> CreateUser(User user);
        public Task<List<User>> GetAllUsers();
        public Task<List<UserWithRole>> GetAllUsersWithRoles();
        public Task<User> GetUserByUsername(string username);
        public Task<User> UpdateUser(User user);
        public Task<User> DeleteUser(int id);
    }
}
