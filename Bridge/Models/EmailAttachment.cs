using Insight.Database;

namespace Bridge.Models
{
    public class EmailAttachment
    {
        [RecordId]
        public int EmailAttachmentId { get; set; }
        public string Filename { get; set; }
        public byte[] BinaryContent { get; set; }
        [ParentRecordId]
        public int EmailTemplateModelId { get; set; }
    }
}
