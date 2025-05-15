using Bridge.InsightData;
using Bridge.Models;
using Bridge.Repositories.Contracts;
using Bridge.Services;

namespace Bridge.ViewModels.Configurations
{
    public class UsersViewModel
    {
        IUserRepository repo;
        PrivilegeHelperService privilegeHelper;

        public UsersViewModel(IUserRepository repo, PrivilegeHelperService privilegeHelper)
        {
            this.repo = repo;
            this.privilegeHelper = privilegeHelper;
        }

        public async Task<List<User>> GetAllUsersWithRoles()
        {
            var result = await repo.GetAllUsersWithRoles();
            return result
                .OrderBy(x => x.Role.RoleId)
                .ThenBy(x => x.Username)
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

        public async Task<List<Privilege>> GetAllPrivileges()
        {
            return await privilegeHelper.GetAllPrivileges();
        }
    }
}
