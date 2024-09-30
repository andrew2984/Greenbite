using Bridge.InsightData;
using Bridge.Models;
using Bridge.Repositories.Contracts;

namespace Bridge.ViewModels.Configurations
{
    public class UsersViewModel
    {
        IUserRepository repo;

        public UsersViewModel(IUserRepository repo)
        {
            this.repo = repo;
        }

        public async Task<List<UserWithRole>> GetAllUsersWithRoles()
        {
            return (await repo.GetAllUsersWithRoles())
                .OrderBy(x => x.Role.RoleId)
                .ThenBy(x => x.User.Username)
                .ToList();
        }

        public async Task UpdateUser(User user)
        {
            await repo.UpdateUser(user);
        }

        public async Task AddUser(User user)
        {
            await repo.CreateUser(user);
        }

        public async Task DeleteUser(int userId)
        {
            await repo.DeleteUser(userId);
        }
    }
}
