import 'dart:convert';
import 'package:http/http.dart' as http;
import '../model/ayat_model.dart';

class SuratDetailRepository {
  Future<List<Ayat>> fetchAyat(int nomor) async {
    final response = await http
        .get(Uri.parse('https://equran.id/api/v2/surat/$nomor'))
        .timeout(const Duration(seconds: 15));

    if (response.statusCode == 200) {
      final jsonData = json.decode(response.body);
      final int code = jsonData['code'] ?? 0;
      if (code != 200) throw Exception('Gagal mengambil ayat: API code $code');

      final List ayatJson = jsonData['data']['ayat'] as List;
      return ayatJson.map((e) => Ayat.fromJson(e)).toList();
    } else {
      throw Exception('Gagal mengambil ayat: HTTP ${response.statusCode}');
    }
  }
}
