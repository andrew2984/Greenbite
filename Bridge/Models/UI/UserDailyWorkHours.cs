namespace Bridge.Models.UI
{
    public class UserDailyWorkHours
    {
        public User User { get; set; }
        public float WorkHours { get; set; }
        public DayOfWeek DayOfWeek { get; set; }
        public DateTime Date { get; set; }
    }
}
