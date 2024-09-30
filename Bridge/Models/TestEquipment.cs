using Insight.Database;

namespace Bridge.Models
{
    public class TestEquipment
    {
        [RecordId]
        public int TestEquipmentId { get; set; }
        public string TENumber { get; set; } = string.Empty;
        public string ManufacturerName { get; set; } = string.Empty;
        public string ModelNo { get; set; } = string.Empty;
        public DateTime CalibrationExpiration { get; set; } = DateTime.MinValue;
        public string Department { get; set; } = string.Empty;
    }
}
