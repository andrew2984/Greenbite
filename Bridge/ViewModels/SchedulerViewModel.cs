using AutoMapper.Internal;
using Bridge.Models;
using Bridge.Models.Scheduler;
using Bridge.Repositories.Contracts;
using Microsoft.IdentityModel.Tokens;
using MudBlazor;

namespace Bridge.ViewModels
{
    public class SchedulerViewModel : ViewModelBase
    {
        public List<EmployeeSchedule> EmployeeSchedules { get; set; } = new();
        public List<ScheduleItem> DropZoneScheduleItems { get; set; } = new();
        public List<ScheduleItem> SubcontractScheduleItems { get; set; } = new();
        public List<User> Users { get; set; } = new();
        public ScheduleItem? DragPayload { get; set; }
        public int PayloadDestinationEmployeeId { get; set; }
        public int PayloadSourceEmployeeId { get; set; }
        public float PayloadDestinationStartHour { get; set; }
        public bool IsDragging { get; set; }
        public Action? SchedulesUpdated { get; set; }
        public ISchedulerRepository schedulerRepo { get; set; }
        public IUserRepository userRepo { get; set; }
        public DateTime? SelectedDate { get; set; } = null;

        public SchedulerViewModel(ISchedulerRepository schedulerRepo, IUserRepository userRepo)
        {
            this.schedulerRepo = schedulerRepo;
            this.userRepo = userRepo;
        }

        public async Task PopulateSchedules()
        {
            Users = await userRepo.GetAllUsers();
            List<ScheduleItem> scheduleItems = await schedulerRepo.GetDropZoneScheduleItemsByDate(SelectedDate);

            if (scheduleItems.IsNullOrEmpty())
                return;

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

            EmployeeSchedules = employeeSchedules;
            DropZoneScheduleItems = scheduleItems
                .Where(x => x.UserId is null && !x.IsSubcontract)
                .ToList();
            SubcontractScheduleItems = scheduleItems
                .Where(x => x.IsSubcontract)
                .ToList();

            SchedulesUpdated?.Invoke();
        }

        public List<List<float>> GetBundledBlankItemCellStartHours(int employeeId)
        {
            var scheduleItems = EmployeeSchedules
                .First(x => x.UserId == employeeId).ScheduleItems;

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

            foreach (var work in scheduleItems.OrderBy(x => x.StartHour))
            {
                float start = work.StartHour ?? 0;
                float end = start + work.EstimatedDuration;

                preliminary = preliminary
                    .Where(x => start > x || x >= end)
                    .ToList();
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
        public float SetMostSuitableScheduleDrop(List<List<float>> bundles, float startHour, float duration, int destinationEmployeeId)
        {
            int minCount = (int)Math.Round(duration * 2, 0);

            var validStartTimes = bundles
                .Where(x => x.Count >= minCount)
                .SelectMany(x => x.Take(x.Count + 1 - minCount));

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
            }

            return nearestValidStartTime;
        }

        public async Task ScheduleItemDropped(int itemId, int? destinationEmployeeId, float? destinationStartHour, DateTime? startDate)
        {
            await schedulerRepo.UpdateScheduleItemDropped(itemId, destinationEmployeeId, destinationStartHour, startDate);

            DragPayload = null;
            IsDragging = false;

            await PopulateSchedules();
        }

        public async Task SaveChangedDuration(int itemId, float duration)
        {
            await schedulerRepo.UpdateScheduleItemDuration(itemId, duration);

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
                CompletionDate = dateRange.End
            };

            await schedulerRepo.CreateScheduleItem(scheduleItem);

            await PopulateSchedules();
        }

        public async Task SetRunDate(int scheduleItemId)
        {
            await schedulerRepo.UpdateScheduleItemRunDate(scheduleItemId, DateTime.Now);

            await PopulateSchedules();
        }

        public async Task SetCompletionDate(int scheduleItemId)
        {
            await schedulerRepo.UpdateScheduleItemCompletionDate(scheduleItemId, DateTime.Now);

            await PopulateSchedules();
        }

        public async Task SetIsSubcontract(int scheduleItemId, bool isSubcontract)
        {
            await schedulerRepo.UpdateScheduleItemIsSubcontract(scheduleItemId, isSubcontract);

            DragPayload = null;
            IsDragging = false;

            await PopulateSchedules();
        }
    }
}
