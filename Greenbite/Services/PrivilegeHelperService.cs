using Bridge.Models;
using Bridge.Repositories.Contracts;

namespace Bridge.Services
{
    public class PrivilegeHelperService
    {
        private IPrivilegeRepository privilegeRepository;
        private List<Privilege> _privileges;
        private Task _initialising;

        public PrivilegeHelperService(IPrivilegeRepository privilegeRepository)
        {
            this.privilegeRepository = privilegeRepository;
            _initialising = Initialise();
        }

        public async Task<List<Privilege>> GetAllPrivileges()
        {
            await _initialising;
            return _privileges;
        }

        public async Task<string> GetPrivilegeName(int id)
        {
            await _initialising;
            return _privileges.FirstOrDefault(x => x.PrivilegeId == id)?.PrivilegeName ?? "Privilege Not Found";
        }

        private async Task Initialise()
        {
            _privileges = await privilegeRepository.GetAllPrivileges();
        }
    }
}
