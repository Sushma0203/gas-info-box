import 'dart:async';
import 'dart:developer';

import 'package:flutter_webrtc/flutter_webrtc.dart';
import 'package:wakelock_plus/wakelock_plus.dart';

typedef IceCandidateCallback = void Function(RTCIceCandidate candidate);

class CallMediaManager {
  CallMediaManager();

  final _localStreamController = StreamController<MediaStream?>.broadcast();
  final _remoteStreamController = StreamController<MediaStream?>.broadcast();

  MediaStream? _localStream;
  MediaStream? _remoteStream;
  RTCPeerConnection? _peerConnection;
  IceCandidateCallback? _onIceCandidate;
  bool _videoEnabled = false;
  bool _cameraFacingFront = true;
  RTCSessionDescription? _lastRemoteDescription; // Track remote description

  Stream<MediaStream?> get localStream$ => _localStreamController.stream;
  Stream<MediaStream?> get remoteStream$ => _remoteStreamController.stream;

  Future<void> prepareLocalMedia({bool enableVideo = false}) async {
    await _createPeerConnection();
    final signalingState = _peerConnection?.signalingState;
    log('[MediaManager] prepareLocalMedia: state=$signalingState enableVideo=$enableVideo');

    // If we're answering (have remote offer), use simplified flow
    if (signalingState == RTCSignalingState.RTCSignalingStateHaveRemoteOffer) {
      await _prepareLocalMediaForAnswer(enableVideo: enableVideo);
      return;
    }

    // Otherwise, use full flow for offering
    if (_localStream != null && _videoEnabled == enableVideo) {
      log('[MediaManager] prepareLocalMedia: Stream already prepared');
      return;
    }

    await _localStream?.dispose();

    final Map<String, dynamic> constraints = {
      'audio': true,
      'video': enableVideo
          ? {
              'facingMode': _cameraFacingFront ? 'user' : 'environment',
              'mandatory': {
                'minWidth': '640',
                'minHeight': '480',
                'minFrameRate': '24',
              },
            }
          : false,
    };

    _localStream = await navigator.mediaDevices.getUserMedia(constraints);
    _videoEnabled = enableVideo;
    _localStreamController.add(_localStream);

    // Remove existing tracks
    final senders = await _peerConnection?.getSenders();
    if (senders != null) {
      log('[MediaManager] prepareLocalMedia: Removing ${senders.length} tracks');
      for (final RTCRtpSender sender in senders) {
        await _peerConnection?.removeTrack(sender);
      }
    }

    // Add new tracks
    if (_localStream != null) {
      for (final track in _localStream!.getTracks()) {
        await _peerConnection?.addTrack(track, _localStream!);
      }
      log('[MediaManager] prepareLocalMedia: Added ${_localStream!.getTracks().length} tracks');
    }

    await WakelockPlus.enable();
  }

  Future<void> _prepareLocalMediaForAnswer({bool enableVideo = false}) async {
    log('[MediaManager] _prepareLocalMediaForAnswer: enableVideo=$enableVideo');

    // Get user media
    final Map<String, dynamic> constraints = {
      'audio': true,
      'video': enableVideo
          ? {
              'facingMode': _cameraFacingFront ? 'user' : 'environment',
              'mandatory': {
                'minWidth': '640',
                'minHeight': '480',
                'minFrameRate': '24',
              },
            }
          : false,
    };

    await _localStream?.dispose();
    _localStream = await navigator.mediaDevices.getUserMedia(constraints);
    _videoEnabled = enableVideo;
    _localStreamController.add(_localStream);

    // For answerer: just add our tracks, don't remove anything
    if (_localStream != null) {
      for (final track in _localStream!.getTracks()) {
        await _peerConnection?.addTrack(track, _localStream!);
      }
      log('[MediaManager] _prepareLocalMediaForAnswer: Added ${_localStream!.getTracks().length} tracks, state=${_peerConnection?.signalingState}');
    }

    await WakelockPlus.enable();
  }

  Future<RTCSessionDescription> createOffer() async {
    final offer = await _peerConnection?.createOffer({
      'offerToReceiveAudio': 1,
      'offerToReceiveVideo': _videoEnabled ? 1 : 0,
    });
    if (offer == null) {
      throw Exception('Failed to create SDP offer');
    }
    await _peerConnection?.setLocalDescription(offer);
    return offer;
  }

