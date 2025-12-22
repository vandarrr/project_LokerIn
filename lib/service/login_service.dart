import '../helpers/user_info.dart';

class LoginResult {
  final bool success;
  final String? error;
  // error bisa:
  // "username"  → jika username salah
  // "password"  → jika password salah
  // "both"      → jika keduanya salah
  // null        → jika login berhasil

  LoginResult({required this.success, this.error});
}

class LoginService {
  Future<LoginResult> login(String username, String password) async {
    const correctUsername = 'rizky@gmail.com';
    const correctPassword = 'user';

    // Jika keduanya salah
    if (username != correctUsername && password != correctPassword) {
      return LoginResult(success: false, error: "both");
    }

    // Jika username salah saja
    if (username != correctUsername) {
      return LoginResult(success: false, error: "username");
    }

    // Jika password salah saja
    if (password != correctPassword) {
      return LoginResult(success: false, error: "password");
    }

    // Jika semuanya benar
    await UserInfo().setToken("user");
    await UserInfo().setUserID("1");
    await UserInfo().setUsername("user");

    return LoginResult(success: true);
  }
}
