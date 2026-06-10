import '../models/contacto.dart';
import 'api_service.dart';

class ContactoService {
  Future<List<Contacto>> obtenerContactos() async {
    final response = await ApiService.dio.get('/minimal/contactos');

    final List data = response.data;

    return data.map((json) => Contacto.fromJson(json)).toList();
  }

  Future<Contacto> obtenerPorId(int id) async {
    final response = await ApiService.dio.get('/api/contacto/$id');

    return Contacto.fromJson(response.data);
  }

  Future<void> agregarContacto(Contacto contacto) async {
    await ApiService.dio.post(
      '/api/contacto/add',
      data: contacto.toJson(),
    );
  }

  Future<void> editarContacto(int id, Contacto contacto) async {
    await ApiService.dio.put(
      '/api/contacto/edit/$id',
      data: contacto.toJson(),
    );
  }
}