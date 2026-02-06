import 'package:audioplayers/audioplayers.dart';

class CallToneManager {
  CallToneManager() {
    _player.setReleaseMode(ReleaseMode.loop);
  }

  final AudioPlayer _player = AudioPlayer();
  String? _activeAsset;

  Future<void> playOutgoingTone() => _playAsset('audio/outgoing_tone.wav');

  Future<void> playIncomingTone() => _playAsset('audio/incoming_tone.wav');

  Future<void> stop() async {
    _activeAsset = null;
    await _player.stop();
  }

  Future<void> _playAsset(String assetPath) async {
    if (_activeAsset == assetPath && _player.state == PlayerState.playing) {
      return;
    }
    _activeAsset = assetPath;
    await _player.stop();
    await _player.setSourceAsset(assetPath);
    await _player.resume();
  }

  Future<void> dispose() async {
    await _player.dispose();
  }
}
