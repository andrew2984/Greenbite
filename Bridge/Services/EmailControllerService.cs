using Bridge.Models;
using Microsoft.AspNetCore.Components.Forms;
using System.Text;

namespace Bridge.Services
{
    public class EmailControllerService
    {
        public string ReadAsList(IFormFile file)
        {
            var result = new StringBuilder();
            using (var reader = new StreamReader(file.OpenReadStream()))
            {
                while (reader.Peek() >= 0)
                {
                    result.Append(reader.ReadLine());
                }
            }
            return result.ToString();
        }

        public async Task<string> Read(IBrowserFile file)
        {
            // Adds missing CodePages
            Encoding.RegisterProvider(CodePagesEncodingProvider.Instance);
            // Using ANSI Western European CodePage
            Encoding encoding = Encoding.GetEncoding(1252);

            using (var reader = new StreamReader(file.OpenReadStream(), encoding))
            {
                return await reader.ReadToEndAsync();
            }
        }

        public async Task<byte[]> ReadBytes(IBrowserFile file, int size = -1)
        {
            byte[] result;
            using (var memoryStream = new MemoryStream())
            {
                if (size > 0) await file.OpenReadStream(size).CopyToAsync(memoryStream);
                else await file.OpenReadStream().CopyToAsync(memoryStream);
                return memoryStream.ToArray();
            }
        }
    }
}
