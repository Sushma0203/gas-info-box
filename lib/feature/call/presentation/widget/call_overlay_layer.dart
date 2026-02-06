import 'package:characters/characters.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gas_flutter/feature/call/application/call_coordinator.dart';
import 'package:gas_flutter/feature/call/domain/entity/call_phase.dart';
import 'package:gas_flutter/feature/call/presentation/cubit/call_cubit.dart';
import 'package:gas_flutter/feature/call/presentation/cubit/call_state.dart';
import 'package:gas_flutter/feature/call/presentation/widget/call_action_button.dart';

class CallOverlayLayer extends StatelessWidget {
  const CallOverlayLayer({super.key});

  @override
  Widget build(BuildContext context) {
    final cubit = CallCoordinator.instance.cubit;
    return BlocProvider.value(
      value: cubit,
      child: BlocBuilder<CallCubit, CallState>(
        builder: (context, state) {
          final show = state.showOverlay && state.session != null;
          return IgnorePointer(
            ignoring: !show,
            child: AnimatedSwitcher(
              duration: const Duration(milliseconds: 250),
              child: !show
                  ? const SizedBox.shrink()
                  : Stack(
                      children: [
                        Positioned.fill(
                          child: Container(
                            decoration: const BoxDecoration(
                              gradient: LinearGradient(
                                begin: Alignment.topLeft,
                                end: Alignment.bottomRight,
                                colors: [
                                  Color(0xFF0F172A),
                                  Color(0xFF1D4ED8),
                                ],
                              ),
                            ),
                            child: SafeArea(
                              child: Padding(
                                padding: const EdgeInsets.all(24),
                                child: Column(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: [
                                    _ParticipantHeader(state: state),
                                    _CallStatusChip(state: state),
                                    if (state.isIncomingRinging)
                                      _IncomingControls(cubit: cubit)
                                    else
                                      _ActiveControls(
                                          cubit: cubit, state: state),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
            ),
          );
        },
      ),
    );
  }
}

class _ParticipantHeader extends StatelessWidget {
  const _ParticipantHeader({required this.state});

  final CallState state;

  @override
  Widget build(BuildContext context) {
    final session = state.session!;
    final remote = session.remoteParticipant;
    final avatar = remote.avatarUrl;
    return Column(
      children: [
        Container(
          width: 140,
          height: 140,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(color: Colors.white24, width: 2),
          ),
          child: CircleAvatar(
            backgroundColor: Colors.white12,
            backgroundImage: (avatar != null && avatar.isNotEmpty)
                ? NetworkImage(avatar)
                : null,
            child: (avatar == null || avatar.isEmpty)
                ? Text(
                    remote.displayName.isNotEmpty
                        ? remote.displayName.characters.first
                        : '?',
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 48,
                      fontWeight: FontWeight.w700,
                    ),
                  )
                : null,
          ),
        ),
        const SizedBox(height: 18),
        Text(
          remote.displayName,
          textAlign: TextAlign.center,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 24,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }
}

class _CallStatusChip extends StatelessWidget {
  const _CallStatusChip({required this.state});

  final CallState state;

  String get _statusText {
    switch (state.phase) {
      case CallPhase.connecting:
        return 'Connecting…';
      case CallPhase.ringing:
        return state.isIncomingRinging ? 'Incoming call' : 'Ringing…';
      case CallPhase.accepted:
      case CallPhase.inCall:
        return _formatDuration(state.elapsed);
      case CallPhase.reconnecting:
        return 'Trying to reconnect…';
      case CallPhase.ending:
        return 'Ending call…';
      case CallPhase.failed:
        return state.errorMessage ?? 'Call failed';
      case CallPhase.completed:
      case CallPhase.idle:
        return '';
    }
  }

  @override
  Widget build(BuildContext context) {
    final text = _statusText;
    if (text.isEmpty) {
      return const SizedBox(height: 16);
    }
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.12),
        borderRadius: BorderRadius.circular(32),
      ),
      child: Text(
        text,
        style: const TextStyle(
          color: Colors.white,
          fontSize: 16,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }
}

String _formatDuration(Duration duration) {
  final minutes = duration.inMinutes.remainder(60).toString().padLeft(2, '0');
  final seconds = duration.inSeconds.remainder(60).toString().padLeft(2, '0');
  final hours = duration.inHours;
  if (hours > 0) {
    final hoursLabel = hours.toString().padLeft(2, '0');
    return '$hoursLabel:$minutes:$seconds';
  }
  return '$minutes:$seconds';
}

class _IncomingControls extends StatelessWidget {
  const _IncomingControls({required this.cubit});

  final CallCubit cubit;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        CallActionButton(
          label: 'Decline',
          icon: Icons.call_end,
          backgroundColor: Colors.redAccent,
          onTap: () => cubit.rejectIncomingCall(),
        ),
        CallActionButton(
          label: 'Accept',
          icon: Icons.call,
          backgroundColor: Colors.greenAccent.shade400,
          onTap: () => cubit.acceptIncomingCall(),
        ),
      ],
    );
  }
}

class _ActiveControls extends StatelessWidget {
  const _ActiveControls({required this.cubit, required this.state});

  final CallCubit cubit;
  final CallState state;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        CallActionButton(
          label: state.isMuted ? 'Unmute' : 'Mute',
          icon: state.isMuted ? Icons.mic_off : Icons.mic,
          backgroundColor: Colors.white.withOpacity(0.12),
          iconColor: Colors.white,
          onTap: cubit.toggleMute,
        ),
        CallActionButton(
          label: state.speakerOn ? 'Speaker' : 'Earpiece',
          icon: state.speakerOn ? Icons.volume_up : Icons.hearing,
          backgroundColor: Colors.white.withOpacity(0.12),
          iconColor: Colors.white,
          onTap: cubit.toggleSpeaker,
        ),
        CallActionButton(
          label: 'End',
          icon: Icons.call_end,
          backgroundColor: Colors.redAccent,
          onTap: () => cubit.endCurrentCall(),
        ),
      ],
    );
  }
}
