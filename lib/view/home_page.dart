import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

import '../viewmodel/shalat_view_model.dart';
import '../model/asmaul_husna_model.dart';
import '../repository/puasa_repository.dart';
import 'shalat_page.dart';
import 'quran_page.dart';
import 'doa_page.dart';
import 'about_page.dart';
import 'kiblat_page.dart';
import 'ramadhan_page.dart';
import 'asmaul_husna_page.dart';
import 'puasa_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> with TickerProviderStateMixin {
  late AnimationController _fadeController;
  late Animation<double> _fadeAnim;

  @override
  void initState() {
    super.initState();
    _fadeController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 800),
    )..forward();
    _fadeAnim = CurvedAnimation(parent: _fadeController, curve: Curves.easeIn);

    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<ShalatViewModel>().fetchMonthlySchedule(
            cityId: 1206,
            year: DateTime.now().year,
            month: DateTime.now().month,
          );
    });
  }

  @override
  void dispose() {
    _fadeController.dispose();
    super.dispose();
  }

  String _getGreeting() {
    final hour = DateTime.now().hour;
    if (hour >= 5 && hour < 11) return 'Selamat Pagi 👋';
    if (hour >= 11 && hour < 15) return 'Selamat Siang ☀️';
    if (hour >= 15 && hour < 18) return 'Selamat Sore 🌇';
    return 'Selamat Malam 🌙';
  }

  String _getFormattedDate() {
    final now = DateTime.now();
    final days = ['Minggu', 'Senin', 'Selasa', 'Rabu', 'Kamis', 'Jumat', 'Sabtu'];
    final months = [
      'Januari', 'Februari', 'Maret', 'April', 'Mei', 'Juni',
      'Juli', 'Agustus', 'September', 'Oktober', 'November', 'Desember'
    ];
    return '${days[now.weekday % 7]}, ${now.day} ${months[now.month - 1]}';
  }

  String _getHijriDate() {
    final now = DateTime.now();
    final ref = DateTime(2026, 6, 13);
    final diff = now.difference(ref).inDays;
    
    int hijriDay = 27 + diff;
    int hijriMonth = 11; // Dzulqa'dah
    int hijriYear = 1447;
    
    while (hijriDay > 30) {
      hijriDay -= 30;
      hijriMonth++;
      if (hijriMonth > 12) {
        hijriMonth = 1;
        hijriYear++;
      }
    }
    
    final hijriMonths = [
      'Muharram', 'Safar', 'Rabiul Awwal', 'Rabiul Akhir',
      'Jumadil Awwal', 'Jumadil Akhir', 'Rajab', 'Syaban',
      'Ramadhan', 'Syawal', 'Dzulqadah', 'Dzulhijjah'
    ];
    
    return '$hijriDay ${hijriMonths[hijriMonth - 1]} $hijriYear H';
  }

  AsmaulHusna _getAsmaulHusnaOfTheDay() {
    final now = DateTime.now();
    final dayOfYear = now.difference(DateTime(now.year, 1, 1)).inDays;
    final index = (dayOfYear.abs() % 99);
    return AsmaulHusna.list[index];
  }

  String _getUpcomingFastingInfo() {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    
    int daysToMonday = (1 - today.weekday + 7) % 7;
    if (daysToMonday == 0) daysToMonday = 7;
    final nextMonday = today.add(Duration(days: daysToMonday));
    
    int daysToThursday = (4 - today.weekday + 7) % 7;
    if (daysToThursday == 0) daysToThursday = 7;
    final nextThursday = today.add(Duration(days: daysToThursday));
    
    DateTime nextFast = nextMonday.isBefore(nextThursday) ? nextMonday : nextThursday;
    String fastName = nextMonday.isBefore(nextThursday) ? 'Puasa Senin' : 'Puasa Kamis';
    
    final repo = PuasaRepository();
    final dates = repo.getFastingDates();
    for (final entry in dates.entries) {
      for (final date in entry.value) {
        final cmpDate = DateTime(date.year, date.month, date.day);
        if (cmpDate.isAfter(today) || cmpDate.isAtSameMomentAs(today)) {
          if (cmpDate.isBefore(nextFast)) {
            nextFast = cmpDate;
            String label = entry.key;
            if (label == 'ayyamul_bidh') {
              label = 'Ayyamul Bidh';
            } else if (label == 'arafah') {
              label = 'Arafah';
            } else if (label == 'asyura') {
              label = 'Asyura';
            } else if (label == 'syawal') {
              label = 'Syawal';
            }
            fastName = 'Puasa $label';
          }
        }
      }
    }
    
    final difference = nextFast.difference(today).inDays;
    if (difference == 0) {
      return 'Hari Ini: $fastName 🌙';
    } else if (difference == 1) {
      return 'Besok: $fastName 📅';
    } else {
      return '$fastName ($difference hari lagi)';
    }
  }

  String _getNextPrayer(ShalatViewModel vm) {
    if (vm.schedules.isEmpty) return 'Memuat...';
    final now = DateTime.now();
    final today = vm.schedules.firstWhere(
      (s) => s.tanggal.contains('-${now.day.toString().padLeft(2, '0')}'),
      orElse: () => vm.schedules.first,
    );

    final prayers = {
      'Subuh': today.subuh,
      'Dhuha': today.dhuha,
      'Dzuhur': today.dzuhur,
      'Ashar': today.ashar,
      'Maghrib': today.maghrib,
      'Isya': today.isya,
    };

    final nowTime = '${now.hour.toString().padLeft(2, '0')}:${now.minute.toString().padLeft(2, '0')}';
    for (final entry in prayers.entries) {
      if (entry.value.isNotEmpty && entry.value.compareTo(nowTime) > 0) {
        return '${entry.key} - ${entry.value}';
      }
    }
    return 'Subuh - ${vm.schedules.first.subuh}';
  }

  @override
  Widget build(BuildContext context) {
    final asmaulOfTheDay = _getAsmaulHusnaOfTheDay();
    final upcomingFasting = _getUpcomingFastingInfo();

    return Scaffold(
      backgroundColor: const Color(0xFF070F0B),
      body: FadeTransition(
        opacity: _fadeAnim,
        child: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // ===== HEADER & PROFILE =====
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          _getGreeting(),
                          style: GoogleFonts.outfit(
                            color: const Color(0xFFAF934C),
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          "Muslim App",
                          style: GoogleFonts.outfit(
                            color: Colors.white,
                            fontSize: 26,
                            fontWeight: FontWeight.bold,
                            letterSpacing: 0.5,
                          ),
                        ),
                      ],
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                      decoration: BoxDecoration(
                        color: const Color(0xFF162318).withValues(alpha: 0.8),
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(
                          color: const Color(0xFF2EA85D).withValues(alpha: 0.2),
                        ),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Text(
                            _getFormattedDate(),
                            style: GoogleFonts.outfit(
                              color: Colors.white,
                              fontSize: 11,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          Text(
                            _getHijriDate(),
                            style: GoogleFonts.outfit(
                              color: const Color(0xFFAF934C),
                              fontSize: 10,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 20),

                // ===== NEXT PRAYER CARD (PREMIUM STYLING WITH PRAYER TIME GLOW) =====
                Consumer<ShalatViewModel>(
                  builder: (context, vm, _) {
                    return Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(22),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(28),
                        gradient: const LinearGradient(
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                          colors: [Color(0xFF193D26), Color(0xFF0B1F13)],
                        ),
                        border: Border.all(
                          color: const Color(0xFF2EA85D).withValues(alpha: 0.3),
                          width: 1.5,
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: const Color(0xFF2EA85D).withValues(alpha: 0.1),
                            blurRadius: 25,
                            offset: const Offset(0, 10),
                          ),
                        ],
                      ),
                      child: Stack(
                        children: [
                          Positioned(
                            right: -15,
                            top: -15,
                            child: Icon(
                              Icons.mosque,
                              size: 110,
                              color: const Color(0xFF2EA85D).withValues(alpha: 0.05),
                            ),
                          ),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Container(
                                    padding: const EdgeInsets.all(6),
                                    decoration: BoxDecoration(
                                      color: const Color(0xFF2EA85D).withValues(alpha: 0.15),
                                      shape: BoxShape.circle,
                                    ),
                                    child: const Icon(
                                      Icons.alarm,
                                      color: Color(0xFF2EA85D),
                                      size: 14,
                                    ),
                                  ),
                                  const SizedBox(width: 8),
                                  Text(
                                    'Waktu Shalat Berikutnya',
                                    style: GoogleFonts.outfit(
                                      color: Colors.white70,
                                      fontSize: 13,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 12),
                              Text(
                                _getNextPrayer(vm),
                                style: GoogleFonts.outfit(
                                  color: Colors.white,
                                  fontSize: 26,
                                  fontWeight: FontWeight.bold,
                                  letterSpacing: 0.5,
                                  shadows: [
                                    Shadow(
                                      color: const Color(0xFF2EA85D).withValues(alpha: 0.5),
                                      blurRadius: 8,
                                    ),
                                  ],
                                ),
                              ),
                              const SizedBox(height: 16),
                              Row(
                                children: [
                                  const Icon(
                                    Icons.location_on,
                                    color: Color(0xFFAF934C),
                                    size: 14,
                                  ),
                                  const SizedBox(width: 4),
                                  Text(
                                    'Jakarta, Indonesia',
                                    style: GoogleFonts.outfit(
                                      color: Colors.white60,
                                      fontSize: 12,
                                    ),
                                  ),
                                  const Spacer(),
                                  InkWell(
                                    onTap: () => Navigator.push(
                                      context,
                                      MaterialPageRoute(builder: (_) => const ShalatPage()),
                                    ),
                                    child: Container(
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 14,
                                        vertical: 8,
                                      ),
                                      decoration: BoxDecoration(
                                        color: const Color(0xFF2EA85D).withValues(alpha: 0.2),
                                        borderRadius: BorderRadius.circular(30),
                                        border: Border.all(
                                          color: const Color(0xFF2EA85D).withValues(alpha: 0.4),
                                        ),
                                      ),
                                      child: Text(
                                        'Detail Selengkapnya',
                                        style: GoogleFonts.outfit(
                                          color: Colors.white,
                                          fontSize: 11,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ],
                      ),
                    );
                  },
                ),

                const SizedBox(height: 20),

                // ===== INTERACTIVE SUB-BAR (FASTING ALERT) =====
                GestureDetector(
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const PuasaPage()),
                  ),
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                    decoration: BoxDecoration(
                      color: const Color(0xFF162318).withValues(alpha: 0.7),
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(
                        color: const Color(0xFFAF934C).withValues(alpha: 0.2),
                      ),
                    ),
                    child: Row(
                      children: [
                        const Icon(
                          Icons.notifications_active_outlined,
                          color: Color(0xFFAF934C),
                          size: 18,
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Text(
                            'Jadwal Puasa Terdekat:',
                            style: GoogleFonts.outfit(
                              color: Colors.white70,
                              fontSize: 12,
                            ),
                          ),
                        ),
                        Text(
                          upcomingFasting,
                          style: GoogleFonts.outfit(
                            color: Colors.white,
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(width: 4),
                        const Icon(
                          Icons.chevron_right,
                          color: Colors.white38,
                          size: 16,
                        ),
                      ],
                    ),
                  ),
                ),

                const SizedBox(height: 24),

                // ===== MENU GRID TITLE =====
                Text(
                  'Menu Utama',
                  style: GoogleFonts.outfit(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 0.3,
                  ),
                ),

                const SizedBox(height: 14),

                // ===== MENU GRID =====
                GridView.count(
                  crossAxisCount: 2,
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 12,
                  childAspectRatio: 1.15,
                  children: [
                    _menuCard(
                      context,
                      icon: Icons.access_time_filled_rounded,
                      title: 'Jadwal Shalat',
                      subtitle: '5 Waktu Shalat',
                      startColor: const Color(0xFF1A5235),
                      endColor: const Color(0xFF0D2D1B),
                      accentColor: const Color(0xFF2EA85D),
                      page: const ShalatPage(),
                    ),
                    _menuCard(
                      context,
                      icon: Icons.menu_book_rounded,
                      title: 'Al-Quran',
                      subtitle: '114 Surat',
                      startColor: const Color(0xFF163E5F),
                      endColor: const Color(0xFF0A1F30),
                      accentColor: const Color(0xFF1976D2),
                      page: const QuranPage(),
                    ),
                    _menuCard(
                      context,
                      icon: Icons.volunteer_activism_rounded,
                      title: 'Doa Harian',
                      subtitle: 'Doa & Zikir',
                      startColor: const Color(0xFF5E4E2A),
                      endColor: const Color(0xFF332A14),
                      accentColor: const Color(0xFFAF934C),
                      page: const DoaPage(),
                    ),
                    _menuCard(
                      context,
                      icon: Icons.stars_rounded,
                      title: 'Asmaul Husna',
                      subtitle: '99 Nama Allah',
                      startColor: const Color(0xFF5C3B1E),
                      endColor: const Color(0xFF332010),
                      accentColor: const Color(0xFFE5A93B),
                      page: const AsmaulHusnaPage(),
                    ),
                    _menuCard(
                      context,
                      icon: Icons.notifications_active_rounded,
                      title: 'Puasa Sunnah',
                      subtitle: 'Pengingat Puasa',
                      startColor: const Color(0xFF1E4C48),
                      endColor: const Color(0xFF0F2B28),
                      accentColor: const Color(0xFF1DE9B6),
                      page: const PuasaPage(),
                    ),
                    _menuCard(
                      context,
                      icon: Icons.info_rounded,
                      title: 'Tentang',
                      subtitle: 'Info Aplikasi',
                      startColor: const Color(0xFF3E1F5C),
                      endColor: const Color(0xFF200F33),
                      accentColor: const Color(0xFF7B3FA0),
                      page: const AboutPage(),
                    ),
                  ],
                ),

                const SizedBox(height: 16),

                // ===== KIBLAT & RAMADHAN HORIZONTAL LAYOUT =====
                Row(
                  children: [
                    Expanded(
                      child: _quickAccessCard(
                        context,
                        icon: Icons.explore_rounded,
                        title: 'Arah Kiblat',
                        desc: 'Cari arah Kiblat',
                        gradientColors: [const Color(0xFF1B2E3C), const Color(0xFF0F1B25)],
                        accent: const Color(0xFF2196F3),
                        page: const KiblatPage(),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: _quickAccessCard(
                        context,
                        icon: Icons.calendar_today_rounded,
                        title: 'Ramadhan',
                        desc: 'Catatan Ibadah',
                        gradientColors: [const Color(0xFF1C3A27), const Color(0xFF0E1F14)],
                        accent: const Color(0xFF2EA85D),
                        page: const RamadhanPage(),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 20),

                // ===== ASMAUL HUSNA CARD OF THE DAY =====
                GestureDetector(
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const AsmaulHusnaPage()),
                  ),
                  child: Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(18),
                    decoration: BoxDecoration(
                      color: const Color(0xFF121B15),
                      borderRadius: BorderRadius.circular(24),
                      border: Border.all(
                        color: const Color(0xFFAF934C).withValues(alpha: 0.3),
                      ),
                    ),
                    child: Row(
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'ASMAUL HUSNA HARI INI',
                                style: GoogleFonts.outfit(
                                  color: const Color(0xFFAF934C),
                                  fontSize: 10,
                                  fontWeight: FontWeight.bold,
                                  letterSpacing: 1.5,
                                ),
                              ),
                              const SizedBox(height: 6),
                              Text(
                                asmaulOfTheDay.latin,
                                style: GoogleFonts.outfit(
                                  color: Colors.white,
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              const SizedBox(height: 2),
                              Text(
                                '"${asmaulOfTheDay.meaning}"',
                                style: GoogleFonts.outfit(
                                  color: Colors.white60,
                                  fontSize: 12,
                                  fontStyle: FontStyle.italic,
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(width: 12),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
                          decoration: BoxDecoration(
                            color: const Color(0xFFAF934C).withValues(alpha: 0.1),
                            borderRadius: BorderRadius.circular(16),
                            border: Border.all(
                              color: const Color(0xFFAF934C).withValues(alpha: 0.25),
                            ),
                          ),
                          child: Text(
                            asmaulOfTheDay.arabic,
                            style: GoogleFonts.amiri(
                              color: const Color(0xFFAF934C),
                              fontSize: 22,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                const SizedBox(height: 20),

                // ===== QUOTE ISLAMI =====
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: const Color(0xFF162318).withValues(alpha: 0.5),
                    borderRadius: BorderRadius.circular(24),
                    border: Border.all(
                      color: Colors.white.withValues(alpha: 0.05),
                    ),
                  ),
                  child: Column(
                    children: [
                      Text(
                        'إِنَّ مَعَ الْعُسْرِ يُسْرًا',
                        style: GoogleFonts.amiri(
                          fontSize: 22,
                          color: const Color(0xFFAF934C),
                          fontWeight: FontWeight.bold,
                        ),
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 8),
                      Text(
                        '"Sesungguhnya bersama kesulitan ada kemudahan"',
                        style: GoogleFonts.outfit(
                          fontSize: 13,
                          color: Colors.white70,
                          fontStyle: FontStyle.italic,
                        ),
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 4),
                      Text(
                        '— QS. Al-Insyirah: 6',
                        style: GoogleFonts.outfit(
                          fontSize: 11,
                          color: Colors.white38,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 20),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _menuCard(
    BuildContext context, {
    required IconData icon,
    required String title,
    required String subtitle,
    required Color startColor,
    required Color endColor,
    required Color accentColor,
    required Widget page,
  }) {
    return GestureDetector(
      onTap: () => Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => page),
      ),
      child: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [startColor, endColor],
          ),
          borderRadius: BorderRadius.circular(22),
          border: Border.all(
            color: accentColor.withValues(alpha: 0.15),
            width: 1.2,
          ),
          boxShadow: [
            BoxShadow(
              color: accentColor.withValues(alpha: 0.05),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Stack(
          children: [
            Positioned(
              right: -10,
              bottom: -10,
              child: Icon(
                icon,
                size: 65,
                color: accentColor.withValues(alpha: 0.05),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: accentColor.withValues(alpha: 0.15),
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: Icon(icon, color: accentColor, size: 22),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    title,
                    style: GoogleFonts.outfit(
                      color: Colors.white,
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 0.2,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    subtitle,
                    style: GoogleFonts.outfit(
                      color: Colors.white38,
                      fontSize: 11,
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

  Widget _quickAccessCard(
    BuildContext context, {
    required IconData icon,
    required String title,
    required String desc,
    required List<Color> gradientColors,
    required Color accent,
    required Widget page,
  }) {
    return GestureDetector(
      onTap: () => Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => page),
      ),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: gradientColors,
          ),
          borderRadius: BorderRadius.circular(22),
          border: Border.all(
            color: accent.withValues(alpha: 0.15),
            width: 1.2,
          ),
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: accent.withValues(alpha: 0.15),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(icon, color: accent, size: 20),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: GoogleFonts.outfit(
                      color: Colors.white,
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    desc,
                    style: GoogleFonts.outfit(
                      color: Colors.white38,
                      fontSize: 10,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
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
