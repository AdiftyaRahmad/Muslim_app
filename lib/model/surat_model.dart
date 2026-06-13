class Surat {
  final int nomor;
  final String nama;
  final String namaLatin;
  final int jumlahAyat;
  final String arti;
  final String tempatTurun;

  Surat({
    required this.nomor,
    required this.nama,
    required this.namaLatin,
    required this.jumlahAyat,
    required this.arti,
    this.tempatTurun = '',
  });

  factory Surat.fromJson(Map<String, dynamic> json) {
    return Surat(
      nomor: json['nomor'] ?? 0,
      nama: json['nama'] ?? '',
      namaLatin: json['namaLatin'] ?? json['nama_latin'] ?? '',
      jumlahAyat: json['jumlahAyat'] ?? json['jumlah_ayat'] ?? 0,
      arti: json['arti'] ?? '',
      tempatTurun: json['tempatTurun'] ?? json['tempat_turun'] ?? '',
    );
  }
}
