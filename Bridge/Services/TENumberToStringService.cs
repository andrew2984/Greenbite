namespace Bridge.Services
{
    public class TENumberToStringService
    {
        public string GetTENumberString(int? teNumber, string defaultString = "")
        {
            if (!string.IsNullOrEmpty(defaultString) && teNumber is null)
                return defaultString;

            int teLength = 4;
            string numberString = teNumber.ToString() ?? string.Empty;
            int numZeroes = teLength - numberString.Length;

            for (int i = 0; i < numZeroes; i++)
            {
                numberString = "0" + numberString;
            }

            return $"TE{numberString}";
        }

        public string GetTENumberString(string numberString, string defaultString = "")
        {
            if (!string.IsNullOrEmpty(defaultString))
                return defaultString;

            int teLength = 4;
            int numZeroes = teLength - numberString.Length;

            for (int i = 0; i < numZeroes; i++)
            {
                numberString = "0" + numberString;
            }

            return $"TE{numberString}";
        }
    }
}
