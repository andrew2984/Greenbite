using Bridge.InsightData;
using Bridge.Models;
using Bridge.Repositories.Contracts;

namespace Bridge.Repositories
{
    public class PrivilegeRepository(IPrivilegeData data) : IPrivilegeRepository
    {
        public async Task<List<Privilege>> GetAllPrivileges() => await data.GetAllPrivileges();
    }
}