  Future<RTCSessionDescription> createAnswer() async {
    // Check if peer connection is closed/invalid (state would be null)
    final needsRecreation =
        _peerConnection == null || _peerConnection?.signalingState == null;

    if (needsRecreation) {
      log('[MediaManager] createAnswer: Peer connection is closed/invalid, recreating...');
      // Force close and null out the old connection
      await _peerConnection?.close();
      _peerConnection = null;

      // Recreate the peer connection
      await _createPeerConnection();

      // Reapply the remote description
      if (_lastRemoteDescription != null) {
        log('[MediaManager] createAnswer: Reapplying remote description');
        await _peerConnection?.setRemoteDescription(_lastRemoteDescription!);

        // Re-add local tracks that were added in prepareLocalMedia
        if (_localStream != null) {
          log('[MediaManager] createAnswer: Re-adding ${_localStream!.getTracks().length} local tracks');
          for (final track in _localStream!.getTracks()) {
            await _peerConnection?.addTrack(track, _localStream!);
          }
        }
      } else {
        log('[MediaManager] createAnswer: ERROR - No cached remote description to reapply!');
        throw Exception(
            'Cannot create answer: peer connection was closed and no remote description cached');
      }
    }

    if (_peerConnection == null) {
      log('[MediaManager] createAnswer: ERROR - peer connection is NULL even after recreation attempt!');
      throw Exception('Cannot create answer: peer connection is null');
    }

    log('[MediaManager] createAnswer: peerConnection exists=${_peerConnection != null}, state=${_peerConnection?.signalingState}');
    final answer = await _peerConnection?.createAnswer({
      'offerToReceiveAudio': 1,
      'offerToReceiveVideo': _videoEnabled ? 1 : 0,
    });
    if (answer == null) {
      throw Exception('Failed to create SDP answer');
    }
    await _peerConnection?.setLocalDescription(answer);
    return answer;
  }

  Future<void> setRemoteDescription(Map<String, dynamic> data) async {
    await _createPeerConnection();
    log('[MediaManager] setRemoteDescription: current state=${_peerConnection?.signalingState}');
    final description = RTCSessionDescription(
      data['sdp'] as String,
      data['type'] as String,
    );
    _lastRemoteDescription = description; // Store for potential reapplication
    await _peerConnection?.setRemoteDescription(description);
    log('[MediaManager] setRemoteDescription: post state=${_peerConnection?.signalingState}');
  }

  Future<void> addIceCandidate(Map<String, dynamic> json) async {
    await _createPeerConnection();
    final candidate = RTCIceCandidate(
      json['candidate'] as String,
      json['sdpMid'] as String?,
      json['sdpMLineIndex'] as int?,
    );
    await _peerConnection?.addCandidate(candidate);
  }

  Future<void> toggleMute(bool mute) async {
    for (final track
        in _localStream?.getAudioTracks() ?? <MediaStreamTrack>[]) {
      track.enabled = !mute;
    }
  }

  Future<void> toggleSpeaker(bool useSpeaker) async {
    await Helper.setSpeakerphoneOn(useSpeaker);
  }

  Future<void> switchCamera() async {
    if (!(_localStream?.getVideoTracks().isNotEmpty ?? false)) {
      return;
    }
    _cameraFacingFront = !_cameraFacingFront;
    final track = _localStream!.getVideoTracks().first;
    await Helper.switchCamera(track);
  }

  Future<void> enableVideo(bool enabled) async {
    if (_videoEnabled == enabled) return;
    await prepareLocalMedia(enableVideo: enabled);
  }

  void setIceCandidateCallback(IceCandidateCallback callback) {
    _onIceCandidate = callback;
    if (_peerConnection != null) {
      _peerConnection?.onIceCandidate = callback;
    }
  }

  Future<void> _createPeerConnection() async {
    if (_peerConnection != null) {
      log('[MediaManager] _createPeerConnection: Already exists, state=${_peerConnection?.signalingState}');
      return;
    }

    log('[MediaManager] _createPeerConnection: Creating new peer connection');
    final configuration = {
      'iceServers': [
        {
          'urls': [
            'stun:stun1.l.google.com:19302',
            'stun:stun2.l.google.com:19302',
          ],
        },
      ],
      'sdpSemantics': 'unified-plan',
    };

    _peerConnection = await createPeerConnection(configuration);
    _peerConnection?.onIceCandidate = (candidate) {
      _onIceCandidate?.call(candidate);
    };
    _peerConnection?.onTrack = (event) {
      if (event.streams.isEmpty) {
        return;
      }
      _remoteStream = event.streams.first;
      _remoteStreamController.add(_remoteStream);
    };
    _peerConnection?.onConnectionState = (state) {
      if (state == RTCPeerConnectionState.RTCPeerConnectionStateDisconnected) {
        _remoteStreamController.add(null);
      }
    };
  }

  Future<void> dispose() async {
    await _localStream?.dispose();
    await _remoteStream?.dispose();
    await _peerConnection?.close();
    _peerConnection = null;
    _localStream = null;
    _remoteStream = null;
    _localStreamController.add(null);
    _remoteStreamController.add(null);
    await WakelockPlus.disable();
  }
}
