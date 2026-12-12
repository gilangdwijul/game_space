
import 'services/game_api_service.dart';

Future<void> main() async {
  final gameService = GameApiService();

  print('Menghubungkan ke API FreeToGame...');

  try {
    final games = await gameService.fetchGames();

    print('================================');
    print('KONEKSI API BERHASIL');
    print('================================');
    print('Jumlah game diterima: ${games.length}');
    print('');

    // Menampilkan maksimal 5 game pertama
    for (var i = 0; i < games.length && i < 5; i++) {
      final game = games[i];

      print('Game ${i + 1}');
      print('ID       : ${game.id}');
      print('Judul    : ${game.title}');
      print('Genre    : ${game.genre}');
      print('Platform : ${game.platform}');
      print('Developer: ${game.developer}');
      print('--------------------------------');
    }
  } catch (e) {
    print('================================');
    print('KONEKSI API GAGAL');
    print('================================');
    print(e);
  }
}
