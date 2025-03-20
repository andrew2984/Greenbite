namespace Bridge.Services
{
    public class PropertyRetrieverService
    {
        public object GetValue(object context, string nameOfProperty)
        {
            var propertyInfo = context.GetType().GetProperty(nameOfProperty);
            var value = propertyInfo.GetValue(context, null) ?? "";

            return value;
        }

        public string GetValueToString(object context, string nameOfProperty)
        {
            var value = GetValue(context, nameOfProperty);

            if (value is null)
                return $"({nameOfProperty} was null)";
            if (value is DateTime)
            {
                return ((DateTime)value).ToString("dd/MM/yyyy");
            }
            return value.ToString();
        }

        public Type GetPropType(object context, string nameOfProperty)
        {
            var propertyInfo = context.GetType().GetProperty(nameOfProperty);
            if (propertyInfo == null) return typeof(string);
            return propertyInfo.PropertyType;
        }

        public Dictionary<string, string> GetObjectFieldsDict(object context)
        {
            var objType = context.GetType();
            var propertiesInfo = objType.GetProperties();

            var result = new Dictionary<string, string>();

            foreach (var propertyInfo in propertiesInfo) 
            { 
                var value = GetValueToString(context, propertyInfo.Name);

                result.Add($"<<{propertyInfo.Name}>>", value);
            }

            return result;
        }

        public List<string> GetObjectPropNames(object context)
        {
            var objType = context.GetType();
            var propertiesInfo = objType.GetProperties();

            return propertiesInfo
                .Select(x => x.Name)
                .ToList();
        }
    }
}
