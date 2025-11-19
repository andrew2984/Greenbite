using Microsoft.AspNetCore.Components.Forms;

namespace Bridge.Services
{
    public class FileHandlerService
    {
        // 5MB
        private const long maxFileSize = 1024 * 1024 * 5;

        public async Task<byte[]> ReadBytes(IBrowserFile file, long size = maxFileSize)
        {
            using (var stream = file.OpenReadStream(size))
            {
                using (var memory = new MemoryStream())
                {
                    await stream.CopyToAsync(memory);
                    return memory.ToArray();
                }
            }
        }
    }
}
