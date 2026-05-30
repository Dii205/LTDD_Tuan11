using Microsoft.AspNetCore.Mvc;
using Bai1.Data;
using Bai1.Models;

namespace Bai1.Controllers
{
    [ApiController]
    [Route("api")]
    public class AuthController : ControllerBase
    {
        private readonly AppDbContext _context;

        public AuthController(AppDbContext context)
        {
            _context = context;
        }

        // LOGIN
        [HttpPost("login")]
        public IActionResult Login([FromBody] LoginModel model)
        {
            var user = _context.Users.FirstOrDefault(u =>
                u.Username == model.Username &&
                u.Password == model.Password);

            if (user == null)
            {
                return Unauthorized("Sai tài khoản hoặc mật khẩu");
            }

            return Ok(new
            {
                UserID = user.UserID,
                FullName = user.FullName
            });
        }

        // REGISTER
        [HttpPost("register")]
        public IActionResult Register([FromBody] RegisterModel model)
        {
            var checkUser = _context.Users.FirstOrDefault(u =>
                u.Username == model.Username ||
                u.Email == model.Email);

            if (checkUser != null)
            {
                return BadRequest("Tài khoản hoặc email đã tồn tại");
            }

            var user = new User
            {
                FullName = model.FullName,
                Username = model.Username,
                Password = model.Password,
                PhoneNumber = model.PhoneNumber,
                Address = model.Address,
                Email = model.Email,
                DateOfBirth = model.DateOfBirth
            };

            _context.Users.Add(user);
            _context.SaveChanges();

            return Ok("Đăng ký thành công");
        }

        // FORGOT PASSWORD
        [HttpPost("forgot-password")]
        public IActionResult ForgotPassword([FromBody] ForgotPasswordModel model)
        {
            var user = _context.Users.FirstOrDefault(u =>
                u.Email == model.Email);

            if (user == null)
            {
                return NotFound("Email không tồn tại");
            }

            return Ok("Đã gửi email lấy lại mật khẩu");
        }
    }
}
