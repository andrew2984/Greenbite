using Bridge.Models;

namespace Bridge.Repositories.Contracts
{
    public interface IPrivilegeRepository
    {
        public Task<List<Privilege>> GetAllPrivileges();
    }
}
