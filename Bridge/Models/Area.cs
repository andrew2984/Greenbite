namespace Bridge.Models
{
    public class Area
    {
        public int AreaId { get; set; }
        public string AreaDescription { get; set; }
        public string BarcodeText { get; set; }
        public bool ForUseInTEdB { get; set; }
        public bool ForUseInMachTS { get; set; }
        public int SiteId { get; set; }
    }
}
