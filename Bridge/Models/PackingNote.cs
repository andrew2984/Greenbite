using Insight.Database;

namespace Bridge.Models
{
    public class PackingNote
    {
        [RecordId]
        public int PackingNoteId { get; set; }
        public DateTime SendDate { get; set; }
        public string Recipient { get; set; }
        public string PackingNoteNumber { get; set; }
        public bool IsBearley { get; set; }
        [ChildRecords]
        public List<string> TENumbers { get; set; }
    }
}
