
import 'package:flutter/material.dart';
import '../data/game_data.dart';
import 'game_list_page.dart';
import 'game_detail_page.dart';

const Color accentPurple = Color(0xFF9B35FF);
const Color cardColor = Color(0xFF151C2D);

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final featured = games[0];

    return Scaffold(
      appBar: AppBar(
        titleSpacing: 20,
        title: const Row(
          children: [
            Icon(Icons.sports_esports, color: accentPurple, size: 29),
            SizedBox(width: 9),
            Text(
              'GameSpace',
              style: TextStyle(fontWeight: FontWeight.w800),
            ),
          ],
        ),
        actions: [
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.notifications_none_rounded),
            tooltip: 'Notifikasi demo',
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: SafeArea(
        child: SingleChildScrollView(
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
                style: TextStyle(color: Colors.white70, height: 1.4),
              ),
              const SizedBox(height: 22),

              // Kartu game unggulan dengan gambar lokal.
              ClipRRect(
                borderRadius: BorderRadius.circular(22),
                child: Stack(
                  children: [
                    Image.asset(
                      featured['banner'],
                      height: 225,
                      width: double.infinity,
                      fit: BoxFit.cover,
                    ),
                    Container(
                      height: 225,
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.centerLeft,
                          end: Alignment.centerRight,
                          colors: [
                            const Color(0xFF090D18).withOpacity(0.95),
                            const Color(0xFF090D18).withOpacity(0.60),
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
                              featured['name'],
                              style: const TextStyle(
                                fontSize: 24,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                            const SizedBox(height: 5),
                            const Text(
                              'Petualangan baru menantimu.',
                              style: TextStyle(color: Colors.white70),
                            ),
                            const SizedBox(height: 14),
                            Align(
                              alignment: Alignment.centerLeft,
                              child: ElevatedButton.icon(
                                onPressed: () {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (_) =>
                                          GameDetailPage(game: featured),
                                    ),
                                  );
                                },
                                icon: const Icon(Icons.arrow_forward, size: 17),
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
              _sectionHeader(
                context,
                'Kategori Game',
                'Lihat Semua',
                    () => Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const GameListPage(),
                  ),
                ),
              ),
              const SizedBox(height: 13),

              // Grid kategori menggunakan GridView.count.
              GridView.count(
                crossAxisCount: 3,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                crossAxisSpacing: 10,
                mainAxisSpacing: 10,
                childAspectRatio: 1.05,
                children: [
                  _categoryTile(
                      'Action', Icons.flash_on, const Color(0xFF522044)),
                  _categoryTile(
                      'Adventure', Icons.terrain, const Color(0xFF183C62)),
                  _categoryTile(
                      'RPG', Icons.auto_awesome, const Color(0xFF35205E)),
                  _categoryTile(
                      'Strategy', Icons.shield, const Color(0xFF51401E)),
                  _categoryTile(
                      'Sports', Icons.sports_soccer, const Color(0xFF164A48)),
                  _categoryTile(
                      'Racing', Icons.flag, const Color(0xFF1D315B)),
                ],
              ),

              const SizedBox(height: 26),
              _sectionHeader(
                context,
                'Game Populer',
                'Lihat Semua',
                    () => Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const GameListPage(),
                  ),
                ),
              ),
              const SizedBox(height: 12),
              SizedBox(
                height: 180,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: games.length,
                  itemBuilder: (context, index) {
                    final game = games[index];
                    return GestureDetector(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => GameDetailPage(game: game),
                          ),
                        );
                      },
                      child: Container(
                        width: 165,
                        margin: const EdgeInsets.only(right: 12),
                        child: Card(
                          clipBehavior: Clip.antiAlias,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Image.asset(
                                game['image'],
                                height: 100,
                                width: double.infinity,
                                fit: BoxFit.cover,
                              ),
                              Padding(
                                padding: const EdgeInsets.all(10),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      game['name'],
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                      style: const TextStyle(
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    const SizedBox(height: 4),
                                    Text(
                                      '${game['genre']}  ★ ${game['rating']}',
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
        ),
      ),
    );
  }

  Widget _sectionHeader(
      BuildContext context,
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
            style: const TextStyle(color: Color(0xFFBE8AFF)),
          ),
        ),
      ],
    );
  }

  Widget _categoryTile(String title, IconData icon, Color color) {
    return Container(
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.white.withOpacity(0.08)),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, size: 30, color: Colors.white),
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
    );
  }
}
