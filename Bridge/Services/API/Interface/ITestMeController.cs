
using Microsoft.AspNetCore.Mvc;

namespace Bridge.Services.API.Interface
{
    public interface ITestMeController
    {
        
        IActionResult GetTestMe(int myInt = 0);
    }
}
