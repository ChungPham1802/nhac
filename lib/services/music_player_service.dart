import 'package:just_audio/just_audio.dart';

class MusicPlayerService {
  final AudioPlayer player = AudioPlayer();

  String? currentUrl;

  Stream<bool> get playingStream =>
      player.playerStateStream.map((state) => state.playing);

  Future<void> playSong(String url) async {
    if (currentUrl != url) {
      currentUrl = url;

      await player.setUrl(url);
    }

    await player.play();
  }

  Future<void> pause() async {
    await player.pause();
  }

  Future<void> stop() async {
    await player.stop();
  }
}
