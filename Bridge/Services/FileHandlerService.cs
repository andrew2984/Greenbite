using Microsoft.AspNetCore.Components.Forms;

namespace Bridge.Services
{
    public class FileHandlerService
    {
        public async Task<byte[]> ReadBytes(IBrowserFile file, long size)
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
