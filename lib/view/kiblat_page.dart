import 'dart:math';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class KiblatPage extends StatefulWidget {
  const KiblatPage({super.key});

  @override
  State<KiblatPage> createState() => _KiblatPageState();
}

class _KiblatPageState extends State<KiblatPage>
    with TickerProviderStateMixin {
  late AnimationController _rotationController;
  late AnimationController _pulseController;
  late Animation<double> _pulseAnim;

  // Koordinat Makkah (Ka'bah)
  static const double _makkahLat = 21.4225;
  static const double _makkahLon = 39.8262;

  // Koordinat default pengguna (Jakarta)
  double _userLat = -6.2088;
  double _userLon = 106.8456;
  String _userCity = 'Jakarta, Indonesia';

  double get _kiblatAngle => _calculateQiblaAngle(_userLat, _userLon);

  double _calculateQiblaAngle(double lat, double lon) {
    final lat1 = lat * pi / 180;
    final lat2 = _makkahLat * pi / 180;
    final dLon = (_makkahLon - lon) * pi / 180;

    final y = sin(dLon) * cos(lat2);
    final x = cos(lat1) * sin(lat2) - sin(lat1) * cos(lat2) * cos(dLon);
    final angle = atan2(y, x) * 180 / pi;
    return (angle + 360) % 360;
  }

  double _distanceToMakkah(double lat, double lon) {
    const R = 6371.0;
    final lat1 = lat * pi / 180;
    final lat2 = _makkahLat * pi / 180;
    final dLat = (_makkahLat - lat) * pi / 180;
    final dLon = (_makkahLon - lon) * pi / 180;
    final a = sin(dLat / 2) * sin(dLat / 2) +
        cos(lat1) * cos(lat2) * sin(dLon / 2) * sin(dLon / 2);
    final c = 2 * atan2(sqrt(a), sqrt(1 - a));
    return R * c;
  }

  final _cities = [
    {'nama': 'Jakarta', 'lat': -6.2088, 'lon': 106.8456},
    {'nama': 'Surabaya', 'lat': -7.2456, 'lon': 112.7378},
    {'nama': 'Bandung', 'lat': -6.9175, 'lon': 107.6191},
    {'nama': 'Medan', 'lat': 3.5952, 'lon': 98.6722},
    {'nama': 'Makassar', 'lat': -5.1477, 'lon': 119.4327},
    {'nama': 'Yogyakarta', 'lat': -7.7972, 'lon': 110.3688},
    {'nama': 'Palembang', 'lat': -2.9761, 'lon': 104.7754},
    {'nama': 'Semarang', 'lat': -6.9932, 'lon': 110.4203},
    {'nama': 'Denpasar', 'lat': -8.6500, 'lon': 115.2167},
    {'nama': 'Balikpapan', 'lat': -1.2654, 'lon': 116.8312},
  ];

  @override
  void initState() {
    super.initState();
    _rotationController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 8),
    )..repeat();

    _pulseController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1500),
    )..repeat(reverse: true);

    _pulseAnim = Tween<double>(begin: 0.8, end: 1.0).animate(
      CurvedAnimation(parent: _pulseController, curve: Curves.easeInOut));
  }

  @override
  void dispose() {
    _rotationController.dispose();
    _pulseController.dispose();
    super.dispose();
  }

  void _showCitySelector() {
    showModalBottomSheet(
      context: context,
      backgroundColor: const Color(0xFF162318),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24))),
      builder: (_) => Column(children: [
        const SizedBox(height: 12),
        Container(width: 40, height: 4,
          decoration: BoxDecoration(color: Colors.white24,
            borderRadius: BorderRadius.circular(2))),
        const SizedBox(height: 16),
        Text('Pilih Lokasi Kota', style: GoogleFonts.outfit(
          color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
        const SizedBox(height: 8),
        Expanded(
          child: ListView.builder(
            itemCount: _cities.length,
            itemBuilder: (ctx, i) {
              final city = _cities[i];
              final isSelected = city['nama'] == _userCity.split(',')[0];
              return ListTile(
                leading: Icon(Icons.location_city,
                  color: isSelected ? const Color(0xFF29B6F6) : Colors.white38),
                title: Text(city['nama'] as String,
                  style: GoogleFonts.outfit(
                    color: isSelected ? const Color(0xFF29B6F6) : Colors.white,
                    fontWeight: isSelected ? FontWeight.bold : FontWeight.normal)),
                trailing: isSelected
                    ? const Icon(Icons.check_circle, color: Color(0xFF29B6F6))
                    : null,
                onTap: () {
                  setState(() {
                    _userLat = city['lat'] as double;
                    _userLon = city['lon'] as double;
                    _userCity = '${city['nama']}, Indonesia';
                  });
                  Navigator.pop(ctx);
                },
              );
            },
          ),
        ),
      ]),
    );
  }

  @override
  Widget build(BuildContext context) {
    final angle = _kiblatAngle;
    final distance = _distanceToMakkah(_userLat, _userLon);

    return Scaffold(
      backgroundColor: const Color(0xFF0A121F),
      appBar: AppBar(
        backgroundColor: const Color(0xFF0A121F),
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text('Arah Kiblat', style: GoogleFonts.outfit(
          color: Colors.white, fontWeight: FontWeight.bold)),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(children: [
          // ===== LOCATION SELECTOR =====
          GestureDetector(
            onTap: _showCitySelector,
            child: Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: const Color(0xFF162330),
                borderRadius: BorderRadius.circular(20),
                border: Border.all(
                  color: const Color(0xFF29B6F6).withOpacity(0.3)),
              ),
              child: Row(children: [
                const Icon(Icons.location_on,
                  color: Color(0xFF29B6F6), size: 20),
                const SizedBox(width: 10),
                Expanded(child: Text(_userCity, style: GoogleFonts.outfit(
                  color: Colors.white, fontWeight: FontWeight.w600))),
                Text('Ganti', style: GoogleFonts.outfit(
                  color: const Color(0xFF29B6F6), fontSize: 13)),
                const Icon(Icons.expand_more,
                  color: Color(0xFF29B6F6), size: 18),
              ]),
            ),
          ),

          const SizedBox(height: 32),

          // ===== COMPASS =====
          Center(
            child: SizedBox(
              width: 280, height: 280,
              child: Stack(alignment: Alignment.center, children: [
                // Outer pulse ring
                AnimatedBuilder(
                  animation: _pulseAnim,
                  builder: (_, __) => Transform.scale(
                    scale: _pulseAnim.value,
                    child: Container(
                      width: 280, height: 280,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: const Color(0xFF29B6F6).withOpacity(0.15),
                          width: 2)),
                    ),
                  ),
                ),

                // Compass background
                Container(
                  width: 250, height: 250,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: RadialGradient(colors: [
                      const Color(0xFF1A2A3A),
                      const Color(0xFF0D1A2B),
                    ]),
                    boxShadow: [
                      BoxShadow(
                        color: const Color(0xFF29B6F6).withOpacity(0.2),
                        blurRadius: 30, spreadRadius: 2),
                    ],
                  ),
                ),

                // Compass markings
                CustomPaint(
                  size: const Size(250, 250),
                  painter: _CompassPainter(),
                ),

                // Rotating Kiblat needle
                Transform.rotate(
                  angle: angle * pi / 180,
                  child: CustomPaint(
                    size: const Size(250, 250),
                    painter: _NeedlePainter(),
                  ),
                ),

                // Center dot
                Container(
                  width: 20, height: 20,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: Colors.white,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.white.withOpacity(0.3),
                        blurRadius: 8),
                    ],
                  ),
                ),

                // Ka'bah icon at tip
                Transform.translate(
                  offset: Offset(
                    sin(angle * pi / 180) * 90,
                    -cos(angle * pi / 180) * 90,
                  ),
                  child: Container(
                    width: 28, height: 28,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: const Color(0xFFAF934C),
                      boxShadow: [
                        BoxShadow(
                          color: const Color(0xFFAF934C).withOpacity(0.5),
                          blurRadius: 10),
                      ],
                    ),
                    child: const Icon(Icons.mosque,
                      color: Colors.white, size: 14),
                  ),
                ),
              ]),
            ),
          ),

          const SizedBox(height: 32),

          // ===== INFO CARDS =====
          Row(children: [
            Expanded(child: _infoCard(
              icon: Icons.navigation_rounded,
              iconColor: const Color(0xFF29B6F6),
              label: 'Arah Kiblat',
              value: '${angle.toStringAsFixed(1)}°',
              sub: _getCompassDirection(angle),
            )),
            const SizedBox(width: 12),
            Expanded(child: _infoCard(
              icon: Icons.place_rounded,
              iconColor: const Color(0xFFAF934C),
              label: 'Jarak ke Makkah',
              value: '${(distance / 1000).toStringAsFixed(0)} km',
              sub: '${distance.toStringAsFixed(0)} km',
            )),
          ]),

          const SizedBox(height: 16),

          // ===== MAKKAH INFO =====
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: const Color(0xFF162330),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(
                color: const Color(0xFFAF934C).withOpacity(0.2)),
            ),
            child: Row(children: [
              const Icon(Icons.mosque, color: Color(0xFFAF934C), size: 32),
              const SizedBox(width: 16),
              Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                Text('Ka\'bah, Makkah Al-Mukarramah',
                  style: GoogleFonts.outfit(
                    color: Colors.white, fontWeight: FontWeight.w600)),
                Text('21.4225° LU, 39.8262° BT',
                  style: GoogleFonts.outfit(
                    color: Colors.white38, fontSize: 12)),
              ])),
            ]),
          ),

          const SizedBox(height: 16),

          // ===== DISCLAIMER =====
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.04),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
              const Icon(Icons.info_outline,
                color: Colors.white24, size: 18),
              const SizedBox(width: 10),
              Expanded(child: Text(
                'Arah kiblat dihitung berdasarkan koordinat kota yang dipilih. '
                'Untuk akurasi lebih baik, gunakan kompas fisik bersama petunjuk arah ini.',
                style: GoogleFonts.outfit(color: Colors.white30, fontSize: 12, height: 1.5))),
            ]),
          ),
        ]),
      ),
    );
  }

  Widget _infoCard({
    required IconData icon,
    required Color iconColor,
    required String label,
    required String value,
    required String sub,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF162330),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: iconColor.withOpacity(0.2)),
      ),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Icon(icon, color: iconColor, size: 24),
        const SizedBox(height: 8),
        Text(value, style: GoogleFonts.outfit(
          color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold)),
        Text(label, style: GoogleFonts.outfit(
          color: Colors.white38, fontSize: 11)),
      ]),
    );
  }

  String _getCompassDirection(double angle) {
    if (angle < 22.5 || angle >= 337.5) return 'Utara (N)';
    if (angle < 67.5) return 'Timur Laut (NE)';
    if (angle < 112.5) return 'Timur (E)';
    if (angle < 157.5) return 'Tenggara (SE)';
    if (angle < 202.5) return 'Selatan (S)';
    if (angle < 247.5) return 'Barat Daya (SW)';
    if (angle < 292.5) return 'Barat (W)';
    return 'Barat Laut (NW)';
  }
}

