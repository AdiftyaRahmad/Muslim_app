import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';

import '../model/doa_model.dart';

class DoaDetailPage extends StatelessWidget {
  final Doa doa;

  const DoaDetailPage({super.key, required this.doa});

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
        title: Text('Detail Doa', style: GoogleFonts.outfit(
          color: Colors.white, fontWeight: FontWeight.bold)),
        actions: [
          IconButton(
            icon: const Icon(Icons.copy, color: Colors.white70),
            tooltip: 'Salin Doa',
            onPressed: () {
              final text = '${doa.judul}\n\n${doa.ayat}\n\n${doa.latin}\n\n${doa.arti}';
              Clipboard.setData(ClipboardData(text: text));
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text('Doa disalin!',
                    style: GoogleFonts.outfit(color: Colors.white)),
                  backgroundColor: const Color(0xFFAF934C),
                  behavior: SnackBarBehavior.floating,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12)),
                ),
              );
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
          // ===== HEADER CARD =====
          Container(
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(24),
              gradient: const LinearGradient(
                begin: Alignment.topLeft, end: Alignment.bottomRight,
                colors: [Color(0xFF7B5E00), Color(0xFF4A3800)],
              ),
              boxShadow: [
                BoxShadow(
                  color: const Color(0xFFAF934C).withOpacity(0.25),
                  blurRadius: 20, offset: const Offset(0, 8)),
              ],
            ),
            child: Column(children: [
              const Icon(Icons.volunteer_activism, color: Colors.white30, size: 44),
              const SizedBox(height: 12),
              Text(doa.judul, style: GoogleFonts.outfit(
                color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold),
                textAlign: TextAlign.center),
            ]),
          ),

          const SizedBox(height: 24),

          // ===== ARAB TEXT =====
          Container(
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: const Color(0xFF162318),
              borderRadius: BorderRadius.circular(20),
              border: Border.all(
                color: const Color(0xFFAF934C).withOpacity(0.3)),
            ),
            child: Column(crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
              Row(children: [
                Container(
                  width: 4, height: 24,
                  decoration: BoxDecoration(
                    color: const Color(0xFFAF934C),
                    borderRadius: BorderRadius.circular(2)),
                ),
                const SizedBox(width: 10),
                Text('Arab', style: GoogleFonts.outfit(
                  color: const Color(0xFFAF934C), fontSize: 13,
                  fontWeight: FontWeight.w600)),
              ]),
              const SizedBox(height: 16),
              Text(doa.ayat,
                style: GoogleFonts.amiri(
                  color: Colors.white, fontSize: 28, height: 2.0),
                textAlign: TextAlign.right,
                textDirection: TextDirection.rtl),
            ]),
          ),

          const SizedBox(height: 16),

          // ===== LATIN =====
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: const Color(0xFF162318),
              borderRadius: BorderRadius.circular(20),
              border: Border.all(
                color: const Color(0xFF2EA85D).withOpacity(0.2)),
            ),
            child: Column(crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
              Row(children: [
                Container(width: 4, height: 24,
                  decoration: BoxDecoration(
                    color: const Color(0xFF2EA85D),
                    borderRadius: BorderRadius.circular(2))),
                const SizedBox(width: 10),
                Text('Latin', style: GoogleFonts.outfit(
                  color: const Color(0xFF2EA85D), fontSize: 13,
                  fontWeight: FontWeight.w600)),
              ]),
              const SizedBox(height: 12),
              Text(doa.latin.isEmpty ? '-' : doa.latin,
                style: GoogleFonts.outfit(
                  color: Colors.white, fontSize: 15, height: 1.6,
                  fontStyle: FontStyle.italic)),
            ]),
          ),

          const SizedBox(height: 16),

          // ===== TERJEMAHAN =====
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: const Color(0xFF162318),
              borderRadius: BorderRadius.circular(20),
              border: Border.all(
                color: const Color(0xFF1976D2).withOpacity(0.2)),
            ),
            child: Column(crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
              Row(children: [
                Container(width: 4, height: 24,
                  decoration: BoxDecoration(
                    color: const Color(0xFF1976D2),
                    borderRadius: BorderRadius.circular(2))),
                const SizedBox(width: 10),
                Text('Terjemahan', style: GoogleFonts.outfit(
                  color: const Color(0xFF1976D2), fontSize: 13,
                  fontWeight: FontWeight.w600)),
              ]),
              const SizedBox(height: 12),
              Text(doa.arti.isEmpty ? '-' : doa.arti,
                style: GoogleFonts.outfit(
                  color: Colors.white, fontSize: 15, height: 1.6)),
            ]),
          ),

          const SizedBox(height: 24),

          // ===== COPY BUTTON =====
          ElevatedButton.icon(
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFFAF934C),
              padding: const EdgeInsets.symmetric(vertical: 16),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16)),
            ),
            icon: const Icon(Icons.copy, color: Colors.white),
            label: Text('Salin Doa', style: GoogleFonts.outfit(
              color: Colors.white, fontSize: 16, fontWeight: FontWeight.w600)),
            onPressed: () {
              final text = '${doa.judul}\n\n${doa.ayat}\n\n${doa.latin}\n\n${doa.arti}';
              Clipboard.setData(ClipboardData(text: text));
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text('Doa disalin!',
                    style: GoogleFonts.outfit(color: Colors.white)),
                  backgroundColor: const Color(0xFFAF934C),
                  behavior: SnackBarBehavior.floating,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12)),
                ),
              );
            },
          ),
        ]),
      ),
    );
  }
}
