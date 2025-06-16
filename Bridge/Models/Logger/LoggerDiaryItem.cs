using Bridge.Models.Logger;
using Bridge.Models.Scheduler;
using Insight.Database;

namespace Bridge.Models
{
    public class LoggerDiaryItem
    {
        [RecordId]
        public int LoggerDiaryItemId { get; set; }
        public string ReportNumber { get; set; }
        public string ReportNumberFull { get; set; }
        public decimal Temperature { get; set; }
        public decimal Humidity { get; set; }
        public decimal Voltage { get; set; }
        public decimal WarmUpTime { get; set; }
        public List<LoggerDiaryLineItem> LineItems { get; set; }

        public List<LoggerCorrectionFileLine> CorrectionFileLines { get; set; }
        public int LoggerItemId { get; set; }
        public User User { get; set; }
        public int UserId { get; set; }

        public string CMSNumber { get; set; }
        public TestEquipment TestEquipment { get; set; }
        public int TENumber { get; set; }
        public string Description { get; set; }
        public string Model { get; set; }
        public string SerialNumber { get; set; }
        public string Customer { get; set; }

        public LoggerDiaryLineItem LineItemHelper { get; set; }
        public LoggerCorrectionFileLine CorrectionFileLineHelper { get; set; }
    }
}