class _CompassPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = size.width / 2;

    final textPaint = TextStyle(
      color: Colors.white70,
      fontSize: 14,
      fontWeight: FontWeight.bold,
    );

    // Draw N/S/E/W
    final directions = {'N': 0.0, 'E': 90.0, 'S': 180.0, 'W': 270.0};
    final nsPaint = Paint()..color = const Color(0xFF29B6F6)..strokeWidth = 1.5;
    final tickPaint = Paint()..color = Colors.white24..strokeWidth = 1;

    // Degree ticks
    for (int i = 0; i < 360; i += 10) {
      final rad = i * pi / 180;
      final isCardinal = i % 90 == 0;
      final tickLen = isCardinal ? 16.0 : 8.0;
      final outer = Offset(
        center.dx + (radius - 8) * sin(rad),
        center.dy - (radius - 8) * cos(rad));
      final inner = Offset(
        center.dx + (radius - 8 - tickLen) * sin(rad),
        center.dy - (radius - 8 - tickLen) * cos(rad));
      canvas.drawLine(outer, inner, isCardinal ? nsPaint : tickPaint);
    }

    // Cardinal letters
    final dirData = [
      {'label': 'N', 'angle': 0.0, 'color': const Color(0xFF29B6F6)},
      {'label': 'S', 'angle': 180.0, 'color': Colors.white70},
      {'label': 'E', 'angle': 90.0, 'color': Colors.white70},
      {'label': 'W', 'angle': 270.0, 'color': Colors.white70},
    ];

    for (final d in dirData) {
      final rad = (d['angle'] as double) * pi / 180;
      final pos = Offset(
        center.dx + (radius - 32) * sin(rad) - 6,
        center.dy - (radius - 32) * cos(rad) - 8);

      final tp = TextPainter(
        text: TextSpan(
          text: d['label'] as String,
          style: TextStyle(
            color: d['color'] as Color, fontSize: 14,
            fontWeight: FontWeight.bold)),
        textDirection: TextDirection.ltr);
      tp.layout();
      tp.paint(canvas, pos);
    }
  }

  @override
  bool shouldRepaint(_) => false;
}

