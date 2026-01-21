namespace Bridge.Services
{
    public class TENumberToStringService
    {
        public string GetTENumberString(int? teNumber, string defaultString = "")
        {
            if (!string.IsNullOrEmpty(defaultString) && teNumber is null)
                return defaultString;

            string numberString = teNumber.ToString() ?? string.Empty;
            return GetTENumberString(numberString, string.Empty);
        }

        public string GetTENumberString(string numberString, string defaultString = "")
        {
            if (!string.IsNullOrEmpty(defaultString) && string.IsNullOrEmpty(numberString))
                return defaultString;

            int teLength = 4;
            int numZeroes = teLength - numberString.Length;

            for (int i = 0; i < numZeroes; i++)
            {
                numberString = "0" + numberString;
            }

            return $"Task {numberString}";
        }

        public string GetTENumberStringNoTE(int? teNumber, string defaultString = "")
        {
            if (!string.IsNullOrEmpty(defaultString) && teNumber is null)
                return defaultString;

            string numberString = teNumber.ToString() ?? string.Empty;
            return GetTENumberStringNoTE(numberString, string.Empty);
        }

        public string GetTENumberStringNoTE(string numberString, string defaultString = "")
        {
            if (!string.IsNullOrEmpty(defaultString) && string.IsNullOrEmpty(numberString))
                return defaultString;

            int teLength = 4;
            int numZeroes = teLength - numberString.Length;

            for (int i = 0; i < numZeroes; i++)
            {
                numberString = "0" + numberString;
            }

            return numberString;
        }
    }
}
