namespace Bridge.Models
{
    public class EmailNotificationInfo
    {
        public bool IsHTML { get; set; } = default;
        public string Body { get; set; } = string.Empty;
        public string SenderTitle { get; set; } = string.Empty;   // Defaults to 'Nexus Notifications'
        public string Subject { get; set; } = string.Empty;
        public string? SenderEmail { get; set; } = default;        // Defaults to nexus email service
        public List<string> Recipients { get; set; } = [];
        public List<string> CCRecipients { get; set; } = [];
    }
}
