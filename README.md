# Actividad Obligatoria Integradora Nº 2 - Programación de Aplicaciones Móviles III

## Alumno
Gianluca Brunner

## Backend
Proyecto Web API desarrollado en .NET 8.

Incluye:
- Entity Framework Core Database First
- SQL Server
- Autenticación JWT
- Endpoints protegidos con Authorize
- Swagger

## Frontend
Proyecto Flutter.

Incluye:
- Dio
- SharedPreferences
- Interceptor JWT
- Registro de usuario
- Login
- Listado de contactos
- Alta de contactos
- Búsqueda por ID
- Edición de contactos

## Ejecución del backend

```bash
cd integradora
dotnet run
```

## http://localhost:5238/swagger

## Ejecución del frontend

```bash
cd integradora_flutter
flutter pub get
flutter run -d chrome
```