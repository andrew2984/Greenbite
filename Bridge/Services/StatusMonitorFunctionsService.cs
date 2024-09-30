using Bridge.Models.Scheduler;

namespace Bridge.Services
{
    public class StatusMonitorFunctionsService
    {
        private float workdayEndHour = 17;
        private float workdayDuration = 7.5f;

        public float GetScheduleItemProgress(ScheduleItem scheduleItem)
        {
            return GetScheduleItemProgress(scheduleItem.RunDate ?? DateTime.MinValue, scheduleItem.CompletionDate = scheduleItem.CompletionDate, scheduleItem.EstimatedDuration);
        }

        public DateTime GetEstimatedEndDate(ScheduleItem scheduleItem)
        {
            return GetEstimatedEndDate(scheduleItem.RunDate ?? DateTime.MinValue, scheduleItem.EstimatedDuration);
        }

        public DateTime GetEstimatedEndDate(DateTime runDate, float estimatedDuration)
        {
            float firstDayHoursRemaining = GetFirstDayHoursRemaining(runDate);

            if (estimatedDuration < firstDayHoursRemaining)
                return runDate.AddHours(estimatedDuration);

            int numDays = (int)((estimatedDuration - firstDayHoursRemaining) / workdayDuration);
            int remainingHours = (int)((estimatedDuration - firstDayHoursRemaining) % workdayDuration);
            int numWeeks = numDays / 7;
            // Add two days for each week due to weekends
            numDays += numWeeks * 2;

            var result = runDate.AddDays(numDays);
            result = runDate.AddHours(remainingHours);

            // Handles cases where remaining difference is less than a full 7 
            if (runDate.Day > result.Day ||
                (runDate.Day == result.Day && runDate.TimeOfDay > result.TimeOfDay))
                result = result.AddDays(2);

            if (result.DayOfWeek == DayOfWeek.Saturday)
                result = result.AddDays(2);
            else if (result.DayOfWeek == DayOfWeek.Sunday)
                result = result.AddDays(1);

            return result;
        }

        public float GetScheduleItemProgress(DateTime runDate, DateTime? completionDate, float estimatedDuration)
        {
            if (completionDate != null) return 100;

            var estimatedEnd = GetEstimatedEndDate(runDate, estimatedDuration);

            var remainingHours = (estimatedEnd - DateTime.Now).TotalHours;
            var expectedHours = (estimatedEnd - runDate).TotalHours;

            return (float)((remainingHours * 100) / expectedHours);
        }

        private float GetFirstDayHoursRemaining(DateTime runDate) =>
            workdayEndHour - runDate.Hour - (runDate.Minute / 60);
    }
}
