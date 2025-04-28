using Bridge.Models;
using Bridge.Models.Scheduler;
using Bridge.Models.Static;
using Bridge.Models.UI;
using Bridge.Repositories.Contracts;
using Bridge.Services;
using MudBlazor;

namespace Bridge.ViewModels
{
    public class SchedulerViewModel : ViewModelBase
    {
        public List<EmployeeSchedule> EmployeeSchedules { get; set; } = new();
        public List<ScheduleItem> DropZoneScheduleItems { get; set; } = new();
        public List<ScheduleItem> SubcontractScheduleItems { get; set; } = new();
        public List<CustomScheduleCell> CustomScheduleCells { get; set; } = new();
        public List<User> Users { get; set; } = new();
        public ScheduleItem? DragPayload { get; set; }
        public int PayloadDestinationEmployeeId { get; set; }
        public int PayloadSourceEmployeeId { get; set; }
        public float PayloadDestinationStartHour { get; set; }
        public int PayloadDestinationAdditionalDays { get; set; } = -1;
        public bool IsDragging { get; set; }
        public bool IsNewScheduleItem { get; set; }
        public Action? SchedulesUpdated { get; set; }
        public ISchedulerRepository schedulerRepo { get; set; }
        public IUserRepository userRepo { get; set; }
        public ICustomScheduleCellRepository customCellRepo { get; set; }
        public ILoggerRepository loggerRepo { get; set; }
        public IWorkPatternRepository workPatternRepo { get; set; }
        public BusinessDayHelperService businessDayHelperService { get; set; }
        public TENumberToStringService teNumberService { get; set; }
        public DateTime? SelectedDate { get; set; } = DateTime.Today;
        public ScheduleItem RecentConflict;
        public string SelectedMode { get; set; } = "Day";
        public bool IsDayMode => SelectedMode == "Day";
        public Dictionary<int, List<List<ScheduleItem>>> EmployeeSchedulesByDay { get; set; } = new();
        public string SelectedDropZoneMode { get; set; } = DropZoneMode.CompactPills;
        public Dictionary<string, int> ViewModeDict = new()
        {
            {"Day", 1 },
            {"Week", 7 },
            {"Month", 28 },
        };
        public bool IsListView => SelectedDropZoneMode == DropZoneMode.ListView;
        public int CurrentViewModeDays => ViewModeDict[SelectedMode];
        public Dictionary<int, List<UserDailyWorkHours>> DayWorkPatternDict { get; set; } = new();


        public SchedulerViewModel(ISchedulerRepository schedulerRepo,
            IUserRepository userRepo,
            ICustomScheduleCellRepository customCellRepo,
            ILoggerRepository loggerRepo,
            IWorkPatternRepository workPatternRepo,
            BusinessDayHelperService businessDayHelperService,
            TENumberToStringService teNumberService)
        {
            this.schedulerRepo = schedulerRepo;
            this.userRepo = userRepo;
            this.customCellRepo = customCellRepo;
            this.businessDayHelperService = businessDayHelperService;
            this.teNumberService = teNumberService;
            this.loggerRepo = loggerRepo;
            this.workPatternRepo = workPatternRepo;
        }

        public async Task PopulateSchedules()
        {
            int days = CurrentViewModeDays;

            EmployeeSchedulesByDay.Clear();

            Users = await userRepo.GetAllUsers();

            List<ScheduleItem> selectedScheduleItems = new();

            var allWorkPatterns = await workPatternRepo.GetAllWorkPatterns();
            SetDayWorkPatternDict(allWorkPatterns, Users, days);

            for (int i = 0; i < days; i++)
            {
                int daysToAdd = i;
                List<ScheduleItem> scheduleItems = await schedulerRepo.GetDropZoneScheduleItemsByDate(SelectedDate?.AddDays(daysToAdd));

                /*if (scheduleItems.IsNullOrEmpty())
                    return;*/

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
                    if (EmployeeSchedulesByDay.ContainsKey(pair.Key))
                    {
                        EmployeeSchedulesByDay[pair.Key].Add(pair.Value);
                    }
                    else
                    {
                        EmployeeSchedulesByDay.Add(pair.Key, new List<List<ScheduleItem>>() { pair.Value });
                    }
                }

                if (i == 0)
                {
                    selectedScheduleItems = scheduleItems;
                    EmployeeSchedules = employeeSchedules;
                }
            }

            DropZoneScheduleItems = selectedScheduleItems
                .Where(x => x.UserId is null && !x.IsSubcontract)
                .ToList();
            SubcontractScheduleItems = selectedScheduleItems
                .Where(x => x.IsSubcontract)
                .ToList();

            CustomScheduleCells = await customCellRepo.GetAllCustomScheduleCells();

