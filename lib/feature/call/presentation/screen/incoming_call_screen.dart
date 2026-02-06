import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gas_flutter/feature/call/application/call_coordinator.dart';
import 'package:gas_flutter/feature/call/presentation/cubit/call_cubit.dart';
import 'package:gas_flutter/feature/call/presentation/widget/call_overlay_layer.dart';

class IncomingCallScreen extends StatelessWidget {
  const IncomingCallScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final cubit = CallCoordinator.instance.cubit;
    return BlocProvider.value(
      value: cubit,
      child: const Scaffold(
        backgroundColor: Colors.black,
        body: Stack(
          children: [
            SizedBox.expand(),
            CallOverlayLayer(),
          ],
        ),
      ),
    );
  }
}
