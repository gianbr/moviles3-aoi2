import 'package:shared_preferences/shared_preferences.dart';
import 'api_service.dart';

class AuthService {
  Future<bool> register(String email, String password) async {
    final response = await ApiService.dio.post(
      '/api/auth/register',
      data: {
        'id': 0,
        'email': email,
        'password': password,
      },
    );

    return response.statusCode == 200;
  }

  Future<bool> login(String email, String password) async {
    final response = await ApiService.dio.post(
      '/api/auth/login',
      data: {
        'email': email,
        'password': password,
      },
    );

    final token = response.data['token'];

    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('token', token);

    return true;
  }

  Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('token');
  }
}