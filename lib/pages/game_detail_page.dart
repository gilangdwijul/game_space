
import 'package:flutter/material.dart';

import '../models/game_model.dart';
import '../services/favorite_service.dart';
import '../services/history_service.dart';

class GameDetailPage extends StatefulWidget {
  final Game game;

  const GameDetailPage({
    super.key,
    required this.game,
  });

  @override
  State<GameDetailPage> createState() => _GameDetailPageState();
}

class _GameDetailPageState extends State<GameDetailPage> {
  final FavoriteService _favoriteService = FavoriteService();
  final HistoryService _historyService = HistoryService();

  bool isFavorite = false;
  bool isFavoriteLoading = true;

  @override
  void initState() {
    super.initState();

    _loadFavoriteStatus();
    _recordGameHistory();
  }

  // Memuat status favorit
  Future<void> _loadFavoriteStatus() async {
    try {
      final result = await _favoriteService.isFavorite(
        widget.game.id,
      );

      if (!mounted) return;

      setState(() {
        isFavorite = result;
        isFavoriteLoading = false;
      });
    } catch (e) {
      debugPrint('Gagal memuat status favorit: $e');

      if (!mounted) return;

      setState(() {
        isFavoriteLoading = false;
      });
    }
  }

  // Mencatat game yang dibuka ke riwayat
  Future<void> _recordGameHistory() async {
    try {
      await _historyService.addToHistory(widget.game);
      debugPrint('Riwayat game berhasil disimpan.');
    } catch (e) {
      debugPrint('Gagal menyimpan riwayat game: $e');
    }
  }

  // Menambahkan atau menghapus favorit
  Future<void> _toggleFavorite() async {
    try {
      await _favoriteService.toggleFavorite(widget.game);

      if (!mounted) return;

      setState(() {
        isFavorite = !isFavorite;
      });

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            isFavorite
                ? '${widget.game.title} ditambahkan ke favorit.'
                : '${widget.game.title} dihapus dari favorit.',
          ),
          duration: const Duration(seconds: 2),
        ),
      );
    } catch (e) {
      debugPrint('Gagal mengubah favorit: $e');

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Gagal memperbarui daftar favorit.'),
        ),
      );
    }
  }

  // Widget informasi game
  Widget _buildInfoCard({
    required IconData icon,
    required String title,
    required String value,
  }) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 14),
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: const Color(0xFF161F32),
        borderRadius: BorderRadius.circular(22),
      ),
      child: Row(
        children: [
          Icon(
            icon,
            color: const Color(0xFFB66CFF),
            size: 30,
          ),
          const SizedBox(width: 20),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    color: Colors.white60,
                    fontSize: 14,
                  ),
                ),
                const SizedBox(height: 7),
                Text(
                  value.isEmpty ? '-' : value,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 17,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // Widget judul bagian
  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(
        top: 30,
        bottom: 14,
      ),
      child: Text(
        title,
        style: const TextStyle(
          color: Colors.white,
          fontSize: 23,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final game = widget.game;

    return Scaffold(
      backgroundColor: const Color(0xFF090D18),
      appBar: AppBar(
        backgroundColor: const Color(0xFF090D18),
        foregroundColor: Colors.white,
        elevation: 0,
        title: const Text(
          'Detail Game',
          style: TextStyle(
            fontSize: 23,
            fontWeight: FontWeight.w500,
          ),
        ),
        actions: [
          IconButton(
            onPressed: isFavoriteLoading ? null : _toggleFavorite,
            icon: Icon(
              isFavorite ? Icons.favorite : Icons.favorite_border,
              color: isFavorite ? Colors.pinkAccent : Colors.white,
              size: 29,
            ),
          ),
          const SizedBox(width: 10),
        ],
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(20, 10, 20, 30),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Gambar game
            ClipRRect(
              borderRadius: BorderRadius.circular(22),
              child: AspectRatio(
                aspectRatio: 16 / 9,
                child: Image.network(
                  game.thumbnail,
                  width: double.infinity,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) {
                    return Container(
                      color: const Color(0xFF161F32),
                      child: const Center(
                        child: Icon(
                          Icons.image_not_supported,
                          color: Colors.white54,
                          size: 55,
                        ),
                      ),
                    );
                  },
                  loadingBuilder: (context, child, progress) {
                    if (progress == null) return child;

                    return Container(
                      color: const Color(0xFF161F32),
                      child: const Center(
                        child: CircularProgressIndicator(
                          color: Color(0xFF9D35FF),
                        ),
                      ),
                    );
                  },
                ),
              ),
            ),

            const SizedBox(height: 22),

            // Nama game
            Text(
              game.title,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 27,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 10),

            // Genre dan platform
            Wrap(
              spacing: 10,
              runSpacing: 10,
              children: [
                _buildTag(game.genre),
                _buildTag(game.platform),
              ],
            ),

            // Developer
            _buildSectionTitle('Developer'),

            _buildInfoCard(
              icon: Icons.business,
              title: 'Developer',
              value: game.developer,
            ),

            // Publisher
            _buildInfoCard(
              icon: Icons.business,
              title: 'Publisher',
              value: game.publisher,
            ),

            // Deskripsi game
            _buildSectionTitle('Tentang Game'),

            Text(
              game.shortDescription.isEmpty
                  ? 'Deskripsi game tidak tersedia.'
                  : game.shortDescription,
              style: const TextStyle(
                color: Colors.white70,
                fontSize: 17,
                height: 1.6,
              ),
            ),

            // Informasi lengkap
            _buildSectionTitle('Informasi Game'),

            _buildDetailText('Genre', game.genre),
            _buildDetailText('Platform', game.platform),
            _buildDetailText('Developer', game.developer),
            _buildDetailText('Publisher', game.publisher),
            _buildDetailText('Tanggal Rilis', game.releaseDate),

            const SizedBox(height: 15),
          ],
        ),
      ),
    );
  }

  Widget _buildTag(String text) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 14,
        vertical: 8,
      ),
      decoration: BoxDecoration(
        color: const Color(0xFF241638),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        text,
        style: const TextStyle(
          color: Color(0xFFC58AFF),
          fontSize: 13,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }

  Widget _buildDetailText(String title, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: RichText(
        text: TextSpan(
          style: const TextStyle(
            color: Colors.white70,
            fontSize: 16,
            height: 1.5,
          ),
          children: [
            TextSpan(
              text: '$title: ',
              style: const TextStyle(
                fontWeight: FontWeight.w600,
                color: Colors.white,
              ),
            ),
            TextSpan(
              text: value.isEmpty ? '-' : value,
            ),
          ],
        ),
      ),
    );
  }
}
