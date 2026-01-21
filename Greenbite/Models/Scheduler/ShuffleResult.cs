namespace Bridge.Models.Scheduler
{
    public class ShuffleResult
    {
        public int ScheduleItemId { get; set; }
        public int UserId { get; set; }
        public DateTime StartDate { get; set; }
        public DateTime ExpectedEndDate { get; set; }
        public float StartHour { get; set; }
        public float ExpectedEndHour { get; set; }
        public float Duration { get; set; }
        public bool IsDueToExceedDay { get; set; }
        public ScheduleItem OldScheduleItem { get; set; }

        public override bool Equals(object? obj)
        {
            ShuffleResult other = obj as ShuffleResult;
            if (other == null) 
                return false;

            bool itemIdEqual = ScheduleItemId == other.ScheduleItemId;
            bool userIdEqual = UserId == other.UserId;
            bool startDateEqual = StartDate.Date.CompareTo(other.StartDate.Date) == 0;
            bool expectedEndDateEqual = ExpectedEndDate.Date.CompareTo(other.ExpectedEndDate.Date) == 0;
            bool startHourEqual = StartHour == other.StartHour;
            bool expectedEndHourEqual = ExpectedEndHour == other.ExpectedEndHour;
            bool durationEqual = Duration == other.Duration;

            return itemIdEqual && userIdEqual && startDateEqual && expectedEndDateEqual && startHourEqual && expectedEndHourEqual && durationEqual;
        }

        public override int GetHashCode()
        {
            return HashCode.Combine(ScheduleItemId,
                UserId,
                StartDate,
                ExpectedEndDate,
                ExpectedEndHour,
                StartDate,
                ExpectedEndHour,
                Duration);
        }
    }
}
