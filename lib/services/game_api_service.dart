
import 'dart:convert';

import 'package:http/http.dart' as http;

import '../models/game_model.dart';

class GameApiService {
  // Alamat utama API FreeToGame
  static const String baseUrl = 'https://www.freetogame.com/api';

  // Mengambil seluruh daftar game dari API

  Future<List<Game>> fetchGames({
    String? category,
    String? platform,
  }) async {
    // Menyiapkan parameter filter API
    final Map<String, String> queryParameters = {};

    // Filter berdasarkan genre
    if (category != null && category.isNotEmpty) {
      queryParameters['category'] = category;
    }

    // Filter berdasarkan platform
    if (platform != null && platform != 'all') {
      queryParameters['platform'] = platform;
    }

    // Membentuk URL API beserta parameter filter
    final url = Uri.parse('$baseUrl/games').replace(
      queryParameters: queryParameters.isEmpty
          ? null
          : queryParameters,
    );

    try {
      // Mengirim permintaan GET
      final response = await http.get(url);

      if (response.statusCode != 200) {
        throw Exception(
          'Gagal mengambil data game. '
              'Status code: ${response.statusCode}',
        );
      }

      // Mengubah respons JSON
      final List<dynamic> jsonData = jsonDecode(
        utf8.decode(response.bodyBytes),
      );

      // Mengubah JSON menjadi objek Game
      final List<Game> games = jsonData.map((item) {
        return Game.fromJson(item as Map<String, dynamic>);
      }).toList();

      return games;
    } catch (e) {
      throw Exception(
        'Terjadi kesalahan saat mengambil data game: $e',
      );
    }
  }

}
