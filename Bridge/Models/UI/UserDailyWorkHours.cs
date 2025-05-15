namespace Bridge.Models.UI
{
    public class UserDailyWorkHours
    {
        public int? WorkPatternId { get; set; }
        public User User { get; set; }
        public float WorkHours { get; set; }
        public DayOfWeek DayOfWeek { get; set; }
        public DateTime Date { get; set; }
        public bool HasOvertime { get; set; }
    }
}
