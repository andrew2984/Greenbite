using Bridge.Components.Pages;

namespace Bridge.ViewModels
{
    public class AssetViewModel
    {
        public int PreviousTENumber { get; set; } = 0;

        public byte[]? Image = null;
        public string SpecificationName = string.Empty;
        public byte[]? Specification = null;
        public string ManualName = string.Empty;
        public byte[]? Manual = null;

        public List<Commissioning> CommList = new(); 
    }
}
