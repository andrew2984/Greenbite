using Bridge.Models.Static;
using System.Reflection;

namespace Bridge.Services
{
    public class PropertyRetrieverService(TENumberToStringService teService)
    {
        public object GetPropValue(object context, string nameOfProperty)
        {
            var propertyInfo = context.GetType().GetProperty(nameOfProperty);
            var value = propertyInfo.GetValue(context, null) ?? "";

            return value;
        }

        public object GetFieldValue(Type context, string nameOfField)
        {
            var fieldInfo = context.GetField(nameOfField);
            var value = fieldInfo.GetValue(context) ?? "";

            return value;
        }

        public string GetValueToString(object context, string nameOfProperty)
        {
            var value = GetPropValue(context, nameOfProperty);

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

        public Dictionary<string, string> GetObjectPropsDict(object context)
        {
            var objType = context.GetType();
            var propertiesInfo = objType.GetProperties();

            var result = new Dictionary<string, string>();

            foreach (var propertyInfo in propertiesInfo) 
            { 
                var value = GetValueToString(context, propertyInfo.Name);

                switch (propertyInfo.Name)
                {
                    case "TENumber":
                        value = teService.GetTENumberString(value, "<<TENumber>>");
                        break;
                }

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

        public List<string> GetTypePropNames(Type objType)
        {
            var propertiesInfo = objType.GetProperties();

            return propertiesInfo
                .Select(x => x.Name)
                .ToList();
        }

        public List<string> GetStringFields(Type objType)
        {
            var result = objType
                .GetFields(BindingFlags.Public | BindingFlags.Static)
                .Where(x => x.FieldType == typeof(string))
                .Select(x => x.GetValue(null).ToString())
                .ToList();

            return result;
        }
    }
}
