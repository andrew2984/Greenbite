using Bridge.Models;

namespace Bridge.Services
{
    public class RgbHelperService
    {
        // Turns rgb(1,2,3) into an array of 1 2 3
        public int[] RgbStringToArray(string rgb)
        {
            return rgb
                .Substring(4, rgb.Length - 5)
                .Split(',')
                .Select(x => int.Parse(x))
                .ToArray();
        }
    }
}