            SchedulesUpdated?.Invoke();
        }

        public void SetDayWorkPatternDict(List<WorkPattern> workPatterns, List<User> users, int days)
        {
            Dictionary<int, List<UserDailyWorkHours>> result = new();

            var workPatternsDict = workPatterns
                .GroupBy(x => x.UserId)
                .ToDictionary(x => x.Key, x => x.ToList());

            foreach (var user in users)
                if (!workPatternsDict.ContainsKey(user.UserId))
                    workPatternsDict.Add(user.UserId, new List<WorkPattern>());

            foreach (var userWorkPattern in workPatternsDict)
            {
                List<UserDailyWorkHours> userDailyWorkHours = new List<UserDailyWorkHours>();

                var userNullable = users.FirstOrDefault(x => x.UserId == userWorkPattern.Key);
                if (userNullable is User user && SelectedDate is DateTime selectedDate)
                {
                    for (int i = 0; i < days; i++)
                    {
                        var workingDate = selectedDate.AddDays(i);
                        DayOfWeek dayOfWeek = workingDate.DayOfWeek;
                        var closest = businessDayHelperService.GetNearestWorkPattern(userWorkPattern.Value, user, workingDate);

                        if (closest != null)
                        {
                            float workingHours = businessDayHelperService.GetWorkPatternDayHour(dayOfWeek, closest);

                            var newUserDailyWorkHours = new UserDailyWorkHours()
                            {
                                User = user,
                                Date = workingDate,
                                DayOfWeek = dayOfWeek,
                                WorkHours = workingHours
                            };

                            userDailyWorkHours.Add(newUserDailyWorkHours);
                        }
                        else
                        {
                            var newUserDailyWorkHours = new UserDailyWorkHours()
                            {
                                User = user,
                                Date = workingDate,
                                DayOfWeek = dayOfWeek,
                                WorkHours = businessDayHelperService.GetDefaultWorkPatternDayHour(dayOfWeek)
                            };

                            userDailyWorkHours.Add(newUserDailyWorkHours);
                        }
                    }

                }

                result[userWorkPattern.Key] = userDailyWorkHours;
            }

            DayWorkPatternDict = result;
        }

        public List<List<float>> GetBundledBlankItemCellStartHours(int employeeId, int additionalDays, bool isEntire = false)
        {
            var scheduleItems = EmployeeSchedulesByDay.Any() ?
                EmployeeSchedulesByDay[employeeId][additionalDays] :
                new();

            if (DragPayload != null)
                scheduleItems = scheduleItems
                    .Where(x => x.ScheduleItemId != DragPayload.ScheduleItemId)
                    .ToList();

            List<float> preliminary = new();
            List<List<float>> result = new();

            for (float i = 0; i <= 7; i += 0.5f)
            {
                preliminary.Add(i);
            }

            if (isEntire)
                return new List<List<float>>() { preliminary };

            var addedDateNullable = SelectedDate?.AddDays(additionalDays);
            foreach (var work in scheduleItems.OrderBy(x => x.StartHour))
            {
                if (work.StartDate is DateTime startDateTime &&
                    work.ExpectedEndDate is DateTime endDateTime &&
                    addedDateNullable is DateTime addedDateTime)
                {
                    float start = work.StartHour ?? 0;
                    float end = (float)GetExpectedEndHour(start, work.EstimatedDuration);

                    var startDate = startDateTime.Date;
                    var endDate = endDateTime.Date;
                    var addedDate = addedDateTime.Date;

                    if (startDate == addedDate &&
                        endDate == addedDate)
                    {
                        // Starts and ends on given day
                        preliminary = preliminary
                            .Where(x => start > x || x >= end)
                            .ToList();
                    }
                    else if (startDate == addedDate &&
                             endDate > addedDate)
                    {
                        // Starts on given day and ends later
                        preliminary = preliminary
                            .Where(x => start > x)
                            .ToList();
                    }
                    else if (startDate < addedDate &&
                             endDate == addedDate)
                    {
                        // Starts before and ends on given day
                        preliminary = preliminary
                            .Where(x => x >= end)
                            .ToList();
                    }
                    else if (startDate < addedDate &&
                             endDate > addedDate)
                    {
                        // Starts before and ends after given day
                        preliminary = new List<float>();
                    }
                }

            }

            if (preliminary.Count == 0) return new List<List<float>>() { preliminary };

            float previous = preliminary[0];
            result.Add(new List<float>() { previous });
            bool isContinuous = false;
            foreach (var i in preliminary.Skip(1))
            {
                // Check if difference between previous and current is 0.5 hours - had to do some rounding due to dp shenanigans
                isContinuous = Math.Round(2 * (i - previous), 0) == 1;
                if (isContinuous)
                    result
                        .Last()
                        .Add(i);
                else result
                        .Add(new List<float>() { i });

                previous = i;
            }

            return result;
        }

