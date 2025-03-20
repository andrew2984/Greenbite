using Insight.Database;

namespace Bridge.Models
{
    public class EmailTemplateModel
    {
        [RecordId]
        public int EmailTemplateModelId { get; set; }
        public string TemplateName { get; set; }
        public string Subject { get; set; }
        public string Content { get; set; }
        public string Type { get; set; }
        [ChildRecords]
        public List<EmailAttachment> Attachments { get; set; }
    }
}
