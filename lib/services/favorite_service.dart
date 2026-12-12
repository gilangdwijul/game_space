
import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../models/game_model.dart';
import 'auth_service.dart';

class FavoriteService {
  final AuthService _authService = AuthService();

  // Mengambil key berdasarkan ID pengguna yang sedang login.
  Future<String> _getFavoriteKey() async {
    final user = await _authService.getCurrentUser();

    if (user == null) {
      throw Exception('Pengguna belum login.');
    }

    return 'favorite_games_${user.id}';
  }

  // Mengambil seluruh game favorit milik pengguna aktif.
  Future<List<Game>> getFavoriteGames() async {
    final prefs = await SharedPreferences.getInstance();
    final favoriteKey = await _getFavoriteKey();

    final String? savedData = prefs.getString(favoriteKey);

    if (savedData == null || savedData.isEmpty) {
      return [];
    }

    try {
      final List<dynamic> decodedData = jsonDecode(savedData);

      return decodedData
          .map(
            (item) => Game.fromJson(
          Map<String, dynamic>.from(item),
        ),
      )
          .toList();
    } catch (e) {
      return [];
    }
  }

  // Memeriksa apakah game sudah menjadi favorit.
  Future<bool> isFavorite(int gameId) async {
    final favoriteGames = await getFavoriteGames();

    return favoriteGames.any((game) => game.id == gameId);
  }

  // Menambahkan atau menghapus game dari favorit.
  Future<void> toggleFavorite(Game game) async {
    final prefs = await SharedPreferences.getInstance();
    final favoriteKey = await _getFavoriteKey();

    final favoriteGames = await getFavoriteGames();

    final existingIndex = favoriteGames.indexWhere(
          (item) => item.id == game.id,
    );

    if (existingIndex != -1) {
      favoriteGames.removeAt(existingIndex);
    } else {
      favoriteGames.add(game);
    }

    final List<Map<String, dynamic>> encodedGames =
    favoriteGames.map((item) => item.toJson()).toList();

    await prefs.setString(
      favoriteKey,
      jsonEncode(encodedGames),
    );
  }

  // Menghapus game tertentu dari favorit.
  Future<void> removeFavorite(int gameId) async {
    final prefs = await SharedPreferences.getInstance();
    final favoriteKey = await _getFavoriteKey();

    final favoriteGames = await getFavoriteGames();

    favoriteGames.removeWhere((game) => game.id == gameId);

    final encodedGames = favoriteGames
        .map((game) => game.toJson())
        .toList();

    await prefs.setString(
      favoriteKey,
      jsonEncode(encodedGames),
    );
  }

  // Menghapus seluruh daftar favorit pengguna aktif.
  Future<void> clearFavorites() async {
    final prefs = await SharedPreferences.getInstance();
    final favoriteKey = await _getFavoriteKey();

    await prefs.remove(favoriteKey);
  }
}
