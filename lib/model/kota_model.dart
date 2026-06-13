class Kota {
  final String id;
  final String lokasi;

  Kota({required this.id, required this.lokasi});

  factory Kota.fromJson(Map<String, dynamic> json) {
    return Kota(
      id: json['id']?.toString() ?? '',
      lokasi: json['lokasi']?.toString() ?? '',
    );
  }
}
