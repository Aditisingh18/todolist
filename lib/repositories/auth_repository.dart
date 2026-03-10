import '../services/auth_service.dart';

class AuthRepository {

  final AuthService service = AuthService();

  Future<String> login(String email, String password) {
    return service.login(email, password);
  }

  Future<void> signup(String email, String password) {
    return service.signup(email, password);
  }
}