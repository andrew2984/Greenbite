using Bridge.Models;
using Bridge.Repositories.Contracts;
using Bridge.Services;

namespace Bridge.Repositories
{
    public class RepositoryBase
    {
        protected AuthorisationService authService;
        protected UndoService undoService;
        IActionLogRepository actionLogRepo;

        public RepositoryBase(AuthorisationService authService, IActionLogRepository actionLogRepo, UndoService undoService)
        {
            this.authService = authService;
            this.actionLogRepo = actionLogRepo;
            this.undoService = undoService;
        }

        public async Task CreateActionLog(ActionLog actionLog)
        {
            await actionLogRepo.CreateActionLog(actionLog);
        }
    }
}
