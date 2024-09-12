using Insight.Database;

namespace Bridge.Models.Scheduler
{
    public class EmployeeSchedule
    {
        public User Employee { get; set; }
        public int UserId => Employee.UserId;
        public string FirstName => Employee.FirstName;
        [ChildRecords]
        public List<ScheduleItem> ScheduleItems { get; set; }
    }
}
