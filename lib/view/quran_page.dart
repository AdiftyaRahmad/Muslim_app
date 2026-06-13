import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

import '../viewmodel/quran_view_model.dart';
import 'surat_detail_page.dart';

class QuranPage extends StatefulWidget {
  const QuranPage({super.key});

  @override
  State<QuranPage> createState() => _QuranPageState();
}

class _QuranPageState extends State<QuranPage> {
  final _searchController = TextEditingController();
  String _searchQuery = '';

  @override
  void initState() {
    super.initState();
    Future.microtask(() => context.read<QuranViewModel>().getAllSurat());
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
        title: Text('Al-Quran', style: GoogleFonts.outfit(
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
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [Color(0xFF1565C0), Color(0xFF0D47A1)],
            ),
          ),
          child: Row(children: [
            Expanded(
              child: Column(crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('بِسْمِ اللَّهِ الرَّحْمَنِ الرَّحِيمِ',
                    style: GoogleFonts.amiri(
                      color: Colors.white70, fontSize: 16)),
                  const SizedBox(height: 4),
                  Text('114 Surat Al-Quran',
                    style: GoogleFonts.outfit(
                      color: Colors.white, fontSize: 18,
                      fontWeight: FontWeight.bold)),
                  Text('Terjemahan Bahasa Indonesia',
                    style: GoogleFonts.outfit(
                      color: Colors.white60, fontSize: 12)),
                ]),
            ),
            const Icon(Icons.menu_book_rounded,
              color: Colors.white24, size: 56),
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
              hintText: 'Cari surat...',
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
          child: Consumer<QuranViewModel>(
            builder: (context, vm, _) {
              if (vm.isLoading) {
                return const Center(child: CircularProgressIndicator(
                  color: Color(0xFF1976D2)));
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
                        backgroundColor: const Color(0xFF1976D2)),
                      onPressed: () => vm.getAllSurat(),
                      child: Text('Coba Lagi',
                        style: GoogleFonts.outfit(color: Colors.white)),
                    ),
                  ]));
              }

              final filtered = vm.suratList.where((s) =>
                s.namaLatin.toLowerCase().contains(_searchQuery) ||
                s.arti.toLowerCase().contains(_searchQuery) ||
                s.nomor.toString().contains(_searchQuery)).toList();

              if (filtered.isEmpty) {
                return Center(child: Text('Surat tidak ditemukan',
                  style: GoogleFonts.outfit(color: Colors.white38)));
              }

              return ListView.builder(
                padding: const EdgeInsets.fromLTRB(16, 0, 16, 20),
                itemCount: filtered.length,
                itemBuilder: (context, index) {
                  final surat = filtered[index];
                  return GestureDetector(
                    onTap: () => Navigator.push(context, MaterialPageRoute(
                      builder: (_) => SuratDetailPage(
                        nomor: surat.nomor,
                        nama: surat.namaLatin,
                        namaArab: surat.nama,
                        jumlahAyat: surat.jumlahAyat,
                        tempatTurun: surat.tempatTurun,
                        arti: surat.arti,
                      ))),
                    child: Container(
                      margin: const EdgeInsets.only(bottom: 10),
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        color: const Color(0xFF162318),
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(
                          color: Colors.white.withOpacity(0.05)),
                      ),
                      child: Row(children: [
                        // Nomor surat
                        Container(
                          width: 44,
                          height: 44,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            border: Border.all(
                              color: const Color(0xFF1976D2).withOpacity(0.4),
                              width: 1.5)),
                          child: Center(
                            child: Text('${surat.nomor}', style: GoogleFonts.outfit(
                              color: const Color(0xFF1976D2),
                              fontWeight: FontWeight.bold,
                              fontSize: 13)),
                          ),
                        ),
                        const SizedBox(width: 14),
                        // Nama & info
                        Expanded(child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(surat.namaLatin, style: GoogleFonts.outfit(
                              color: Colors.white, fontSize: 15,
                              fontWeight: FontWeight.w600)),
                            const SizedBox(height: 2),
                            Row(children: [
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 6, vertical: 2),
                                decoration: BoxDecoration(
                                  color: surat.tempatTurun == 'Makkiyah'
                                      ? const Color(0xFFAF934C).withOpacity(0.15)
                                      : const Color(0xFF2EA85D).withOpacity(0.15),
                                  borderRadius: BorderRadius.circular(4)),
                                child: Text(
                                  surat.tempatTurun.isEmpty ? 'Quran' : surat.tempatTurun,
                                  style: GoogleFonts.outfit(
                                    color: surat.tempatTurun == 'Makkiyah'
                                        ? const Color(0xFFAF934C)
                                        : const Color(0xFF2EA85D),
                                    fontSize: 10)),
                              ),
                              const SizedBox(width: 6),
                              Text(surat.arti, style: GoogleFonts.outfit(
                                color: Colors.white38, fontSize: 11)),
                            ]),
                          ],
                        )),
                        // Nama arab + jumlah ayat
                        Column(crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                          Text(surat.nama, style: GoogleFonts.amiri(
                            color: Colors.white, fontSize: 18)),
                          Text('${surat.jumlahAyat} ayat',
                            style: GoogleFonts.outfit(
                              color: Colors.white30, fontSize: 11)),
                        ]),
                      ]),
                    ),
                  );
                },
              );
            },
          ),
        ),
      ]),
    );
  }
}
