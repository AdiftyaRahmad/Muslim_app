import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

import '../viewmodel/shalat_view_model.dart';
import '../model/shalat_schedule_response.dart';
import '../model/kota_model.dart';
import 'shalat_detail_page.dart';

class ShalatPage extends StatefulWidget {
  static const routeName = '/shalat';
  const ShalatPage({super.key});

  @override
  State<ShalatPage> createState() => _ShalatPageState();
}

class _ShalatPageState extends State<ShalatPage> {
  int _selectedCityId = 1206;
  String _selectedCityName = 'Jakarta';
  int _year = DateTime.now().year;
  int _month = DateTime.now().month;

  static const _monthNames = [
    '', 'Januari', 'Februari', 'Maret', 'April', 'Mei', 'Juni',
    'Juli', 'Agustus', 'September', 'Oktober', 'November', 'Desember'
  ];

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final vm = context.read<ShalatViewModel>();
      vm.fetchCities();
      vm.fetchMonthlySchedule(
        cityId: _selectedCityId,
        year: _year,
        month: _month,
      );
    });
  }

  void _prevMonth() {
    setState(() {
      if (_month == 1) { _month = 12; _year--; } else { _month--; }
    });
    context.read<ShalatViewModel>().fetchMonthlySchedule(
        cityId: _selectedCityId, year: _year, month: _month);
  }

  void _nextMonth() {
    setState(() {
      if (_month == 12) { _month = 1; _year++; } else { _month++; }
    });
    context.read<ShalatViewModel>().fetchMonthlySchedule(
        cityId: _selectedCityId, year: _year, month: _month);
  }

  void _showCityPicker(List<Kota> kotaList) {
    showModalBottomSheet(
      context: context,
      backgroundColor: const Color(0xFF162318),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (_) => Column(
        children: [
          const SizedBox(height: 12),
          Container(width: 40, height: 4,
            decoration: BoxDecoration(color: Colors.white24,
              borderRadius: BorderRadius.circular(2))),
          const SizedBox(height: 16),
          Text('Pilih Kota', style: GoogleFonts.outfit(
            color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          Expanded(
            child: ListView.builder(
              itemCount: kotaList.length,
              itemBuilder: (ctx, i) {
                final kota = kotaList[i];
                final selected = kota.id == _selectedCityId.toString();
                return ListTile(
                  leading: Icon(Icons.location_city,
                    color: selected ? const Color(0xFF2EA85D) : Colors.white38),
                  title: Text(kota.lokasi, style: GoogleFonts.outfit(
                    color: selected ? const Color(0xFF2EA85D) : Colors.white,
                    fontWeight: selected ? FontWeight.bold : FontWeight.normal)),
                  trailing: selected ? const Icon(Icons.check_circle,
                    color: Color(0xFF2EA85D)) : null,
                  onTap: () {
                    setState(() {
                      _selectedCityId = int.tryParse(kota.id) ?? 1206;
                      _selectedCityName = kota.lokasi;
                    });
                    Navigator.pop(ctx);
                    context.read<ShalatViewModel>().fetchMonthlySchedule(
                        cityId: _selectedCityId, year: _year, month: _month);
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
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
        title: Text('Jadwal Shalat', style: GoogleFonts.outfit(
            color: Colors.white, fontWeight: FontWeight.bold)),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh, color: Colors.white70),
            onPressed: () => context.read<ShalatViewModel>().fetchMonthlySchedule(
                cityId: _selectedCityId, year: _year, month: _month),
          ),
        ],
      ),
      body: Column(
        children: [
          // ===== FILTER BAR =====
          Container(
            margin: const EdgeInsets.fromLTRB(16, 0, 16, 8),
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: const Color(0xFF162318),
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: const Color(0xFF2EA85D).withOpacity(0.2)),
            ),
            child: Row(
              children: [
                Expanded(
                  child: Consumer<ShalatViewModel>(
                    builder: (ctx, vm, _) => GestureDetector(
                      onTap: () => _showCityPicker(vm.kotaList),
                      child: Row(children: [
                        const Icon(Icons.location_on,
                          color: Color(0xFF2EA85D), size: 18),
                        const SizedBox(width: 6),
                        Text(_selectedCityName, style: GoogleFonts.outfit(
                          color: Colors.white, fontWeight: FontWeight.w600)),
                        const SizedBox(width: 4),
                        const Icon(Icons.expand_more,
                          color: Colors.white38, size: 18),
                      ]),
                    ),
                  ),
                ),
                Row(children: [
                  GestureDetector(
                    onTap: _prevMonth,
                    child: Container(
                      padding: const EdgeInsets.all(6),
                      decoration: BoxDecoration(
                        color: Colors.white10,
                        borderRadius: BorderRadius.circular(8)),
                      child: const Icon(Icons.chevron_left,
                        color: Colors.white, size: 18)),
                  ),
                  const SizedBox(width: 8),
                  Text('${_monthNames[_month]} $_year', style: GoogleFonts.outfit(
                    color: Colors.white70, fontSize: 13)),
                  const SizedBox(width: 8),
                  GestureDetector(
                    onTap: _nextMonth,
                    child: Container(
                      padding: const EdgeInsets.all(6),
                      decoration: BoxDecoration(
                        color: Colors.white10,
                        borderRadius: BorderRadius.circular(8)),
                      child: const Icon(Icons.chevron_right,
                        color: Colors.white, size: 18)),
                  ),
                ]),
              ],
            ),
          ),

          // ===== LIST =====
          Expanded(
            child: Consumer<ShalatViewModel>(
              builder: (context, vm, _) {
                if (vm.isLoading) {
                  return const Center(
                    child: CircularProgressIndicator(color: Color(0xFF2EA85D)));
                }
                if (vm.error != null) {
                  return Center(
                    child: Column(mainAxisSize: MainAxisSize.min, children: [
                      const Icon(Icons.wifi_off, color: Colors.white38, size: 48),
                      const SizedBox(height: 12),
                      Text('Gagal memuat data',
                        style: GoogleFonts.outfit(color: Colors.white60)),
                      const SizedBox(height: 8),
                      Text(vm.error!, style: GoogleFonts.outfit(
                        color: Colors.white30, fontSize: 12)),
                      const SizedBox(height: 16),
                      ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF2EA85D)),
                        onPressed: () => vm.fetchMonthlySchedule(
                          cityId: _selectedCityId, year: _year, month: _month),
                        child: Text('Coba Lagi',
                          style: GoogleFonts.outfit(color: Colors.white)),
                      ),
                    ]),
                  );
                }
                if (vm.schedules.isEmpty) {
                  return Center(child: Text('Data kosong',
                    style: GoogleFonts.outfit(color: Colors.white38)));
                }
                return ListView.builder(
                  padding: const EdgeInsets.fromLTRB(16, 0, 16, 20),
                  itemCount: vm.schedules.length,
                  itemBuilder: (ctx, i) =>
                    _ScheduleCard(schedule: vm.schedules[i]),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class _ScheduleCard extends StatelessWidget {
  final ShalatDaySchedule schedule;
  const _ScheduleCard({required this.schedule});

  @override
  Widget build(BuildContext context) {
    final now = DateTime.now();
    final isToday = schedule.tanggal.endsWith(
        '-${now.day.toString().padLeft(2, '0')}') ||
        schedule.tanggal == '${now.day}';

    return GestureDetector(
      onTap: () => Navigator.push(context,
        MaterialPageRoute(builder: (_) => ShalatDetailPage(schedule: schedule))),
      child: Container(
        margin: const EdgeInsets.only(bottom: 10),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: isToday
              ? const Color(0xFF2EA85D).withOpacity(0.15)
              : const Color(0xFF162318),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: isToday
                ? const Color(0xFF2EA85D).withOpacity(0.5)
                : Colors.white.withOpacity(0.05),
            width: isToday ? 1.5 : 1,
          ),
        ),
        child: Column(children: [
          Row(children: [
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
              decoration: BoxDecoration(
                color: isToday
                    ? const Color(0xFF2EA85D)
                    : Colors.white.withOpacity(0.08),
                borderRadius: BorderRadius.circular(8)),
              child: Text(schedule.tanggal, style: GoogleFonts.outfit(
                color: Colors.white, fontSize: 12, fontWeight: FontWeight.w600)),
            ),
            if (isToday) ...[
              const SizedBox(width: 8),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                decoration: BoxDecoration(
                  color: const Color(0xFFAF934C).withOpacity(0.2),
                  borderRadius: BorderRadius.circular(6),
                  border: Border.all(
                    color: const Color(0xFFAF934C).withOpacity(0.5))),
                child: Text('Hari Ini', style: GoogleFonts.outfit(
                  color: const Color(0xFFAF934C), fontSize: 10,
                  fontWeight: FontWeight.bold)),
              ),
            ],
            const Spacer(),
            const Icon(Icons.arrow_forward_ios, color: Colors.white24, size: 14),
          ]),
          const SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _prayTime('Subuh', schedule.subuh, Icons.wb_twilight),
              _prayTime('Dzuhur', schedule.dzuhur, Icons.wb_sunny),
              _prayTime('Ashar', schedule.ashar, Icons.cloud),
              _prayTime('Maghrib', schedule.maghrib, Icons.nights_stay),
              _prayTime('Isya', schedule.isya, Icons.dark_mode),
            ],
          ),
        ]),
      ),
    );
  }

  Widget _prayTime(String name, String time, IconData icon) {
    return Column(children: [
      Icon(icon, color: const Color(0xFF2EA85D), size: 16),
      const SizedBox(height: 4),
      Text(name, style: GoogleFonts.outfit(color: Colors.white38, fontSize: 10)),
      Text(time.isEmpty ? '-' : time, style: GoogleFonts.outfit(
        color: Colors.white, fontSize: 11, fontWeight: FontWeight.w600)),
    ]);
  }
}