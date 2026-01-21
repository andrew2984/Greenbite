using Bridge.Services.API.Interface;
using Microsoft.AspNetCore.Authorization;
using Microsoft.AspNetCore.Mvc;

namespace Bridge.Services.API
{
    [ApiController]
    [Route("api/[controller]")]
    public class TestMeController : ControllerBase, ITestMeController
    {
        [HttpGet("test")]
        [AllowAnonymous]
        public IActionResult GetTestMe()
        {
            //var result = await _api.GetTestMe(myInt);
            return Ok(123);
        }

        [HttpGet("{myInt}")]
        [AllowAnonymous]
        public IActionResult GetTestMe(int myInt)
        {
            //var result = await _api.GetTestMe(myInt);
            return Ok(myInt);
        }
    }
}
