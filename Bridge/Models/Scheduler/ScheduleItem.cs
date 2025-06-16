using Insight.Database;

namespace Bridge.Models.Scheduler
{
    public class ScheduleItem
    {
        [RecordId]
        public int ScheduleItemId { get; set; }
        public User User { get; set; }
        public int? UserId { get; set; }
        public float? StartHour { get; set; } = null;
        public float EstimatedDuration { get; set; }
        public DateTime? StartDate { get; set; }
        public DateTime? CompletionDate { get; set; }
        public DateTime? RunDate { get; set; }
        public bool IsSubcontract { get; set; } = false;
        public string CustomName { get; set; }
        public string CellRGB { get; set; }
        public DateTime? ExpectedEndDate { get; set; }
        public float? ExpectedEndHour { get; set; }
        public int? TENumber { get; set; }
        public TestEquipment TestEquipment { get; set; }
        public decimal SubcontractQuote { get; set; }
        public bool IsLocked { get; set; } = false;
        public bool IsAnnualLeave { get; set; } = false;
    }
}
