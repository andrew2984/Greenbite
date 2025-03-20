using Bridge.Models.Scheduler;
using Insight.Database;

namespace Bridge.Models
{
    public class LoggerItem
    {
        [RecordId]
        public int LoggerItemId { get; set; }
        public string CMSNumber { get; set; }
        public DateTime? DateApproved { get; set; }
        public TestEquipment TestEquipment { get; set; }
        public int TENumber { get; set; }
        public ScheduleItem ScheduleItem { get; set; }
        public int ScheduleItemId {  get; set; }
        public User User { get; set; }
        public int UserId { get; set; }
    }
}
