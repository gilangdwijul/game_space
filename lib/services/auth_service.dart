
import 'dart:convert';
import 'dart:math';

import 'package:crypto/crypto.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AuthUser {
  final String id;
  final String username;

  const AuthUser({
    required this.id,
    required this.username,
  });

  factory AuthUser.fromJson(Map<String, dynamic> json) {
    return AuthUser(
      id: json['id'] as String,
      username: json['username'] as String,
    );
  }
}

class AuthService {
  static const String _accountsKey = 'gamespace_accounts';
  static const String _activeUserKey = 'gamespace_active_user';

  // Membuat salt acak untuk password.
  String _generateSalt() {
    final random = Random.secure();

    return List.generate(
      16,
          (_) => random.nextInt(256).toRadixString(16).padLeft(2, '0'),
    ).join();
  }

  // Menghasilkan hash password.
  String _hashPassword(String password, String salt) {
    final bytes = utf8.encode('$salt$password');
    return sha256.convert(bytes).toString();
  }

  // Membuat ID pengguna secara acak.
  String _generateUserId() {
    final random = Random.secure();

    return List.generate(
      16,
          (_) => random.nextInt(256).toRadixString(16).padLeft(2, '0'),
    ).join();
  }

  // Mengambil seluruh akun.
  Future<List<Map<String, dynamic>>> _getAccounts() async {
    final prefs = await SharedPreferences.getInstance();
    final data = prefs.getString(_accountsKey);

    if (data == null || data.isEmpty) {
      return [];
    }

    try {
      final decoded = jsonDecode(data) as List;

      return decoded
          .map((item) => Map<String, dynamic>.from(item as Map))
          .toList();
    } catch (_) {
      return [];
    }
  }

  // Menyimpan seluruh akun.
  Future<void> _saveAccounts(
      List<Map<String, dynamic>> accounts,
      ) async {
    final prefs = await SharedPreferences.getInstance();

    await prefs.setString(
      _accountsKey,
      jsonEncode(accounts),
    );
  }

  // Registrasi akun baru.
  Future<AuthUser> register({
    required String username,
    required String password,
  }) async {
    final cleanUsername = username.trim();

    if (cleanUsername.isEmpty) {
      throw Exception('Username tidak boleh kosong.');
    }

    if (password.length < 6) {
      throw Exception('Password minimal 6 karakter.');
    }

    final accounts = await _getAccounts();

    final usernameExists = accounts.any(
          (account) =>
      (account['username'] as String).toLowerCase() ==
          cleanUsername.toLowerCase(),
    );

    if (usernameExists) {
      throw Exception('Username sudah digunakan.');
    }

    final salt = _generateSalt();
    final userId = _generateUserId();

    final newAccount = {
      'id': userId,
      'username': cleanUsername,
      'salt': salt,
      'passwordHash': _hashPassword(password, salt),
    };

    accounts.add(newAccount);

    await _saveAccounts(accounts);

    return AuthUser(
      id: userId,
      username: cleanUsername,
    );
  }

  // Login pengguna.
  Future<AuthUser> login({
    required String username,
    required String password,
  }) async {
    final cleanUsername = username.trim();
    final accounts = await _getAccounts();

    final accountIndex = accounts.indexWhere(
          (account) =>
      (account['username'] as String).toLowerCase() ==
          cleanUsername.toLowerCase(),
    );

    if (accountIndex == -1) {
      throw Exception('Username atau password salah.');
    }

    final account = accounts[accountIndex];
    final salt = account['salt'] as String;
    final savedHash = account['passwordHash'] as String;

    final enteredHash = _hashPassword(password, salt);

    if (enteredHash != savedHash) {
      throw Exception('Username atau password salah.');
    }

    final user = AuthUser(
      id: account['id'] as String,
      username: account['username'] as String,
    );

    final prefs = await SharedPreferences.getInstance();

    await prefs.setString(_activeUserKey, user.id);

    return user;
  }

  // Mengambil pengguna yang sedang login.
  Future<AuthUser?> getCurrentUser() async {
    final prefs = await SharedPreferences.getInstance();
    final activeUserId = prefs.getString(_activeUserKey);

    if (activeUserId == null) {
      return null;
    }

    final accounts = await _getAccounts();

    final accountIndex = accounts.indexWhere(
          (account) => account['id'] == activeUserId,
    );

    if (accountIndex == -1) {
      await logout();
      return null;
    }

    final account = accounts[accountIndex];

    return AuthUser(
      id: account['id'] as String,
      username: account['username'] as String,
    );
  }

  // Logout pengguna.
  Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();

    await prefs.remove(_activeUserKey);
  }
}
