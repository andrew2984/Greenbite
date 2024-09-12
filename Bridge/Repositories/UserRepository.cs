using Bridge.InsightData;
using Bridge.Models;
using Bridge.Repositories.Contracts;

namespace Bridge.Repositories
{
    public class UserRepository(IUserData data) : IUserRepository
    {
        public async Task<List<User>> GetAllUsers() => await data.GetAllUsers();
    }
}
