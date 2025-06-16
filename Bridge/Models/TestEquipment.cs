using Insight.Database;

namespace Bridge.Models
{
    public class TestEquipment
    {
        [RecordId]
        public int? TENumber { get; set; }
        public string? ManufacturerName { get; set; } = string.Empty;
        public string? Model { get; set; } = string.Empty;
        public string? Description { get; set; } = string.Empty;
        public DateTime? CalibrationDueDate { get; set; } = DateTime.MinValue;
        public string? DepartmentName { get; set; } = string.Empty;
        public string? DepartmentNumber { get; set; } = string.Empty;
        public string? Location { get; set; } = string.Empty;
        public string? EquipmentType { get; set; } = string.Empty;
        public string? CalibrationType { get; set; } = string.Empty;
        public float? EstimatedHoursToCalibrate = 0;
        public int EMCNumber { get; set; } = 0;
        public int INVNumber { get; set; } = 0;
        public string? SerialNumber { get; set; } = string.Empty;
        public string? JobNumber { get; set; } = string.Empty;
        public string? CPSNumber { get; set; } = string.Empty;
        public int TimesUsed { get; set; } = 0;
    }
}
