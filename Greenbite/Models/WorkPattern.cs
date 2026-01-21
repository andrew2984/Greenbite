namespace Bridge.Models
{
    public class WorkPattern
    {
        public int WorkPatternId { get; set; }
        public float MondayHours { get; set; }
        public float TuesdayHours { get; set; }
        public float WednesdayHours { get; set;}
        public float ThursdayHours { get; set; }
        public float FridayHours { get; set; }
        public float SaturdayHours { get; set; }
        public float SundayHours { get; set; }
        public DateTime StartDate { get; set; }
        public DateTime? EndDate { get; set; }
        public bool IsOvertime { get; set; } = false;
        public int UserId { get; set; }
        public string FirstName { get; set; }
        public string LastName { get; set; }

        public WorkPattern() { }

        public WorkPattern(int workPatternId, int userId, float workHours, DateTime startDate, DateTime? endDate)
        {
            WorkPatternId = workPatternId;
            MondayHours = workHours;
            TuesdayHours = workHours;
            WednesdayHours = workHours;
            ThursdayHours = workHours;
            FridayHours = workHours;
            SaturdayHours = workHours;
            SundayHours = workHours;
            StartDate = startDate;
            EndDate = endDate;
            UserId = userId;
        }

        public WorkPattern(int workPatternId, int userId, float workWeekHours, float weekendHours, DateTime startDate, DateTime? endDate)
        {
            WorkPatternId = workPatternId;
            MondayHours = workWeekHours;
            TuesdayHours = workWeekHours;
            WednesdayHours = workWeekHours;
            ThursdayHours = workWeekHours;
            FridayHours = workWeekHours;
            SaturdayHours = weekendHours;
            SundayHours = weekendHours;
            StartDate = startDate;
            EndDate = endDate;
            UserId = userId;
        }
    }
}
