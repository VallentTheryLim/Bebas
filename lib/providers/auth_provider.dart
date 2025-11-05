
import 'package:flutter/foundation.dart';
import '../core/storage.dart';

class AuthProvider with ChangeNotifier {
  String? _email;
  String? get email => _email;
  bool get isSignedIn => _email != null;

  AuthProvider() {
    _bootstrap();
  }

  Future<void> _bootstrap() async {
    _email = await AppStorage.getAuthEmail();
    notifyListeners();
  }

  Future<void> signIn(String email, String password) async {
    if (email.trim().isEmpty || password.isEmpty) {
      throw Exception('Email/password tidak boleh kosong');
    }
    await AppStorage.setAuthEmail(email.trim());
    _email = email.trim();
    notifyListeners();
  }

  Future<void> signUp(String email, String password) async {
    if (email.trim().isEmpty || password.length < 4) {
      throw Exception('Password minimal 4 karakter');
    }
    await AppStorage.setAuthEmail(email.trim());
    _email = email.trim();
    notifyListeners();
  }

  Future<void> signOut() async {
    await AppStorage.setAuthEmail(null);
    _email = null;
    notifyListeners();
  }
}
