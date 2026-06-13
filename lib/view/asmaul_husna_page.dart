import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../viewmodel/asmaul_husna_view_model.dart';
import '../model/asmaul_husna_model.dart';

class AsmaulHusnaPage extends StatefulWidget {
  const AsmaulHusnaPage({super.key});

  @override
  State<AsmaulHusnaPage> createState() => _AsmaulHusnaPageState();
}

class _AsmaulHusnaPageState extends State<AsmaulHusnaPage> {
  final _searchController = TextEditingController();
  String _searchQuery = '';
  bool _showFavoritesOnly = false;

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0D1A12),
      appBar: AppBar(
        backgroundColor: const Color(0xFF0D1A12),
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          'Asmaul Husna',
          style: GoogleFonts.outfit(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
        actions: [
          IconButton(
            icon: Icon(
              _showFavoritesOnly ? Icons.favorite : Icons.favorite_border,
              color: _showFavoritesOnly ? Colors.redAccent : Colors.white70,
            ),
            onPressed: () {
              setState(() {
                _showFavoritesOnly = !_showFavoritesOnly;
              });
            },
          ),
        ],
      ),
      body: Column(
        children: [
          // ===== HEADER BANNER =====
          Container(
            margin: const EdgeInsets.fromLTRB(16, 0, 16, 12),
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20),
              gradient: const LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [Color(0xFF1B5E3B), Color(0xFF0D2D1B)],
              ),
              boxShadow: [
                BoxShadow(
                  color: const Color(0xFF2EA85D).withOpacity(0.15),
                  blurRadius: 10,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'وَلِلَّهِ الْأَسْمَاءُ الْحُسْنَىٰ فَادْعُوهُ بِهَا',
                        style: GoogleFonts.amiri(
                          color: const Color(0xFFAF934C),
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        '99 Nama Allah',
                        style: GoogleFonts.outfit(
                          color: Colors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        'Pahami makna dan lantunkan kebesaran-Nya',
                        style: GoogleFonts.outfit(
                          color: Colors.white60,
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                ),
                const Icon(
                  Icons.menu_book,
                  color: Colors.white24,
                  size: 56,
                ),
              ],
            ),
          ),

          // ===== SEARCH BAR =====
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
            child: TextField(
              controller: _searchController,
              onChanged: (v) => setState(() => _searchQuery = v.toLowerCase()),
              style: GoogleFonts.outfit(color: Colors.white),
              decoration: InputDecoration(
                hintText: 'Cari Asmaul Husna...',
                hintStyle: GoogleFonts.outfit(color: Colors.white38),
                prefixIcon: const Icon(Icons.search, color: Colors.white38),
                suffixIcon: _searchQuery.isNotEmpty
                    ? IconButton(
                        icon: const Icon(Icons.clear, color: Colors.white38),
                        onPressed: () {
                          _searchController.clear();
                          setState(() => _searchQuery = '');
                        },
                      )
                    : null,
                filled: true,
                fillColor: const Color(0xFF162318),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(14),
                  borderSide: BorderSide.none,
                ),
                contentPadding: const EdgeInsets.symmetric(horizontal: 16),
              ),
            ),
          ),

          // ===== GRID OF ASMAUL HUSNA =====
          Expanded(
            child: Consumer<AsmaulHusnaViewModel>(
              builder: (context, vm, _) {
                var filtered = vm.list.where((item) {
                  final matchesQuery = item.latin.toLowerCase().contains(_searchQuery) ||
                      item.meaning.toLowerCase().contains(_searchQuery);
                  if (_showFavoritesOnly) {
                    return matchesQuery && vm.isFavorite(item.index);
                  }
                  return matchesQuery;
                }).toList();

                if (filtered.isEmpty) {
                  return Center(
                    child: Text(
                      _showFavoritesOnly
                          ? 'Belum ada nama yang difavoritkan'
                          : 'Asmaul Husna tidak ditemukan',
                      style: GoogleFonts.outfit(color: Colors.white38),
                    ),
                  );
                }

                return GridView.builder(
                  padding: const EdgeInsets.fromLTRB(16, 0, 16, 20),
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    crossAxisSpacing: 12,
                    mainAxisSpacing: 12,
                    childAspectRatio: 1.15,
                  ),
                  itemCount: filtered.length,
                  itemBuilder: (context, index) {
                    final item = filtered[index];
                    final isPlaying = vm.playingIndex == item.index && vm.isPlaying;

                    return _AsmaulCard(
                      item: item,
                      isPlaying: isPlaying,
                      isFav: vm.isFavorite(item.index),
                      onFavTap: () => vm.toggleFavorite(item.index),
                      onPlayTap: () => vm.playAudio(item.index, item.audioUrl),
                      onCardTap: () => _showDetailBottomSheet(context, item, vm),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  void _showDetailBottomSheet(
      BuildContext context, AsmaulHusna item, AsmaulHusnaViewModel vm) {
    showModalBottomSheet(
      context: context,
      backgroundColor: const Color(0xFF162318),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
      ),
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setModalState) {
            return Consumer<AsmaulHusnaViewModel>(
              builder: (context, activeVm, _) {
                final isPlaying = activeVm.playingIndex == item.index && activeVm.isPlaying;
                final isFav = activeVm.isFavorite(item.index);

                return Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
                  child: SingleChildScrollView(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Center(
                          child: Container(
                            width: 50,
                            height: 5,
                            decoration: BoxDecoration(
                              color: Colors.white12,
                              borderRadius: BorderRadius.circular(10),
                            ),
                          ),
                        ),
                        const SizedBox(height: 20),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                              decoration: BoxDecoration(
                                color: const Color(0xFFAF934C).withOpacity(0.15),
                                borderRadius: BorderRadius.circular(20),
                                border: Border.all(
                                  color: const Color(0xFFAF934C).withOpacity(0.4),
                                ),
                              ),
                              child: Text(
                                'No. ${item.index.toString().padLeft(2, '0')}',
                                style: GoogleFonts.outfit(
                                  color: const Color(0xFFAF934C),
                                  fontWeight: FontWeight.bold,
                                  fontSize: 12,
                                ),
                              ),
                            ),
                            Row(
                              children: [
                                IconButton(
                                  icon: Icon(
                                    isFav ? Icons.favorite : Icons.favorite_border,
                                    color: isFav ? Colors.redAccent : Colors.white70,
                                  ),
                                  onPressed: () => activeVm.toggleFavorite(item.index),
                                ),
                                IconButton(
                                  icon: Icon(
                                    isPlaying ? Icons.pause_circle_filled : Icons.play_circle_fill,
                                    color: const Color(0xFF2EA85D),
                                    size: 32,
                                  ),
                                  onPressed: () => activeVm.playAudio(item.index, item.audioUrl),
                                ),
                              ],
                            ),
                          ],
                        ),
                        const SizedBox(height: 16),
                        Center(
                          child: Column(
                            children: [
                              Text(
                                item.arabic,
                                style: GoogleFonts.amiri(
                                  color: Colors.white,
                                  fontSize: 48,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              const SizedBox(height: 10),
                              Text(
                                item.latin,
                                style: GoogleFonts.outfit(
                                  color: const Color(0xFFAF934C),
                                  fontSize: 22,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                '"${item.meaning}"',
                                style: GoogleFonts.outfit(
                                  color: Colors.white70,
                                  fontSize: 14,
                                  fontStyle: FontStyle.italic,
                                ),
                              ),
                            ],
                          ),
                        ),
                        const Divider(color: Colors.white10, height: 32),
                        Text(
                          'Penjelasan & Keutamaan:',
                          style: GoogleFonts.outfit(
                            color: Colors.white,
                            fontSize: 15,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          item.explanation,
                          style: GoogleFonts.outfit(
                            color: Colors.white60,
                            fontSize: 13,
                            height: 1.6,
                          ),
                        ),
                        const SizedBox(height: 24),
                      ],
                    ),
                  ),
                );
              },
            );
          },
        );
      },
    );
  }
}

