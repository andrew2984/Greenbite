using Bridge.Models.UI;
using System.Reflection;

namespace Bridge.Models.Static
{
    public static class SchedulerCellDisplayModeStatic
    {
        public const string TENumber = "TE Number";
        public const string Category = "Category";
        public const string Model = "Model";

        public static List<string> DisplayModeList =
            typeof(SchedulerCellDisplayModeStatic)
            .GetFields(BindingFlags.Public | BindingFlags.Static)
            .Where(x => x.FieldType == typeof(string))
            .Select(x => (string)x.GetValue(null))
            .ToList();
    }
}
