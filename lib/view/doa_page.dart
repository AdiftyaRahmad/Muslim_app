import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

import '../viewmodel/doa_view_model.dart';
import '../model/doa_model.dart';
import 'doa_detail_page.dart';

class DoaPage extends StatefulWidget {
  const DoaPage({super.key});

  @override
  State<DoaPage> createState() => _DoaPageState();
}

class _DoaPageState extends State<DoaPage> {
  final _searchController = TextEditingController();
  String _searchQuery = '';

  @override
  void initState() {
    super.initState();
    Future.microtask(() => context.read<DoaViewModel>().getAllDoa());
  }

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
        title: Text('Doa Harian', style: GoogleFonts.outfit(
          color: Colors.white, fontWeight: FontWeight.bold)),
      ),
      body: Column(children: [
        // ===== HEADER BANNER =====
        Container(
          margin: const EdgeInsets.fromLTRB(16, 0, 16, 12),
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            gradient: const LinearGradient(
              begin: Alignment.topLeft, end: Alignment.bottomRight,
              colors: [Color(0xFF7B5E00), Color(0xFF4A3800)],
            ),
          ),
          child: Row(children: [
            Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('اللَّهُمَّ إِنِّي أَسْأَلُكَ',
                  style: GoogleFonts.amiri(color: Colors.white70, fontSize: 16)),
                const SizedBox(height: 4),
                Text('Doa Sehari-hari', style: GoogleFonts.outfit(
                  color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
                Text('Kumpulan doa terpilih dari Al-Quran & Hadits',
                  style: GoogleFonts.outfit(color: Colors.white60, fontSize: 12)),
              ])),
            const Icon(Icons.volunteer_activism, color: Colors.white24, size: 56),
          ]),
        ),

        // ===== SEARCH BAR =====
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
          child: TextField(
            controller: _searchController,
            onChanged: (v) => setState(() => _searchQuery = v.toLowerCase()),
            style: GoogleFonts.outfit(color: Colors.white),
            decoration: InputDecoration(
              hintText: 'Cari doa...',
              hintStyle: GoogleFonts.outfit(color: Colors.white38),
              prefixIcon: const Icon(Icons.search, color: Colors.white38),
              suffixIcon: _searchQuery.isNotEmpty
                  ? IconButton(
                      icon: const Icon(Icons.clear, color: Colors.white38),
                      onPressed: () {
                        _searchController.clear();
                        setState(() => _searchQuery = '');
                      })
                  : null,
              filled: true,
              fillColor: const Color(0xFF162318),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(14),
                borderSide: BorderSide.none),
              contentPadding: const EdgeInsets.symmetric(horizontal: 16),
            ),
          ),
        ),

        // ===== LIST =====
        Expanded(
          child: Consumer<DoaViewModel>(
            builder: (context, vm, _) {
              if (vm.isLoading) {
                return const Center(child: CircularProgressIndicator(
                  color: Color(0xFFAF934C)));
              }
              if (vm.errorMessage != null) {
                return Center(child: Column(mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(Icons.wifi_off, color: Colors.white38, size: 48),
                    const SizedBox(height: 12),
                    Text('Gagal memuat', style: GoogleFonts.outfit(
                      color: Colors.white60)),
                    const SizedBox(height: 16),
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFFAF934C)),
                      onPressed: () => vm.getAllDoa(),
                      child: Text('Coba Lagi',
                        style: GoogleFonts.outfit(color: Colors.white)),
                    ),
                  ]));
              }
              if (vm.doaList.isEmpty) {
                return Center(child: Text('Data doa kosong',
                  style: GoogleFonts.outfit(color: Colors.white38)));
              }

              final filtered = vm.doaList.where((d) =>
                d.judul.toLowerCase().contains(_searchQuery) ||
                d.arti.toLowerCase().contains(_searchQuery)).toList();

              return ListView.builder(
                padding: const EdgeInsets.fromLTRB(16, 0, 16, 20),
                itemCount: filtered.length,
                itemBuilder: (context, index) {
                  final doa = filtered[index];
                  return _DoaCard(doa: doa, index: index + 1);
                },
              );
            },
          ),
        ),
      ]),
    );
  }
}

class _DoaCard extends StatelessWidget {
  final Doa doa;
  final int index;
  const _DoaCard({required this.doa, required this.index});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => Navigator.push(context, MaterialPageRoute(
        builder: (_) => DoaDetailPage(doa: doa))),
      child: Container(
        margin: const EdgeInsets.only(bottom: 10),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: const Color(0xFF162318),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: Colors.white.withOpacity(0.05)),
        ),
        child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
          // Nomor
          Container(
            width: 36, height: 36,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: const Color(0xFFAF934C).withOpacity(0.15),
              border: Border.all(
                color: const Color(0xFFAF934C).withOpacity(0.4))),
            child: Center(child: Text('$index', style: GoogleFonts.outfit(
              color: const Color(0xFFAF934C), fontSize: 12,
              fontWeight: FontWeight.bold))),
          ),
          const SizedBox(width: 12),
          Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start,
            children: [
            Text(doa.judul, style: GoogleFonts.outfit(
              color: Colors.white, fontSize: 15, fontWeight: FontWeight.w600)),
            const SizedBox(height: 6),
            Text(doa.ayat,
              style: GoogleFonts.amiri(color: Colors.white70, fontSize: 18,
                height: 1.8),
              textAlign: TextAlign.right,
              textDirection: TextDirection.rtl,
              maxLines: 2,
              overflow: TextOverflow.ellipsis),
            const SizedBox(height: 4),
            Text(doa.arti, maxLines: 2, overflow: TextOverflow.ellipsis,
              style: GoogleFonts.outfit(color: Colors.white38, fontSize: 12)),
          ])),
          const Icon(Icons.arrow_forward_ios, color: Colors.white24, size: 14),
        ]),
      ),
    );
  }
}
