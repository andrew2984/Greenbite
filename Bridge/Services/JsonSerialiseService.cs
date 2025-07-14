using Newtonsoft.Json;

namespace Bridge.Services
{
    public class JsonSerialiseService
    {
        public string SerialiseObject(object? obj)
        {
            if (obj is null)
                return string.Empty;
            string output = JsonConvert.SerializeObject(obj);
            return output;
        }

        public T? DeserializeObject<T>(string json)
        {
            if (string.IsNullOrWhiteSpace(json))
                return default;
            var output = JsonConvert.DeserializeObject(json);
            if (output is null)
                return default;
            return (T)output;
        }
    }
}
