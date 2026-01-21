using Bridge.Models;
using Bridge.Repositories.Contracts;
using HtmlAgilityPack;

namespace Bridge.Services
{
    public class UndoService
    {
        public List<ActionLog> CheckUndoableList { get; set; } = new();
        public List<Func<Task>> UndoList { get; set; } = new();
        public Action? UndoListChanged { get; set; }
        public EventHandler? UndoClicked;
        private IAuthorisationService authService { get; set; }
        private IActionLogRepository actionLogRepo { get; set; }

        public UndoService(IAuthorisationService authService, IActionLogRepository actionLogRepo)
        {
            this.authService = authService;
            this.actionLogRepo = actionLogRepo;
        }

        public void UpdateUndoLists(ActionLog checkUndo, Func<Task> undoFunc)
        {
            CheckUndoableList = new() { checkUndo };
            UndoList = new() { undoFunc };

            UndoListChanged?.Invoke();
        }

        public void UpdateUndoLists(List<ActionLog> checkUndoList, Func<Task> undoFunc)
        {
            CheckUndoableList = checkUndoList;
            UndoList = new() { undoFunc };

            UndoListChanged?.Invoke();
        }

        public void UpdateUndoLists(List<ActionLog> checkUndoList, List<Func<Task>> undoList)
        {
            CheckUndoableList = checkUndoList;
            UndoList = undoList;

            UndoListChanged?.Invoke();
        }

        public void ClearUndoLists()
        {
            CheckUndoableList.Clear();
            UndoList.Clear();

            UndoListChanged?.Invoke();
        }

        public async Task<bool> ApplyUndo()
        {
            bool shouldUndo = false;
            if (CheckUndoableList.Count == 1)
            {
                shouldUndo = await actionLogRepo.CheckActionLog(CheckUndoableList.First());
                await UndoList.First().Invoke();
            }
            else
            {
                shouldUndo = await actionLogRepo.CheckActionLogs(CheckUndoableList);
                UndoList.ForEach(async x => await x.Invoke());
            }

            ClearUndoLists();

            return shouldUndo;
        }
    }
}
