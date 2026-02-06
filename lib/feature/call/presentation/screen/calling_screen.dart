import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gas_flutter/feature/call/application/call_coordinator.dart';
import 'package:gas_flutter/feature/call/domain/entity/call_participant.dart';
import 'package:gas_flutter/feature/call/presentation/cubit/call_cubit.dart';
import 'package:gas_flutter/feature/call/presentation/cubit/call_state.dart';
import 'package:gas_flutter/feature/call/presentation/widget/call_overlay_layer.dart';

class CallingScreen extends StatefulWidget {
  const CallingScreen({super.key, required this.callee, this.withVideo = false});

  final CallParticipant callee;
  final bool withVideo;

  @override
  State<CallingScreen> createState() => _CallingScreenState();
}

class _CallingScreenState extends State<CallingScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      CallCoordinator.instance.cubit
          .startOutgoingCall(callee: widget.callee, withVideo: widget.withVideo);
    });
  }

  @override
  Widget build(BuildContext context) {
    final cubit = CallCoordinator.instance.cubit;
    return BlocProvider.value(
      value: cubit,
      child: BlocListener<CallCubit, CallState>(
        listenWhen: (prev, curr) => prev.showOverlay != curr.showOverlay,
        listener: (context, state) {
          if (!state.showOverlay && Navigator.of(context).canPop()) {
            Navigator.of(context).pop();
          }
        },
        child: const Scaffold(
          backgroundColor: Colors.black,
          body: Stack(
            children: [
              SizedBox.expand(),
              CallOverlayLayer(),
            ],
          ),
        ),
      ),
    );
  }
}
