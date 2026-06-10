using integradora.Models;
using Microsoft.AspNetCore.Authorization;
using Microsoft.AspNetCore.Mvc;
using Microsoft.EntityFrameworkCore;

namespace integradora.Controllers
{
    [ApiController]
    [Route("api/contacto")]
    [Authorize]
    public class ContactosController : ControllerBase
    {
        private readonly DbA358b2Pam3Context _context;

        public ContactosController(DbA358b2Pam3Context context)
        {
            _context = context;
        }

        [HttpGet("{id}")]
        public async Task<ActionResult<Contacto>> ObtenerPorId(int id)
        {
            var contacto = await _context.Contactos.FindAsync(id);

            if (contacto == null)
            {
                return NotFound();
            }

            return Ok(contacto);
        }

        [HttpPost("add")]
        public async Task<ActionResult<Contacto>> Agregar([FromBody] Contacto contacto)
        {
            _context.Contactos.Add(contacto);
            await _context.SaveChangesAsync();

            return CreatedAtAction(nameof(ObtenerPorId), new { id = contacto.Id }, contacto);
        }

        [HttpPut("edit/{id}")]
        public async Task<ActionResult> Editar(int id, [FromBody] Contacto contacto)
        {
            var contactoExistente = await _context.Contactos.FindAsync(id);

            if (contactoExistente == null)
            {
                return NotFound();
            }

            contactoExistente.Nombre = contacto.Nombre;
            contactoExistente.Apellido = contacto.Apellido;
            contactoExistente.Telefono = contacto.Telefono;
            contactoExistente.Email = contacto.Email;
            contactoExistente.Domicilio = contacto.Domicilio;
            contactoExistente.FechaNacimiento = contacto.FechaNacimiento;
            contactoExistente.Genero = contacto.Genero;
            contactoExistente.UsuarioId = contacto.UsuarioId;

            await _context.SaveChangesAsync();

            return NoContent();
        }
    }
}