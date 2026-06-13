import 'dart:convert';
import 'package:http/http.dart' as http;
import '../model/surat_model.dart';

class QuranRepository {
  Future<List<Surat>> fetchAllSurat() async {
    try {
      final response = await http
          .get(Uri.parse('https://equran.id/api/v2/surat'))
          .timeout(const Duration(seconds: 10));

      if (response.statusCode == 200) {
        final jsonData = json.decode(response.body);
        final int code = jsonData['code'] ?? 0;
        if (code != 200) throw Exception('API code not 200');

        final List dataList = jsonData['data'] as List;
        return dataList.map((e) => Surat.fromJson(e)).toList();
      } else {
        throw Exception('HTTP ${response.statusCode}');
      }
    } catch (_) {
      // Fallback ke data hardcoded
      return _fallbackSurat();
    }
  }

  List<Surat> _fallbackSurat() {
    return [
      Surat(nomor: 1, nama: 'الفاتحة', namaLatin: 'Al-Fatihah', jumlahAyat: 7, arti: 'Pembukaan', tempatTurun: 'Makkiyah'),
      Surat(nomor: 2, nama: 'البقرة', namaLatin: 'Al-Baqarah', jumlahAyat: 286, arti: 'Sapi Betina', tempatTurun: 'Madaniyah'),
      Surat(nomor: 3, nama: 'آل عمران', namaLatin: 'Ali Imran', jumlahAyat: 200, arti: 'Keluarga Imran', tempatTurun: 'Madaniyah'),
      Surat(nomor: 4, nama: 'النساء', namaLatin: 'An-Nisa', jumlahAyat: 176, arti: 'Wanita', tempatTurun: 'Madaniyah'),
      Surat(nomor: 5, nama: 'المائدة', namaLatin: 'Al-Maidah', jumlahAyat: 120, arti: 'Hidangan', tempatTurun: 'Madaniyah'),
      Surat(nomor: 6, nama: 'الأنعام', namaLatin: 'Al-Anam', jumlahAyat: 165, arti: 'Binatang Ternak', tempatTurun: 'Makkiyah'),
      Surat(nomor: 7, nama: 'الأعراف', namaLatin: 'Al-Araf', jumlahAyat: 206, arti: 'Tempat Tertinggi', tempatTurun: 'Makkiyah'),
      Surat(nomor: 8, nama: 'الأنفال', namaLatin: 'Al-Anfal', jumlahAyat: 75, arti: 'Rampasan Perang', tempatTurun: 'Madaniyah'),
      Surat(nomor: 9, nama: 'التوبة', namaLatin: 'At-Taubah', jumlahAyat: 129, arti: 'Pengampunan', tempatTurun: 'Madaniyah'),
      Surat(nomor: 10, nama: 'يونس', namaLatin: 'Yunus', jumlahAyat: 109, arti: 'Nabi Yunus', tempatTurun: 'Makkiyah'),
      Surat(nomor: 36, nama: 'يس', namaLatin: 'Ya-Sin', jumlahAyat: 83, arti: 'Ya Sin', tempatTurun: 'Makkiyah'),
      Surat(nomor: 55, nama: 'الرحمن', namaLatin: 'Ar-Rahman', jumlahAyat: 78, arti: 'Yang Maha Pemurah', tempatTurun: 'Madaniyah'),
      Surat(nomor: 56, nama: 'الواقعة', namaLatin: 'Al-Waqiah', jumlahAyat: 96, arti: 'Hari Kiamat', tempatTurun: 'Makkiyah'),
      Surat(nomor: 67, nama: 'الملك', namaLatin: 'Al-Mulk', jumlahAyat: 30, arti: 'Kerajaan', tempatTurun: 'Makkiyah'),
      Surat(nomor: 112, nama: 'الإخلاص', namaLatin: 'Al-Ikhlas', jumlahAyat: 4, arti: 'Ikhlas', tempatTurun: 'Makkiyah'),
      Surat(nomor: 113, nama: 'الفلق', namaLatin: 'Al-Falaq', jumlahAyat: 5, arti: 'Waktu Subuh', tempatTurun: 'Makkiyah'),
      Surat(nomor: 114, nama: 'الناس', namaLatin: 'An-Nas', jumlahAyat: 6, arti: 'Manusia', tempatTurun: 'Makkiyah'),
    ];
  }
}
