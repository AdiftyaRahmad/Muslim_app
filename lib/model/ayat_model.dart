class Ayat {
  final int nomorAyat;
  final String arab;
  final String latin;
  final String arti;

  Ayat({
    required this.nomorAyat,
    required this.arab,
    required this.latin,
    required this.arti,
  });

  factory Ayat.fromJson(Map<String, dynamic> json) {
    return Ayat(
      nomorAyat: json['nomorAyat'] ?? json['nomor'] ?? 0,
      arab: json['teksArab'] ?? json['arab'] ?? '',
      latin: json['teksLatin'] ?? json['latin'] ?? '',
      arti: json['teksIndonesia'] ?? json['arti'] ?? '',
    );
  }
}
