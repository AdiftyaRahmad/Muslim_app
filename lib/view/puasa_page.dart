import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../viewmodel/puasa_view_model.dart';
import '../repository/puasa_repository.dart';

class PuasaPage extends StatelessWidget {
  const PuasaPage({super.key});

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
          'Pengingat Puasa Sunnah',
          style: GoogleFonts.outfit(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: Consumer<PuasaViewModel>(
        builder: (context, vm, _) {
          return ListView(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            children: [
              // ===== BANNER =====
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(24),
                  gradient: const LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [Color(0xFF2EA85D), Color(0xFF1B5E3B)],
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: const Color(0xFF2EA85D).withOpacity(0.2),
                      blurRadius: 15,
                      offset: const Offset(0, 5),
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
                            'Kebaikan Puasa Sunnah',
                            style: GoogleFonts.outfit(
                              color: Colors.white,
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 6),
                          Text(
                            'Aktifkan notifikasi pengingat untuk membantu Anda konsisten berpuasa.',
                            style: GoogleFonts.outfit(
                              color: Colors.white70,
                              fontSize: 12,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 12),
                    const Icon(
                      Icons.notifications_active,
                      color: Colors.white38,
                      size: 50,
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 20),

              Text(
                'Daftar Puasa Sunnah',
                style: GoogleFonts.outfit(
                  color: Colors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 12),

              ...vm.fastingTypes.map((type) {
                final isActive = vm.reminderStates[type.id] ?? false;

                return _FastingCard(
                  type: type,
                  isActive: isActive,
                  onChanged: (val) {
                    vm.toggleReminder(type.id, val);
                    ScaffoldMessenger.of(context).clearSnackBars();
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(
                          val
                              ? 'Pengingat ${type.title} berhasil diaktifkan!'
                              : 'Pengingat ${type.title} dinonaktifkan.',
                          style: GoogleFonts.outfit(),
                        ),
                        backgroundColor: val ? const Color(0xFF2EA85D) : Colors.redAccent,
                        duration: const Duration(seconds: 2),
                      ),
                    );
                  },
                );
              }),
            ],
          );
        },
      ),
    );
  }
}

class _FastingCard extends StatefulWidget {
  final PuasaType type;
  final bool isActive;
  final ValueChanged<bool> onChanged;

  const _FastingCard({
    required this.type,
    required this.isActive,
    required this.onChanged,
  });

  @override
  State<_FastingCard> createState() => _FastingCardState();
}

class _FastingCardState extends State<_FastingCard> {
  bool _isExpanded = false;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: const Color(0xFF162318),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: widget.isActive
              ? const Color(0xFF2EA85D).withOpacity(0.3)
              : Colors.white.withOpacity(0.05),
          width: widget.isActive ? 1.5 : 1,
        ),
      ),
      child: Column(
        children: [
          ListTile(
            contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            title: Text(
              widget.type.title,
              style: GoogleFonts.outfit(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: 15,
              ),
            ),
            subtitle: Padding(
              padding: const EdgeInsets.only(top: 4.0),
              child: Text(
                widget.type.description,
                style: GoogleFonts.outfit(
                  color: Colors.white60,
                  fontSize: 12,
                ),
              ),
            ),
            trailing: Switch(
              value: widget.isActive,
              onChanged: widget.onChanged,
              activeColor: const Color(0xFF2EA85D),
              activeTrackColor: const Color(0xFF2EA85D).withOpacity(0.3),
              inactiveThumbColor: Colors.white24,
              inactiveTrackColor: Colors.white10,
            ),
          ),
          InkWell(
            onTap: () {
              setState(() {
                _isExpanded = !_isExpanded;
              });
            },
            borderRadius: const BorderRadius.vertical(bottom: Radius.circular(20)),
            child: Container(
              padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.02),
                borderRadius: const BorderRadius.vertical(bottom: Radius.circular(20)),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    _isExpanded ? 'Sembunyikan detail' : 'Lihat dalil & keutamaan',
                    style: GoogleFonts.outfit(
                      color: const Color(0xFFAF934C),
                      fontSize: 11,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(width: 4),
                  Icon(
                    _isExpanded ? Icons.keyboard_arrow_up : Icons.keyboard_arrow_down,
                    color: const Color(0xFFAF934C),
                    size: 14,
                  ),
                ],
              ),
            ),
          ),
          if (_isExpanded)
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Divider(color: Colors.white10, height: 1),
                  const SizedBox(height: 12),
                  Text(
                    'Dalil Keutamaan:',
                    style: GoogleFonts.outfit(
                      color: const Color(0xFFAF934C),
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    widget.type.dalil,
                    style: GoogleFonts.outfit(
                      color: Colors.white70,
                      fontSize: 12,
                      height: 1.5,
                      fontStyle: FontStyle.italic,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    'Pahala / Keutamaan:',
                    style: GoogleFonts.outfit(
                      color: const Color(0xFF2EA85D),
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    widget.type.reward,
                    style: GoogleFonts.outfit(
                      color: Colors.white70,
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}
