using System;
using System.Collections.Generic;

namespace integradora.Models;

public partial class Contacto
{
    public int Id { get; set; }

    public string Nombre { get; set; } = null!;

    public string? Apellido { get; set; }

    public string Telefono { get; set; } = null!;

    public string? Email { get; set; }

    public string? Domicilio { get; set; }

    public DateTime? FechaNacimiento { get; set; }

    public string? Genero { get; set; }

    public int UsuarioId { get; set; }
}