class _AsmaulCard extends StatelessWidget {
  final AsmaulHusna item;
  final bool isPlaying;
  final bool isFav;
  final VoidCallback onFavTap;
  final VoidCallback onPlayTap;
  final VoidCallback onCardTap;

  const _AsmaulCard({
    required this.item,
    required this.isPlaying,
    required this.isFav,
    required this.onFavTap,
    required this.onPlayTap,
    required this.onCardTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onCardTap,
      child: Container(
        decoration: BoxDecoration(
          color: const Color(0xFF162318),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: isPlaying
                ? const Color(0xFF2EA85D)
                : Colors.white.withOpacity(0.05),
            width: isPlaying ? 2 : 1,
          ),
        ),
        child: Stack(
          children: [
            Positioned(
              top: 6,
              left: 12,
              child: Text(
                item.index.toString().padLeft(2, '0'),
                style: GoogleFonts.outfit(
                  color: Colors.white10,
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            Positioned(
              top: 4,
              right: 4,
              child: SizedBox(
                width: 36,
                height: 36,
                child: IconButton(
                  padding: EdgeInsets.zero,
                  icon: Icon(
                    isFav ? Icons.favorite : Icons.favorite_border,
                    color: isFav ? Colors.redAccent : Colors.white24,
                    size: 18,
                  ),
                  onPressed: onFavTap,
                ),
              ),
            ),
            Positioned(
              bottom: 4,
              right: 4,
              child: SizedBox(
                width: 36,
                height: 36,
                child: IconButton(
                  padding: EdgeInsets.zero,
                  icon: Icon(
                    isPlaying ? Icons.pause_circle_outline : Icons.play_circle_outline,
                    color: isPlaying ? const Color(0xFF2EA85D) : Colors.white30,
                    size: 20,
                  ),
                  onPressed: onPlayTap,
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  const SizedBox(height: 10),
                  Text(
                    item.arabic,
                    style: GoogleFonts.amiri(
                      color: Colors.white,
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    item.latin,
                    style: GoogleFonts.outfit(
                      color: const Color(0xFFAF934C),
                      fontSize: 13,
                      fontWeight: FontWeight.bold,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 2),
                  Expanded(
                    child: Center(
                      child: Text(
                        item.meaning,
                        style: GoogleFonts.outfit(
                          color: Colors.white38,
                          fontSize: 10,
                        ),
                        textAlign: TextAlign.center,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
