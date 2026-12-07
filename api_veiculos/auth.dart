
class AuthService {
  static const String token = 'aula15_token_2026';

  static bool validar(String? authorization) {
    return authorization == 'Bearer $token';
  }
}
