
import 'package:flutter/material.dart';

import '../models/game_model.dart';
import '../services/game_api_service.dart';
import 'game_detail_page.dart';

class GameListPage extends StatefulWidget {
  final String initialCategory;

  const GameListPage({
    super.key,
    this.initialCategory = 'all',
  });

  @override
  State<GameListPage> createState() => _GameListPageState();
}

class _GameListPageState extends State<GameListPage> {
  final GameApiService _gameApiService = GameApiService();

  late Future<List<Game>> _gamesFuture;

  String _searchQuery = '';
  late String _selectedCategory;
  String _selectedPlatform = 'all';
  String _selectedSort = 'default';

  final Map<String, String> _categories = {
    'all': 'Semua Game',
    'action': 'Action',
    'open-world': 'Adventure',
    'action-rpg': 'RPG',
    'strategy': 'Strategy',
    'sports': 'Sports',
    'racing': 'Racing',
    'mmorpg': 'MMORPG',
    'shooter': 'Shooter',
    'moba': 'MOBA',
    'survival': 'Survival',
    'battle-royale': 'Battle Royale',
    'fighting': 'Fighting',
    'horror': 'Horror',
  };

  @override
  void initState() {
    super.initState();

    _selectedCategory = widget.initialCategory;

    _gamesFuture = _fetchGames();
  }

  // Mengambil game berdasarkan kategori dan platform
  Future<List<Game>> _fetchGames() {
    return _gameApiService.fetchGames(
      category: _selectedCategory == 'all'
          ? null
          : _selectedCategory,
      platform: _selectedPlatform,
    );
  }

  // Menerapkan filter
  void _applyFilters() {
    setState(() {
      _gamesFuture = _fetchGames();
    });
  }

  // Reset filter dan sorting
  void _resetFilters() {
    setState(() {
      _selectedCategory = 'all';
      _selectedPlatform = 'all';
      _selectedSort = 'default';
      _searchQuery = '';
      _gamesFuture = _fetchGames();
    });
  }

  // Retry API
  void _retryFetchGames() {
    _applyFilters();
  }

  // Mengurutkan daftar game
  List<Game> _sortGames(List<Game> games) {
    final sortedGames = List<Game>.from(games);

    switch (_selectedSort) {
      case 'az':
        sortedGames.sort(
              (a, b) => a.title.toLowerCase().compareTo(
            b.title.toLowerCase(),
          ),
        );
        break;

      case 'za':
        sortedGames.sort(
              (a, b) => b.title.toLowerCase().compareTo(
            a.title.toLowerCase(),
          ),
        );
        break;

      case 'newest':
        sortedGames.sort((a, b) {
          final dateA = DateTime.tryParse(a.releaseDate);
          final dateB = DateTime.tryParse(b.releaseDate);

          if (dateA == null && dateB == null) return 0;
          if (dateA == null) return 1;
          if (dateB == null) return -1;

          return dateB.compareTo(dateA);
        });
        break;

      case 'default':
      default:
      // Mempertahankan urutan asli dari API.
        break;
    }

    return sortedGames;
  }

