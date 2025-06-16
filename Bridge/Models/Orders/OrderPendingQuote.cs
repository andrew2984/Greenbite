using Bridge.Models.Scheduler;
using Insight.Database;

namespace Bridge.Models.Orders
{
    public class OrderPendingQuote
    {
        [RecordId]
        public int PendingQuoteId { get; set; }
        public decimal? QuotePrice { get; set; }
        public byte[] QuoteEmail { get; set; }
        public string QuoteFileName { get; set; }
        public DateTime DateSent { get; set; }
        public int TestHouseId { get; set; }
        public TestHouse TestHouse { get; set; }
        public List<int> ScheduleItemIds { get; set; }
        [ChildRecords]
        public List<ScheduleItem> ScheduleItems { get; set; }

        public string QuotePriceString => QuotePrice?.ToString("0.00") ?? "Awaiting Quote";
    }
}
