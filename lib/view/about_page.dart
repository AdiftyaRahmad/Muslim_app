import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AboutPage extends StatelessWidget {
  const AboutPage({super.key});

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
        title: Text('Tentang Aplikasi', style: GoogleFonts.outfit(
          color: Colors.white, fontWeight: FontWeight.bold)),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(children: [
          // ===== LOGO SECTION =====
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(32),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(24),
              gradient: const LinearGradient(
                begin: Alignment.topLeft, end: Alignment.bottomRight,
                colors: [Color(0xFF1B3A1B), Color(0xFF0D1A12)],
              ),
              border: Border.all(
                color: const Color(0xFF2EA85D).withOpacity(0.3)),
            ),
            child: Column(children: [
              Container(
                width: 90, height: 90,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: const RadialGradient(
                    colors: [Color(0xFF2EA85D), Color(0xFF1B5E3B)]),
                  boxShadow: [
                    BoxShadow(
                      color: const Color(0xFF2EA85D).withOpacity(0.4),
                      blurRadius: 20, spreadRadius: 2),
                  ],
                ),
                child: const Icon(Icons.cruelty_free,
                  color: Colors.white, size: 48),
              ),
              const SizedBox(height: 16),
              Text('Muslim App', style: GoogleFonts.outfit(
                color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold)),
              const SizedBox(height: 4),
              Text('Versi 1.0.0', style: GoogleFonts.outfit(
                color: Colors.white38, fontSize: 13)),
              const SizedBox(height: 12),
              Text('بِسْمِ اللَّهِ الرَّحْمَنِ الرَّحِيمِ',
                style: GoogleFonts.amiri(
                  color: const Color(0xFFAF934C), fontSize: 18),
                textAlign: TextAlign.center),
            ]),
          ),

          const SizedBox(height: 20),

          // ===== DESKRIPSI =====
          _sectionCard(
            icon: Icons.info_rounded,
            iconColor: const Color(0xFF2EA85D),
            title: 'Tentang',
            content:
              'Muslim App adalah aplikasi panduan ibadah sehari-hari yang dirancang '
              'untuk membantu umat Muslim dalam menjalankan ibadah dengan mudah. '
              'Aplikasi ini menyediakan jadwal shalat, Al-Quran lengkap, '
              'kumpulan doa harian, dan fitur arah kiblat.',
          ),

          const SizedBox(height: 16),

          // ===== FITUR =====
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: const Color(0xFF162318),
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: Colors.white.withOpacity(0.06)),
            ),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start,
              children: [
              Row(children: [
                Icon(Icons.featured_play_list_rounded,
                  color: const Color(0xFF1976D2), size: 20),
                const SizedBox(width: 10),
                Text('Fitur Aplikasi', style: GoogleFonts.outfit(
                  color: Colors.white, fontSize: 16, fontWeight: FontWeight.w600)),
              ]),
              const SizedBox(height: 16),
              _featureItem(Icons.access_time_filled, const Color(0xFF2EA85D),
                'Jadwal Shalat', 'Jadwal shalat 5 waktu setiap hari'),
              _featureItem(Icons.menu_book_rounded, const Color(0xFF1976D2),
                'Al-Quran', '114 surat dengan teks Arab, latin, dan terjemahan'),
              _featureItem(Icons.volunteer_activism, const Color(0xFFAF934C),
                'Doa Harian', 'Kumpulan doa sehari-hari dari Al-Quran & Hadits'),
              _featureItem(Icons.explore_rounded, const Color(0xFF29B6F6),
                'Arah Kiblat', 'Panduan arah kiblat untuk shalat'),
            ]),
          ),

          const SizedBox(height: 16),

          // ===== API =====
          _sectionCard(
            icon: Icons.api_rounded,
            iconColor: const Color(0xFF7E57C2),
            title: 'Sumber Data',
            content:
              '• Jadwal Shalat: MyQuran API v2\n'
              '  api.myquran.com/v2/sholat\n\n'
              '• Al-Quran: MyQuran API v2\n'
              '  api.myquran.com/v2/quran\n\n'
              '• Doa Harian: MyQuran API v2\n'
              '  api.myquran.com/v2/doa',
          ),

          const SizedBox(height: 16),

          // ===== DEVELOPER =====
          _sectionCard(
            icon: Icons.code_rounded,
            iconColor: const Color(0xFF29B6F6),
            title: 'Developer',
            content:
              'Framework: Flutter (Dart)\n'
              'Arsitektur: MVVM + Provider\n'
              'Platform: Android / iOS / Windows\n\n'
              'Dikembangkan dengan ❤️ untuk kemudahan ibadah umat Muslim.',
          ),

          const SizedBox(height: 24),

          // ===== FOOTER =====
          Text('جَزَاكَ اللَّهُ خَيْرًا',
            style: GoogleFonts.amiri(
              color: const Color(0xFFAF934C), fontSize: 20),
            textAlign: TextAlign.center),
          const SizedBox(height: 8),
          Text('Semoga bermanfaat untuk semua', style: GoogleFonts.outfit(
            color: Colors.white30, fontSize: 13),
            textAlign: TextAlign.center),

          const SizedBox(height: 20),
        ]),
      ),
    );
  }

  Widget _sectionCard({
    required IconData icon,
    required Color iconColor,
    required String title,
    required String content,
  }) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: const Color(0xFF162318),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.white.withOpacity(0.06)),
      ),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Row(children: [
          Icon(icon, color: iconColor, size: 20),
          const SizedBox(width: 10),
          Text(title, style: GoogleFonts.outfit(
            color: Colors.white, fontSize: 16, fontWeight: FontWeight.w600)),
        ]),
        const SizedBox(height: 12),
        Text(content, style: GoogleFonts.outfit(
          color: Colors.white60, fontSize: 13, height: 1.6)),
      ]),
    );
  }

  Widget _featureItem(IconData icon, Color color, String title, String sub) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(children: [
        Container(
          width: 36, height: 36,
          decoration: BoxDecoration(
            color: color.withOpacity(0.12),
            borderRadius: BorderRadius.circular(10)),
          child: Icon(icon, color: color, size: 18),
        ),
        const SizedBox(width: 12),
        Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start,
          children: [
          Text(title, style: GoogleFonts.outfit(
            color: Colors.white, fontSize: 13, fontWeight: FontWeight.w600)),
          Text(sub, style: GoogleFonts.outfit(
            color: Colors.white38, fontSize: 11)),
        ])),
      ]),
    );
  }
}