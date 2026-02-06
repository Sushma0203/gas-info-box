import 'dart:io';

import 'package:camera/camera.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gas_flutter/core/app_template/widget/screen_padding.dart';
import 'package:gas_flutter/core/app_template/widget/text_widget.dart';
import 'package:gas_flutter/core/di/di_injectable.dart';
import 'package:gas_flutter/core/routing/navigation_service.dart';
import 'package:gas_flutter/feature/common/domain/widget/button_widget.dart';

class CustomCameraScreen extends StatefulWidget {
  const CustomCameraScreen({
    super.key,
  });

  @override
  CustomCameraScreenState createState() => CustomCameraScreenState();
}

class CustomCameraScreenState extends State<CustomCameraScreen> {
  late CameraController _controller;
  Future<void>? _initializeControllerFuture;

  List<CameraDescription> cameras = [];

  int _selectedCameraIndex = 0;

  // this stores the image path after capture
  final ValueNotifier<String?> _capturedImagePath = ValueNotifier(null);

  final ValueNotifier<FlashMode> _flashMode = ValueNotifier(FlashMode.off);

  bool showFocusCircle = false;
  double x = 0;
  double y = 0;

  @override
  void initState() {
    super.initState();

    initFunctions();
  }

  initFunctions() async {
    cameras = await availableCameras();

    _selectedCameraIndex = 0;

    final camera = cameras[_selectedCameraIndex];

    _controller =
        CameraController(camera, ResolutionPreset.medium, enableAudio: false);

    // Next, initialize the controller. This returns a Future.
    _initializeControllerFuture = _controller.initialize();
    _flashMode.value = _controller.value.flashMode;
    setState(() {});
    // _changeStatusBar();
  }

  void _onZoomInOut(double zoom) {
    _controller.setZoomLevel(zoom);
    if (this.mounted) setState(() {});
  }

  void _onSwitchCamera() {
    _selectedCameraIndex = (_selectedCameraIndex + 1) % cameras.length;
    final camera = cameras[_selectedCameraIndex];
    _controller =
        CameraController(camera, ResolutionPreset.medium, enableAudio: false);
    _controller.initialize().then((_) {
      if (!mounted) {
        return;
      }
      setState(() {});
    });
  }

  void _onViewFinderTap(TapDownDetails details, BoxConstraints constraints) {
    final offset = Offset(
      details.localPosition.dx / constraints.maxWidth,
      details.localPosition.dy / constraints.maxHeight,
    );
    _controller.setExposurePoint(offset);
    _controller.setFocusPoint(offset);
  }

  void _onFlashModeChange(FlashMode? flashMode) {
    if (flashMode != null) {
      _controller.setFlashMode(flashMode);
      _flashMode.value = flashMode;
    }
  }

