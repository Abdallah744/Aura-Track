import 'package:audioplayers/audioplayers.dart';

class MusicDataMusic {
  String imageUrl;
  Source soundUrl;
  String musicName;
  String singerName;
  bool isFavorite;

  MusicDataMusic({
    required this.imageUrl,
    required this.soundUrl,
    required this.musicName,
    required this.singerName,
    this.isFavorite = false,
  });
}

List<MusicDataMusic> musicData = [
  MusicDataMusic(
    imageUrl: 'assets/images/aura_prime.png',
    soundUrl: AssetSource('musics/yoitrax-your-eyes.mp3'),
    musicName: 'Aura Prime',
    singerName: 'Your Eyes',
    isFavorite: false,
  ),
  MusicDataMusic(
    imageUrl: 'assets/images/birds.png',
    soundUrl: AssetSource('musics/Adele_-_Set_Fire_To_The_Rain_(mp3.pm).mp3'),
    musicName: 'Set Fire To The Rain',
    singerName: 'Adele',
    isFavorite: false,
  ),
  MusicDataMusic(
    imageUrl: 'assets/images/feeling_good.png',
    soundUrl: AssetSource(
      'musics/Michael_Buble_-_Feeling_Good_Its_Time_(mp3.pm).mp3',
    ),
    musicName: 'Feeling Good',
    singerName: 'Michael Buble',
    isFavorite: false,
  ),
  MusicDataMusic(
    imageUrl: 'assets/images/music.png',
    soundUrl: AssetSource(
      'musics/One-Love-Emotional-Piano-Strings(chosic.com).mp3',
    ),
    musicName: 'One Love',
    singerName: 'Emotional Piano Strings',
    isFavorite: false,
  ),
  MusicDataMusic(
    imageUrl: 'assets/images/ottih.png',
    soundUrl: AssetSource('musics/Perfect - Ed Sheeran.mp3'),
    musicName: 'Perfect',
    singerName: 'Ed Sheeran',
    isFavorite: false,
  ),
];

List<MusicDataMusic> quranDataList = [
  MusicDataMusic(
    imageUrl: 'assets/images/god.png',
    soundUrl: AssetSource('musics/ibrahim.mp3'),
    musicName: 'سورة ابراهيم',
    singerName: 'ياسر الدوسري',
    isFavorite: false,
  ),
  MusicDataMusic(
    imageUrl: 'assets/images/muslim.png',
    soundUrl: AssetSource('musics/al_araf.mp3'),
    musicName: 'سورة الاعراف',
    singerName: 'ياسر الدوسري',
    isFavorite: false,
  ),
  MusicDataMusic(
    imageUrl: 'assets/images/ash_shuara.png',
    soundUrl: AssetSource('musics/ash_shuara.mp3'),
    musicName: 'سورة الشعراء',
    singerName: 'ياسر الدوسري',
    isFavorite: false,
  ),
  MusicDataMusic(
    imageUrl: 'assets/images/al_muminun.png',
    soundUrl: AssetSource('musics/al_muminun.mp3'),
    musicName: 'سورة المؤمنون',
    singerName: 'ياسر الدوسري',
    isFavorite: false,
  ),
  MusicDataMusic(
    imageUrl: 'assets/images/an_naml.png',
    soundUrl: AssetSource('musics/an_naml.mp3'),
    musicName: 'سورة النمل',
    singerName: 'ياسر الدوسري',
    isFavorite: false,
  ),
  MusicDataMusic(
    imageUrl: 'assets/images/maryam.png',
    soundUrl: AssetSource('musics/maryam.mp3'),
    musicName: 'سورة مريم',
    singerName: 'ياسر الدوسري',
    isFavorite: false,
  ),
];
