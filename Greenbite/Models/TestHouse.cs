using Insight.Database;

namespace Bridge.Models
{
    public class TestHouse
    {
        [RecordId]
        public int TestHouseId { get; set; }
        public string TestHouseName { get; set; }
        public string Address { get; set; }
        public string ContactNumber { get; set; }
        public string Email { get; set; }
        public bool RequiresJobNumbers { get; set; } = false;
        public string JobNumberName { get; set; }
        [ChildRecords]
        public List<TestHouseContact> TestHouseContacts { get; set; }
    }
}