        // Returns most suitable start hour or -1 if not found
        public float SetMostSuitableScheduleDrop(List<List<float>> bundles, float startHour, float duration, int destinationEmployeeId, int additionalDays)
        {
            int minCount = (int)Math.Round(duration * 2, 0);

            var validStartTimes = bundles
                .Where(x => x.Count >= minCount)
                .SelectMany(x => x.Take(x.Count + 1 - minCount));

            // Allow timeslots in the last bundle if it includes the end of the day
            if (bundles.Count > 0 && bundles.Last().Contains(7f))
            {
                foreach (var timeslot in bundles.Last())
                {
                    if (!validStartTimes.Contains(timeslot))
                        validStartTimes = validStartTimes.Append(timeslot);
                }
            }

            float nearestValidStartTime;
            if (!validStartTimes.Any())
            {
                nearestValidStartTime = -1;
            }
            else
            {
                nearestValidStartTime = validStartTimes
                .OrderBy(x => Math.Abs(startHour - x))
                .First();
            }

            if (DragPayload != null)
            {
                PayloadDestinationStartHour = nearestValidStartTime;
                PayloadDestinationEmployeeId = destinationEmployeeId;
                PayloadDestinationAdditionalDays = additionalDays;
            }

            return nearestValidStartTime;
        }

        public async Task<SchedulerConflictEnum> ScheduleConflictState(int userId, DateTime? startDateNullable, float? startHourNullable, float? durationNullable, int scheduleItemId, int additionalDays)
        {
            if (startDateNullable is not DateTime startDate ||
                startHourNullable is not float startHour ||
                durationNullable is not float duration)
            {
                return SchedulerConflictEnum.Cancel;
            }

            if (duration + startHour <= 7.5f)
                return SchedulerConflictEnum.NoIssue;

            startDate = startDate.AddDays(additionalDays);

            var expectedEndDate = (DateTime)GetExpectedEndDate(startDate, startHour, duration);
            var expectedEndHour = (float)GetExpectedEndHour(startHour, duration);

            List<ScheduleItem> scheduleItemConflicts = await schedulerRepo.GetSchedulerConflicts(userId, startDate, expectedEndDate, startHour, expectedEndHour, scheduleItemId);

            if (scheduleItemConflicts.Count > 0)
            {
                RecentConflict = scheduleItemConflicts.First();
                return SchedulerConflictEnum.ExceedsAndShowConflict;
            }

            return SchedulerConflictEnum.ExceedsAndShowConfirmation;
        }

        private DateTime? GetExpectedEndDate(DateTime? startDateNullable, float? startHourNullable, float? durationNullable)
        {
            if (startDateNullable is not DateTime startDate ||
                startHourNullable is not float startHour ||
                durationNullable is not float duration)
            {
                return null;
            }

            float numHoursAfterDayStart = duration + startHour;
            int numWorkingDays = (int)Math.Floor(numHoursAfterDayStart / 7.5f);
            if (numHoursAfterDayStart % 7.5f == 0)
                numWorkingDays--;

            return businessDayHelperService.AddBusinessDays(startDate, numWorkingDays);
        }

        private float? GetExpectedEndHour(float? startHourNullable, float? durationNullable)
        {
            if (startHourNullable is not float startHour ||
                durationNullable is not float duration)
            {
                return null;
            }

            float? endHour = (startHour + duration) % 7.5f;
            return endHour == 0 ?
                7.5f : endHour;
        }

        public async Task ScheduleItemDropped(int itemId, int destinationEmployeeId, float destinationStartHour, DateTime? nullableDate, float? duration, int additionalDays, ScheduleItem newScheduleItem = null)
        {
            if (nullableDate is DateTime startDate)
            {
                startDate = startDate.AddDays(additionalDays);
                DateTime? expectedEndDate = GetExpectedEndDate(startDate, destinationStartHour, duration);
                float? expectedEndHour = GetExpectedEndHour(destinationStartHour, duration);

                if (IsNewScheduleItem && newScheduleItem != null)
                {
                    newScheduleItem.UserId = destinationEmployeeId;
                    newScheduleItem.StartDate = startDate;
                    newScheduleItem.StartHour = destinationStartHour;
                    newScheduleItem.ExpectedEndDate = expectedEndDate;
                    newScheduleItem.ExpectedEndHour = expectedEndHour;
                    newScheduleItem.IsSubcontract = false;

                    await schedulerRepo.CreateScheduleItem(newScheduleItem);
                }
                else await schedulerRepo.UpdateScheduleItemDropped(itemId, destinationEmployeeId, destinationStartHour, startDate, expectedEndDate, expectedEndHour);

                DragPayload = null;
                IsDragging = false;

                await PopulateSchedules();
            }
        }

