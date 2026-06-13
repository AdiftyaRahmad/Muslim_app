import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

// ================== PAGE ==================
import 'view/splash_screen.dart';

// ================== REPOSITORY ==================
import 'repository/shalat_repository.dart';
import 'repository/quran_repository.dart';
import 'repository/doa_repository.dart';
import 'repository/ramadhan_repository.dart';
import 'repository/puasa_repository.dart';

// ================== VIEWMODEL ==================
import 'viewmodel/shalat_view_model.dart';
import 'viewmodel/quran_view_model.dart';
import 'viewmodel/doa_view_model.dart';
import 'viewmodel/ramadhan_view_model.dart';
import 'viewmodel/asmaul_husna_view_model.dart';
import 'viewmodel/puasa_view_model.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        // ================= SHALAT =================
        Provider<ShalatRepository>(create: (_) => ShalatRepository()),
        ChangeNotifierProvider<ShalatViewModel>(
          create: (context) =>
              ShalatViewModel(context.read<ShalatRepository>()),
        ),

        // ================= QURAN =================
        Provider<QuranRepository>(create: (_) => QuranRepository()),
        ChangeNotifierProvider<QuranViewModel>(
          create: (context) => QuranViewModel(context.read<QuranRepository>()),
        ),

        // ================= DOA =================
        Provider<DoaRepository>(create: (_) => DoaRepository()),
        ChangeNotifierProvider<DoaViewModel>(
          create: (context) => DoaViewModel(context.read<DoaRepository>()),
        ),

        // ================= RAMADHAN =================
        Provider<RamadhanRepository>(create: (_) => RamadhanRepository()),
        ChangeNotifierProvider<RamadhanViewModel>(
          create: (context) => RamadhanViewModel(context.read<RamadhanRepository>()),
        ),

        // ================= ASMAUL HUSNA =================
        ChangeNotifierProvider<AsmaulHusnaViewModel>(
          create: (_) => AsmaulHusnaViewModel(),
        ),

        // ================= PUASA SUNNAH =================
        Provider<PuasaRepository>(create: (_) => PuasaRepository()),
        ChangeNotifierProvider<PuasaViewModel>(
          create: (context) => PuasaViewModel(context.read<PuasaRepository>()),
        ),
      ],

      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Muslim App',

        // ================= THEME =================
        theme: ThemeData(
          useMaterial3: true,
          textTheme: GoogleFonts.outfitTextTheme(),

          colorScheme: ColorScheme.fromSeed(
            brightness: Brightness.dark,
            seedColor: const Color(0xFF2EA85D),
            primary: const Color(0xFF2EA85D),
            secondary: const Color(0xFFAF934C),
            surface: const Color(0xFF162318),
          ),

          scaffoldBackgroundColor: const Color(0xFF0D1A12),

          appBarTheme: AppBarTheme(
            backgroundColor: const Color(0xFF0D1A12),
            foregroundColor: Colors.white,
            centerTitle: true,
            titleTextStyle: GoogleFonts.outfit(
              color: Colors.white,
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
            elevation: 0,
          ),

          cardTheme: const CardThemeData(
            elevation: 0,
            color: Color(0xFF162318),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.all(Radius.circular(16)),
            ),
          ),

          bottomNavigationBarTheme: const BottomNavigationBarThemeData(
            selectedItemColor: Color(0xFF2EA85D),
            unselectedItemColor: Colors.white38,
            backgroundColor: Color(0xFF162318),
          ),
        ),

        // ================= HOME =================
        home: const SplashScreen(),
      ),
    );
  }
}
