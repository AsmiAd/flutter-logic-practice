import 'package:shared_preferences/shared_preferences.dart';

class AuthService {
  static const String emailKey = 'email';
  static const String passwordKey = 'password';
  static const String loginKey = 'isLoggedIn';

  Future<void> register({
    required String email,
    required String password,
  }) async {
    final prefs = await SharedPreferences.getInstance();

    await prefs.setString(emailKey, email);
    await prefs.setString(passwordKey, password);

    await prefs.setBool(loginKey, true);
  }

  Future<bool> hasAccount() async {
    final prefs = await SharedPreferences.getInstance();

    return prefs.containsKey(emailKey);
  }

  Future<bool> login({required String email, required String password}) async {
    final prefs = await SharedPreferences.getInstance();

    final savedEmail = prefs.getString(emailKey);
    final savedPassword = prefs.getString(passwordKey);

    if (email == savedEmail && password == savedPassword) {
      await prefs.setBool(loginKey, true);
      return true;
    }

    return false;
  }

  Future<bool> isLoggedIn() async {
    final prefs = await SharedPreferences.getInstance();

    return prefs.getBool(loginKey) ?? false;
  }

  Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();

    await prefs.setBool(loginKey, false);
  }
}
