import 'dart:convert';
import 'package:http/http.dart' as http;
import '../model/doa_model.dart';

class DoaRepository {
  Future<List<Doa>> fetchDoa() async {
    try {
      final response = await http
          .get(Uri.parse('https://api.myquran.com/v2/doa/sumber/2'))
          .timeout(const Duration(seconds: 10));

      if (response.statusCode == 200) {
        final jsonData = json.decode(response.body);
        final bool status = jsonData['status'] ?? false;
        if (!status) throw Exception('API status false');

        final List dataList = jsonData['data'] as List;
        return dataList.map((e) => Doa.fromJson(e)).toList();
      } else {
        throw Exception('HTTP ${response.statusCode}');
      }
    } catch (_) {
      return _fallbackDoa();
    }
  }

  List<Doa> _fallbackDoa() {
    return [
      Doa(id: '1', judul: 'Doa Sebelum Makan', ayat: 'اللَّهُمَّ بَارِكْ لَنَا فِيمَا رَزَقْتَنَا وَقِنَا عَذَابَ النَّارِ', latin: 'Allahumma baarik lanaa fiimaa razaqtanaa wa qinaa adzaaban naar', arti: 'Ya Allah, berkahilah kami pada apa yang Engkau rezekikan kepada kami, dan lindungilah kami dari azab neraka.'),
      Doa(id: '2', judul: 'Doa Sesudah Makan', ayat: 'الْحَمْدُ لِلَّهِ الَّذِي أَطْعَمَنَا وَسَقَانَا وَجَعَلَنَا مُسْلِمِينَ', latin: 'Alhamdulillahilladzi ath\'amana wa saqaana wa ja\'alana muslimiin', arti: 'Segala puji bagi Allah yang telah memberi kami makan dan minum, serta menjadikan kami sebagai orang-orang Muslim.'),
      Doa(id: '3', judul: 'Doa Masuk Rumah', ayat: 'اللَّهُمَّ إِنِّي أَسْأَلُكَ خَيْرَ الْمَوْلِجِ وَخَيْرَ الْمَخْرَجِ بِسْمِ اللَّهِ وَلَجْنَا وَبِسْمِ اللَّهِ خَرَجْنَا وَعَلَى اللَّهِ رَبِّنَا تَوَكَّلْنَا', latin: 'Allahumma innii as\'aluka khayral mawlaji wa khayral makhraji bismillaahi walajnaa wa bismillaahi kharajnaa wa \'alallaahi rabbinaa tawakkalnaa', arti: 'Ya Allah, aku memohon kepada-Mu kebaikan ketika masuk dan kebaikan ketika keluar. Dengan nama Allah kami masuk, dan dengan nama Allah kami keluar, dan kepada Allah Tuhan kami, kami bertawakal.'),
      Doa(id: '4', judul: 'Doa Keluar Rumah', ayat: 'بِسْمِ اللَّهِ تَوَكَّلْتُ عَلَى اللَّهِ وَلَا حَوْلَ وَلَا قُوَّةَ إِلَّا بِاللَّهِ', latin: 'Bismillaahi tawakkaltu \'alallaahi wa laa hawla wa laa quwwata illaa billaah', arti: 'Dengan nama Allah, aku bertawakal kepada Allah. Tiada daya dan kekuatan kecuali dengan pertolongan Allah.'),
      Doa(id: '5', judul: 'Doa Masuk Masjid', ayat: 'اللَّهُمَّ افْتَحْ لِي أَبْوَابَ رَحْمَتِكَ', latin: 'Allahummaf-tah lii abwaaba rahmatik', arti: 'Ya Allah, bukakanlah untukku pintu-pintu rahmat-Mu.'),
      Doa(id: '6', judul: 'Doa Keluar Masjid', ayat: 'اللَّهُمَّ إِنِّي أَسْأَلُكَ مِنْ فَضْلِكَ', latin: 'Allahumma innii as\'aluka min fadhlika', arti: 'Ya Allah, sesungguhnya aku memohon kepada-Mu karunia-Mu.'),
      Doa(id: '7', judul: 'Doa Sebelum Tidur', ayat: 'بِاسْمِكَ اللَّهُمَّ أَمُوتُ وَأَحْيَا', latin: 'Bismikallaahumma amuutu wa ahyaa', arti: 'Dengan nama-Mu ya Allah, aku mati dan aku hidup.'),
      Doa(id: '8', judul: 'Doa Bangun Tidur', ayat: 'الْحَمْدُ لِلَّهِ الَّذِي أَحْيَانَا بَعْدَ مَا أَمَاتَنَا وَإِلَيْهِ النُّشُورُ', latin: 'Alhamdulillahilladzi ahyaanaa ba\'da maa amaatanaa wa ilayhinnushuur', arti: 'Segala puji bagi Allah yang menghidupkan kami kembali setelah mematikan kami, dan kepada-Nya kami dikembalikan.'),
      Doa(id: '9', judul: 'Doa Masuk Kamar Mandi', ayat: 'اللَّهُمَّ إِنِّي أَعُوذُ بِكَ مِنَ الْخُبُثِ وَالْخَبَائِثِ', latin: 'Allahumma innii a\'uudzu bika minal khubutsi wal khabaa\'its', arti: 'Ya Allah, aku berlindung kepada-Mu dari setan laki-laki dan setan perempuan.'),
      Doa(id: '10', judul: 'Doa Keluar Kamar Mandi', ayat: 'غُفْرَانَكَ الْحَمْدُ لِلَّهِ الَّذِي أَذْهَبَ عَنِّي الْأَذَى وَعَافَانِي', latin: 'Ghufraanaka alhamdulillahilladzi adzhaba \'annil adzaa wa \'aafaanii', arti: 'Ampunan-Mu (aku mohon). Segala puji bagi Allah yang telah menghilangkan penyakitku dan yang telah menyehatkanku.'),
      Doa(id: '11', judul: 'Doa Bepergian', ayat: 'اَللهُ أَكْبَرُ، اَللهُ أَكْبَرُ، اَللهُ أَكْبَرُ، سُبْحَانَ الَّذِيْ سَخَّرَ لَنَا هَذَا وَمَا كُنَّا لَهُ مُقْرِنِيْنَ وَإِنَّا إِلَى رَبِّنَا لَمُنْقَلِبُوْنَ', latin: 'Allaahu Akbar, Allaahu Akbar, Allaahu Akbar, Subhaanalladzii sakhkhara lanaa haadzaa wa maa kunnaa lahuu muqriniin, wa innaa ilaa rabbinaa lamunqalibuun', arti: 'Allah Maha Besar, Allah Maha Besar, Allah Maha Besar. Mahasuci (Allah) yang telah menundukkan (kendaraan) ini bagi kami, padahal kami sebelumnya tidak mampu menguasainya, dan sesungguhnya kami akan kembali kepada Tuhan kami.'),
      Doa(id: '12', judul: 'Doa Ketika Hujan', ayat: 'اللَّهُمَّ صَيِّباً نَافِعاً', latin: 'Allahumma shayyiban naafi\'an', arti: 'Ya Allah, (jadikanlah) hujan yang bermanfaat.'),
      Doa(id: '13', judul: 'Doa Memohon Kesembuhan', ayat: 'اللَّهُمَّ رَبَّ النَّاسِ أَذْهِبِ الْبَاسَ اشْفِ أَنْتَ الشَّافِي لَا شِفَاءَ إِلَّا شِفَاؤُكَ شِفَاءً لَا يُغَادِرُ سَقَمًا', latin: 'Allahumma rabban naasi adzhibil baasa isyfi antasy syaafii laa shifaa\'a illaa shifaa\'uk shifaa\'an laa yughaadiruhu saqomaa', arti: 'Ya Allah, Tuhan manusia, hilangkanlah penyakit dan sembuhkanlah (penyakit ini). Engkaulah Penyembuh. Tidak ada kesembuhan kecuali kesembuhan-Mu, kesembuhan yang tidak meninggalkan penyakit.'),
      Doa(id: '14', judul: 'Doa Memohon Rezeki', ayat: 'اللَّهُمَّ اكْفِنِي بِحَلَالِكَ عَنْ حَرَامِكَ وَأَغْنِنِي بِفَضْلِكَ عَمَّنْ سِوَاكَ', latin: 'Allahummakfinii bihalaalika \'an haraamika wa aghnini bifadhlika \'amman siwaak', arti: 'Ya Allah, cukupkanlah aku dengan yang halal dan jauhkan aku dari yang haram, dan cukupkanlah aku dengan karunia-Mu dari selain-Mu.'),
      Doa(id: '15', judul: 'Doa Qunut', ayat: 'اللَّهُمَّ اهْدِنِي فِيمَنْ هَدَيْتَ وَعَافِنِي فِيمَنْ عَافَيْتَ', latin: 'Allaahummahdinii fiiman hadayt, wa \'aafinii fiiman \'aafayt', arti: 'Ya Allah, tunjukilah aku sebagaimana orang-orang yang Engkau beri petunjuk, dan sehatkanlah aku sebagaimana orang-orang yang Engkau sehatkan.'),
      Doa(id: '16', judul: 'Doa Setelah Shalat', ayat: 'أَسْتَغْفِرُ اللهَ، أَسْتَغْفِرُ اللهَ، أَسْتَغْفِرُ اللهَ. اللَّهُمَّ أَنْتَ السَّلَامُ وَمِنْكَ السَّلَامُ، تَبَارَكْتَ يَا ذَا الْجَلَالِ وَالْإِكْرَامِ', latin: 'Astaghfirullaah (3x). Allahumma antas salaam wa minkas salaam, tabaarakta yaa dzal jalaali wal ikraam', arti: 'Aku memohon ampun kepada Allah (3x). Ya Allah, Engkau adalah Pemilik keselamatan, dan dari-Mu keselamatan. Maha Berkah Engkau, wahai Pemilik keagungan dan kemuliaan.'),
      Doa(id: '17', judul: 'Doa Memakai Pakaian', ayat: 'اَلْحَمْدُ لِلهِ الَّذِيْ كَسَانِيْ هَذَا الثَّوْبَ وَرَزَقَنِيْهِ مِنْ غَيْرِ حَوْلٍ مِنِّيْ وَلاَ قُوَّةٍ', latin: 'Alhamdulillahilladzi kasaanii hadzats tsauba wa razaqaniihi min ghairi hawlin minnii wa laa quwwatin', arti: 'Segala puji bagi Allah yang telah memberiku pakaian ini dan menganugerahkannya kepadaku tanpa daya dan kekuatan dari diriku.'),
      Doa(id: '18', judul: 'Doa Naik Kendaraan', ayat: 'سُبْحَانَ الَّذِي سَخَّرَ لَنَا هَذَا وَمَا كُنَّا لَهُ مُقْرِنِينَ وَإِنَّا إِلَى رَبِّنَا لَمُنقَلِبُونَ', latin: 'Subhaanalladzii sakhkhara lanaa haadzaa wa maa kunnaa lahu muqriniin, wa innaa ilaa rabbinaa lamunqalibuun', arti: 'Mahasuci (Allah) yang telah menundukkan kendaraan ini bagi kami, padahal sebelumnya kami tidak mampu menguasainya, dan sesungguhnya kami akan kembali kepada Tuhan kami.'),
      Doa(id: '19', judul: 'Doa Memohon Ilmu Bermanfaat', ayat: 'اللَّهُمَّ انْفَعْنِي بِمَا عَلَّمْتَنِي وَعَلِّمْنِي مَا يَنْفَعُنِي وَزِدْنِي عِلْمًا', latin: 'Allahummanfa\'nii bimaa \'allamtanii wa \'allimnii maa yanfa\'unii wa zidnii \'ilmaa', arti: 'Ya Allah, manfaatkanlah ilmu yang telah Engkau ajarkan kepadaku, ajarilah aku apa yang bermanfaat bagiku, dan tambahkanlah ilmu kepadaku.'),
      Doa(id: '20', judul: 'Doa Memohon Perlindungan', ayat: 'أَعُوذُ بِكَلِمَاتِ اللَّهِ التَّامَّاتِ مِنْ شَرِّ مَا خَلَقَ', latin: 'A\'uudzu bikalimaatillaahit taammaati min syarri maa khalaq', arti: 'Aku berlindung dengan kalimat-kalimat Allah yang sempurna dari kejahatan segala yang Dia ciptakan.'),
    ];
  }
}
