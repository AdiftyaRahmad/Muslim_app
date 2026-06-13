import 'dart:convert';
import 'package:http/http.dart' as http;
import '../model/shalat_schedule_response.dart';
import '../model/kota_model.dart';

class ShalatRepository {
  final http.Client _client;
  ShalatRepository({http.Client? client}) : _client = client ?? http.Client();

  Future<ShalatScheduleResponse> getMonthlySchedule({
    required int cityId,
    required int year,
    required int month,
  }) async {
    final url = Uri.parse(
      'https://api.myquran.com/v2/sholat/jadwal/$cityId/$year/$month',
    );

    final res = await _client.get(url);

    if (res.statusCode != 200) {
      throw Exception('HTTP ${res.statusCode}: gagal ambil data');
    }

    final Map<String, dynamic> jsonMap = json.decode(res.body);
    final parsed = ShalatScheduleResponse.fromJson(jsonMap);

    if (!parsed.status) {
      throw Exception(parsed.message ?? 'API status = false');
    }

    return parsed;
  }

  Future<List<Kota>> getCities() async {
    try {
      final url = Uri.parse('https://api.myquran.com/v2/sholat/kota/semua');
      final res = await _client.get(url).timeout(const Duration(seconds: 10));

      if (res.statusCode != 200) {
        throw Exception('HTTP ${res.statusCode}');
      }

      final Map<String, dynamic> jsonMap = json.decode(res.body);
      final bool status = jsonMap['status'] ?? false;
      if (!status) throw Exception('API status false');

      final List dataList = jsonMap['data'] as List;
      return dataList.map((e) => Kota.fromJson(e)).toList();
    } catch (_) {
      // Fallback kota populer
      return [
        Kota(id: '1206', lokasi: 'Jakarta'),
        Kota(id: '1301', lokasi: 'Bandung'),
        Kota(id: '1603', lokasi: 'Surabaya'),
        Kota(id: '1501', lokasi: 'Yogyakarta'),
        Kota(id: '1401', lokasi: 'Semarang'),
        Kota(id: '1301', lokasi: 'Medan'),
        Kota(id: '1701', lokasi: 'Makassar'),
        Kota(id: '1801', lokasi: 'Palembang'),
        Kota(id: '3171', lokasi: 'Denpasar'),
        Kota(id: '6171', lokasi: 'Balikpapan'),
      ];
    }
  }
}
