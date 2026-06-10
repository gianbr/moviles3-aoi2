using integradora.DTOs;
using integradora.Helpers;
using integradora.Models;
using integradora.Services;
using Microsoft.AspNetCore.Mvc;

namespace integradora.Controllers
{
    [ApiController]
    [Route("api/auth")]
    public class AuthController(AuthService authService, TokenProvider tokenProvider) : ControllerBase
    {
        [HttpPost("register")]
        public async Task<ActionResult> Register([FromBody] Usuario usuario)
        {
            var existeEmail = await authService.ExisteEmail(usuario.Email);

            if (existeEmail)
            {
                return BadRequest("El email ya se encuentra registrado");
            }

            var nuevoUsuario = await authService.Register(usuario);

            return Ok(nuevoUsuario);
        }

        [HttpPost("login")]
        public async Task<ActionResult> Login([FromBody] LoginRequest request)
        {
            var usuario = await authService.Login(request);

            if (usuario == null)
            {
                return Unauthorized("Credenciales inválidas");
            }

            var token = tokenProvider.GenerarToken(usuario);

            return Ok(new
            {
                token
            });
        }
    }
}