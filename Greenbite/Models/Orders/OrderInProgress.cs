using Bridge.Models.Scheduler;
using Insight.Database;

namespace Bridge.Models.Orders
{
    public class OrderInProgress
    {
        [RecordId]
        public int OrderInProgressId { get; set; }
        public decimal? QuotePrice { get; set; }
        public byte[]? QuoteFile { get; set; }
        public string? QuoteFileName { get; set; }
        public byte[]? PurchaseOrderFile { get; set; }
        public string? PurchaseOrderFileName { get; set; }
        public DateTime DateStarted { get; set; }
        public DateTime? DateSent { get; set; }
        public int TestHouseId { get; set; }
        public TestHouse TestHouse { get; set; }
        public int ProgressStatus { get; set; }
        public List<int> ScheduleItemIds { get; set; }
        [ChildRecords]
        public List<ScheduleItem> ScheduleItems { get; set; }

        public string QuotePriceString => QuotePrice?.ToString("0.00") ?? "Awaiting Quote";
        public bool IsDeleted { get; set; }
    }
}
