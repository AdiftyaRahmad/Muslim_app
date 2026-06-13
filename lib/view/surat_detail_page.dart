import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

import '../repository/surat_detail_repository.dart';
import '../viewmodel/surat_detail_view_model.dart';

class SuratDetailPage extends StatelessWidget {
  final int nomor;
  final String nama;
  final String namaArab;
  final int jumlahAyat;
  final String tempatTurun;
  final String arti;

  const SuratDetailPage({
    super.key,
    required this.nomor,
    required this.nama,
    this.namaArab = '',
    this.jumlahAyat = 0,
    this.tempatTurun = '',
    this.arti = '',
  });

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => SuratDetailViewModel(SuratDetailRepository())..getAyat(nomor),
      child: Scaffold(
        backgroundColor: const Color(0xFF0D1A12),
        body: Consumer<SuratDetailViewModel>(
          builder: (context, vm, _) {
            return CustomScrollView(
              slivers: [
                // ===== HEADER SLIVER =====
                SliverAppBar(
                  expandedHeight: 200,
                  pinned: true,
                  backgroundColor: const Color(0xFF0D47A1),
                  leading: IconButton(
                    icon: const Icon(Icons.arrow_back_ios_new, color: Colors.white),
                    onPressed: () => Navigator.pop(context),
                  ),
                  flexibleSpace: FlexibleSpaceBar(
                    background: Container(
                      decoration: const BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                          colors: [Color(0xFF1565C0), Color(0xFF0D47A1)],
                        ),
                      ),
                      child: Stack(children: [
                        Positioned(
                          right: -20, bottom: -20,
                          child: Icon(Icons.menu_book_rounded,
                            size: 160, color: Colors.white.withOpacity(0.06))),
                        Padding(
                          padding: const EdgeInsets.fromLTRB(20, 80, 20, 20),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.end,
                            children: [
                              Text(namaArab.isNotEmpty ? namaArab : nama,
                                style: GoogleFonts.amiri(
                                  color: Colors.white,
                                  fontSize: 32,
                                  fontWeight: FontWeight.bold),
                                textAlign: TextAlign.center),
                              const SizedBox(height: 8),
                              Text(nama,
                                style: GoogleFonts.outfit(
                                  color: Colors.white70, fontSize: 16,
                                  fontWeight: FontWeight.w600),
                                textAlign: TextAlign.center),
                              const SizedBox(height: 6),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  _badge(tempatTurun.isEmpty ? 'Quran' : tempatTurun),
                                  const SizedBox(width: 8),
                                  _badge('$jumlahAyat Ayat'),
                                  if (arti.isNotEmpty) ...[
                                    const SizedBox(width: 8),
                                    _badge(arti),
                                  ],
                                ],
                              ),
                            ],
                          ),
                        ),
                      ]),
                    ),
                  ),
                ),

                // ===== BASMALLAH =====
                SliverToBoxAdapter(
                  child: Container(
                    margin: const EdgeInsets.fromLTRB(16, 16, 16, 8),
                    padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 20),
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [Color(0xFF1B3A6B), Color(0xFF112244)]),
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Text(
                      'بِسْمِ اللَّهِ الرَّحْمَنِ الرَّحِيمِ',
                      style: GoogleFonts.amiri(
                        color: Colors.white, fontSize: 22,
                        fontWeight: FontWeight.bold),
                      textAlign: TextAlign.center,
                    ),
                  ),
                ),

                // ===== CONTENT =====
                if (vm.isLoading)
                  const SliverFillRemaining(
                    child: Center(child: CircularProgressIndicator(
                      color: Color(0xFF1976D2))))
                else if (vm.errorMessage != null)
                  SliverFillRemaining(
                    child: Center(child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(Icons.wifi_off, color: Colors.white38, size: 48),
                        const SizedBox(height: 12),
                        Text('Gagal memuat ayat',
                          style: GoogleFonts.outfit(color: Colors.white60)),
                        const SizedBox(height: 8),
                        Text(vm.errorMessage!, style: GoogleFonts.outfit(
                          color: Colors.white30, fontSize: 12),
                          textAlign: TextAlign.center),
                        const SizedBox(height: 16),
                        ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFF1976D2)),
                          onPressed: () => vm.getAyat(nomor),
                          child: Text('Coba Lagi',
                            style: GoogleFonts.outfit(color: Colors.white)),
                        ),
                      ])))
                else
                  SliverList(
                    delegate: SliverChildBuilderDelegate(
                      (context, index) {
                        final ayat = vm.ayatList[index];
                        return Container(
                          margin: const EdgeInsets.fromLTRB(16, 0, 16, 10),
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            color: const Color(0xFF162318),
                            borderRadius: BorderRadius.circular(16),
                            border: Border.all(
                              color: Colors.white.withOpacity(0.05)),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              // Nomor ayat
                              Row(children: [
                                Container(
                                  width: 32, height: 32,
                                  decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    color: const Color(0xFF1976D2).withOpacity(0.15),
                                    border: Border.all(
                                      color: const Color(0xFF1976D2).withOpacity(0.4))),
                                  child: Center(child: Text('${ayat.nomorAyat}',
                                    style: GoogleFonts.outfit(
                                      color: const Color(0xFF1976D2),
                                      fontSize: 12,
                                      fontWeight: FontWeight.bold))),
                                ),
                                const Spacer(),
                              ]),
                              const SizedBox(height: 14),
                              // Teks Arab
                              Text(ayat.arab,
                                style: GoogleFonts.amiri(
                                  fontSize: 26, color: Colors.white,
                                  height: 2.0),
                                textAlign: TextAlign.right,
                                textDirection: TextDirection.rtl,
                              ),
                              const SizedBox(height: 10),
                              // Garis pemisah
                              Divider(color: Colors.white.withOpacity(0.08)),
                              const SizedBox(height: 6),
                              // Latin
                              Text(ayat.latin, style: GoogleFonts.outfit(
                                color: const Color(0xFF2EA85D), fontSize: 13,
                                fontStyle: FontStyle.italic)),
                              const SizedBox(height: 6),
                              // Terjemahan
                              Text(ayat.arti, style: GoogleFonts.outfit(
                                color: Colors.white60, fontSize: 13)),
                            ],
                          ),
                        );
                      },
                      childCount: vm.ayatList.length,
                    ),
                  ),

                const SliverToBoxAdapter(child: SizedBox(height: 20)),
              ],
            );
          },
        ),
      ),
    );
  }

  Widget _badge(String text) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.15),
        borderRadius: BorderRadius.circular(12)),
      child: Text(text, style: GoogleFonts.outfit(
        color: Colors.white70, fontSize: 11)),
    );
  }
}
