using Bridge.Models.Scheduler;
using Bridge.Models;
using Bridge.Repositories.Contracts;
using Bridge.Models.UI;

namespace Bridge.ViewModels
{
    public class WorkloadViewModel : ViewModelBase
    {
        public IWorkloadRepository workloadRepo { get; set; }
        public ISchedulerRepository scheduleRepo { get; set; }
        public List<WorkloadItem> WorkloadItems { get; set; }
        public List<WorkloadItem> ShownWorkloadItems { get; set; }
        public List<ScheduleItem> ScheduleItems { get; set; }
        public DateTime? SelectedDate { get; set; } = DateTime.Now;

        public WorkloadViewModel(IWorkloadRepository workloadRepo, ISchedulerRepository scheduleRepo)
        {
            this.workloadRepo = workloadRepo;
            this.scheduleRepo = scheduleRepo;
        }

        public async Task<List<WorkloadItem>> PopulateWorkloadItems()
        {
            return await workloadRepo.GetWorkloadItems();
        }

        public async Task<List<ScheduleItem>> PopulateScheduleItems(DateTime date)
        {
            return await scheduleRepo.GetScheduleItemsAfterDate(date);
        }
        
        public async Task PopulateProperties()
        {
            WorkloadItems = await PopulateWorkloadItems();
            ScheduleItems = await PopulateScheduleItems(DateTime.Now.AddYears(-5));

            ScheduleItems = ScheduleItems
                .OrderBy(x => x.StartDate)
                .ToList();

            ShownWorkloadItems = WorkloadItems;
        }
    }
}
