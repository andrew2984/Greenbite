using Insight.Database;

namespace Bridge.Models
{
    public class InvoiceStatus
    {
        [RecordId]
        public int InvoiceStatusId { get; set; }
        public string InvoiceStatusName { get; set; }
        public string InvoiceStatusRGB { get; set; }
    }
}
