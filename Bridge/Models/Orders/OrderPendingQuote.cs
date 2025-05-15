using Insight.Database;

namespace Bridge.Models.Orders
{
    public class OrderPendingQuote
    {
        [RecordId]
        public int OrderPendingQuoteId { get; set; }
        public DateTime DateSent { get; set; }
        public decimal QuotePrice { get; set; }
        public byte[] QuoteEmail { get; set; }
        public int ScheduleItemId { get; set; }
        public int TestHouseId { get; set; }
    }
}
