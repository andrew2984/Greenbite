using Bridge.Models.Scheduler;
using Bridge.Models;
using Bridge.Repositories.Contracts;
using Bridge.Models.UI;
using AutoMapper;

namespace Bridge.ViewModels
{
    public class WorkloadViewModel : ViewModelBase
    {
        public IWorkloadRepository workloadRepo { get; set; }
        public ISchedulerRepository scheduleRepo { get; set; }
        public IDepartmentRepository depRepo { get; set; }
        public List<int?> UsedTENumbers { get; set; }
        public List<WorkloadItem> AllWorkloadItems { get; set; }
        public List<WorkloadItem> WorkloadItems { get; set; }
        public List<WorkloadItem> ShownWorkloadItems { get; set; }
        public List<ScheduleItem> ScheduleItems { get; set; }
        public DateTime? SelectedDate { get; set; } = DateTime.Now;
        public List<Department> Departments { get; set; }
        public bool ShouldAutoUpdate { get; set; } = true;

        public WorkloadViewModel(IWorkloadRepository workloadRepo,
            ISchedulerRepository scheduleRepo,
            IDepartmentRepository depRepo,
            IMapper mapper) : base(mapper)
        {
            this.workloadRepo = workloadRepo;
            this.scheduleRepo = scheduleRepo;
            this.depRepo = depRepo;
        }

        public async Task<List<WorkloadItem>> PopulateWorkloadItems()
        {
            var now = DateTime.Now;
            var scheduleItems = await PopulateScheduleItems(now.AddYears(-1));
            var usedTEs = scheduleItems.Select(x => x.TENumber);
            UsedTENumbers = usedTEs.ToList();
            var workloadItems = await workloadRepo.GetWorkloadItems();
            workloadItems = workloadItems
                .Where(x => x.Location != null && (x.DepartmentNumber != "800" && x.DepartmentNumber != "801"))
                .Where(x => x.CalibrationType != null && x.CalibrationType.Contains("Class 1"))
                .ToList();

            AllWorkloadItems = workloadItems;

            return workloadItems
                .Where(x => !usedTEs.Contains(x.TENumber))
                .ToList();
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

            if (ShouldAutoUpdate)
                ShownWorkloadItems = WorkloadItems;

            Departments = await depRepo.GetAllDepartments();
        }
    }
}
