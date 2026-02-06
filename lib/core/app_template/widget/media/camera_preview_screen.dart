import 'dart:async';
import 'dart:io';

import 'package:camera/camera.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gas_flutter/core/app_template/widget/button_widget.dart';
import 'package:gas_flutter/core/app_template/widget/media/cubit/media_store_cubit.dart';
import 'package:gas_flutter/core/enums/apps_enum.dart';
import 'package:gas_flutter/core/extension/widget_extension.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:video_player/video_player.dart';

/// Screen that shows live camera preview and lets you snap or record
class CameraCaptureScreen extends StatefulWidget {
  final CameraDescription camera;
  final bool isToshowVideo;
  CameraCaptureScreen({required this.camera, this.isToshowVideo = false});

  @override
  _CameraCaptureScreenState createState() => _CameraCaptureScreenState();
}

class _CameraCaptureScreenState extends State<CameraCaptureScreen> {
  CameraController? _ctrl;
  bool _isRecording = false;

  Timer? _recordingTimer;
  int _recordedSeconds = 0;
  String _formatDuration(int seconds) {
    final mins = (seconds ~/ 60).toString().padLeft(2, '0');
    final secs = (seconds % 60).toString().padLeft(2, '0');
    return '$mins:$secs';
  }

  List<CameraDescription> _cameras = [];
  int _cameraIndex = 0;

  Future<void> _switchCamera() async {
    _cameraIndex = (_cameraIndex + 1) % _cameras.length;
    _ctrl = CameraController(
      _cameras[_cameraIndex],
      ResolutionPreset.high,
      enableAudio: true,
    );
    await _ctrl?.initialize();
    setState(() {});
  }

  @override
  void initState() {
    super.initState();
    availableCameras().then((cams) {
      _cameras = cams;
      _ctrl = CameraController(
        _cameras[_cameraIndex],
        ResolutionPreset.high,
        enableAudio: true,
      );
      _ctrl?.initialize().then((_) => setState(() {}));
    });
  }
  // @override
  // void initState() {
  //   super.initState();
  //   // _ctrl = CameraController(
  //   //   widget.camera,
  //   //   ResolutionPreset.high,
  //   //   enableAudio: true,
  //   // );
  //   availableCameras().then((cams) {
  //     _cameras = cams;
  //     _ctrl = CameraController(
  //       _cameras[_cameraIndex],
  //       ResolutionPreset.medium,
  //       enableAudio: true,
  //     );
  //   });
  //   _ctrl.initialize().then((_) => setState(() {}));
  // }

  @override
  void dispose() {
    _ctrl?.dispose();
    super.dispose();
  }

