using Bridge.Exceptions;
using Bridge.Models;
using Bridge.Models.Scheduler;
using Bridge.Models.Static;
using Bridge.Models.UI;
using Bridge.Repositories.Contracts;
using Bridge.Services;

namespace Bridge.ViewModels.Configurations
{
    public class WorkPatternsViewModel : ViewModelBase
    {
        private IWorkPatternRepository workRepo;
        private IUserRepository userRepo;
        public ISchedulerRepository schedulerRepo { get; set; }
        public SchedulerCalculationService schedulerCalculationService { get; set; }
        public List<WorkPattern> WorkPatterns { get; set; } = new();
        public List<User> Users { get; set; } = new();

        public WorkPatternsViewModel(IWorkPatternRepository workRepo,
            IUserRepository userRepo,
            ISchedulerRepository schedulerRepo,
            SchedulerCalculationService schedulerCalculationService) 
        {
            this.workRepo = workRepo;
            this.userRepo = userRepo;
            this.schedulerRepo = schedulerRepo;
            this.schedulerCalculationService = schedulerCalculationService;
        }

        public async Task<ConflictState> CheckConflictState(DateTime date, WorkPattern newWorkPattern, int userId)
        {
            var daysLimit = 100;

            Dictionary<int, List<List<ScheduleItem>>> employeeSchedulesByDay = new();

            var workPatterns = await GetWorkPatterns();
            workPatterns.Add(newWorkPattern);
            var DayWorkPatternDict = GetDayWorkPatternDict(workPatterns, Users, date, daysLimit);

            for (int i = 0; i < daysLimit; i++)
            {
                int daysToAdd = i;
                List<ScheduleItem> scheduleItems = await schedulerRepo.GetDropZoneScheduleItemsByDate(date.AddDays(daysToAdd));
                scheduleItems = scheduleItems
                    .OrderBy(x => x.StartDate?.Date)
                    .ThenBy(x => x.StartHour)
                    .ToList();

                Dictionary<int, List<ScheduleItem>> dict = Users.ToDictionary(x => x.UserId, x => new List<ScheduleItem>());
                foreach (var item in scheduleItems)
                {
                    if (item.UserId != null &&
                        !item.IsSubcontract &&
                        dict.ContainsKey((int)item.UserId))
                    {
                        dict[(int)item.UserId].Add(item);
                    }
                }

                List<EmployeeSchedule> employeeSchedules = dict
                    .Select(x => new EmployeeSchedule()
                    {
                        Employee = Users.First(y => y.UserId == x.Key),
                        ScheduleItems = x.Value
                    })
                    .ToList();

                foreach (var pair in dict)
                {
                    if (employeeSchedulesByDay.ContainsKey(pair.Key))
                    {
                        employeeSchedulesByDay[pair.Key].Add(pair.Value);
                    }
                    else
                    {
                        employeeSchedulesByDay.Add(pair.Key, new List<List<ScheduleItem>>() { pair.Value });
                    }
                }
            }

            ConflictState conflictState;
            if (employeeSchedulesByDay[userId].Any() &&
                employeeSchedulesByDay[userId].First().Any())
            {
                ScheduleItem firstScheduleItem = employeeSchedulesByDay[userId].First().First();
                conflictState = await GetConflictState(date, (float)firstScheduleItem.StartHour, firstScheduleItem.EstimatedDuration, Users, userId, workPatterns, firstScheduleItem.ScheduleItemId, firstScheduleItem);
            }
            else
            {
                conflictState = new ConflictState(SchedulerConflictEnum.NoIssue);
            }


            return conflictState;
        }

        public async Task<ConflictState> GetConflictState(DateTime startDate, float startHour, float duration, List<User> users, int userId, List<WorkPattern> workPatterns, int scheduleItemId, ScheduleItem scheduleItem)
        {
            var expectedEndDateHour = schedulerCalculationService.GetExpectedEndDateHour(startDate, startHour, duration, userId, users, workPatterns);

            var expectedEndDate = (DateTime)expectedEndDateHour.ExpectedEndDate;
            var expectedEndHour = (float)expectedEndDateHour.ExpectedEndHour;

            List<ScheduleItem> futureScheduleItems = await schedulerRepo.GetScheduleItemsAfterDateAndByUserId(startDate, userId);

            List<ShuffleResult> shuffledItems;
            List<ScheduleItem> conflicts = new();
            try
            {
                shuffledItems = schedulerCalculationService.GetShuffledScheduleItems(scheduleItemId, futureScheduleItems, startDate, startHour, duration, userId, Users, workPatterns, scheduleItem, true);
                conflicts = futureScheduleItems
                    .Where(x => shuffledItems.Select(y => y.ScheduleItemId).Contains(x.ScheduleItemId) && x.ScheduleItemId != scheduleItemId)
                    .ToList();

                if (shuffledItems.Count > 1)
                    return new ConflictState(SchedulerConflictEnum.HasConflict, shuffledItems, conflicts);
                else if (shuffledItems.Any() && shuffledItems.First().ExpectedEndDate.Date > shuffledItems.First().StartDate.Date)
                    return new ConflictState(SchedulerConflictEnum.ExceedsAndShowConfirmation, shuffledItems, conflicts);
                else
                    return new ConflictState(SchedulerConflictEnum.NoIssue);

            }
            catch (ShuffleFailedException ex)
            {
                conflicts = new List<ScheduleItem>() { ex.LockedItem };
                return new ConflictState(SchedulerConflictEnum.HasConflictWithLocked, conflicts);
            }
        }

        public Dictionary<int, List<UserDailyWorkHours>> GetDayWorkPatternDict(List<WorkPattern> workPatterns, List<User> users, DateTime date, int days)
        {
            Dictionary<int, List<UserDailyWorkHours>> result = new();

            result = schedulerCalculationService.GetDayWorkPatternDict(workPatterns, Users, date, days);

            return result;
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

        public async Task ScheduleItemsShuffled(List<ShuffleResult> shuffleResults)
        {
            await schedulerRepo.UpdateScheduleItemsShuffled(shuffleResults);
        }
    }
}
