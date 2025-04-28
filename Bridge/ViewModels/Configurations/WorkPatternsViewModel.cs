using Bridge.Models;
using Bridge.Repositories.Contracts;

namespace Bridge.ViewModels.Configurations
{
    public class WorkPatternsViewModel : ViewModelBase
    {
        private IWorkPatternRepository workRepo;
        private IUserRepository userRepo;


        public WorkPatternsViewModel(IWorkPatternRepository workRepo, IUserRepository userRepo) 
        {
            this.workRepo = workRepo;
            this.userRepo = userRepo;
        }

        public async Task<List<User>> GetUsers()
        {
            return await userRepo.GetAllUsers();
        }

        public async Task<List<WorkPattern>> GetWorkPatterns()
        {
            return await workRepo.GetAllWorkPatterns();
        }

        public async Task CreateWorkPattern(WorkPattern workPattern)
        {
            await workRepo.CreateWorkPattern(workPattern);
        }
    }
}
