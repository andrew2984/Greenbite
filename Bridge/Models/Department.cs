using Insight.Database;

namespace Bridge.Models
{
    public class Department
    {
        [RecordId]
        public int DepartmentId { get; set; }
        public string DepartmentName { get; set; }
        public string DepartmentNumber { get; set; }
        public string DepartmentRGB { get; set; }
        public string ISRContact { get; set; }
        public string StatusMonitorContact { get; set; }
        public string SchedulerContact { get; set; }
    }
}
