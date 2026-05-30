using Microsoft.AspNetCore.Mvc;
using Bai1.Data;

namespace Bai1.Controllers
{
    [ApiController]
    [Route("api")]
    public class ResultController : ControllerBase
    {
        private readonly AppDbContext _context;

        public ResultController(AppDbContext context)
        {
            _context = context;
        }

        [HttpGet("results/{userID}")]
        public IActionResult GetResults(int userID)
        {
            var results = _context.Results
                .Where(r => r.UserID == userID)
                .ToList();

            return Ok(results);
        }
    }
}