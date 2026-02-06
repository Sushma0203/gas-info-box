import 'package:video_player/video_player.dart';

class VideoControllerManager {
  static final VideoControllerManager _instance =
      VideoControllerManager._internal();

  factory VideoControllerManager() => _instance;

  final Map<String, VideoPlayerController> _controllers = {};

  VideoControllerManager._internal();

  Future<VideoPlayerController> getController(String url) async {
    if (_controllers.containsKey(url)) {
      return _controllers[url]!;
    } else {
      final controller = VideoPlayerController.network(url);
      await controller.initialize();
      _controllers[url] = controller;
      return controller;
    }
  }

  void resetAll({bool dispose = false}) {
    for (final controller in _controllers.values) {
      controller.pause();
      controller.seekTo(Duration.zero);
      // controller.setVolume(1.0); // Optional resets
      if (dispose) {
        controller.dispose();
      }
    }
    if (dispose) {
      _controllers.clear();
    }
  }

  void disposeAll() {
    resetAll(dispose: true);
  }
}
