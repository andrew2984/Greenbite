namespace Bridge.Models
{
    public class Label
    {
        public string PlantNumber { get; set; }
        public string CalibrationReferenceNumber { get; set; }
        public DateTime CalibrationDate { get; set; }
        public DateTime CalibrationExpiryDate { get; set; }
        public string StabilityRating { get; set; }
        public bool IsUKAS { get; set; }
    }
}
