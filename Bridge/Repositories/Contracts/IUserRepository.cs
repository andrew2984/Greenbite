using Bridge.Models;

namespace Bridge.Repositories.Contracts
{
    public interface IUserRepository
    {
        public Task<List<User>> GetAllUsers();
    }
}
