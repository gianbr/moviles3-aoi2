using integradora.Models;

namespace integradora.Services
{
  public class ContactoService
  {
    private readonly List<Contacto> _contactos;

    public ContactoService()
    {
      _contactos = new List<Contacto>
            {
                new Contacto
                {
                    Id = 1,
                    Nombre = "Juan",
                    Apellido = "Pérez",
                    Telefono = "3430000001",
                    Email = "juan@example.com"
                },
                new Contacto
                {
                    Id = 2,
                    Nombre = "Ana",
                    Apellido = "Gómez",
                    Telefono = "3430000002",
                    Email = "ana@example.com"
                }
            };
    }

    public List<Contacto> ObtenerTodos()
    {
      return _contactos;
    }

    public Contacto? ObtenerPorId(int id)
    {
      return _contactos.FirstOrDefault(c => c.Id == id);
    }

    public Contacto Crear(Contacto contacto)
    {
      contacto.Id = _contactos.Any() ? _contactos.Max(c => c.Id) + 1 : 1;
      _contactos.Add(contacto);
      return contacto;
    }

    public bool Editar(int id, Contacto contacto)
    {
      var contactoExistente = ObtenerPorId(id);

      if (contactoExistente == null)
      {
        return false;
      }

      contactoExistente.Nombre = contacto.Nombre;
      contactoExistente.Apellido = contacto.Apellido;
      contactoExistente.Telefono = contacto.Telefono;
      contactoExistente.Email = contacto.Email;

      return true;
    }

    public bool Eliminar(int id)
    {
      var contacto = ObtenerPorId(id);

      if (contacto == null)
      {
        return false;
      }

      _contactos.Remove(contacto);
      return true;
    }
  }
}