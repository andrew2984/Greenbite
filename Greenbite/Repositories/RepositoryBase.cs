using Bridge.Models;
using Bridge.Repositories.Contracts;
using Bridge.Services;

namespace Bridge.Repositories
{
    public class RepositoryBase
    {
        protected IAuthorisationService authService;
        protected UndoService undoService;
        protected JsonSerialiseService jsonSerialiseService;
        IActionLogRepository actionLogRepo;

        public RepositoryBase(IAuthorisationService authService,
            IActionLogRepository actionLogRepo,
            UndoService undoService,
            JsonSerialiseService jsonSerialiseService)
        {
            this.authService = authService;
            this.actionLogRepo = actionLogRepo;
            this.undoService = undoService;
            this.jsonSerialiseService = jsonSerialiseService;
        }

        public async Task CreateActionLog(ActionLog actionLog)
        {
            await actionLogRepo.CreateActionLog(actionLog);
        }

        public async Task CreateActionLogs(List<ActionLog> actionLogs)
        {
            await actionLogRepo.CreateActionLogs(actionLogs);
        }
    }
}
