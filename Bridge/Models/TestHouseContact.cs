using Insight.Database;

namespace Bridge.Models
{
    public class TestHouseContact
    {
        [RecordId]
        public int TestHouseContactId { get; set; }
        [ParentRecordId]
        public int TestHouseId { get; set; }
        public string EmailAddress { get; set; }
        public string? FirstName { get; set; }
        public string? LastName { get; set; }
    }
}
