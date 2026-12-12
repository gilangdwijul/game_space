
import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../models/game_model.dart';
import 'auth_service.dart';

class HistoryService {
  final AuthService _authService = AuthService();

  // Mengambil key berdasarkan ID pengguna yang sedang login.
  Future<String> _getHistoryKey() async {
    final user = await _authService.getCurrentUser();

    if (user == null) {
      throw Exception('Pengguna belum login.');
    }

    return 'game_history_${user.id}';
  }

  // Mengambil riwayat game milik pengguna aktif.
  Future<List<Game>> getHistory() async {
    final prefs = await SharedPreferences.getInstance();
    final historyKey = await _getHistoryKey();

    final savedData = prefs.getString(historyKey);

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

  // Menambahkan game ke riwayat pengguna aktif.
  Future<void> addToHistory(Game game) async {
    final prefs = await SharedPreferences.getInstance();
    final historyKey = await _getHistoryKey();

    final history = await getHistory();

    // Menghapus game yang sama agar tidak ada duplikasi.
    history.removeWhere((item) => item.id == game.id);

    // Game yang baru dibuka ditempatkan paling atas.
    history.insert(0, game);

    // Membatasi riwayat maksimal 50 game.
    if (history.length > 50) {
      history.removeRange(50, history.length);
    }

    final encodedHistory = history
        .map((item) => item.toJson())
        .toList();

    await prefs.setString(
      historyKey,
      jsonEncode(encodedHistory),
    );
  }

  // Menghapus game tertentu dari riwayat.
  Future<void> removeHistory(int gameId) async {
    final prefs = await SharedPreferences.getInstance();
    final historyKey = await _getHistoryKey();

    final history = await getHistory();

    history.removeWhere((game) => game.id == gameId);

    final encodedHistory = history
        .map((game) => game.toJson())
        .toList();

    await prefs.setString(
      historyKey,
      jsonEncode(encodedHistory),
    );
  }

  // Menghapus seluruh riwayat pengguna aktif.
  Future<void> clearHistory() async {
    final prefs = await SharedPreferences.getInstance();
    final historyKey = await _getHistoryKey();

    await prefs.remove(historyKey);
  }
}
