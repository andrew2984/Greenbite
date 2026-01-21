using Insight.Database;

namespace Bridge.Models.Logger
{
    public class LoggerStatus
    {
        [RecordId]
        public int LoggerStatusId { get; set; }
        public string LoggerStatusName { get; set; }
        public string LoggerStatusRGB { get; set; }
    }
}
