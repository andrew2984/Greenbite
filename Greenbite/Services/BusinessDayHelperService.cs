using Bridge.Models;

namespace Bridge.Services
{
    public class BusinessDayHelperService
    {
        public DateTime AddBusinessDays(DateTime date, int days)
        {
            if (days < 0)
            {
                throw new ArgumentException("days cannot be negative", "days");
            }

            if (days == 0) return date;

            if (date.DayOfWeek == DayOfWeek.Saturday)
            {
                date = date.AddDays(2);
                days -= 1;
            }
            else if (date.DayOfWeek == DayOfWeek.Sunday)
            {
                date = date.AddDays(1);
                days -= 1;
            }

            date = date.AddDays(days / 5 * 7);
            int extraDays = days % 5;

            if ((int)date.DayOfWeek + extraDays > 5)
            {
                extraDays += 2;
            }

            return date.AddDays(extraDays);

        }

        public WorkPattern? GetNearestWorkPattern(List<WorkPattern> workPatterns, User user, DateTime startDate)
        {
            return GetNearestWorkPattern(workPatterns, user.UserId, startDate);
        }

        public WorkPattern? GetNearestWorkPattern(List<WorkPattern> workPatterns, int userId, DateTime startDate)
        {
            List<WorkPattern> userPatterns = workPatterns
                .Where(x => x.UserId == userId)
                .ToList();

            return userPatterns
                .LastOrDefault(x => IsBetweenDates(startDate, x.StartDate, x.EndDate));
        }

        public bool IsBetweenDates(DateTime subject, DateTime start, DateTime? end)
        {
            if (subject.Date >= start.Date)
            {
                if (end is DateTime notNullEnd)
                {
                    return subject.Date <= notNullEnd.Date;
                }
                else return true;
            }

            return false;
        }

        public float GetWorkPatternDayHour(DayOfWeek dayOfWeek, WorkPattern workPattern)
        {
            switch (dayOfWeek)
            {
                case DayOfWeek.Monday:
                    return workPattern.MondayHours;
                case DayOfWeek.Tuesday:
                    return workPattern.TuesdayHours;
                case DayOfWeek.Wednesday:
                    return workPattern.WednesdayHours;
                case DayOfWeek.Thursday:
                    return workPattern.ThursdayHours;
                case DayOfWeek.Friday:
                    return workPattern.FridayHours;
                case DayOfWeek.Saturday:
                    return workPattern.SaturdayHours;
                case DayOfWeek.Sunday:
                    return workPattern.SundayHours;
                default:
                    return 0;
            }
        }

        public float GetDefaultWorkPatternDayHour(DayOfWeek dayOfWeek)
        {
            switch (dayOfWeek)
            {
                case DayOfWeek.Monday:
                    return 7.5f;
                case DayOfWeek.Tuesday:
                    return 7.5f;
                case DayOfWeek.Wednesday:
                    return 7.5f;
                case DayOfWeek.Thursday:
                    return 7.5f;
                case DayOfWeek.Friday:
                    return 7.5f;
                case DayOfWeek.Saturday:
                    return 0;
                case DayOfWeek.Sunday:
                    return 0;
                default:
                    return 0;
            }
        }
    }
}