  // Searching
  List<Game> _filterGames(List<Game> games) {
    if (_searchQuery.trim().isEmpty) {
      return games;
    }

    final query = _searchQuery.trim().toLowerCase();

    return games.where((game) {
      return game.title.toLowerCase().contains(query) ||
          game.genre.toLowerCase().contains(query) ||
          game.platform.toLowerCase().contains(query) ||
          game.developer.toLowerCase().contains(query) ||
          game.publisher.toLowerCase().contains(query);
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Kategori: ${_categories[_selectedCategory] ?? _selectedCategory}',
          style: const TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
      ),

      body: FutureBuilder<List<Game>>(
        future: _gamesFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(
              child: CircularProgressIndicator(
                color: Color(0xFFBE8AFF),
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
          final filteredGames = _filterGames(games);
          final sortedGames = _sortGames(filteredGames);

          return Column(
            children: [
              // SEARCHING
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
                child: TextField(
                  onChanged: (value) {
                    setState(() {
                      _searchQuery = value;
                    });
                  },
                  style: const TextStyle(
                    color: Colors.white,
                  ),
                  decoration: InputDecoration(
                    hintText: 'Cari nama, genre, atau developer...',
                    hintStyle: const TextStyle(
                      color: Colors.white54,
                      fontSize: 13,
                    ),
                    prefixIcon: const Icon(
                      Icons.search,
                      color: Color(0xFFBE8AFF),
                    ),
                    suffixIcon: _searchQuery.isNotEmpty
                        ? IconButton(
                      onPressed: () {
                        setState(() {
                          _searchQuery = '';
                        });
                      },
                      icon: const Icon(Icons.close),
                    )
                        : null,
                    filled: true,
                    fillColor: const Color(0xFF151C2D),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(15),
                      borderSide: BorderSide.none,
                    ),
                  ),
                ),
              ),

              // FILTER GENRE DAN PLATFORM
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 8,
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: DropdownButtonFormField<String>(
                        initialValue: _selectedCategory,
                        isExpanded: true,
                        dropdownColor: const Color(0xFF151C2D),
                        decoration: InputDecoration(
                          labelText: 'Genre',
                          filled: true,
                          fillColor: const Color(0xFF151C2D),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: BorderSide.none,
                          ),
                        ),
                        items: _categories.entries.map((entry) {
                          return DropdownMenuItem<String>(
                            value: entry.key,
                            child: Text(
                              entry.value,
                              overflow: TextOverflow.ellipsis,
                            ),
                          );
                        }).toList(),
                        onChanged: (value) {
                          if (value == null) return;

                          setState(() {
                            _selectedCategory = value;
                          });

                          _applyFilters();
                        },
                      ),
                    ),

                    const SizedBox(width: 10),

                    Expanded(
                      child: DropdownButtonFormField<String>(
                        initialValue: _selectedPlatform,
                        isExpanded: true,
                        dropdownColor: const Color(0xFF151C2D),
                        decoration: InputDecoration(
                          labelText: 'Platform',
                          filled: true,
                          fillColor: const Color(0xFF151C2D),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: BorderSide.none,
                          ),
                        ),
                        items: const [
                          DropdownMenuItem(
                            value: 'all',
                            child: Text('All Platforms'),
                          ),
                          DropdownMenuItem(
                            value: 'pc',
                            child: Text('PC (Windows)'),
                          ),
                          DropdownMenuItem(
                            value: 'browser',
                            child: Text('Browser'),
                          ),
                        ],
                        onChanged: (value) {
                          if (value == null) return;

                          setState(() {
                            _selectedPlatform = value;
                          });

                          _applyFilters();
                        },
                      ),
                    ),
                  ],
                ),
              ),

              // SORTING GAME
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 4, 16, 4),
                child: DropdownButtonFormField<String>(
                  initialValue: _selectedSort,
                  isExpanded: true,
                  dropdownColor: const Color(0xFF151C2D),
                  decoration: InputDecoration(
                    labelText: 'Urutkan Game',
                    prefixIcon: const Icon(
                      Icons.sort_rounded,
                      color: Color(0xFFBE8AFF),
                    ),
                    filled: true,
                    fillColor: const Color(0xFF151C2D),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide.none,
                    ),
                  ),
                  items: const [
                    DropdownMenuItem(
                      value: 'default',
                      child: Text('Default'),
                    ),
                    DropdownMenuItem(
                      value: 'az',
                      child: Text('Nama Game (A-Z)'),
                    ),
                    DropdownMenuItem(
                      value: 'za',
                      child: Text('Nama Game (Z-A)'),
                    ),
                    DropdownMenuItem(
                      value: 'newest',
                      child: Text('Tanggal Rilis Terbaru'),
                    ),
                  ],
                  onChanged: (value) {
                    if (value == null) return;

                    setState(() {
                      _selectedSort = value;
                    });
                  },
                ),
              ),

              // RESET FILTER
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Align(
                  alignment: Alignment.centerRight,
                  child: TextButton.icon(
                    onPressed: _resetFilters,
                    icon: const Icon(Icons.refresh, size: 16),
                    label: const Text('Reset Filter'),
                    style: TextButton.styleFrom(
                      foregroundColor: const Color(0xFFBE8AFF),
                    ),
                  ),
                ),
              ),

              // JUMLAH GAME
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 18,
                  vertical: 8,
                ),
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    'Menampilkan ${sortedGames.length} game',
                    style: const TextStyle(
                      color: Colors.white70,
                      fontSize: 12,
                    ),
                  ),
                ),
              ),

              // DAFTAR GAME
              Expanded(
                child: sortedGames.isEmpty
                    ? const Center(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        Icons.search_off,
                        size: 55,
                        color: Colors.white38,
                      ),
                      SizedBox(height: 12),
                      Text(
                        'Game tidak ditemukan',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(height: 6),
                      Text(
                        'Coba kategori atau filter lainnya.',
                        style: TextStyle(
                          color: Colors.white60,
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                )
                    : ListView.builder(
                  padding: const EdgeInsets.fromLTRB(
                    16, 8, 16, 24,
                  ),
                  itemCount: sortedGames.length,
                  itemBuilder: (context, index) {
                    final game = sortedGames[index];

                    return Card(
                      margin: const EdgeInsets.only(bottom: 13),
                      child: InkWell(
                        borderRadius: BorderRadius.circular(18),
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => GameDetailPage(
                                game: game,
                              ),
                            ),
                          );
                        },
                        child: Padding(
                          padding: const EdgeInsets.all(11),
                          child: Row(
                            children: [
                              ClipRRect(
                                borderRadius: BorderRadius.circular(13),
                                child: Image.network(
                                  game.thumbnail,
                                  width: 94,
                                  height: 112,
                                  fit: BoxFit.cover,
                                  errorBuilder: (
                                      context,
                                      error,
                                      stackTrace,
                                      ) {
                                    return Container(
                                      width: 94,
                                      height: 112,
                                      color: const Color(0xFF252038),
                                      child: const Icon(
                                        Icons.broken_image,
                                        color: Colors.white54,
                                      ),
                                    );
                                  },
                                ),
                              ),

                              const SizedBox(width: 13),

                              Expanded(
                                child: Column(
                                  crossAxisAlignment:
                                  CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      game.title,
                                      maxLines: 2,
                                      overflow: TextOverflow.ellipsis,
                                      style: const TextStyle(
                                        fontSize: 16,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    const SizedBox(height: 6),
                                    Text(
                                      game.genre,
                                      style: const TextStyle(
                                        color: Color(0xFFBE8AFF),
                                        fontSize: 12,
                                      ),
                                    ),
                                    const SizedBox(height: 7),
                                    Text(
                                      game.platform,
                                      style: const TextStyle(
                                        color: Colors.white70,
                                        fontSize: 12,
                                      ),
                                    ),
                                    const SizedBox(height: 7),
                                    Text(
                                      game.shortDescription,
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

                              const Icon(
                                Icons.chevron_right,
                                color: Color(0xFFBE8AFF),
                                size: 30,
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
          );
        },
      ),
    );
  }
}
