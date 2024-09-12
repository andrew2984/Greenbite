namespace Bridge.Models
{
    public class EquipmentStatus
    {
        public TestEquipment TestEquipment { get; set; }
        public string TENumber => TestEquipment?.TENumber ?? string.Empty;
        public string EquipmentName { get; set; } = string.Empty;
        public DateTime DateStarted { get; set; } = DateTime.MinValue;
        public DateTime EstimatedFinish { get; set; } = DateTime.MinValue;
        public string EngineerName { get; set; } = string.Empty;
        public string OwnerName { get; set; } = string.Empty;
        public string Status { get; set; } = string.Empty;
        public string Desciption { get; set; } = string.Empty;
    }
}