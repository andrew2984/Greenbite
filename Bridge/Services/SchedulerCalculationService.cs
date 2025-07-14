using Bridge.Exceptions;
using Bridge.Models;
using Bridge.Models.Scheduler;
using Bridge.Models.UI;
using Bridge.Repositories.Contracts;

namespace Bridge.Services
{
    public class SchedulerCalculationService
    {
        BusinessDayHelperService businessDayHelperService;
        ISchedulerRepository repo;

        public SchedulerCalculationService(BusinessDayHelperService businessDayHelperService, ISchedulerRepository repo) 
        {
            this.businessDayHelperService = businessDayHelperService;
            this.repo = repo;
        }

        // Returns most suitable start hour or -1 if not found
        public float GetMostSuitableScheduleDrop(List<List<float>> bundles, float startHour, float duration, int destinationEmployeeId, int additionalDays, float dayMaxHours)
        {
            int minCount = (int)Math.Round(duration * 2, 0);

            if (additionalDays == 1)
            {
                var hi = true;
            }

            /*var validStartTimes = bundles
                .Where(x => x.Count >= minCount)
                .SelectMany(x => x.Take(x.Count + 1 - minCount));*/

            var validStartTimes = bundles
                .SelectMany(x => x);

            float adjustedMaxHours = dayMaxHours - 0.5f;

            // Allow timeslots in the last bundle if it includes the end of the day
            if (bundles.Count > 0 && bundles.Last().Contains(adjustedMaxHours))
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

            return nearestValidStartTime;
        }

        // Expected end hour assuming no conflicts
        public ExpectedEndDateHour GetExpectedEndDateHour(DateTime? startDateNullable, float? startHourNullable, float? durationNullable, int employeeId, List<User> users, List<WorkPattern> allWorkPatterns)
        {
            var result = new ExpectedEndDateHour();

            if (startDateNullable is not DateTime startDate ||
                startHourNullable is not float startHour ||
                durationNullable is not float duration)
            {
                return null;
            }


            var userDailyWorkHours = GetRelevantUserDailyWorkHours(users, employeeId, startDate, allWorkPatterns);
            result = GetExpectedEndDateHour(startDate, startHour, duration, userDailyWorkHours);

            return result;
        }

        public ExpectedEndDateHour GetExpectedEndDateHour(DateTime? startDateNullable, float? startHourNullable, float? durationNullable, List<UserDailyWorkHours> userDailyWorkHours)
        {
            var result = new ExpectedEndDateHour();

            if (startDateNullable is not DateTime startDate ||
                startHourNullable is not float startHour ||
                durationNullable is not float duration)
            {
                return null;
            }

            DateTime? endDate = null;
            float? endHour = null;
            bool isEndOfDay = false;
            float sum = 0;
            bool isFirst = true;
            for (int i = 0; i < userDailyWorkHours.Count; i++)
            {
                var userDayWork = userDailyWorkHours[i];

                if (userDayWork.Date < startDate.Date)
                    continue;
                else if (userDayWork.Date == startDate.Date && startHour >= userDayWork.WorkHours)
                {
                    startHour = 0;
                    continue;
                }

                if (sum < duration)
                {
                    if (isFirst)
                    {
                        sum += userDayWork.WorkHours - startHour;
                        isFirst = false;
                    }
                    else
                        sum += userDayWork.WorkHours;
                }

                if (sum >= duration)
                {
                    var overrunHours = duration - (sum - userDayWork.WorkHours);

                    if (overrunHours <= userDayWork.WorkHours)
                    {
                        endDate = userDayWork.Date;
                        endHour = overrunHours;
                        isEndOfDay = overrunHours == userDayWork.WorkHours;
                        break;
                    }
                }
            }

            result.ExpectedEndDate = endDate;
            result.ExpectedEndHour = endHour;
            result.IsEndOfDay = isEndOfDay;

            return result;
        }

        private List<UserDailyWorkHours> GetRelevantUserDailyWorkHours(List<User> users, int employeeId, DateTime startDate, List<WorkPattern> allWorkPatterns)
        {
            var subjects = users
                .Where(x => x.UserId == employeeId)
                .ToList();

            int dayLimit = 100;

            var userWorkPatternDict = GetDayWorkPatternDict(allWorkPatterns, subjects, startDate, dayLimit);
            return userWorkPatternDict[employeeId];
        }

