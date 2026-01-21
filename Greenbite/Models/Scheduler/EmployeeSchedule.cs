using Insight.Database;

namespace Bridge.Models.Scheduler
{
    public class EmployeeSchedule
    {
        public User Employee { get; set; }
        public string DisplayName {  get; set; }
        public int UserId => Employee.UserId;
        public string FirstName => Employee.FirstName;
        public string LastName => Employee.LastName;
        [ChildRecords]
        public List<ScheduleItem> ScheduleItems { get; set; }
    }
}