  Future<void> _onTakeImage() async {
    try {
      // Ensure that the camera is initialized.
      await _initializeControllerFuture;

      // Attempt to take a picture and get the file `image`
      // where it was saved.
      final image = await _controller.takePicture();

      if (!mounted) return;

      // If the picture was taken, update the data.
      _capturedImagePath.value = image.path;

      ///requirement from feature manager
      getIt<NavigationService>().pop(File(image.path));
    } catch (e) {
      print(e);
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    // _changeStatusBar(isDispose: true);
    super.dispose();
  }

  // void _changeStatusBar({bool isDispose = false}) async {
  //   if (!isDispose) {
  //     await Future.wait([
  //       FlutterStatusbarcolor.setStatusBarWhiteForeground(true),
  //       FlutterStatusbarcolor.setNavigationBarWhiteForeground(true),
  //       FlutterStatusbarcolor.setStatusBarColor(
  //           const Color.fromARGB(255, 0, 0, 0)),
  //       FlutterStatusbarcolor.setNavigationBarColor(
  //           const Color.fromARGB(255, 0, 0, 0)),
  //     ]);
  //   } else {
  //     await Future.wait([
  //       FlutterStatusbarcolor.setStatusBarColor(Colors.white),
  //       FlutterStatusbarcolor.setNavigationBarColor(Colors.white),
  //       FlutterStatusbarcolor.setStatusBarWhiteForeground(false),
  //       FlutterStatusbarcolor.setNavigationBarWhiteForeground(false),
  //     ]);
  //   }
  // }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<void>(
        future: _initializeControllerFuture,
        builder: (context, snapshot) {
          bool isSuccess = snapshot.connectionState == ConnectionState.done;

          return SafeArea(
            top: false,
            child: Scaffold(
              appBar: AppBar(
                backgroundColor: Colors.black,
                leading: IconButton(
                  onPressed: () {
                    getIt<NavigationService>().pop();
                  },
                  icon: const Icon(
                    Icons.arrow_back,
                    color: Colors.white,
                  ),
                ),
                actions: !isSuccess
                    ? []
                    : [
                        _buildIconCard(
                          child: const Icon(
                            Icons.cameraswitch,
                            color: Colors.white,
                          ),
                          onTap: _onSwitchCamera,
                        ),
                        10.horizontalSpace,
                        // flash mode
                        ValueListenableBuilder<FlashMode>(
                          valueListenable: _flashMode,
                          builder: (_, flashMode, __) {
                            return PopupMenuButton(
                                icon: _buildIconCard(
                                  child: _getFlashStatus(flashMode),
                                  onTap: null,
                                ),
                                itemBuilder: (context) {
                                  return [
                                    const PopupMenuItem<FlashMode>(
                                      value: FlashMode.always,
                                      child: TextWidget("Always"),
                                    ),
                                    const PopupMenuItem<FlashMode>(
                                      value: FlashMode.auto,
                                      child: TextWidget("Auto"),
                                    ),
                                    const PopupMenuItem<FlashMode>(
                                      value: FlashMode.torch,
                                      child: TextWidget("Torch"),
                                    ),
                                    const PopupMenuItem<FlashMode>(
                                      value: FlashMode.off,
                                      child: TextWidget("Off"),
                                    ),
                                  ];
                                },
                                onSelected: (flashMode) {
                                  _onFlashModeChange(flashMode);
                                });
                          },
                        ),
                      ],
              ),
              body: ValueListenableBuilder<String?>(
                valueListenable: _capturedImagePath,
                builder: (_, capturedImagePath, __) {
                  return capturedImagePath != null
                      ? _buildImagePreview(capturedImagePath)
                      : _buildCameraViewFinder(isSuccess);
                },
              ),
              bottomSheet: isSuccess
                  ? Container(
                      padding: EdgeInsets.symmetric(vertical: 20.h),
                      height: 120.h,
                      width: double.maxFinite,
                      color: Colors.black,
                      child: Align(
                        alignment: Alignment.bottomCenter,
                        child: GestureDetector(
                          onTap: _onTakeImage,
                          child: Stack(
                            alignment: Alignment.center,
                            children: [
                              CircleAvatar(
                                backgroundColor: Colors.grey[300],
                                radius: 35.r,
                              ),
                              CircleAvatar(
                                backgroundColor: Colors.grey[100],
                                radius: 28.r,
                              ),
                            ],
                          ),
                        ),
                      ),
                    )
                  : const SizedBox(),
            ),
          );
        });
  }

  Widget _buildCameraViewFinder(bool isSuccess) {
    if (isSuccess) {
      // If the Future is complete, display the preview.
      return Stack(
        children: [
          LayoutBuilder(
            builder: (context, constraints) {
              return GestureDetector(
                behavior: HitTestBehavior.opaque,
                onTapDown: (details) => _onViewFinderTap(details, constraints),
                // onDoubleTap: _onSwitchCamera,
                onTapUp: (details) async => await _onTap(details),
                onScaleUpdate: (details) {
                  if (details.scale > 1.0 && details.scale < 10.0) {
                    _onZoomInOut(details.scale);
                  }
                },
                child: ClipRect(
                  clipper: _MediaSizeClipper(MediaQuery.of(context).size),
                  child: Transform.scale(
                    scale: 1 /
                        (_controller.value.aspectRatio *
                            MediaQuery.of(context).size.aspectRatio),
                    alignment: Alignment.center,
                    child: CameraPreview(
                      _controller,
                      child: _controller.buildPreview(),
                    ),
                  ),
                ),
              );
            },
          ),
          if (showFocusCircle)
            Positioned(
              top: y - 20,
              left: x - 20,
              child: Container(
                height: 40,
                width: 40,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(color: Colors.white, width: 1.5),
                ),
              ),
            ),
        ],
      );
    } else {
      return const Center(child: CircularProgressIndicator());
    }
  }

  Widget _getFlashStatus(FlashMode currentFlashMode) {
    switch (currentFlashMode) {
      case FlashMode.off:
        return const Icon(
          Icons.flash_off,
          color: Colors.white,
        );

      case FlashMode.auto:
        return const Icon(
          Icons.flash_auto,
          color: Colors.white,
        );

      case FlashMode.always:
        return const Icon(
          Icons.flash_on,
          color: Colors.white,
        );

      case FlashMode.torch:
        return const Icon(
          Icons.flashlight_on,
          color: Colors.white,
        );

      default:
        return const Icon(
          Icons.flash_off,
          color: Colors.white,
        );
    }
  }

  Widget _buildIconCard({required Widget child, required VoidCallback? onTap}) {
    return InkWell(
      onTap: onTap,
      child: child,
    );
  }

  Widget _buildImagePreview(String imagePath) {
    return Stack(
      children: [
        Image.file(File(imagePath)),
        Align(
          alignment: Alignment.bottomCenter,
          child: SizedBox(
            width: 1.sw,
            child: ScreenPadding(
              child: Padding(
                padding: const EdgeInsets.only(
                    bottom: 20.0), // Adjust the value as needed
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    ButtonWidget(
                      debounceDuration: 0,
                      width: 0.3.sw,
                      title: "Re-Take",
                      onTap: () {
                        _capturedImagePath.value = null;
                      },
                    ),
                    ButtonWidget(
                      debounceDuration: 0,
                      width: 0.3.sw,
                      onTap: () {
                        getIt<NavigationService>().pop(File(imagePath));
                      },
                      title: "Submit",
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }

  Future<void> _onTap(TapUpDetails details) async {
    if (_controller.value.isInitialized) {
      showFocusCircle = true;
      x = details.localPosition.dx;
      y = details.localPosition.dy;

      double fullWidth = MediaQuery.of(context).size.width;
      double cameraHeight = fullWidth * _controller.value.aspectRatio;

      double xp = x / fullWidth;
      double yp = y / cameraHeight;

      Offset point = Offset(xp, yp);

      // Manually focus
      await _controller.setFocusPoint(point);

      // Manually set light exposure
      //controller.setExposurePoint(point);

      setState(() {
        Future.delayed(const Duration(seconds: 2)).whenComplete(() {
          setState(() {
            showFocusCircle = false;
          });
        });
      });
    }
  }
}

class _MediaSizeClipper extends CustomClipper<Rect> {
  final Size mediaSize;

  const _MediaSizeClipper(this.mediaSize);

  @override
  Rect getClip(Size size) {
    return Rect.fromLTWH(0, 0, mediaSize.width, mediaSize.height);
  }

  @override
  bool shouldReclip(CustomClipper<Rect> oldClipper) {
    return true;
  }
}
