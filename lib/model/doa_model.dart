class Doa {
  final String id;
  final String judul;
  final String ayat;
  final String latin;
  final String arti;

  Doa({
    required this.id,
    required this.judul,
    required this.ayat,
    required this.latin,
    required this.arti,
  });

  factory Doa.fromJson(Map<String, dynamic> json) {
    String getString(dynamic value) {
      if (value == null) return '';
      return value.toString();
    }

    return Doa(
      id: getString(json['id'] ?? json['_id'] ?? json['uuid']),
      judul: getString(
        json['doa'] ??
            json['judul'] ??
            json['title'] ??
            json['nama'] ??
            json['name'],
      ),
      ayat: getString(
        json['ayat'] ??
            json['doaArab'] ??
            json['arab'] ??
            json['arabic'] ??
            json['arab_text'] ??
            json['arabic_text'],
      ),
      latin: getString(
        json['latin'] ??
            json['transliteration'] ??
            json['latin_text'] ??
            json['transliteration_text'],
      ),
      arti: getString(
        json['artinya'] ??
            json['arti'] ??
            json['terjemahan'] ??
            json['translation'] ??
            json['meaning'],
      ),
    );
  }
}