        public Dictionary<int, List<UserDailyWorkHours>> GetDayWorkPatternDict(List<WorkPattern> workPatterns, List<User> users, DateTime? selectedDateNullable, int days)
        {
            Dictionary<int, List<UserDailyWorkHours>> result = new();

            var workPatternsDict = workPatterns
                .GroupBy(x => x.UserId)
                .Where(x => users.Select(y => y.UserId).Contains(x.Key))
                .ToDictionary(x => x.Key, x => x.ToList());

            foreach (var user in users)
            {
                if (!workPatternsDict.ContainsKey(user.UserId))
                    workPatternsDict.Add(user.UserId, new List<WorkPattern>());
            }

            foreach (var userWorkPattern in workPatternsDict)
            {
                List<UserDailyWorkHours> userDailyWorkHours = new List<UserDailyWorkHours>();

                var userNullable = users.FirstOrDefault(x => x.UserId == userWorkPattern.Key);
                if (userNullable is User user && selectedDateNullable is DateTime selectedDate)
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
                                WorkPatternId = closest.WorkPatternId,
                                User = user,
                                Date = workingDate,
                                DayOfWeek = dayOfWeek,
                                WorkHours = workingHours,
                                HasOvertime = closest.IsOvertime
                            };

                            userDailyWorkHours.Add(newUserDailyWorkHours);
                        }
                        else
                        {
                            var newUserDailyWorkHours = new UserDailyWorkHours()
                            {
                                WorkPatternId = null,
                                User = user,
                                Date = workingDate,
                                DayOfWeek = dayOfWeek,
                                WorkHours = businessDayHelperService.GetDefaultWorkPatternDayHour(dayOfWeek),
                                HasOvertime = false
                            };

                            userDailyWorkHours.Add(newUserDailyWorkHours);
                        }
                    }
                }

                result[userWorkPattern.Key] = userDailyWorkHours;
            }

            return result;
        }

        public List<ShuffleResult> GetShuffledScheduleItems(int scheduleItemId, List<ScheduleItem> futureScheduleItems, DateTime startDate, float startHour, float duration, int employeeId, List<User> users, List<WorkPattern> allWorkPatterns, ScheduleItem scheduleItem, bool checkAll = false)
        {
            List<ShuffleResult> shuffledResult = new();

            futureScheduleItems = futureScheduleItems
                .Where(x => x.ScheduleItemId != scheduleItemId)
                .OrderBy(x => x.StartDate?.Date)
                .ThenBy(x => x.StartHour)
                .ToList();

            var userDailyWorkHours = GetRelevantUserDailyWorkHours(users, employeeId, startDate, allWorkPatterns);
            var prevExpectedEndDateHour = GetExpectedEndDateHour(startDate, startHour, duration, userDailyWorkHours);

            var dayWorkHour = userDailyWorkHours.FirstOrDefault(x => x.Date.Date == startDate.Date);
            if (dayWorkHour != null && dayWorkHour.WorkHours <= startHour)
            {
                shuffledResult.Add(new ShuffleResult()
                {
                    ScheduleItemId = scheduleItemId,
                    UserId = employeeId,
                    StartDate = GetNextWorkingDay(startDate, userDailyWorkHours),
                    ExpectedEndDate = (DateTime)prevExpectedEndDateHour.ExpectedEndDate,
                    StartHour = 0,
                    ExpectedEndHour = (float)prevExpectedEndDateHour.ExpectedEndHour,
                    Duration = duration,
                    OldScheduleItem = scheduleItem
                });
            }
            else
            {
                shuffledResult.Add(new ShuffleResult()
                {
                    ScheduleItemId = scheduleItemId,
                    UserId = employeeId,
                    StartDate = startDate,
                    ExpectedEndDate = (DateTime)prevExpectedEndDateHour.ExpectedEndDate,
                    StartHour = startHour,
                    ExpectedEndHour = (float)prevExpectedEndDateHour.ExpectedEndHour,
                    Duration = duration,
                    OldScheduleItem = scheduleItem
                });
            }

            foreach (var futureItem in futureScheduleItems)
            {
                if (futureItem.StartDate?.Date < startDate ||
                    (futureItem.StartDate?.Date == startDate && futureItem.StartHour <= startHour))
                {
                    var futureEndDate = futureItem.ExpectedEndDate?.Date;
                    var futureEndHour = futureItem.ExpectedEndHour;
                    var prevEndDate = prevExpectedEndDateHour.ExpectedEndDate?.Date;
                    var prevEndHour = prevExpectedEndDateHour.ExpectedEndHour;

                    // If one item is somehow inside of another
                    if (futureEndDate > prevEndDate ||
                        futureEndDate == prevEndDate && futureEndHour > prevEndHour)
                    {
                        throw new ShuffleFailedException(ShuffleFailedReason.ConcurrentUserConflict);
                    }
                    else continue;
                }

                bool hasOverlap = futureItem.StartDate?.Date < prevExpectedEndDateHour.ExpectedEndDate?.Date ||
                    (futureItem.StartDate?.Date == prevExpectedEndDateHour.ExpectedEndDate?.Date && futureItem.StartHour < prevExpectedEndDateHour.ExpectedEndHour);

                bool exceedsDay = futureItem.ExpectedEndHour > userDailyWorkHours.FirstOrDefault(x => x.Date.Date == futureItem.ExpectedEndDate).WorkHours;
                if (checkAll || hasOverlap || exceedsDay)
                {
                    // Shuffle failed as it would affect locked item
                    if (hasOverlap && futureItem.IsLocked)
                        throw new ShuffleFailedException(futureItem);
                    else
                    {
                        DateTime newStartDate;
                        float newStartHour;
                        if (hasOverlap)
                        {
                            newStartDate = (DateTime)prevExpectedEndDateHour.ExpectedEndDate;
                            newStartHour = (float)prevExpectedEndDateHour.ExpectedEndHour;
                        }
                        else
                        {
                            newStartDate = (DateTime)futureItem.StartDate;
                            newStartHour = (float)futureItem.StartHour;
                        }

                        if (prevExpectedEndDateHour.IsEndOfDay)
                        {
                            newStartDate = GetNextWorkingDay(newStartDate, userDailyWorkHours);
                            newStartHour = 0;
                        }

                        prevExpectedEndDateHour = GetExpectedEndDateHour(newStartDate, newStartHour, futureItem.EstimatedDuration, userDailyWorkHours);
                        
                        if (newStartDate.Date != futureItem.StartDate?.Date ||
                            newStartHour != futureItem.StartHour ||
                            prevExpectedEndDateHour.ExpectedEndDate != futureItem.ExpectedEndDate ||
                            prevExpectedEndDateHour.ExpectedEndHour != futureItem.ExpectedEndHour)
                            shuffledResult.Add(new ShuffleResult()
                            {
                                ScheduleItemId = futureItem.ScheduleItemId,
                                UserId = (int)futureItem.UserId,
                                StartDate = newStartDate,
                                StartHour = newStartHour,
                                ExpectedEndDate = (DateTime)prevExpectedEndDateHour.ExpectedEndDate,
                                ExpectedEndHour = (float)prevExpectedEndDateHour.ExpectedEndHour,
                                Duration = futureItem.EstimatedDuration,
                                IsDueToExceedDay = exceedsDay,
                                OldScheduleItem = futureItem
                            });
                    }
                }
                else
                {
                    if (checkAll)
                        continue;
                    else break;
                }
            }

            return shuffledResult;
        }

        public DateTime GetNextWorkingDay(DateTime initialStartDate, List<UserDailyWorkHours> userDailyWorkHours)
        {
            for (int i = 0; i < userDailyWorkHours.Count; i++)
            {
                var userDayWork = userDailyWorkHours[i];

                if (userDayWork.Date <= initialStartDate.Date)
                    continue;

                if (userDayWork.WorkHours > 0)
                    return userDayWork.Date;
            }

            throw new Exception();
        }
    }
}
