class RamadhanDay {
  final int dayNumber;
  bool subuh;
  bool dzuhur;
  bool ashar;
  bool maghrib;
  bool isya;
  bool tarawih;

  RamadhanDay({
    required this.dayNumber,
    this.subuh = false,
    this.dzuhur = false,
    this.ashar = false,
    this.maghrib = false,
    this.isya = false,
    this.tarawih = false,
  });

  factory RamadhanDay.fromJson(Map<String, dynamic> json) {
    return RamadhanDay(
      dayNumber: json['dayNumber'] ?? 1,
      subuh: json['subuh'] ?? false,
      dzuhur: json['dzuhur'] ?? false,
      ashar: json['ashar'] ?? false,
      maghrib: json['maghrib'] ?? false,
      isya: json['isya'] ?? false,
      tarawih: json['tarawih'] ?? false,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'dayNumber': dayNumber,
      'subuh': subuh,
      'dzuhur': dzuhur,
      'ashar': ashar,
      'maghrib': maghrib,
      'isya': isya,
      'tarawih': tarawih,
    };
  }
}

class CeramahNote {
  final String id;
  final String date;
  final String title;
  final String speaker;
  final String notes;

  CeramahNote({
    required this.id,
    required this.date,
    required this.title,
    required this.speaker,
    required this.notes,
  });

  factory CeramahNote.fromJson(Map<String, dynamic> json) {
    return CeramahNote(
      id: json['id'] ?? '',
      date: json['date'] ?? '',
      title: json['title'] ?? '',
      speaker: json['speaker'] ?? '',
      notes: json['notes'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'date': date,
      'title': title,
      'speaker': speaker,
      'notes': notes,
    };
  }
}

class InfaqRecord {
  final String id;
  final String date;
  final double amount;
  final String description;

  InfaqRecord({
    required this.id,
    required this.date,
    required this.amount,
    required this.description,
  });

  factory InfaqRecord.fromJson(Map<String, dynamic> json) {
    return InfaqRecord(
      id: json['id'] ?? '',
      date: json['date'] ?? '',
      amount: (json['amount'] ?? 0.0).toDouble(),
      description: json['description'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'date': date,
      'amount': amount,
      'description': description,
    };
  }
}
