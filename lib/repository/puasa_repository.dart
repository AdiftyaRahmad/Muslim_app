class PuasaType {
  final String id;
  final String title;
  final String description;
  final String dalil;
  final String reward;

  PuasaType({
    required this.id,
    required this.title,
    required this.description,
    required this.dalil,
    required this.reward,
  });
}

class PuasaRepository {
  List<PuasaType> getFastingTypes() {
    return [
      PuasaType(
        id: 'senin_kamis',
        title: 'Puasa Senin-Kamis',
        description: 'Puasa sunnah yang dilakukan setiap hari Senin dan Kamis.',
        dalil: 'Amal-amal manusia diperiksa di hadapan Allah pada setiap hari Senin dan Kamis, maka aku menyukai amal ibadahku diperiksa selagi aku dalam keadaan berpuasa. (HR. Tirmidzi)',
        reward: 'Pintu surga dibuka pada hari Senin dan Kamis, serta merupakan kebiasaan Rasulullah SAW.',
      ),
      PuasaType(
        id: 'ayyamul_bidh',
        title: 'Puasa Ayyamul Bidh',
        description: 'Puasa pada hari-hari putih, yaitu tanggal 13, 14, dan 15 dari setiap bulan Hijriah.',
        dalil: 'Jika engkau ingin berpuasa tiga hari di setiap bulannya, maka berpuasalah pada tanggal 13, 14, dan 15 (bulan Hijriah). (HR. Tirmidzi)',
        reward: 'Pahala puasa seperti sepanjang tahun/selamanya.',
      ),
      PuasaType(
        id: 'arafah',
        title: 'Puasa Arafah',
        description: 'Puasa sunnah pada hari Arafah, tanggal 9 Dzulhijjah, bagi yang tidak melaksanakan ibadah haji.',
        dalil: 'Puasa hari Arafah, aku berharap kepada Allah agar menghapus dosa setahun yang lalu dan setahun yang akan datang. (HR. Muslim)',
        reward: 'Penghapusan dosa selama 2 tahun (setahun yang lalu dan setahun yang akan datang).',
      ),
      PuasaType(
        id: 'asyura',
        title: 'Puasa Asyura',
        description: 'Puasa sunnah pada tanggal 10 Muharram, disunnahkan juga berpuasa sehari sebelumnya (9 Muharram/Tasu\'a).',
        dalil: 'Puasa hari Asyura, aku berharap kepada Allah agar menghapus dosa setahun yang lalu. (HR. Muslim)',
        reward: 'Penghapusan dosa setahun yang lalu.',
      ),
      PuasaType(
        id: 'syawal',
        title: 'Puasa Syawal',
        description: 'Puasa sunnah sebanyak 6 hari pada bulan Syawal (setelah hari raya Idul Fitri).',
        dalil: 'Barangsiapa yang berpuasa Ramadhan kemudian menyertainya dengan puasa enam hari di bulan Syawal, maka seolah-olah ia berpuasa sepanjang masa. (HR. Muslim)',
        reward: 'Setara dengan berpuasa setahun penuh jika digabung dengan puasa Ramadhan.',
      ),
    ];
  }

  // Pre-calculated Gregorian dates for the upcoming events in 2026 and 2027
  // to ensure offline reliability.
  Map<String, List<DateTime>> getFastingDates() {
    return {
      'arafah': [
        DateTime(2026, 5, 26), // 9 Dzulhijjah 1447
        DateTime(2027, 5, 16), // 9 Dzulhijjah 1448
      ],
      'asyura': [
        DateTime(2026, 7, 25), // 10 Muharram 1448
        DateTime(2027, 7, 15), // 10 Muharram 1449
      ],
      'syawal': [
        // 6 days of Syawal 1448 H (approx Apr 19 - Apr 24, 2027)
        DateTime(2027, 4, 19),
        DateTime(2027, 4, 20),
        DateTime(2027, 4, 21),
        DateTime(2027, 4, 22),
        DateTime(2027, 4, 23),
        DateTime(2027, 4, 24),
      ],
      'ayyamul_bidh': [
        // 13, 14, 15 Hijriah dates for 2026 - 2027
        // Muharram 1448 H
        DateTime(2026, 7, 28), DateTime(2026, 7, 29), DateTime(2026, 7, 30),
        // Safar 1448 H
        DateTime(2026, 8, 27), DateTime(2026, 8, 28), DateTime(2026, 8, 29),
        // Rabi'ul Awwal 1448 H
        DateTime(2026, 9, 25), DateTime(2026, 9, 26), DateTime(2026, 9, 27),
        // Rabi'ul Akhir 1448 H
        DateTime(2026, 10, 25), DateTime(2026, 10, 26), DateTime(2026, 10, 27),
        // Jumadil Awwal 1448 H
        DateTime(2026, 11, 24), DateTime(2026, 11, 25), DateTime(2026, 11, 26),
        // Jumadil Akhir 1448 H
        DateTime(2026, 12, 24), DateTime(2026, 12, 25), DateTime(2026, 12, 26),
        // Rajab 1448 H
        DateTime(2027, 1, 22), DateTime(2027, 1, 23), DateTime(2027, 1, 24),
        // Sya'ban 1448 H
        DateTime(2027, 2, 21), DateTime(2027, 2, 22), DateTime(2027, 2, 23),
        // Syawal 1448 H
        DateTime(2027, 4, 22), DateTime(2027, 4, 23), DateTime(2027, 4, 24),
        // Dzulqa'dah 1448 H
        DateTime(2027, 5, 21), DateTime(2027, 5, 22), DateTime(2027, 5, 23),
        // Dzulhijjah 1448 H
        DateTime(2027, 6, 19), DateTime(2027, 6, 20), DateTime(2027, 6, 21),
      ],
    };
  }
}
