namespace Bridge.Models
{
    public class ActionLog
    {
        public int ActionLogId { get; set; }
        public DateTime DateTime { get; set; }
        public string ObjectName { get; set; }
        public int InnerObjectId { get; set; }
        public string OldObjectJson { get; set; }
        public string NewObjectJson { get; set; }
        public bool IsUndo { get; set; }
        public int UserId { get; set; }
    }
}
