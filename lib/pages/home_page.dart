
import 'package:flutter/material.dart';

import '../models/game_model.dart';
import '../services/game_api_service.dart';
import 'game_list_page.dart';
import 'game_detail_page.dart';
import 'favorite_page.dart';
import 'history_page.dart';
import 'profile_page.dart';

const Color accentPurple = Color(0xFF9B35FF);
const Color cardColor = Color(0xFF151C2D);

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final GameApiService _gameApiService = GameApiService();

  late Future<List<Game>> _gamesFuture;

  @override
  void initState() {
    super.initState();
    _gamesFuture = _gameApiService.fetchGames();
  }

  void _retryFetchGames() {
    setState(() {
      _gamesFuture = _gameApiService.fetchGames();
    });
  }

  void _openHistoryPage() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => const HistoryPage(),
      ),
    );
  }

  void _openFavoritePage() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => const FavoritePage(),
      ),
    );
  }

  void _openProfilePage() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => const ProfilePage(),
      ),
    );
  }

  void _openCategory(String category) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => GameListPage(
          initialCategory: category,
        ),
      ),
    );
  }

  void _openGameDetail(Game game) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => GameDetailPage(
          game: game,
        ),
      ),
    );
  }

  void _openAllGames() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => const GameListPage(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        titleSpacing: 10,
        toolbarHeight: 60,
        title: Row(
          children: [
            const Icon(
              Icons.sports_esports,
              color: accentPurple,
              size: 25,
            ),
            const SizedBox(width: 6),
            const Flexible(
              child: Text(
                'GameSpace',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontWeight: FontWeight.w800,
                  fontSize: 18,
                ),
              ),
            ),
          ],
        ),
        actions: [
          _appBarButton(
            icon: Icons.history_rounded,
            color: const Color(0xFFBE8AFF),
            tooltip: 'Game History',
            onPressed: _openHistoryPage,
          ),
          _appBarButton(
            icon: Icons.favorite_border_rounded,
            color: Colors.pinkAccent,
            tooltip: 'My Favorites',
            onPressed: _openFavoritePage,
          ),
          _appBarButton(
            icon: Icons.notifications_none_rounded,
            color: Colors.white,
            tooltip: 'Notifikasi demo',
            onPressed: () {},
          ),
          _appBarButton(
            icon: Icons.account_circle_outlined,
            color: const Color(0xFFBE8AFF),
            tooltip: 'My Profile',
            onPressed: _openProfilePage,
          ),
          const SizedBox(width: 4),
        ],
      ),

      body: SafeArea(
        child: FutureBuilder<List<Game>>(
          future: _gamesFuture,
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const Center(
                child: CircularProgressIndicator(
                  color: accentPurple,
                ),
              );
            }

            if (snapshot.hasError) {
              return Center(
                child: Padding(
                  padding: const EdgeInsets.all(24),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(
                        Icons.cloud_off,
                        size: 60,
                        color: Colors.white54,
                      ),
                      const SizedBox(height: 16),
                      const Text(
                        'Gagal Memuat Game',
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 8),
                      const Text(
                        'Periksa koneksi internet dan coba kembali.',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: Colors.white70,
                        ),
                      ),
                      const SizedBox(height: 18),
                      ElevatedButton.icon(
                        onPressed: _retryFetchGames,
                        icon: const Icon(Icons.refresh),
                        label: const Text('Coba Lagi'),
                      ),
                    ],
                  ),
                ),
              );
            }

            final games = snapshot.data ?? [];

            if (games.isEmpty) {
              return const Center(
                child: Text(
                  'Belum ada data game tersedia.',
                ),
              );
            }

            final featured = games.first;

            return SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(18, 8, 18, 28),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'HALO, GAMER!',
                    style: TextStyle(
                      color: Color(0xFFB7A0FF),
                      fontSize: 12,
                      letterSpacing: 2,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 8),

                  const Text(
                    'Temukan game\nfavoritmu.',
                    style: TextStyle(
                      fontSize: 30,
                      height: 1.12,
                      fontWeight: FontWeight.w800,
                    ),
                  ),

                  const SizedBox(height: 9),

                  const Text(
                    'Jelajahi dunia baru dan temukan petualangan berikutnya.',
                    style: TextStyle(
                      color: Colors.white70,
                      height: 1.4,
                    ),
                  ),

                  const SizedBox(height: 20),

                  // AKSES PENCARIAN GAME
                  Material(
                    color: cardColor,
                    borderRadius: BorderRadius.circular(15),
                    child: InkWell(
                      borderRadius: BorderRadius.circular(15),
                      onTap: _openAllGames,
                      child: Container(
                        width: double.infinity,
                        padding: const EdgeInsets.symmetric(
                          horizontal: 15,
                          vertical: 15,
                        ),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(15),
                          border: Border.all(
                            color: Colors.white.withValues(alpha: 0.08),
                          ),
                        ),
                        child: const Row(
                          children: [
                            Icon(
                              Icons.search_rounded,
                              color: Color(0xFFBE8AFF),
                              size: 23,
                            ),
                            SizedBox(width: 12),
                            Expanded(
                              child: Text(
                                'Cari game, genre, atau developer...',
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: TextStyle(
                                  color: Colors.white54,
                                  fontSize: 13,
                                ),
                              ),
                            ),
                            Icon(
                              Icons.arrow_forward_ios_rounded,
                              color: Colors.white38,
                              size: 15,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 22),

                  // GAME UNGGULAN
                  ClipRRect(
                    borderRadius: BorderRadius.circular(22),
                    child: Stack(
                      children: [
                        Image.network(
                          featured.thumbnail,
                          height: 225,
                          width: double.infinity,
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stackTrace) {
                            return Container(
                              height: 225,
                              color: cardColor,
                              child: const Center(
                                child: Icon(
                                  Icons.image_not_supported,
                                  size: 50,
                                  color: Colors.white54,
                                ),
                              ),
                            );
                          },
                        ),

                        Container(
                          height: 225,
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              begin: Alignment.centerLeft,
                              end: Alignment.centerRight,
                              colors: [
                                const Color(0xFF090D18)
                                    .withValues(alpha: 0.95),
                                const Color(0xFF090D18)
                                    .withValues(alpha: 0.60),
                                Colors.transparent,
                              ],
                            ),
                          ),
                        ),

                        SizedBox(
                          height: 225,
                          child: Padding(
                            padding: const EdgeInsets.all(18),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisAlignment: MainAxisAlignment.end,
                              children: [
                                const Text(
                                  'GAME UNGGULAN',
                                  style: TextStyle(
                                    color: Color(0xFFD3B5FF),
                                    fontSize: 11,
                                    letterSpacing: 1.6,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),

                                const SizedBox(height: 7),

                                Text(
                                  featured.title,
                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis,
                                  style: const TextStyle(
                                    fontSize: 24,
                                    fontWeight: FontWeight.w800,
                                  ),
                                ),

                                const SizedBox(height: 5),

                                Text(
                                  featured.genre,
                                  style: const TextStyle(
                                    color: Colors.white70,
                                  ),
                                ),

                                const SizedBox(height: 14),

                                Align(
                                  alignment: Alignment.centerLeft,
                                  child: ElevatedButton.icon(
                                    onPressed: () {
                                      _openGameDetail(featured);
                                    },
                                    icon: const Icon(
                                      Icons.arrow_forward,
                                      size: 17,
                                    ),
                                    label: const Text('Lihat Detail'),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 27),

                  // KATEGORI GAME
                  _sectionHeader(
                    'Kategori Game',
                    'Lihat Semua',
                    _openAllGames,
                  ),

                  const SizedBox(height: 13),

                  GridView.count(
                    crossAxisCount: 3,
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    crossAxisSpacing: 10,
                    mainAxisSpacing: 10,
                    childAspectRatio: 1.05,
                    children: [
                      _categoryTile(
                        'Action',
                        Icons.flash_on,
                        const Color(0xFF522044),
                        'action',
                      ),
                      _categoryTile(
                        'Adventure',
                        Icons.terrain,
                        const Color(0xFF183C62),
                        'open-world',
                      ),
                      _categoryTile(
                        'RPG',
                        Icons.auto_awesome,
                        const Color(0xFF35205E),
                        'action-rpg',
                      ),
                      _categoryTile(
                        'Strategy',
                        Icons.shield,
                        const Color(0xFF51401E),
                        'strategy',
                      ),
                      _categoryTile(
                        'Sports',
                        Icons.sports_soccer,
                        const Color(0xFF164A48),
                        'sports',
                      ),
                      _categoryTile(
                        'Racing',
                        Icons.flag,
                        const Color(0xFF1D315B),
                        'racing',
                      ),
                    ],
                  ),

                  const SizedBox(height: 26),

                  // GAME POPULER
                  _sectionHeader(
                    'Game Populer',
                    'Lihat Semua',
                    _openAllGames,
                  ),

                  const SizedBox(height: 12),

                  SizedBox(
                    height: 180,
                    child: ListView.builder(
                      scrollDirection: Axis.horizontal,
                      itemCount: games.length > 10 ? 10 : games.length,
                      itemBuilder: (context, index) {
                        final game = games[index];

                        return GestureDetector(
                          onTap: () {
                            _openGameDetail(game);
                          },
                          child: Container(
                            width: 165,
                            margin: const EdgeInsets.only(right: 12),
                            child: Card(
                              clipBehavior: Clip.antiAlias,
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Image.network(
                                    game.thumbnail,
                                    height: 100,
                                    width: double.infinity,
                                    fit: BoxFit.cover,
                                    errorBuilder: (
                                        context,
                                        error,
                                        stackTrace,
                                        ) {
                                      return Container(
                                        height: 100,
                                        color: cardColor,
                                        child: const Center(
                                          child: Icon(
                                            Icons.broken_image,
                                            color: Colors.white54,
                                          ),
                                        ),
                                      );
                                    },
                                  ),

                                  Padding(
                                    padding: const EdgeInsets.all(10),
                                    child: Column(
                                      crossAxisAlignment:
                                      CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          game.title,
                                          maxLines: 1,
                                          overflow: TextOverflow.ellipsis,
                                          style: const TextStyle(
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),

                                        const SizedBox(height: 4),

                                        Text(
                                          '${game.genre} • ${game.platform}',
                                          maxLines: 1,
                                          overflow: TextOverflow.ellipsis,
                                          style: const TextStyle(
                                            color: Colors.white70,
                                            fontSize: 11,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }

  // TOMBOL APPBAR
  Widget _appBarButton({
    required IconData icon,
    required Color color,
    required String tooltip,
    required VoidCallback onPressed,
  }) {
    return IconButton(
      constraints: const BoxConstraints(
        minWidth: 34,
        minHeight: 40,
      ),
      padding: EdgeInsets.zero,
      visualDensity: const VisualDensity(
        horizontal: -3,
        vertical: 0,
      ),
      onPressed: onPressed,
      tooltip: tooltip,
      icon: Icon(
        icon,
        color: color,
        size: 23,
      ),
    );
  }

  // HEADER SECTION
  Widget _sectionHeader(
      String title,
      String action,
      VoidCallback onTap,
      ) {
    return Row(
      children: [
        Expanded(
          child: Text(
            title,
            style: const TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        TextButton(
          onPressed: onTap,
          child: Text(
            action,
            style: const TextStyle(
              color: Color(0xFFBE8AFF),
            ),
          ),
        ),
      ],
    );
  }

  // KATEGORI GAME YANG BISA DIKLIK
  Widget _categoryTile(
      String title,
      IconData icon,
      Color color,
      String category,
      ) {
    return Material(
      color: color,
      borderRadius: BorderRadius.circular(16),
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: () {
          _openCategory(category);
        },
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: Colors.white.withValues(alpha: 0.08),
            ),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                icon,
                size: 30,
                color: Colors.white,
              ),
              const SizedBox(height: 9),
              Text(
                title,
                style: const TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
