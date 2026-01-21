namespace Bridge.Models.Static
{
    public static class EmailTypesStatic
    {
        public static List<Type> FOR = new() { typeof(WorkloadItem) };
        public static List<Type> SubcontractRequest = new() { typeof(TestHouse) , typeof(WorkloadItem)};
    }

    public static class EmailTypesStringStatic
    {
        public const string FOR = "FOR";
        public const string SubcontractRequest = "SubcontractRequest";
    }
}
