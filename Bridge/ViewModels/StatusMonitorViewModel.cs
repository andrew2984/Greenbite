using Bridge.Models.Scheduler;
using Bridge.Models;
using Bridge.Repositories.Contracts;

namespace Bridge.ViewModels
{
    public class StatusMonitorViewModel
    {
        public List<ScheduleItem> ScheduleItems { get; set; } = new();
        public ISchedulerRepository schedulerRepo { get; set; }

        public StatusMonitorViewModel(ISchedulerRepository schedulerRepo)
        {
            this.schedulerRepo = schedulerRepo;
        }

        public async Task PopulateSchedules()
        {
            ScheduleItems = await schedulerRepo.GetScheduleItemsStarted();
        }
    }
}