  Future<void> _takePhoto() async {
    final status = await Permission.camera.request();
    if (!status.isGranted) return;
    final file = await _ctrl?.takePicture();
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => PreviewScreen(
          filePath: file?.path ?? '',
          isVideo: false,
        ),
      ),
    );
  }

  Future<void> _toggleVideoRecord() async {
    final status = await Permission.camera.request();
    if (!status.isGranted) return;

    if (_isRecording) {
      final file = await _ctrl?.stopVideoRecording();
      _recordingTimer?.cancel();
      setState(() => _isRecording = false);

      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => PreviewScreen(
            filePath: file?.path ?? '',
            isVideo: true,
          ),
        ),
      );
    } else {
      await _ctrl?.startVideoRecording();
      _recordedSeconds = 0;
      _recordingTimer = Timer.periodic(Duration(seconds: 1), (_) {
        setState(() => _recordedSeconds++);
      });
      setState(() => _isRecording = true);
    }
  }

  @override
  Widget build(BuildContext ctx) {
    if (!(_ctrl?.value.isInitialized ?? false)) {
      return Scaffold(body: Center(child: CircularProgressIndicator()));
    }
    return Scaffold(
        appBar: AppBar(title: Text('Camera')),
        body: Stack(
          alignment: Alignment.bottomCenter,
          children: [
            if (_ctrl != null) CameraPreview(_ctrl!),
            if (_isRecording)
              Positioned(
                top: 20.h,
                left: 20.w,
                child: Container(
                  padding:
                      EdgeInsets.symmetric(horizontal: 10.w, vertical: 5.h),
                  decoration: BoxDecoration(
                    color: Colors.black.withOpacity(0.5),
                    borderRadius: BorderRadius.circular(5),
                  ),
                  child: Text(
                    _formatDuration(_recordedSeconds),
                    style: TextStyle(color: Colors.white, fontSize: 16.sp),
                  ),
                ),
              ),
            Positioned(
              top: 20.h,
              right: 20.w,
              child: IconButton(
                icon:
                    Icon(Icons.switch_camera, color: Colors.white, size: 28.sp),
                onPressed: _switchCamera,
              ),
            ),
            Positioned(
              bottom: 20.h,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  FloatingActionButton(
                    onPressed: _takePhoto,
                    child: Icon(Icons.camera_alt),
                  ),
                  if (widget.isToshowVideo) ...{
                    20.horizontalSpace,
                  },
                  FloatingActionButton(
                    backgroundColor: _isRecording ? Colors.red : null,
                    onPressed: _toggleVideoRecord,
                    child: Icon(
                      _isRecording ? Icons.stop : Icons.videocam,
                    ),
                  ).visible(widget.isToshowVideo),
                ],
              ),
            )
          ],
        )

        //  Stack(
        //   alignment: Alignment.bottomCenter,
        //   children: [
        //     CameraPreview(_ctrl),
        //     Positioned(
        //       bottom: 20.h,
        //       child: Row(
        //         mainAxisAlignment: MainAxisAlignment.center,
        //         children: [
        //           FloatingActionButton(
        //             onPressed: _takePhoto,
        //             child: Icon(
        //               Icons.camera_alt,
        //             ),
        //           ),
        //           if (widget.isToshowVideo) ...{
        //             20.horizontalSpace,
        //           },
        //           FloatingActionButton(
        //             backgroundColor: _isRecording ? Colors.red : null,
        //             onPressed: _toggleVideoRecord,
        //             child:
        //                 Icon(_isRecording ? Icons.videocam_off : Icons.videocam),
        //           ).visible(
        //             (widget.isToshowVideo),
        //           ),
        //         ],
        //       ),
        //     )
        //   ],
        // ),
        );
  }
}

/// Preview either an image or a video
class PreviewScreen extends StatefulWidget {
  final String filePath;
  bool isVideo;
  PreviewScreen({required this.filePath, required this.isVideo});

  @override
  _PreviewScreenState createState() => _PreviewScreenState();
}

class _PreviewScreenState extends State<PreviewScreen> {
  VideoPlayerController? _videoCtrl;

  @override
  void initState() {
    super.initState();
    widget.isVideo = widget.filePath.endsWith('.mp4');

    if (widget.isVideo) {
      _videoCtrl = VideoPlayerController.file(File(widget.filePath))
        ..initialize().then((_) {
          setState(() {});
          _videoCtrl!.play();
        });
    }
  }

  @override
  void dispose() {
    _videoCtrl?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext ctx) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Preview'),
        actions: [
          ButtonWidget(
              height: 35.h,
              padding: EdgeInsets.symmetric(horizontal: 10.w),
              fontSize: 11.sp,
              title: 'Submit',
              onTap: () {
                context.read<MediaStoreCubit>().setMedia(
                      MediaModel(
                        attachmentType: widget.isVideo
                            ? AttachmentType.video
                            : AttachmentType.image,
                        filePath: widget.filePath,
                      ),
                    );
                Navigator.pop(ctx);
                Navigator.pop(ctx);
              }).padRight(right: 10.w),
        ],
      ),
      body: Center(
        child: widget.isVideo
            ? (_videoCtrl != null && _videoCtrl!.value.isInitialized
                ? AspectRatio(
                    aspectRatio: _videoCtrl!.value.aspectRatio,
                    child: VideoPlayer(_videoCtrl!),
                  )
                : CircularProgressIndicator())
            : Image.file(File(widget.filePath)),
      ),
    );
  }
}
