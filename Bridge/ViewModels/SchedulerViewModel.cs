using AutoMapper;
using Bridge.Exceptions;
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
        private ISchedulerRepository schedulerRepo;
        private IUserRepository userRepo;
        private ICustomScheduleCellRepository customCellRepo;
        private ILoggerRepository loggerRepo;
        private IWorkPatternRepository workPatternRepo;
        private BusinessDayHelperService businessDayHelperService;
        private TENumberToStringService teNumberService;
        private SchedulerCalculationService schedulerCalculationService;
        private IAuthorisationService authService;
        private SchedulerEditModeService schedulerEditModeService;

        public string WeekViewMode = "Week from Date";
        public string MonthViewMode = "Month from Date";
        public int RenderCount = 0;
        public int NoRenderCount = 0;
        public bool IsOverdueView = false;
        public bool ShouldInvokeStateHasChangedOnLoad = false;
        public List<EmployeeSchedule> EmployeeSchedules { get; set; } = new();
        public List<ScheduleItem> DropZoneScheduleItems { get; set; } = new();
        public List<ScheduleItem> SubcontractScheduleItems { get; set; } = new();
        public List<CustomScheduleCell> CustomScheduleCells { get; set; } = new();
        public List<User> Users { get; set; } = new();
        public ScheduleItem? DragPayload { get; set; }
        public List<int?> DropInProgressTEs = new();
        public int PayloadDestinationEmployeeId { get; set; }
        public int PayloadSourceEmployeeId { get; set; }
        public float PayloadDestinationStartHour { get; set; }
        public int PayloadDestinationAdditionalDays { get; set; } = -1;
        public int PreviousPayloadDestinationEmployeeId { get; set; }
        public int PreviousPayloadDestinationAdditionalDays { get; set; } = -1;
        public bool IsDragging { get; set; }
        public bool IsNewScheduleItem { get; set; }
        public Action? SchedulesUpdated { get; set; }
        public Action? RemoveFromWorkload { get; set; }
        public int TENumberToRemove { get; set; }
        public DateTime? SelectedDate { get; set; } = DateTime.Today;
        public List<ScheduleItem> RecentConflicts;
        public string SelectedMode { get; set; } = "Day";
        public bool IsDayMode => SelectedMode == "Day";
        public Dictionary<int, List<List<ScheduleItem>>> EmployeeSchedulesByDay { get; set; } = new();
        public string SelectedDropZoneMode { get; set; } = DropZoneMode.VisualPills;
        public Dictionary<string, int> ViewModeDict = new()
        {
            {"Day", 1 },
            {"Week", 7 },
            {"Month", 28 },
        };
        public bool IsListView => SelectedDropZoneMode == DropZoneMode.ListView;
        public int CurrentViewModeDays => ViewModeDict[SelectedMode];
        public Dictionary<int, List<UserDailyWorkHours>> DayWorkPatternDict { get; set; } = new();
        public List<WorkPattern> AllWorkPatterns { get; set; } = new();
        public string SelectedCellDisplayMode = SchedulerCellDisplayModeStatic.DisplayModeList.First();
        public event EventHandler InvokeUpdateListDropZone;
        public EventHandler<DateEventArgs>? SelectedDateChanged;

        public SchedulerViewModel(ISchedulerRepository schedulerRepo,
            IUserRepository userRepo,
            ICustomScheduleCellRepository customCellRepo,
            ILoggerRepository loggerRepo,
            IWorkPatternRepository workPatternRepo,
            BusinessDayHelperService businessDayHelperService,
            TENumberToStringService teNumberService,
            SchedulerCalculationService schedulerCalculationService,
            IAuthorisationService authService,
            SchedulerEditModeService schedulerEditModeService,
            IMapper mapper) : base(mapper)
        {
            this.schedulerRepo = schedulerRepo;
            this.userRepo = userRepo;
            this.customCellRepo = customCellRepo;
            this.businessDayHelperService = businessDayHelperService;
            this.teNumberService = teNumberService;
            this.loggerRepo = loggerRepo;
            this.workPatternRepo = workPatternRepo;
            this.schedulerCalculationService = schedulerCalculationService;
            this.authService = authService;
            this.schedulerEditModeService = schedulerEditModeService;
        }

        public float GetLargestDayWorkingHours(int additionalDays = 0, float? minimum = null)
        {
            float result = 7.5f;
            var date = SelectedDate?.Date.AddDays(additionalDays);

            if (DayWorkPatternDict.Any())
            {
                var workPatternsOnDate = DayWorkPatternDict.Values.SelectMany(x => x).Where(x => x.Date.Date == date);

                if (workPatternsOnDate.Any())
                    result = DayWorkPatternDict.Values.SelectMany(x => x).Where(x => x.Date.Date == date).Max(x => x.WorkHours);
            }

            return minimum is null ?
                result :
                Math.Max(result, (float)minimum);
        }

        public UserDailyWorkHours? GetDayWorkPattern(int employeeId, int index)
        {
            if (DayWorkPatternDict.ContainsKey(employeeId))
                return DayWorkPatternDict[employeeId].ElementAt(index);

            return null;
        }

        public void AddDropInProgress(int? teNumber)
        {
            if (!CheckDropInProgress(teNumber))
            {
                DropInProgressTEs.Add(teNumber);
            }
        }

        public void RemoveDropInProgress(int? teNumber)
        {
            if (CheckDropInProgress(teNumber))
            {
                DropInProgressTEs.Remove(teNumber);
            }
        }

        public bool CheckDropInProgress(int? teNumber = null)
        {
            if (teNumber is null && DragPayload != null)
                teNumber = DragPayload.TENumber;

            return DropInProgressTEs.Contains(teNumber);
        }

        public async Task PopulateSchedules()
        {
            var currUser = await authService.GetCurrentUser();

            int days = CurrentViewModeDays;

            EmployeeSchedulesByDay.Clear();

            Users = await userRepo.GetAllUsers();
            Users = Users
                .Where(x => x.Privileges.Any(y => y != null && y.PrivilegeId == PrivilegesStatic.Technician))
                .ToList();

            List<ScheduleItem> selectedScheduleItems = new();

            AllWorkPatterns = await workPatternRepo.GetAllWorkPatterns();
            DayWorkPatternDict = GetDayWorkPatternDict(AllWorkPatterns, Users, days);

            SchedulerTechnicianOrder technicianOrder = null;
            if (currUser != null)
                technicianOrder = await schedulerRepo.GetTechnicianOrderByUserId(currUser.UserId);

            // Get ordered technicians
             List<int> orderedIds = new List<int>();
            if (technicianOrder != null)
            {
                var orderedIdStrings = technicianOrder.TechnicianOrderCSV
                    .Split(", ");
                foreach (var idString in orderedIdStrings)
                {
                    bool success = int.TryParse(idString, out int id);
                    if (success && Users.Any(x => x.UserId == id))
                        orderedIds.Add(id);
                }

                // Add rest of users if not in ordered list
            }
            
            orderedIds = orderedIds
                .Concat(Users.Select(x => x.UserId).Where(id => !orderedIds.Contains(id)))
                .ToList();

            var startDate = SelectedDate ?? DateTime.Now;
            List<ScheduleItem> allScheduleItems = await schedulerRepo.GetScheduleItemsAfterDate(SelectedDate ?? DateTime.Now);

            for (int i = 0; i < days; i++)
            {
                int daysToAdd = i;
                var newDate = startDate.AddDays(daysToAdd);
                /*List<ScheduleItem> scheduleItems = await schedulerRepo.GetDropZoneScheduleItemsByDate(SelectedDate?.AddDays(daysToAdd));
                scheduleItems = scheduleItems
                    .Where(x => (x.TENumber != null && x.TestEquipment.Location != null && (!x.TestEquipment.Location.Contains("Scrapped") && !x.TestEquipment.Location.Contains("Sold No longer"))) || x.TENumber is null)
                    .Where(x => (x.TENumber != null && x.TestEquipment.CalibrationType != null && (x.TestEquipment.CalibrationType.Contains("Class 1") || x.TestEquipment.CalibrationType.Contains("Transfer Standard (Int)") || x.TestEquipment.CalibrationType.Contains("Transfer Standard (Ext)"))) || x.TENumber is null)
                    .ToList();*/

                List<ScheduleItem> scheduleItems = allScheduleItems
                    .Where(x => (x.TENumber != null && x.TestEquipment.Location != null && (!x.TestEquipment.Location.Contains("Scrapped") && !x.TestEquipment.Location.Contains("Sold No longer"))) || x.TENumber is null)
                    .Where(x => (x.TENumber != null && x.TestEquipment.CalibrationType != null && (x.TestEquipment.CalibrationType.Contains("Class 1") || x.TestEquipment.CalibrationType.Contains("Transfer Standard (Int)") || x.TestEquipment.CalibrationType.Contains("Transfer Standard (Ext)"))) || x.TENumber is null)
                    .Where(x => x.IsSubcontract || (x.TENumber is null && x.StartDate?.Date <= newDate.Date && newDate.Date <= x.CompletionDate?.Date) || (x.StartDate?.Date <= newDate.Date && newDate.Date <= x.ExpectedEndDate?.Date) || (x.StartDate is null && x.UserId is null))
                    .ToList();

                /*if (scheduleItems.IsNullOrEmpty())
                    return;*/

                Dictionary<int, List<ScheduleItem>> dict = orderedIds.ToDictionary(x => x, x => new List<ScheduleItem>());
                foreach (var item in scheduleItems)
                {
                    /*if (item.TestEquipment.CalibrationType == "Class 1 (Ext)")
                    {
                        item.IsSubcontract = true;
                        item.UserId = null;
                        item.User = null;
                    }*/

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

        public async Task SetSchedulerCellDisplayMode(int userId)
        {
            var selectedCellDisplayMode = (await schedulerRepo.GetSchedulerUserCellModeByUserId(userId))?.CellDisplayMode;
            if (selectedCellDisplayMode != null)
                SelectedCellDisplayMode = selectedCellDisplayMode;

        }

        public Dictionary<int, List<UserDailyWorkHours>> GetDayWorkPatternDict(List<WorkPattern> workPatterns, List<User> users, int days)
        {
            Dictionary<int, List<UserDailyWorkHours>> result = new();

            result = schedulerCalculationService.GetDayWorkPatternDict(workPatterns, Users, SelectedDate, days);

            return result;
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

            var dayWorkPattern = GetDayWorkPattern(employeeId, additionalDays);
            float maxHours = dayWorkPattern?.WorkHours ?? 7.5f;

            if (IsDayMode)
            {
                for (float i = 0; i < maxHours; i += 0.5f)
                {
                    preliminary.Add(i);
                }
            }
            else
            {
                for (float i = 0; i < maxHours; i += 0.5f)
                {
                    preliminary.Add(i);
                }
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
                    float end = work.ExpectedEndHour ?? 0;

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

        public float GetCustomDayWidthFloat(int additionalDays, float minimum = 9)
        {
            int numCells = (int)(GetLargestDayWorkingHours(additionalDays) * 2);

            return Math.Max(numCells * 3f, minimum);
        }

        public string GetCustomDayWidth(int additionalDays)
        {
            float width = GetCustomDayWidthFloat(additionalDays);

            return $"--customWidth: {width}vw;";
        }

        public string GetCustomDayWidth(float calculatedWidth)
        {
            return $"--customWidth: {calculatedWidth}vw;";
        }

        // Returns most suitable start hour or -1 if not found
        public float SetMostSuitableScheduleDrop(List<List<float>> bundles, float startHour, float duration, int destinationEmployeeId, int additionalDays)
        {
            float maxHours = GetDayWorkPattern(destinationEmployeeId, additionalDays).WorkHours;

            float nearestValidStartTime = schedulerCalculationService.GetMostSuitableScheduleDrop(bundles, startHour, duration, destinationEmployeeId, additionalDays, maxHours);

            if (DragPayload != null)
            {
                PreviousPayloadDestinationAdditionalDays = PayloadDestinationAdditionalDays;
                PreviousPayloadDestinationEmployeeId = PayloadDestinationEmployeeId;

                PayloadDestinationStartHour = nearestValidStartTime;
                PayloadDestinationEmployeeId = destinationEmployeeId;
                PayloadDestinationAdditionalDays = additionalDays;
            }

            return nearestValidStartTime;
        }

        public async Task<ConflictState> ScheduleConflictState(int userId, DateTime? startDateNullable, float? startHourNullable, float? durationNullable, int scheduleItemId, int additionalDays, ScheduleItem scheduleItem)
        {
            if (startDateNullable is not DateTime startDate ||
                startHourNullable is not float startHour ||
                durationNullable is not float duration)
            {
                return new ConflictState(SchedulerConflictEnum.Cancel);
            }

            startDate = startDate.AddDays(additionalDays);

            var expectedEndDateHour = GetExpectedEndDateHour(startDate, startHour, duration, userId);

            var expectedEndDate = (DateTime)expectedEndDateHour.ExpectedEndDate;
            var expectedEndHour = (float)expectedEndDateHour.ExpectedEndHour;

            List<ScheduleItem> futureScheduleItems = await GetScheduleItemsAfterDateAndByUserId(startDate, userId);

            List<ShuffleResult> shuffledItems;
            List<ScheduleItem> conflicts = new();
            try
            {
                shuffledItems = schedulerCalculationService.GetShuffledScheduleItems(scheduleItemId, futureScheduleItems, startDate, startHour, duration, userId, Users, AllWorkPatterns, scheduleItem);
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

        public async Task<ConflictState> ScheduleConflictState(int userId, DateTime? startDateNullable, float? startHourNullable, float? durationNullable, int scheduleItemId, int additionalDays, ScheduleItem scheduleItem, List<WorkPattern> workPatterns)
        {
            if (startDateNullable is not DateTime startDate ||
                startHourNullable is not float startHour ||
                durationNullable is not float duration)
            {
                return new ConflictState(SchedulerConflictEnum.Cancel);
            }

            startDate = startDate.AddDays(additionalDays);

            var expectedEndDateHour = GetExpectedEndDateHour(startDate, startHour, duration, userId, workPatterns);

            var expectedEndDate = (DateTime)expectedEndDateHour.ExpectedEndDate;
            var expectedEndHour = (float)expectedEndDateHour.ExpectedEndHour;

            List<ScheduleItem> futureScheduleItems = await GetScheduleItemsAfterDateAndByUserId(startDate, userId);

            List<ShuffleResult> shuffledItems;
            List<ScheduleItem> conflicts = new();
            try
            {
                shuffledItems = schedulerCalculationService.GetShuffledScheduleItems(scheduleItemId, futureScheduleItems, startDate, startHour, duration, userId, Users, workPatterns, scheduleItem);
                conflicts = futureScheduleItems
                    .Where(x => shuffledItems.Select(y => y.ScheduleItemId).Contains(x.ScheduleItemId) && x.ScheduleItemId != scheduleItemId)
                    .ToList();

                if (shuffledItems.Where(x => !x.IsDueToExceedDay).Count() > 1)
                    return new ConflictState(SchedulerConflictEnum.HasConflict, shuffledItems, conflicts);
                else if (shuffledItems.Count > 1 || (shuffledItems.Any() && shuffledItems.First().ExpectedEndDate.Date > startDate.Date))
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

        public ExpectedEndDateHour GetExpectedEndDateHour(DateTime? startDateNullable, float? startHourNullable, float? durationNullable, int employeeId, List<WorkPattern> workPatterns = null)
        {
            ExpectedEndDateHour result;

            result = schedulerCalculationService.GetExpectedEndDateHour(startDateNullable, startHourNullable, durationNullable, employeeId, Users, workPatterns ?? AllWorkPatterns);

            return result;
        }

        public async Task ScheduleItemDropped(ScheduleItem subject, int destinationEmployeeId, float destinationStartHour, DateTime? nullableDate, float? duration, int additionalDays, ScheduleItem newScheduleItem = null)
        {
            if (nullableDate is DateTime startDate)
            {
                startDate = startDate.AddDays(additionalDays);

                var expectedEndDateHour = GetExpectedEndDateHour(startDate, destinationStartHour, duration, destinationEmployeeId);

                var expectedEndDate = expectedEndDateHour.ExpectedEndDate;
                var expectedEndHour = expectedEndDateHour.ExpectedEndHour;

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
                else
                {
                    var copy = new ScheduleItem();
                    copy = mapper.Map<ScheduleItem>(subject);
                    copy.UserId = destinationEmployeeId;
                    copy.StartHour = destinationStartHour;
                    copy.StartDate = startDate;
                    copy.ExpectedEndDate = expectedEndDate;
                    copy.ExpectedEndHour = expectedEndHour;
                    copy.IsSubcontract = false;

                    await schedulerRepo.UpdateScheduleItem(copy, subject);
                }

                DragPayload = null;
                IsDragging = false;

                IsNewScheduleItem = false;

                await PopulateSchedules();
            }
        }

        public async Task ScheduleItemsShuffled(List<ShuffleResult> shuffleResults, ScheduleItem newScheduleItem)
        {
            var newData = shuffleResults.First();

            newScheduleItem.UserId = newData.UserId;
            newScheduleItem.StartDate = newData.StartDate;
            newScheduleItem.StartHour = newData.StartHour;
            newScheduleItem.ExpectedEndDate = newData.ExpectedEndDate;
            newScheduleItem.ExpectedEndHour = newData.ExpectedEndHour;
            newScheduleItem.IsSubcontract = false;

            var newShuffleResults = shuffleResults.Skip(1).ToList();

            await schedulerRepo.UpdateScheduleItemsShuffledPlusCreate(newShuffleResults, newScheduleItem);

            DragPayload = null;
            IsDragging = false;

            await PopulateSchedules();
        }

        public async Task ScheduleItemsShuffled(List<ShuffleResult> shuffleResults)
        {
            await schedulerRepo.UpdateScheduleItemsShuffled(shuffleResults);

            DragPayload = null;
            IsDragging = false;

            await PopulateSchedules();
        }

        public async Task ScheduleItemDroppedInDropZone(ScheduleItem scheduleItem)
        {
            AddDropInProgress(scheduleItem.TENumber);

            /*if (IsNewScheduleItem || !IsDayMode)
            {*/
                await schedulerRepo.DeleteScheduleItem(scheduleItem);
                IsNewScheduleItem = false;
            /*}
            else
            {
                await schedulerRepo.UpdateScheduleItemDropped(itemId, null, null, null, null, null);
            }*/

            RemoveDropInProgress(scheduleItem.TENumber);

            DragPayload = null;
            IsDragging = false;

            InvokeUpdateListDropZone.Invoke(null, null);

            await PopulateSchedules();
        }

        public void UpdateListDropZone()
        {
            InvokeUpdateListDropZone.Invoke(null, null);
        }

        public async Task RemoveCustomCell(ScheduleItem scheduleItem)
        {
            await schedulerRepo.DeleteScheduleItem(scheduleItem);

            DragPayload = null;
            IsDragging = false;

            await PopulateSchedules();
        }

        public async Task SaveChangedDuration(ScheduleItem subject, float duration)
        {
            var expectedEndDateHour = GetExpectedEndDateHour(subject.StartDate, subject.StartHour, duration, subject.UserId ?? 0);

            var expectedEndDate = expectedEndDateHour.ExpectedEndDate;
            var expectedEndHour = expectedEndDateHour.ExpectedEndHour;

            var copy = new ScheduleItem();
            copy = mapper.Map<ScheduleItem>(subject);
            copy.EstimatedDuration = duration;
            copy.ExpectedEndDate = expectedEndDate;
            copy.ExpectedEndHour = expectedEndHour;

            await schedulerRepo.UpdateScheduleItem(copy, subject);

            await PopulateSchedules();
        }

        public async Task AddNewCell(ScheduleItem newScheduleItem)
        {
            var expectedEndDateHour = GetExpectedEndDateHour(newScheduleItem.StartDate, newScheduleItem.StartHour, newScheduleItem.EstimatedDuration, newScheduleItem.UserId ?? 0);

            newScheduleItem.ExpectedEndDate = (DateTime)expectedEndDateHour.ExpectedEndDate;
            newScheduleItem.ExpectedEndHour = (float)expectedEndDateHour.ExpectedEndHour;
            await schedulerRepo.CreateScheduleItem(newScheduleItem);

            await PopulateSchedules();
        }

        public async Task<List<ScheduleItem>> GetScheduleItemsAfterDateAndByUserId(DateTime date, int userId)
        {
            return await schedulerRepo.GetScheduleItemsAfterDateAndByUserId(date, userId);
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
                CustomName = $"Unavailable: {dateRange.Start?.ToString("dd/MM/yy")} - {dateRange.End?.ToString("dd/MM/yy")}",
                CellRGB = "rgb(0,50,100)",
                ExpectedEndDate = dateRange.End,
                ExpectedEndHour = 7.5f,
                IsAnnualLeave = true,
                IsLocked = true,
            };

            await schedulerRepo.CreateScheduleItem(scheduleItem);

            await PopulateSchedules();
        }

        public async Task SetRunDate(ScheduleItem subject)
        {
            var copy = new ScheduleItem();
            copy = mapper.Map<ScheduleItem>(subject);
            copy.RunDate = DateTime.Now;

            await schedulerRepo.UpdateScheduleItem(copy, subject);

            if (subject.TENumber != null &&
                subject.UserId != null)
            {
                LoggerItem loggerItem = new()
                {
                    TENumber = (int)subject.TENumber,
                    ScheduleItemId = subject.ScheduleItemId,
                    UserId = (int)subject.UserId
                };

                await loggerRepo.CreateLoggerItem(loggerItem);
            }

            await PopulateSchedules();
        }

        public async Task SetCompletionDate(ScheduleItem subject)
        {
            var copy = new ScheduleItem();
            copy = mapper.Map<ScheduleItem>(subject);
            copy.CompletionDate = DateTime.Now;

            await schedulerRepo.UpdateScheduleItem(copy, subject);

            await PopulateSchedules();
        }

        public async Task SetIsSubcontract(ScheduleItem subject, bool isSubcontract)
        {
            if (IsNewScheduleItem && DragPayload != null)
            {
                DragPayload.IsSubcontract = true;

                await schedulerRepo.CreateScheduleItem(DragPayload);
            }
            else
            {
                var copy = new ScheduleItem();
                copy = mapper.Map<ScheduleItem>(subject);
                copy.IsSubcontract = isSubcontract;

                await schedulerRepo.UpdateScheduleItem(copy, subject);
            }

            DragPayload = null;
            IsDragging = false;

            await PopulateSchedules();
        }

        public async Task SetIsLocked(ScheduleItem subject, bool isLocked)
        {
            var copy = new ScheduleItem();
            copy = mapper.Map<ScheduleItem>(subject);
            copy.IsLocked = isLocked;

            await schedulerRepo.UpdateScheduleItem(copy, subject);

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

        public async Task CreateWorkPattern(WorkPattern workPattern)
        {
            await workPatternRepo.CreateWorkPattern(workPattern);

            await PopulateSchedules();
        }

        public ScheduleItem? GetOverrunningItemOnDate(int userId, DateTime startDate)
        {
            int addDays = (startDate.Date - (SelectedDate?.Date ?? DateTime.Now.Date)).Days;

            var currentDayScheduleItems = EmployeeSchedulesByDay[userId].ElementAt(addDays);
            var overrunningItem = currentDayScheduleItems
                .FirstOrDefault(x => !x.IsAnnualLeave && x.StartDate?.Date == startDate.Date && x.ExpectedEndDate?.Date > startDate.Date);

            return overrunningItem;
        }

        public async Task RemoveOvertimeOnUserDate(int userId, DateTime date)
        {
            await workPatternRepo.DeleteOvertimeOnUserDate(userId, date);

            await PopulateSchedules();
        }

        public async Task UpdateWorkPattern(WorkPattern workPattern)
        {
            await workPatternRepo.UpdateWorkPattern(workPattern);

            await PopulateSchedules();
        }

        public List<EmployeeSchedule> GetDistinctNames(List<EmployeeSchedule> employeeSchedules)
        {
            foreach (var employee in employeeSchedules)
            {
                // If more than one employee with specific first name
                var matchingEmployees = employeeSchedules.Where(x => x.FirstName == employee.FirstName);
                if (matchingEmployees.Count() > 1)
                {
                    employee.DisplayName = GetDistinctName(employee, matchingEmployees, 1);
                }
                else
                {
                    employee.DisplayName = employee.FirstName;
                }
            }

            return employeeSchedules;
        }

        private string GetDistinctName(EmployeeSchedule subject, IEnumerable<EmployeeSchedule> matchingEmployees, int surnameCharacters)
        {
            // End if there's only one match or surname's finished
            if (matchingEmployees.Count(x => x.LastName.Substring(0, surnameCharacters) == subject.LastName.Substring(0, surnameCharacters)) == 1)
            {
                return $"{subject.FirstName} {subject.LastName.Substring(0, surnameCharacters)}.";
            }
            else if (surnameCharacters >= subject.LastName.Length)
            {
                return $"{subject.FirstName} {subject.LastName}";
            }

            return GetDistinctName(subject, matchingEmployees, surnameCharacters + 1);
        }

        // Start/Run tests and some context menu functions
        public bool CheckNoOneEditingOrCurrentlyEditing(User? user)
        {
            var isEditing = IsEditMode(user);

            var canPerform = !IsAnyUserEditing() || isEditing;

            return canPerform;
        }

        public bool IsEditMode(User? user)
        {
            if (user is null)
                return false;

            var isEdit = schedulerEditModeService.MatchesCurrentEditingUser(user);

            return isEdit;
        }

        public User? GetCurrentEditingUser()
        {
            return schedulerEditModeService.GetCurrentEditingUser();
        }

        public bool IsAnyUserEditing()
        {
            return schedulerEditModeService.GetCurrentEditingUser() != null;
        }

        public bool CheckCurrentUserIsEditing(User? user)
        {
            return schedulerEditModeService.MatchesCurrentEditingUser(user);
        }

        public void SetIsEditMode(User? user)
        {
            if (user is null)
                return;

            var isEdit = schedulerEditModeService.MatchesCurrentEditingUser(user);

            if (isEdit)
            {
                schedulerEditModeService.RemoveCurrentEditingUser();
            }
            else
            {
                schedulerEditModeService.SetCurrentEditingUser(user);
            }
        }
    }
}
