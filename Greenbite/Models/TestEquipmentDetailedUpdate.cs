namespace Bridge.Models
{
    public class TestEquipmentDetailedUpdate
    {
        // General
        public int TENumber { get; set; }
        public int? ManufacturerId { get; set; }
        public int? EquipmentTypeId { get; set; }
        public string? SerialNumber { get; set; }
        public string? VersionNumber { get; set; }
        public string? ModelName { get; set; }
        public string? Description { get; set; }
        public string? Firmware { get; set; }
        public string? GeneralComments { get; set; }
        public string? DepartmentNumber { get; set; }
        public int? EMC { get; set; }
        public int? INV { get; set; }

        // Cal
        public string? CalibrationTypeId { get; set; }
        public bool StatusInHouse { get; set; }
        public bool StatusInRepair { get; set; }
        public bool StatusInstability { get; set; }
        public int? LastCalById { get; set; }
        public DateTime? LastCalOn { get; set; }
        public float? CalDuration { get; set; }
        public float? CalDurationEng { get; set; }
        public string? CalRepNo { get; set; }
        public decimal? CalCost { get; set; }
        public int? CalPeriodMonths { get; set; }
        public int? CalExtensionPeriodDays { get; set; }
        public DateTime? CalExpiryDate { get; set; }
        public bool CalApproval { get; set; }
        public DateTime? DateSent { get; set; }
        public DateTime? DateReturned { get; set; }
        public bool ACPowered { get; set; }
        public int? PATTestedById { get; set; }
        public DateTime? PATTestDate { get; set; }
        public int? CalProcedureId { get; set; }
        public string? CalRange { get; set; }
        public string? CalComments { get; set; }

        // Finance
        public decimal? PurchaseCost { get; set; }
        public DateTime? PurchaseDate { get; set; }
        public DateTime? WarrantyExpiryDate { get; set; }
        public string? R3AssetNo { get; set; }
        public decimal? ReplacementCost { get; set; }
        public DateTime? EstimationDate { get; set; }
    }
}
