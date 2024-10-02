using Insight.Database;

namespace Bridge.Models.Scheduler
{
    public class ScheduleItem
    {
        [RecordId]
        public int ScheduleItemId { get; set; }
        public TestEquipment TestEquipment { get; set; }
        public User User { get; set; }
        public int? TestEquipmentId { get; set; }
        public int? UserId { get; set; }
        public string TENumber => TestEquipment?.TENumber ?? "Annual Leave";
        public float? StartHour { get; set; } = null;
        public float EstimatedDuration { get; set; }
        public DateTime? StartDate { get; set; }
        public DateTime? CompletionDate { get; set; }
        public DateTime? RunDate { get; set; }
        public bool IsSubcontract { get; set; } = false;
        public string CellRGB { get; set; }
    }
}
