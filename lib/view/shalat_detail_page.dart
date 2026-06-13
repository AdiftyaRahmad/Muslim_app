import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../model/shalat_schedule_response.dart';

class ShalatDetailPage extends StatelessWidget {
  final ShalatDaySchedule schedule;

  const ShalatDetailPage({super.key, required this.schedule});

  @override
  Widget build(BuildContext context) {
    final prayers = [
      _PrayerItem('Imsak', schedule.imsak, Icons.bedtime_outlined, const Color(0xFF5C6BC0)),
      _PrayerItem('Subuh', schedule.subuh, Icons.wb_twilight, const Color(0xFF26A69A)),
      _PrayerItem('Terbit', schedule.terbit, Icons.wb_sunny_outlined, const Color(0xFFEF6C00)),
      _PrayerItem('Dhuha', schedule.dhuha, Icons.sunny, const Color(0xFFFFA726)),
      _PrayerItem('Dzuhur', schedule.dzuhur, Icons.wb_sunny, const Color(0xFF2EA85D)),
      _PrayerItem('Ashar', schedule.ashar, Icons.cloud_queue, const Color(0xFF29B6F6)),
      _PrayerItem('Maghrib', schedule.maghrib, Icons.nights_stay_outlined, const Color(0xFFFF7043)),
      _PrayerItem('Isya', schedule.isya, Icons.dark_mode, const Color(0xFF7E57C2)),
    ];

    final now = DateTime.now();
    final nowTime = '${now.hour.toString().padLeft(2, '0')}:${now.minute.toString().padLeft(2, '0')}';

    return Scaffold(
      backgroundColor: const Color(0xFF0D1A12),
      appBar: AppBar(
        backgroundColor: const Color(0xFF0D1A12),
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text('Detail Jadwal',
          style: GoogleFonts.outfit(
            color: Colors.white, fontWeight: FontWeight.bold)),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            // Date banner
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(24),
                gradient: const LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [Color(0xFF2EA85D), Color(0xFF1B5E3B)],
                ),
                boxShadow: [
                  BoxShadow(
                    color: const Color(0xFF2EA85D).withOpacity(0.3),
                    blurRadius: 20,
                    offset: const Offset(0, 8),
                  ),
                ],
              ),
              child: Column(
                children: [
                  const Icon(Icons.mosque, color: Colors.white30, size: 48),
                  const SizedBox(height: 12),
                  Text(schedule.tanggal,
                    style: GoogleFonts.outfit(
                      color: Colors.white,
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    )),
                  const SizedBox(height: 4),
                  Text('Jadwal Shalat Harian',
                    style: GoogleFonts.outfit(
                      color: Colors.white60, fontSize: 13)),
                ],
              ),
            ),

            const SizedBox(height: 24),

            // Prayer cards
            ...prayers.map((p) {
              final isPassed = p.time.isNotEmpty && p.time.compareTo(nowTime) < 0;
              final isNext = p.time.isNotEmpty && p.time.compareTo(nowTime) > 0;

              return Container(
                margin: const EdgeInsets.only(bottom: 12),
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: isNext
                      ? p.color.withOpacity(0.12)
                      : const Color(0xFF162318),
                  borderRadius: BorderRadius.circular(18),
                  border: Border.all(
                    color: isNext
                        ? p.color.withOpacity(0.5)
                        : Colors.white.withOpacity(0.06),
                    width: isNext ? 1.5 : 1,
                  ),
                ),
                child: Row(
                  children: [
                    Container(
                      width: 48,
                      height: 48,
                      decoration: BoxDecoration(
                        color: p.color.withOpacity(0.15),
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: Icon(p.icon, color: p.color, size: 24),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(p.name,
                            style: GoogleFonts.outfit(
                              color: Colors.white,
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                            )),
                          if (isPassed)
                            Text('Sudah lewat',
                              style: GoogleFonts.outfit(
                                color: Colors.white30, fontSize: 11)),
                          if (isNext)
                            Text('Waktu berikutnya',
                              style: GoogleFonts.outfit(
                                color: p.color, fontSize: 11)),
                        ],
                      ),
                    ),
                    Text(
                      p.time.isEmpty ? '-' : p.time,
                      style: GoogleFonts.outfit(
                        color: isNext ? p.color : Colors.white,
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    if (isNext) ...[
                      const SizedBox(width: 8),
                      Icon(Icons.notifications_active,
                        color: p.color, size: 18),
                    ],
                  ],
                ),
              );
            }),

            const SizedBox(height: 16),

            // Info footer
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.04),
                borderRadius: BorderRadius.circular(14),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.info_outline, color: Colors.white24, size: 16),
                  const SizedBox(width: 8),
                  Text('Sumber: MyQuran API',
                    style: GoogleFonts.outfit(
                      color: Colors.white30, fontSize: 12)),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _PrayerItem {
  final String name;
  final String time;
  final IconData icon;
  final Color color;
  const _PrayerItem(this.name, this.time, this.icon, this.color);
}
