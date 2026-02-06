import 'package:flutter/material.dart';
import 'package:gas_flutter/feature/tourist_place/data/tourist_service.dart';
import 'package:video_player/video_player.dart';

class VideoCarouselPlayer extends StatefulWidget {
  final List<String> videoUrls;

  const VideoCarouselPlayer({super.key, required this.videoUrls});

  @override
  State<VideoCarouselPlayer> createState() => _VideoCarouselPlayerState();
}

class _VideoCarouselPlayerState extends State<VideoCarouselPlayer> {
  late PageController _pageController;
  final VideoControllerManager _manager = VideoControllerManager();
  final List<VideoPlayerController> _controllers = [];
  int _currentIndex = 0;

  @override
  void initState() {
    super.initState();
    _pageController = PageController();
    _initControllers();
  }

  Future<void> _initControllers() async {
    for (final url in widget.videoUrls) {
      final controller = await _manager.getController(url);
      _controllers.add(controller);
    }
    setState(() {}); // All initialized
    _playOnly(_currentIndex);
  }

  void _playOnly(int index) {
    for (int i = 0; i < _controllers.length; i++) {
      final controller = _controllers[i];
      if (i == index) {
        if (controller.value.isInitialized) controller.play();
      } else {
        controller.pause();
        controller.seekTo(Duration.zero);
      }
    }
  }

  void _togglePlayPause() {
    final controller = _controllers[_currentIndex];
    if (controller.value.isPlaying) {
      controller.pause();
    } else {
      controller.play();
    }
    setState(() {});
  }

  void _resetAndPlay(int index) {
    _manager.resetAll();
    _pageController.animateToPage(
      index,
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOut,
    );
    setState(() => _currentIndex = index);
    _playOnly(index);
  }

  void _playNext() {
    if (_currentIndex < _controllers.length - 1) {
      _resetAndPlay(_currentIndex + 1);
    }
  }

  void _playPrevious() {
    if (_currentIndex > 0) {
      _resetAndPlay(_currentIndex - 1);
    }
  }

  @override
  void dispose() {
    _pageController.dispose();
    _manager.disposeAll();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (_controllers.length != widget.videoUrls.length) {
      return const Center(child: CircularProgressIndicator());
    }

    final controller = _controllers[_currentIndex];

    return Stack(
      alignment: Alignment.center,
      children: [
        PageView.builder(
          controller: _pageController,
          itemCount: _controllers.length,
          onPageChanged: (index) {
            setState(() => _currentIndex = index);
            _playOnly(index);
          },
          itemBuilder: (context, index) {
            final ctrl = _controllers[index];
            if (ctrl.value.isInitialized) {
              return Stack(
                alignment: Alignment.bottomCenter,
                children: [
                  VideoPlayer(ctrl),
                  VideoProgressIndicator(ctrl, allowScrubbing: true),
                ],
              );
            } else {
              return const Center(child: CircularProgressIndicator());
            }
          },
        ),
        if (controller.value.isInitialized)
          Positioned(
            bottom: 60,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                IconButton(
                  onPressed: _playPrevious,
                  icon: const Icon(Icons.skip_previous,
                      color: Colors.white, size: 32),
                ),
                IconButton(
                  onPressed: _togglePlayPause,
                  icon: Icon(
                    controller.value.isPlaying ? Icons.pause : Icons.play_arrow,
                    color: Colors.white,
                    size: 40,
                  ),
                ),
                IconButton(
                  onPressed: _playNext,
                  icon: const Icon(Icons.skip_next,
                      color: Colors.white, size: 32),
                ),
              ],
            ),
          ),
        Positioned(
          top: 10,
          right: 10,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: Colors.black.withOpacity(0.5),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Text(
              'Video ${_currentIndex + 1} / ${_controllers.length}',
              style: const TextStyle(color: Colors.white),
            ),
          ),
        ),
      ],
    );
  }
}
