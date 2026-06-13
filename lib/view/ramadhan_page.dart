import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../model/ramadhan_models.dart';
import '../viewmodel/ramadhan_view_model.dart';

class RamadhanPage extends StatefulWidget {
  const RamadhanPage({super.key});

  @override
  State<RamadhanPage> createState() => _RamadhanPageState();
}

class _RamadhanPageState extends State<RamadhanPage> with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<RamadhanViewModel>().loadData();
    });
  }

  @override
  void dispose() {
    _tabController.dispose();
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
          'Catatan Ramadhan',
          style: GoogleFonts.outfit(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontSize: 20,
          ),
        ),
        bottom: TabBar(
          controller: _tabController,
          indicatorColor: const Color(0xFF2EA85D),
          indicatorWeight: 3,
          labelColor: const Color(0xFF2EA85D),
          unselectedLabelColor: Colors.white60,
          labelStyle: GoogleFonts.outfit(fontWeight: FontWeight.bold, fontSize: 14),
          unselectedLabelStyle: GoogleFonts.outfit(fontSize: 14),
          tabs: const [
            Tab(text: 'Shalat'),
            Tab(text: 'Ceramah'),
            Tab(text: 'Infaq'),
          ],
        ),
      ),
      body: Consumer<RamadhanViewModel>(
        builder: (context, vm, _) {
          if (vm.isLoading) {
            return const Center(
              child: CircularProgressIndicator(color: Color(0xFF2EA85D)),
            );
          }
          return TabBarView(
            controller: _tabController,
            children: [
              _buildShalatTab(vm),
              _buildCeramahTab(vm),
              _buildInfaqTab(vm),
            ],
          );
        },
      ),
    );
  }

  // ===== SHALAT TAB =====
  Widget _buildShalatTab(RamadhanViewModel vm) {
    return GridView.builder(
      padding: const EdgeInsets.all(20),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 4,
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
        childAspectRatio: 0.95,
      ),
      itemCount: vm.days.length,
      itemBuilder: (context, index) {
        final day = vm.days[index];
        int completedCount = 0;
        if (day.subuh) completedCount++;
        if (day.dzuhur) completedCount++;
        if (day.ashar) completedCount++;
        if (day.maghrib) completedCount++;
        if (day.isya) completedCount++;
        if (day.tarawih) completedCount++;

        final isFull = completedCount == 6;

        return GestureDetector(
          onTap: () => _showShalatChecklistBottomSheet(day, vm),
          child: Container(
            decoration: BoxDecoration(
              color: isFull ? const Color(0xFF2EA85D).withOpacity(0.15) : const Color(0xFF162318),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(
                color: isFull
                    ? const Color(0xFF2EA85D)
                    : const Color(0xFF2EA85D).withOpacity(0.15),
                width: 1.5,
              ),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  'Hari',
                  style: GoogleFonts.outfit(color: Colors.white38, fontSize: 10),
                ),
                Text(
                  '${day.dayNumber}',
                  style: GoogleFonts.outfit(
                    color: Colors.white,
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 4),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                  decoration: BoxDecoration(
                    color: isFull ? const Color(0xFF2EA85D) : Colors.white10,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    '$completedCount/6',
                    style: GoogleFonts.outfit(
                      color: isFull ? Colors.white : Colors.white70,
                      fontSize: 10,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                )
              ],
            ),
          ),
        );
      },
    );
  }

  void _showShalatChecklistBottomSheet(RamadhanDay day, RamadhanViewModel vm) {
    showModalBottomSheet(
      context: context,
      backgroundColor: const Color(0xFF162318),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
      ),
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setModalState) {
            Widget prayerCheckbox(String title, bool val, Function() onTap) {
              return ListTile(
                title: Text(
                  title,
                  style: GoogleFonts.outfit(color: Colors.white, fontSize: 16),
                ),
                trailing: Checkbox(
                  value: val,
                  activeColor: const Color(0xFF2EA85D),
                  checkColor: Colors.white,
                  side: const BorderSide(color: Colors.white38, width: 1.5),
                  onChanged: (bool? checked) {
                    onTap();
                    setModalState(() {});
                  },
                ),
                onTap: () {
                  onTap();
                  setModalState(() {});
                },
              );
            }

            return Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Checklist Shalat - Hari Ke-${day.dayNumber}',
                        style: GoogleFonts.outfit(
                          color: Colors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      IconButton(
                        icon: const Icon(Icons.close, color: Colors.white60),
                        onPressed: () => Navigator.pop(context),
                      ),
                    ],
                  ),
                  const Divider(color: Colors.white12),
                  prayerCheckbox('Subuh', day.subuh, () => vm.togglePrayer(day.dayNumber, 'subuh')),
                  prayerCheckbox('Dzuhur', day.dzuhur, () => vm.togglePrayer(day.dayNumber, 'dzuhur')),
                  prayerCheckbox('Ashar', day.ashar, () => vm.togglePrayer(day.dayNumber, 'ashar')),
                  prayerCheckbox('Maghrib', day.maghrib, () => vm.togglePrayer(day.dayNumber, 'maghrib')),
                  prayerCheckbox('Isya', day.isya, () => vm.togglePrayer(day.dayNumber, 'isya')),
                  prayerCheckbox('Tarawih', day.tarawih, () => vm.togglePrayer(day.dayNumber, 'tarawih')),
                  const SizedBox(height: 12),
                ],
              ),
            );
          },
        );
      },
    );
  }

  // ===== CERAMAH TAB =====
  Widget _buildCeramahTab(RamadhanViewModel vm) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: vm.ceramahList.isEmpty
          ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.menu_book_rounded, color: Colors.white30, size: 64),
                  const SizedBox(height: 12),
                  Text(
                    'Belum ada catatan ceramah',
                    style: GoogleFonts.outfit(color: Colors.white38, fontSize: 15),
                  ),
                ],
              ),
            )
          : ListView.builder(
              padding: const EdgeInsets.all(20),
              itemCount: vm.ceramahList.length,
              itemBuilder: (context, index) {
                final note = vm.ceramahList[index];
                return Container(
                  margin: const EdgeInsets.only(bottom: 14),
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: const Color(0xFF162318),
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(
                      color: const Color(0xFF2EA85D).withOpacity(0.1),
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Expanded(
                            child: Text(
                              note.title,
                              style: GoogleFonts.outfit(
                                color: Colors.white,
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                          IconButton(
                            icon: const Icon(Icons.delete_outline_rounded, color: Colors.redAccent, size: 20),
                            onPressed: () => vm.deleteCeramahNote(note.id),
                          ),
                        ],
                      ),
                      const SizedBox(height: 4),
                      Row(
                        children: [
                          const Icon(Icons.person, color: Color(0xFF2EA85D), size: 14),
                          const SizedBox(width: 6),
                          Text(
                            'Penceramah: ${note.speaker}',
                            style: GoogleFonts.outfit(color: Colors.white60, fontSize: 12),
                          ),
                          const Spacer(),
                          Text(
                            note.date,
                            style: GoogleFonts.outfit(color: Colors.white38, fontSize: 11),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      const Divider(color: Colors.white10, height: 1),
                      const SizedBox(height: 12),
                      Text(
                        note.notes,
                        style: GoogleFonts.outfit(
                          color: Colors.white70,
                          fontSize: 13,
                          height: 1.5,
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: const Color(0xFF2EA85D),
        child: const Icon(Icons.add, color: Colors.white),
        onPressed: () => _showAddCeramahDialog(vm),
      ),
    );
  }

  void _showAddCeramahDialog(RamadhanViewModel vm) {
    final titleController = TextEditingController();
    final speakerController = TextEditingController();
    final notesController = TextEditingController();

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          backgroundColor: const Color(0xFF162318),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
          title: Text(
            'Tambah Catatan Ceramah',
            style: GoogleFonts.outfit(color: Colors.white, fontWeight: FontWeight.bold),
          ),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  controller: titleController,
                  style: GoogleFonts.outfit(color: Colors.white),
                  decoration: InputDecoration(
                    labelText: 'Judul Ceramah',
                    labelStyle: GoogleFonts.outfit(color: Colors.white60),
                    enabledBorder: const UnderlineInputBorder(borderSide: BorderSide(color: Colors.white30)),
                    focusedBorder: const UnderlineInputBorder(borderSide: BorderSide(color: Color(0xFF2EA85D))),
                  ),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: speakerController,
                  style: GoogleFonts.outfit(color: Colors.white),
                  decoration: InputDecoration(
                    labelText: 'Nama Ustaz/Penceramah',
                    labelStyle: GoogleFonts.outfit(color: Colors.white60),
                    enabledBorder: const UnderlineInputBorder(borderSide: BorderSide(color: Colors.white30)),
                    focusedBorder: const UnderlineInputBorder(borderSide: BorderSide(color: Color(0xFF2EA85D))),
                  ),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: notesController,
                  maxLines: 4,
                  style: GoogleFonts.outfit(color: Colors.white),
                  decoration: InputDecoration(
                    labelText: 'Isi Catatan/Rangkuman',
                    labelStyle: GoogleFonts.outfit(color: Colors.white60),
                    enabledBorder: const UnderlineInputBorder(borderSide: BorderSide(color: Colors.white30)),
                    focusedBorder: const UnderlineInputBorder(borderSide: BorderSide(color: Color(0xFF2EA85D))),
                  ),
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text('Batal', style: GoogleFonts.outfit(color: Colors.white60)),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF2EA85D)),
              onPressed: () {
                if (titleController.text.isNotEmpty && notesController.text.isNotEmpty) {
                  vm.addCeramahNote(
                    titleController.text,
                    speakerController.text.isEmpty ? 'Umat' : speakerController.text,
                    notesController.text,
                  );
                  Navigator.pop(context);
                }
              },
              child: Text('Simpan', style: GoogleFonts.outfit(color: Colors.white)),
            ),
          ],
        );
      },
    );
  }

  // ===== INFAQ TAB =====
  Widget _buildInfaqTab(RamadhanViewModel vm) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: Column(
        children: [
          // Total Infaq Card
          Container(
            width: double.infinity,
            margin: const EdgeInsets.all(20),
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(24),
              gradient: const LinearGradient(
                colors: [Color(0xFFB0944F), Color(0xFF7E6631)],
              ),
              boxShadow: [
                BoxShadow(
                  color: const Color(0xFFB0944F).withOpacity(0.25),
                  blurRadius: 15,
                  offset: const Offset(0, 6),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Total Amal Infaq',
                  style: GoogleFonts.outfit(color: Colors.white70, fontSize: 13),
                ),
                const SizedBox(height: 6),
                Text(
                  'Rp ${_formatRupiah(vm.totalInfaq)}',
                  style: GoogleFonts.outfit(
                    color: Colors.white,
                    fontSize: 26,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),

          // List of Infaq Records
          Expanded(
            child: vm.infaqList.isEmpty
                ? Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Icon(Icons.volunteer_activism_rounded, color: Colors.white30, size: 64),
                        const SizedBox(height: 12),
                        Text(
                          'Belum ada catatan infaq',
                          style: GoogleFonts.outfit(color: Colors.white38, fontSize: 15),
                        ),
                      ],
                    ),
                  )
                : ListView.builder(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    itemCount: vm.infaqList.length,
                    itemBuilder: (context, index) {
                      final record = vm.infaqList[index];
                      return Container(
                        margin: const EdgeInsets.only(bottom: 12),
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: const Color(0xFF162318),
                          borderRadius: BorderRadius.circular(18),
                          border: Border.all(
                            color: const Color(0xFFB0944F).withOpacity(0.1),
                          ),
                        ),
                        child: Row(
                          children: [
                            Container(
                              padding: const EdgeInsets.all(10),
                              decoration: BoxDecoration(
                                color: const Color(0xFFB0944F).withOpacity(0.15),
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: const Icon(Icons.wallet, color: Color(0xFFB0944F), size: 24),
                            ),
                            const SizedBox(width: 14),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    record.description,
                                    style: GoogleFonts.outfit(
                                      color: Colors.white,
                                      fontSize: 14,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  const SizedBox(height: 2),
                                  Text(
                                    record.date,
                                    style: GoogleFonts.outfit(color: Colors.white38, fontSize: 11),
                                  ),
                                ],
                              ),
                            ),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.end,
                              children: [
                                Text(
                                  '+ Rp ${_formatRupiah(record.amount)}',
                                  style: GoogleFonts.outfit(
                                    color: const Color(0xFF2EA85D),
                                    fontSize: 14,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                IconButton(
                                  icon: const Icon(Icons.delete_outline_rounded, color: Colors.redAccent, size: 18),
                                  onPressed: () => vm.deleteInfaqRecord(record.id),
                                  padding: EdgeInsets.zero,
                                  constraints: const BoxConstraints(),
                                ),
                              ],
                            ),
                          ],
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: const Color(0xFFB0944F),
        child: const Icon(Icons.add, color: Colors.white),
        onPressed: () => _showAddInfaqDialog(vm),
      ),
    );
  }

  void _showAddInfaqDialog(RamadhanViewModel vm) {
    final amountController = TextEditingController();
    final descController = TextEditingController();

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          backgroundColor: const Color(0xFF162318),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
          title: Text(
            'Tambah Catatan Infaq',
            style: GoogleFonts.outfit(color: Colors.white, fontWeight: FontWeight.bold),
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: amountController,
                keyboardType: TextInputType.number,
                style: GoogleFonts.outfit(color: Colors.white),
                decoration: InputDecoration(
                  labelText: 'Jumlah Infaq (Rp)',
                  labelStyle: GoogleFonts.outfit(color: Colors.white60),
                  enabledBorder: const UnderlineInputBorder(borderSide: BorderSide(color: Colors.white30)),
                  focusedBorder: const UnderlineInputBorder(borderSide: BorderSide(color: Color(0xFFB0944F))),
                ),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: descController,
                style: GoogleFonts.outfit(color: Colors.white),
                decoration: InputDecoration(
                  labelText: 'Keterangan/Tujuan',
                  labelStyle: GoogleFonts.outfit(color: Colors.white60),
                  enabledBorder: const UnderlineInputBorder(borderSide: BorderSide(color: Colors.white30)),
                  focusedBorder: const UnderlineInputBorder(borderSide: BorderSide(color: Color(0xFFB0944F))),
                ),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text('Batal', style: GoogleFonts.outfit(color: Colors.white60)),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFFB0944F)),
              onPressed: () {
                final double? amount = double.tryParse(amountController.text);
                if (amount != null && amount > 0 && descController.text.isNotEmpty) {
                  vm.addInfaqRecord(amount, descController.text);
                  Navigator.pop(context);
                }
              },
              child: Text('Simpan', style: GoogleFonts.outfit(color: Colors.white)),
            ),
          ],
        );
      },
    );
  }

  String _formatRupiah(double val) {
    final strVal = val.toInt().toString();
    final buffer = StringBuffer();
    for (int i = 0; i < strVal.length; i++) {
      if ((strVal.length - i) % 3 == 0 && i != 0) {
        buffer.write('.');
      }
      buffer.write(strVal[i]);
    }
    return buffer.toString();
  }
}
