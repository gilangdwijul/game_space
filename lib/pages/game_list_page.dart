
import 'package:flutter/material.dart';
import '../data/game_data.dart';
import 'game_detail_page.dart';

class GameListPage extends StatelessWidget {
  const GameListPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Eksplorasi Game',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
        itemCount: games.length,
        itemBuilder: (context, index) {
          final game = games[index];

          return Card(
            margin: const EdgeInsets.only(bottom: 13),
            child: Padding(
              padding: const EdgeInsets.all(11),
              child: Row(
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(13),
                    child: Image.asset(
                      game['image'],
                      width: 94,
                      height: 112,
                      fit: BoxFit.cover,
                    ),
                  ),
                  const SizedBox(width: 13),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          game['name'],
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 6),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 9,
                            vertical: 4,
                          ),
                          decoration: BoxDecoration(
                            color: const Color(0xFF35205E),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Text(
                            game['genre'],
                            style: const TextStyle(fontSize: 11),
                          ),
                        ),
                        const SizedBox(height: 7),
                        Text(
                          '★ ${game['rating']} / 5',
                          style: const TextStyle(
                            color: Color(0xFFFFD166),
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 7),
                        Text(
                          game['description'],
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            color: Colors.white70,
                            fontSize: 11,
                            height: 1.3,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 4),
                  IconButton(
                    tooltip: 'Lihat detail',
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => GameDetailPage(game: game),
                        ),
                      );
                    },
                    icon: const Icon(
                      Icons.chevron_right,
                      color: Color(0xFFBE8AFF),
                      size: 30,
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
