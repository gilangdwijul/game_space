
import 'package:flutter/material.dart';

import '../models/game_model.dart';
import '../services/favorite_service.dart';
import 'game_detail_page.dart';

class FavoritePage extends StatefulWidget {
  const FavoritePage({super.key});

  @override
  State<FavoritePage> createState() => _FavoritePageState();
}

class _FavoritePageState extends State<FavoritePage> {
  final FavoriteService _favoriteService = FavoriteService();

  late Future<List<Game>> _favoriteGamesFuture;

  @override
  void initState() {
    super.initState();
    _favoriteGamesFuture = _loadFavoriteGames();
  }

  // Mengambil game favorit dari penyimpanan lokal
  Future<List<Game>> _loadFavoriteGames() {
    return _favoriteService.getFavoriteGames();
  }

  // Memuat ulang daftar favorit
  Future<void> _refreshFavorites() async {
    final future = _loadFavoriteGames();

    setState(() {
      _favoriteGamesFuture = future;
    });

    await future;
  }

  // Menghapus game dari favorit
  Future<void> _removeFavorite(Game game) async {
    try {
      await _favoriteService.removeFavorite(game.id);

      if (!mounted) return;

      await _refreshFavorites();

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            '${game.title} dihapus dari favorit.',
          ),
          duration: const Duration(seconds: 2),
        ),
      );
    } catch (e) {
      debugPrint('Gagal menghapus favorit: $e');

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Gagal menghapus game dari favorit.'),
        ),
      );
    }
  }

  // Membuka halaman detail game
  void _openGameDetail(Game game) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => GameDetailPage(game: game),
      ),
    ).then((_) {
      if (mounted) {
        _refreshFavorites();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'My Favorites',
          style: TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
        actions: [
          IconButton(
            onPressed: _refreshFavorites,
            tooltip: 'Muat ulang',
            icon: const Icon(Icons.refresh),
          ),
        ],
      ),
      body: FutureBuilder<List<Game>>(
        future: _favoriteGamesFuture,
        builder: (context, snapshot) {
          // Loading
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(
              child: CircularProgressIndicator(
                color: Color(0xFF9B35FF),
              ),
            );
          }

          // Error
          if (snapshot.hasError) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(
                      Icons.error_outline,
                      size: 60,
                      color: Colors.white54,
                    ),
                    const SizedBox(height: 15),
                    const Text(
                      'Gagal Memuat Favorit',
                      style: TextStyle(
                        fontSize: 19,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 18),
                    ElevatedButton.icon(
                      onPressed: _refreshFavorites,
                      icon: const Icon(Icons.refresh),
                      label: const Text('Coba Lagi'),
                    ),
                  ],
                ),
              ),
            );
          }

          final favoriteGames = snapshot.data ?? [];

          // Belum ada favorit
          if (favoriteGames.isEmpty) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(25),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(
                      Icons.favorite_border,
                      size: 75,
                      color: Colors.white38,
                    ),
                    const SizedBox(height: 18),
                    const Text(
                      'Belum Ada Game Favorit',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 9),
                    const Text(
                      'Tambahkan game ke favorit melalui '
                          'halaman Detail Game.',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: Colors.white70,
                        height: 1.5,
                      ),
                    ),
                    const SizedBox(height: 20),
                    OutlinedButton.icon(
                      onPressed: () => Navigator.pop(context),
                      icon: const Icon(Icons.explore),
                      label: const Text('Jelajahi Game'),
                    ),
                  ],
                ),
              ),
            );
          }

          // Daftar game favorit
          return RefreshIndicator(
            color: const Color(0xFF9B35FF),
            onRefresh: _refreshFavorites,
            child: ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: favoriteGames.length,
              itemBuilder: (context, index) {
                final game = favoriteGames[index];

                return Card(
                  margin: const EdgeInsets.only(bottom: 14),
                  clipBehavior: Clip.antiAlias,
                  child: InkWell(
                    onTap: () => _openGameDetail(game),
                    child: Row(
                      children: [
                        // Thumbnail game
                        Image.network(
                          game.thumbnail,
                          width: 115,
                          height: 125,
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stackTrace) {
                            return Container(
                              width: 115,
                              height: 125,
                              color: const Color(0xFF252038),
                              child: const Icon(
                                Icons.broken_image,
                                color: Colors.white54,
                                size: 35,
                              ),
                            );
                          },
                        ),

                        // Informasi game
                        Expanded(
                          child: Padding(
                            padding: const EdgeInsets.all(12),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  game.title,
                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis,
                                  style: const TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 15,
                                  ),
                                ),
                                const SizedBox(height: 7),
                                Text(
                                  game.genre,
                                  style: const TextStyle(
                                    color: Color(0xFFBE8AFF),
                                    fontSize: 12,
                                  ),
                                ),
                                const SizedBox(height: 5),
                                Text(
                                  game.platform,
                                  style: const TextStyle(
                                    color: Colors.white70,
                                    fontSize: 12,
                                  ),
                                ),
                                const SizedBox(height: 9),
                                const Text(
                                  'Lihat Detail',
                                  style: TextStyle(
                                    color: Color(0xFFBE8AFF),
                                    fontSize: 12,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),

                        // Hapus favorit
                        IconButton(
                          onPressed: () => _removeFavorite(game),
                          tooltip: 'Hapus favorit',
                          icon: const Icon(
                            Icons.favorite,
                            color: Colors.pinkAccent,
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}
