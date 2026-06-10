import 'package:flutter/material.dart';
import 'models/contacto.dart';
import 'services/auth_service.dart';
import 'services/contacto_service.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      home: HomePage(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final authService = AuthService();
  final contactoService = ContactoService();

  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  List<Contacto> contactos = [];
  String mensaje = '';

  Future<void> registrar() async {
    try {
      await authService.register(emailController.text, passwordController.text);

      setState(() {
        mensaje = 'Usuario registrado correctamente';
      });
    } catch (e) {
      setState(() {
        mensaje = 'Error al registrar: $e';
      });
    }
  }

  Future<void> login() async {
    try {
      await authService.login(emailController.text, passwordController.text);

      setState(() {
        mensaje = 'Login correcto. Token guardado.';
      });
    } catch (e) {
      setState(() {
        mensaje = 'Error al iniciar sesión: $e';
      });
    }
  }

  Future<void> cargarContactos() async {
    try {
      final resultado = await contactoService.obtenerContactos();

      setState(() {
        contactos = resultado;
        mensaje = 'Contactos cargados';
      });
    } catch (e) {
      setState(() {
        mensaje = 'Error al cargar contactos: $e';
      });
    }
  }

  Future<void> agregarContacto() async {
    try {
      final contacto = Contacto(
        nombre: 'Gian',
        apellido: 'Brunner (Flutter)',
        telefono: '3430000000',
        email: 'gian.flutter.test@mail.com',
        domicilio: 'Test desde Flutter',
        fechaNacimiento: '1998-01-01T00:00:00',
        genero: 'M',
        usuarioId: 1,
      );

      await contactoService.agregarContacto(contacto);
      await cargarContactos();

      setState(() {
        mensaje = 'Contacto agregado desde Flutter';
      });
    } catch (e) {
      setState(() {
        mensaje = 'Error al agregar contacto: $e';
      });
    }
  }

  Future<void> obtenerContactoPorId() async {
    try {
      final contacto = await contactoService.obtenerPorId(11);

      setState(() {
        mensaje =
            'Contacto encontrado: ${contacto.nombre} ${contacto.apellido}';
      });
    } catch (e) {
      setState(() {
        mensaje = 'Error al obtener contacto: $e';
      });
    }
  }

  Future<void> editarContacto() async {
    try {
      final contacto = Contacto(
        nombre: 'Gianluca Editado',
        apellido: 'Brunner Flutter Editado',
        telefono: '3431111111',
        email: 'gianluca.flutter.editado@mail.com',
        domicilio: 'Editado desde Flutter',
        fechaNacimiento: '1998-01-01T00:00:00',
        genero: 'M',
        usuarioId: 1,
      );

      await contactoService.editarContacto(11, contacto);
      await cargarContactos();

      setState(() {
        mensaje = 'Contacto editado correctamente';
      });
    } catch (e) {
      setState(() {
        mensaje = 'Error al editar contacto: $e';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('AOI2 - Flutter + API')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: emailController,
              decoration: const InputDecoration(labelText: 'Email'),
            ),
            TextField(
              controller: passwordController,
              decoration: const InputDecoration(labelText: 'Password'),
              obscureText: true,
            ),
            const SizedBox(height: 12),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                ElevatedButton(
                  onPressed: registrar,
                  child: const Text('Registrar'),
                ),
                ElevatedButton(onPressed: login, child: const Text('Login')),
                ElevatedButton(
                  onPressed: cargarContactos,
                  child: const Text('Cargar contactos'),
                ),
                ElevatedButton(
                  onPressed: agregarContacto,
                  child: const Text('Agregar contacto'),
                ),
                ElevatedButton(
                  onPressed: obtenerContactoPorId,
                  child: const Text('Buscar contacto'),
                ),
                ElevatedButton(
                  onPressed: editarContacto,
                  child: const Text('Editar contacto'),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Text(mensaje),
            const Divider(),
            Expanded(
              child: ListView.builder(
                itemCount: contactos.length,
                itemBuilder: (context, index) {
                  final contacto = contactos[index];

                  return ListTile(
                    title: Text(
                      '${contacto.id} - ${contacto.nombre} ${contacto.apellido}',
                    ),
                    subtitle: Text('${contacto.email} | ${contacto.telefono}'),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
