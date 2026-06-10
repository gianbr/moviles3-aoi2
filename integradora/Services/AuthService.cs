using integradora.DTOs;
using integradora.Models;
using Microsoft.EntityFrameworkCore;

namespace integradora.Services
{
    public class AuthService
    {
        private readonly DbA358b2Pam3Context _context;

        public AuthService(DbA358b2Pam3Context context)
        {
            _context = context;
        }

        public async Task<Usuario?> Login(LoginRequest request)
        {
            return await _context.Usuarios.FirstOrDefaultAsync(u =>
                u.Email == request.Email && u.Password == request.Password);
        }

        public async Task<bool> ExisteEmail(string email)
        {
            return await _context.Usuarios.AnyAsync(u => u.Email == email);
        }

        public async Task<Usuario> Register(Usuario usuario)
        {
            _context.Usuarios.Add(usuario);
            await _context.SaveChangesAsync();

            return usuario;
        }
    }
}