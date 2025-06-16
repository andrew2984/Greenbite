using Insight.Database;

namespace Bridge.Models
{
    public class LoggerDiaryLineItem
    {
        [RecordId]
        public int LoggerDiaryLineItemId { get; set; }
        public DateTime Date { get; set; }
        public string LineContent { get; set; }
        [ParentRecordId]
        public int LoggerDiaryItemId { get; set; }
    }
}
