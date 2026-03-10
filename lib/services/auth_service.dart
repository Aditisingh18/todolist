import 'dart:convert';
import 'package:http/http.dart' as http;

class AuthService {

  final String apiKey = "YOUR_FIREBASE_API_KEY";

  Future<String> login(String email, String password) async {

    final url =
        "https://identitytoolkit.googleapis.com/v1/accounts:signInWithPassword?key=$apiKey";

    final response = await http.post(
      Uri.parse(url),
      body: jsonEncode({
        "email": email,
        "password": password,
        "returnSecureToken": true
      }),
    );

    final data = jsonDecode(response.body);

    if (response.statusCode == 200) {
      return data["localId"];
    }

    throw Exception(data["error"]["message"]);
  }

  Future<void> signup(String email, String password) async {

    final url =
        "https://identitytoolkit.googleapis.com/v1/accounts:signUp?key=$apiKey";

    final response = await http.post(
      Uri.parse(url),
      body: jsonEncode({
        "email": email,
        "password": password,
        "returnSecureToken": true
      }),
    );

    if (response.statusCode != 200) {
      final data = jsonDecode(response.body);
      throw Exception(data["error"]["message"]);
    }
  }
}