class _NeedlePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);

    // Needle to Kiblat (gold, pointing up = north direction which we rotate)
    final needlePaint = Paint()
      ..color = const Color(0xFFAF934C)
      ..strokeWidth = 3
      ..strokeCap = StrokeCap.round;

    final shadowPaint = Paint()
      ..color = const Color(0xFFAF934C).withOpacity(0.3)
      ..strokeWidth = 6
      ..strokeCap = StrokeCap.round;

    // Shadow
    canvas.drawLine(
      center, Offset(center.dx, center.dy - 90), shadowPaint);
    // Main needle
    canvas.drawLine(
      center, Offset(center.dx, center.dy - 90), needlePaint);

    // Arrowhead
    final arrowPaint = Paint()
      ..color = const Color(0xFFAF934C)
      ..style = PaintingStyle.fill;
    final path = Path()
      ..moveTo(center.dx, center.dy - 95)
      ..lineTo(center.dx - 8, center.dy - 75)
      ..lineTo(center.dx + 8, center.dy - 75)
      ..close();
    canvas.drawPath(path, arrowPaint);

    // Opposite tail (gray)
    final tailPaint = Paint()
      ..color = Colors.white24
      ..strokeWidth = 2
      ..strokeCap = StrokeCap.round;
    canvas.drawLine(
      center, Offset(center.dx, center.dy + 50), tailPaint);
  }

  @override
  bool shouldRepaint(_) => false;
}