        public async Task ScheduleItemDroppedInDropZone(int itemId)
        {
            await schedulerRepo.UpdateScheduleItemDropped(itemId, null, null, null, null, null);

            DragPayload = null;
            IsDragging = false;

            await PopulateSchedules();
        }

        public async Task RemoveCustomCell(int itemId)
        {
            await schedulerRepo.DeleteScheduleItem(itemId);

            DragPayload = null;
            IsDragging = false;

            await PopulateSchedules();
        }

        public async Task SaveChangedDuration(ScheduleItem scheduleItem, float duration)
        {
            DateTime? expectedEndDate = GetExpectedEndDate(scheduleItem.StartDate, scheduleItem.StartHour, scheduleItem.EstimatedDuration);
            float? expectedEndHour = GetExpectedEndHour(scheduleItem.StartHour, scheduleItem.EstimatedDuration);
            await schedulerRepo.UpdateScheduleItemDuration(scheduleItem.ScheduleItemId, duration, expectedEndDate, expectedEndHour);

            await PopulateSchedules();
        }

        public async Task AddNewCell(ScheduleItem newScheduleItem)
        {
            newScheduleItem.ExpectedEndDate = GetExpectedEndDate(newScheduleItem.StartDate, newScheduleItem.StartHour, newScheduleItem.EstimatedDuration);
            newScheduleItem.ExpectedEndHour = GetExpectedEndHour(newScheduleItem.StartHour, newScheduleItem.EstimatedDuration);
            await schedulerRepo.CreateScheduleItem(newScheduleItem);

            await PopulateSchedules();
        }

        public async Task AddAnnualLeave(int userId, DateRange dateRange)
        {
            ScheduleItem scheduleItem = new()
            {
                UserId = userId,
                StartHour = 0,
                EstimatedDuration = 7.5f,
                StartDate = dateRange.Start,
                CompletionDate = dateRange.End,
                CustomName = $"Annual Leave: {dateRange.Start?.ToString("dd/MM/yy")} - {dateRange.End?.ToString("dd/MM/yy")}",
                CellRGB = "rgb(0,50,100)",
                ExpectedEndDate = dateRange.End,
                ExpectedEndHour = 7.5f
            };

            await schedulerRepo.CreateScheduleItem(scheduleItem);

            await PopulateSchedules();
        }

        public async Task SetRunDate(ScheduleItem scheduleItem)
        {
            await schedulerRepo.UpdateScheduleItemRunDate(scheduleItem.ScheduleItemId, DateTime.Now);

            if (scheduleItem.TENumber != null &&
                scheduleItem.UserId != null)
            {
                LoggerItem loggerItem = new()
                {
                    TENumber = (int)scheduleItem.TENumber,
                    ScheduleItemId = scheduleItem.ScheduleItemId,
                    UserId = (int)scheduleItem.UserId
                };

                await loggerRepo.CreateLoggerItem(loggerItem);
            }

            await PopulateSchedules();
        }

        public async Task SetCompletionDate(int scheduleItemId)
        {
            await schedulerRepo.UpdateScheduleItemCompletionDate(scheduleItemId, DateTime.Now);

            await PopulateSchedules();
        }

        public async Task SetIsSubcontract(int scheduleItemId, bool isSubcontract)
        {
            if (IsNewScheduleItem && DragPayload != null)
            {
                DragPayload.IsSubcontract = true;

                await schedulerRepo.CreateScheduleItem(DragPayload);
            }
            else await schedulerRepo.UpdateScheduleItemIsSubcontract(scheduleItemId, isSubcontract);

            DragPayload = null;
            IsDragging = false;

            await PopulateSchedules();
        }

        public string GetSchedulerTooltipText(ScheduleItem scheduleItem)
        {
            string result;
            if (scheduleItem.TENumber != null)
                result = $"{teNumberService.GetTENumberString(scheduleItem.TENumber)}\r\n" +
                        $"Manufacturer: {scheduleItem.TestEquipment.ManufacturerName}\r\n" +
                        $"Model: {scheduleItem.TestEquipment.Model}\r\n" +
                        $"Cal. Expiry: {scheduleItem.TestEquipment.CalibrationDueDate?.ToString("dd/MM/yy") ?? "Not Found"}\r\n" +
                        $"Cal. Time: {scheduleItem.EstimatedDuration}hrs\r\n";
            else result = scheduleItem.CustomName;

            return result;
        }

        public async Task<int?> GetLoggerItemId(int scheduleItemId)
        {
            return await schedulerRepo.GetLoggerItemId(scheduleItemId);
        }
    }
}
