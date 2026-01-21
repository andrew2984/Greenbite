using Insight.Database;

namespace Bridge.Models.Logger
{
    public class LoggerCorrectionFileLine
    {
        [RecordId]
        public int LoggerCorrectionFileLineId { get; set; }
        public string CorrectionFile { get; set; }
        public string FileName { get; set; }
        [ParentRecordId]
        public int LoggerDiaryItemId { get; set; }
    }
}
